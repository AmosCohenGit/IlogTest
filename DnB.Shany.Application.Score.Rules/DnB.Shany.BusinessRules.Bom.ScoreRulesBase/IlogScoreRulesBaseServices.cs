using System;
using System.Collections.Generic;
using System.Linq;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.Common;
using DnB.Shany.Data.Extentions;
using DnB.Shany.QueueManager.BusinessEntities;
using DnB.Shany.NewsItems.BusinessEntities;
using DnB.Shany.Core.BusinessEntities;
using DnB.Shany.NewsItems.BusinessLogic;
using System.Data.Objects.DataClasses;
using DnB.Shany.Core.BusinessLogic;
using DnB.Shany.BusinessRules.Entities;

namespace DnB.Shany.BusinessRules.Bom.ScoreRulesBase
{
    public class IlogScoreRulesBaseServices
    {
        #region private vars
        private const string MEKADEM_ANAFI = "ScoreModelDefinition";
        private static List<ScoreModelDefinition> ListSMdefinition;
        private static bool isFinishedCalculatingPoints = false;
        #endregion private vars

        #region Public Functions
        /// <summary>
        /// Add Points To the examinee Company
        /// </summary>
        /// <param name="sectionKey">module name</param>
        /// <param name="company">the examinee Company</param>
        /// <param name="companyScore">the last record of CompanyScore that is bounded to the examinee Company</param>
        /// <param name="newPoints">the points to be set</param>
        /// <param name="shanyScorePointsResult">the section point that were added so far</param>
        public static void AddPointsToCompany(string sectionKey, Company company, CompanyScore companyScore, int newPoints, ShanyScorePointsResult shanyScorePointsResult)
        {
            #region Validations
            if (sectionKey == null)
            {
                throw new ApplicationException("ShanyScorePointsResult - Section Key has no value");
            }
            if (company == null)
            {
                throw new ApplicationException(string.Format("ShanyScorePointsResult - {0} has no value", shanyScorePointsResult.GetType().Name));
            }
            if (companyScore == null)
            {
                throw new ApplicationException(string.Format("ShanyScorePointsResult - {0} has no value", typeof(CompanyScore).Name));
            }
            #endregion Validations

            try
            {
                if (company.ScoreReCalculate.HasValue && company.ScoreReCalculate.Value)
                {
                    shanyScorePointsResult.PointsBySections.Clear();
                    company.ScoreReCalculate = false;
                }

                ShanyScorePointsResult result = shanyScorePointsResult.PointsBySections.Find(
                                                        delegate(ShanyScorePointsResult sectionPoints)
                                                        {
                                                            return sectionPoints.Key == sectionKey;
                                                        });
                if (result != null)
                {
                    result.Points += newPoints;
                }
                else
                {
                    shanyScorePointsResult.PointsBySections.Add(new ShanyScorePointsResult() { Key = sectionKey, CompanyID = company.ID, CompanyScoreID = companyScore.ID, Points = newPoints });
                }
            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("sectionKey", sectionKey));
                list.Add(new KeyValuePair<string, object>("company", company));
                list.Add(new KeyValuePair<string, object>("newPoints", newPoints));
                list.Add(new KeyValuePair<string, object>("companyScore", companyScore));
                list.Add(new KeyValuePair<string, object>("ShanyScorePointsResult", shanyScorePointsResult));
                Logger.Log(Errors.Error_6005001 + " - " + ex.Message, 6005001, Logger.LogCategories.Business, ex, list);
                throw;
            }

        }

        public static int RemovePointsFromCompany(ShanyScorePointsResult shanyScorePointsResult)
        {
           
            try
            {
              
                return shanyScorePointsResult.PointsBySections.RemoveAll(i=>i.Key != null);
            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("ShanyScorePointsResult", shanyScorePointsResult));
                Logger.Log("Error on PointsBySections.RemoveAll - " + ex.Message, 6005001, Logger.LogCategories.Business, ex, list);
                throw;
            }

        }

        /// <summary>
        /// Set Totalpoints for CompanyScore to field Score
        /// </summary>
        /// <param name="companyScore">the last record of CompanyScore that is bounded to the examinee Company</param></param>
        /// <param name="shanyScorePointsResult">the section point that were added so far</param>
        public static void SetTotalpointsToCompanyScore(CompanyScore companyScore, ShanyScorePointsResult shanyScorePointsResult, CompanyScoreStatistics companyScoreStatistics)
        {
            try
            {
                
                    int TotalPoints = 0;
                    foreach (ShanyScorePointsResult item in shanyScorePointsResult.PointsBySections)
                    {
                        TotalPoints += item.Points;
                    }

                    if (!(companyScore.AutoRank.HasValue && companyScore.AutoRank.Value == 3))//<>MD
                    {
                        companyScore.Score = 0;
                        companyScore.FinalScore = 0;
                        companyScore.Grade = 0;
                        companyScore.FinalGrade = 0;


                        if (TotalPoints > 0)
                        {
                            companyScore.Score = TotalPoints + companyScore.Fixed;
                            companyScore.FinalScore = TotalPoints + companyScore.Fixed;
                        }
                    }
                    else
                    {
                        if (companyScoreStatistics != null && companyScoreStatistics.AvarageGradeForSic != null && companyScoreStatistics.AvarageScoreForSic != null)
                        {

                            if (companyScore.MDReason == 2)
                            {
                                if (companyScore.Company_1.Count>0 && companyScore.Company_1.First().CompanyType.HasValue)
                                {
                                    if (companyScore.Company_1.First().CompanyType.Value == 2 ||
                                        companyScore.Company_1.First().CompanyType.Value == 4 ||
                                        companyScore.Company_1.First().CompanyType.Value == 6) //עמותות/שותפויות/עסקים
                                    {
                                        companyScore.Grade = 21;
                                        companyScore.FinalGrade = 21;
                                        companyScore.Score = 1256;
                                        companyScore.FinalScore = 1256;
                                    }
                                    else
                                    {
                                        companyScore.Grade = 26;
                                        companyScore.FinalGrade = 26;
                                        companyScore.Score = 1271;
                                        companyScore.FinalScore = 1271;
                                    }
                                }
                            }
                            else
                            {
                                companyScore.Score = companyScoreStatistics.AvarageScoreForSic;
                                companyScore.FinalScore = companyScoreStatistics.AvarageScoreForSic;
                                companyScore.Grade = companyScoreStatistics.AvarageGradeForSic;
                                companyScore.FinalGrade = companyScoreStatistics.AvarageGradeForSic;
                            }
                        }
                    }
                
                isFinishedCalculatingPoints = true;
            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("companyScore", companyScore));
                list.Add(new KeyValuePair<string, object>("companyScoreStatistics", companyScoreStatistics));
                list.Add(new KeyValuePair<string, object>("shanyScorePointsResult", shanyScorePointsResult));
                Logger.Log(Errors.Error_6005004 + " - " + ex.Message, 6005004, Logger.LogCategories.Business, ex, list);
                throw;
            }
        }

        /// <summary>
        ///  AddExtraCalculationToScoreStatistics
        ///  for debuging the final grade and rank results
        /// </summary>
        /// <param name="sectionKey">the name of the rule</param>
        /// <param name="gradeBeforeExtraCalculation">the value of the grade before running the rule</param>
        /// <param name="company">the examin company</param>
        /// <param name="companyScore">the examin company score</param>
        /// <param name="companyScoreStatistics">the examin company score statistics</param>
        /// <param name="extraCalculations">the list of the ExtraCalculation</param>
        public static void AddExtraCalculationToScoreStatistics(string sectionKey, int gradeBeforeExtraCalculation, int gradeAfterExtraCalculation, Company company, CompanyScore companyScore, CompanyScoreStatistics companyScoreStatistics, ShanyScoreExtraCalculationsResult extraCalculations)
        {
            #region Validations
            if (sectionKey == null)
            {
                throw new ApplicationException("ShanyScoreExtraCalculationsResult - Section Key has no value");
            }
            if (sectionKey == null)
            {
                throw new ApplicationException("ShanyScoreExtraCalculationsResult - Grade Before Extra Calculation has no value");
            }
            if (company == null)
            {
                throw new ApplicationException(string.Format("ShanyScoreExtraCalculationsResult - {0} has no value", extraCalculations.GetType().Name));
            }
            if (companyScore == null)
            {
                throw new ApplicationException(string.Format("ShanyScoreExtraCalculationsResult - {0} has no value", typeof(CompanyScore).Name));
            }
            if (companyScoreStatistics == null)
            {
                throw new ApplicationException(string.Format("ShanyScoreExtraCalculationsResult - {0} has no value", typeof(CompanyScoreStatistics).Name));
            }
            #endregion Validations

            try
            {
                if (isFinishedCalculatingPoints == true)
                {
                    extraCalculations.ExtraCalculationsResult.Clear();
                    isFinishedCalculatingPoints = false;
                }

                ShanyScoreExtraCalculationsResult result = extraCalculations.ExtraCalculationsResult.Find(
                                                        delegate(ShanyScoreExtraCalculationsResult extraCalculationsResults)
                                                        {
                                                            return extraCalculationsResults.ExtraCalculationsKey == sectionKey;
                                                        });
                if (result != null)
                {
                    result.GradeBeforeExtraCalculation = gradeBeforeExtraCalculation;
                    result.GradeAfterExtraCalculation = gradeAfterExtraCalculation;
                }
                else
                {
                    extraCalculations.ExtraCalculationsResult.Add(new ShanyScoreExtraCalculationsResult() { ExtraCalculationsKey = sectionKey, CompanyID = company.ID, CompanyScoreID = companyScore.ID, CompanyScoreStatisticsID = companyScoreStatistics.ID, GradeBeforeExtraCalculation = gradeBeforeExtraCalculation, GradeAfterExtraCalculation = gradeAfterExtraCalculation });
                }
            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("sectionKey", sectionKey));
                list.Add(new KeyValuePair<string, object>("company", company));
                list.Add(new KeyValuePair<string, object>("gradeBeforeExtraCalculation", gradeBeforeExtraCalculation));
                list.Add(new KeyValuePair<string, object>("gradeAfterExtraCalculation", gradeAfterExtraCalculation));
                list.Add(new KeyValuePair<string, object>("companyScore", companyScore));
                list.Add(new KeyValuePair<string, object>("companyScoreStatistics", companyScoreStatistics));
                list.Add(new KeyValuePair<string, object>("ShanyScoreExtraCalculationsResult", extraCalculations));
                Logger.Log(Errors.Error_6005003 + " - " + ex.Message, 6005003, Logger.LogCategories.Business, ex, list);
                throw;
            }

        }

        /// <summary>
        /// Add Rating Commentary to ShanyScoreRatingCommentary list
        /// </summary>
        /// <param name="Company">the examin company</param>
        /// <param name="companyScore">the companyscore record of the examin company</param>
        /// <param name="newRatingComentaryText">the text after merge to add to ShanyScoreRatingCommentary list</param>
        /// <param name="newRatingComentaryTextPriority">the Text Priority to add to ShanyScoreRatingCommentary list</param>
        /// <param name="ShanyScoreRatingCommentary">the list</param>
        /// <param name="newsItemTemplateName"></param>
        public static void AddRatingCommentary(Company Company, CompanyScore companyScore, string newRatingComentaryText, double newRatingComentaryTextPriority, ShanyScoreRatingCommentary ShanyScoreRatingCommentary, string newsItemTemplateName)
        {
            #region Validations
            if (string.IsNullOrEmpty(newRatingComentaryText ))
            {
                return; 
            }
            if (companyScore == null)
            {
                throw new ApplicationException(string.Format("AddRatingCommentary - {0} has no value", typeof(CompanyScore).Name));
            }
            #endregion Validations

            try
            {
                isFinishedCalculatingPoints = true;
                
                //search on list if this value exists
                ShanyScoreRatingCommentary result = ShanyScoreRatingCommentary.RatingCommentaryBySections.Find(
                                                        delegate(ShanyScoreRatingCommentary RatingCommentaryBySections)
                                                        {
                                                            return RatingCommentaryBySections.RatingCommentaryText == newRatingComentaryText;
                                                        });
                if (result == null)
                {
                    //adding new text value to list
                    ShanyScoreRatingCommentary.RatingCommentaryBySections.Add(new ShanyScoreRatingCommentary() { RatingCommentaryPriority = newRatingComentaryTextPriority, CompanyID = Company.ID, CompanyScoreID = companyScore.ID, RatingCommentaryText = newRatingComentaryText, NewsItemTemplateName = newsItemTemplateName });
                }
            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("newRatingComentaryText", newRatingComentaryText));
                list.Add(new KeyValuePair<string, object>("company", Company));
                list.Add(new KeyValuePair<string, object>("newRatingComentaryTextPriority", newRatingComentaryTextPriority));
                list.Add(new KeyValuePair<string, object>("companyScore", companyScore));
                list.Add(new KeyValuePair<string, object>("newsItemTemplateName", newsItemTemplateName));
                list.Add(new KeyValuePair<string, object>("ShanyScoreRatingCommentary", ShanyScoreRatingCommentary));
                Logger.Log(Errors.Error_6005002 + " - " + ex.Message, 6005002, Logger.LogCategories.Business, ex, list);
                throw;
            }

        }

        /// <summary>
        /// the merge function for converting templatename with the output text
        /// </summary>
        /// <param name="NewsItemCreationParameters"></param>
        /// <param name="SetScoreStatistics">if PrimaryCompanyScoreID is needed</param>
        /// <returns></returns>
        public static string MergeText(NewsItemCreationParameters NewsItemCreationParameters, bool SetScoreStatistics)
        {
            try
            {
                #region validations
                if (NewsItemCreationParameters == null)
                    return string.Empty;
                if (NewsItemCreationParameters.Company == null)
                    return string.Empty;
                if (NewsItemCreationParameters.NewsItemToSend == null)
                    return string.Empty;
                #endregion validations

                EntitySource source = new EntitySource(EntitySource.SourceTypes.ShanyUser);
                DnB.Shany.Core.Security.ShanyUserServices security = new DnB.Shany.Core.Security.ShanyUserServices();
                source.UserID = security.GetUser().ID;
                NewsItemsService target = new NewsItemsService(source);
                bool _IsMale = false;
                List<EntityObject> entitiyLst = new List<EntityObject>() { NewsItemCreationParameters.NewsItemToSend, NewsItemCreationParameters.Company };

                if (SetScoreStatistics)
                {
                    if (NewsItemCreationParameters != null &&
                        NewsItemCreationParameters.Company != null &&
                        NewsItemCreationParameters.Company.PrimaryCompanyScoreID != null &&
                        NewsItemCreationParameters.Company.PrimaryCompanyScoreID.CompanyScoreStatistics != null)
                    {
                        entitiyLst.Add(NewsItemCreationParameters.Company.PrimaryCompanyScoreID.CompanyScoreStatistics);
                    }
                }
                try
                {
                    if (NewsItemCreationParameters.Company.CompanyType.HasValue)
                    {
                        if (NewsItemCreationParameters.Company.CompanyType.Value == 6 //עסק
                            )
                        {
                            _IsMale = true;
                            NewsItemCreationParameters.Company.IsMale = true;
                        }
                        else
                        {
                            _IsMale = false;
                            NewsItemCreationParameters.Company.IsMale = false;
                        }
                    }
                    else
                    {
                        _IsMale = false;
                        NewsItemCreationParameters.Company.IsMale = false;
                    }
                }
                catch
                {
                    _IsMale = false;
                }
                string strMergedTemplate = string.Empty;

                // merge template with data            
                target.MergeTemplate(NewsItemCreationParameters.NewsItemTemplateName
                    , entitiyLst
                    , null, null, 1037, _IsMale, out strMergedTemplate);

                NewsItemCreationParameters.NewsItemTemplateName = string.Empty;
                return strMergedTemplate;
            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("NewsItemCreationParameters", NewsItemCreationParameters));
                list.Add(new KeyValuePair<string, object>("SetScoreStatistics", SetScoreStatistics));
                Logger.Log(Errors.Error_6005005 + " - " + ex.Message, 6005005, Logger.LogCategories.Business, ex, list);
                return null;
            }

        }

        /// <summary>
        /// the merge function for converting templatename with the output text
        /// </summary>
        /// <param name="NewsItemCreationParameters"></param>
        /// <param name="SetScoreStatistics">if PrimaryCompanyScoreID is needed</param>
        /// <returns></returns>
        public static string MergeText(NewsItemCreationParameters NewsItemCreationParameters, bool SetScoreStatistics, bool SetOpenField,string SectionType)
        {
            try
            {
                #region validations
                if (NewsItemCreationParameters == null)
                    return string.Empty;
                if (NewsItemCreationParameters.Company == null)
                    return string.Empty;
                if (NewsItemCreationParameters.NewsItemToSend == null)
                    return string.Empty;
                #endregion validations

                EntitySource source = new EntitySource(EntitySource.SourceTypes.ShanyUser);
                DnB.Shany.Core.Security.ShanyUserServices security = new DnB.Shany.Core.Security.ShanyUserServices();
                source.UserID = security.GetUser().ID;
                NewsItemsService target = new NewsItemsService(source);
                Dictionary<string, object> OpenFields = null;
                bool _IsMale = false;

                List<EntityObject> entitiyLst = new List<EntityObject>() { NewsItemCreationParameters.NewsItemToSend, NewsItemCreationParameters.Company };

                if (SetScoreStatistics)
                {
                    if (NewsItemCreationParameters != null &&
                        NewsItemCreationParameters.Company != null &&
                        NewsItemCreationParameters.Company.PrimaryCompanyScoreID != null &&
                        NewsItemCreationParameters.Company.PrimaryCompanyScoreID.CompanyScoreStatistics != null)
                    {
                        entitiyLst.Add(NewsItemCreationParameters.Company.PrimaryCompanyScoreID.CompanyScoreStatistics);
                    }

                    try
                    {
                        if (NewsItemCreationParameters.Company.CompanyType.HasValue)
                        {
                            if (NewsItemCreationParameters.Company.CompanyType.Value == 6 //עסק
                                )
                            {
                                _IsMale = true;
                                NewsItemCreationParameters.Company.IsMale = true;
                            }
                            else
                            {
                                _IsMale = false;
                                NewsItemCreationParameters.Company.IsMale = false;
                            }
                        }
                        else
                        {
                            _IsMale = false;
                            NewsItemCreationParameters.Company.IsMale = false;
                        }
                    }
                    catch
                    {
                        _IsMale = false;
                    }

                    if (SetOpenField)
                    {
                        if (SectionType == "Seniority")
                        {

                            if (NewsItemCreationParameters!=null && 
                                NewsItemCreationParameters.Company != null &&
                                NewsItemCreationParameters.Company.PrimaryCompanyScoreID!=null &&
                                NewsItemCreationParameters.Company.PrimaryCompanyScoreID.CompanyScoreStatistics!= null &&
                                NewsItemCreationParameters.Company.PrimaryCompanyScoreID.CompanyScoreStatistics.CompanySeniority.HasValue)
                            {
                                OpenFields = new Dictionary<string, object>();
                                int _year = 0;
                                double month = 0;
                                int _month = 0;

                                if (NewsItemCreationParameters.Company.PrimaryCompanyScoreID.CompanyScoreStatistics.CompanySeniority != 0)
                                {
                                    month = NewsItemCreationParameters.Company.PrimaryCompanyScoreID.CompanyScoreStatistics.CompanySeniority.Value;

                                    _month = int.Parse(Math.Round(month, 0, MidpointRounding.ToEven).ToString()) * (-1);
                                    _year = DateTime.Now.AddMonths(_month).Year;
                                }
                                if (_year > 0)
                                {
                                    OpenFields.Add("CompanySeniority", _year);
                                }
                            }
                        }
                        if (SectionType == "ParentCompanyName")
                        {

                            if (NewsItemCreationParameters != null &&
                                NewsItemCreationParameters.Company != null &&
                                NewsItemCreationParameters.Company.PrimaryCompanyScoreID != null &&
                                NewsItemCreationParameters.Company.PrimaryCompanyScoreID.CompanyScoreStatistics != null &&
                                NewsItemCreationParameters.Company.PrimaryCompanyScoreID.CompanyScoreStatistics.ParentID.HasValue)
                            {
                                OpenFields = new Dictionary<string, object>();
                                Guid ParentID = NewsItemCreationParameters.Company.PrimaryCompanyScoreID.CompanyScoreStatistics.ParentID.Value;

                                string _CompanyName = string.Empty;

                                using (ShanyEntities db = new ShanyEntities())
                                {
                                    _CompanyName = (from c in db.Company
                                            where c.ID == ParentID
                                            select c.Name).FirstOrDefault();

                                }                                     

                                if (_CompanyName != string.Empty)
                                {
                                    OpenFields.Add("CompanyName", _CompanyName);
                                }
                            }
                        }

                    }
                }
                

                string strMergedTemplate = string.Empty;

                // merge template with data            
                target.MergeTemplate(NewsItemCreationParameters.NewsItemTemplateName
                    , entitiyLst
                    , OpenFields, null, 1037, _IsMale, out strMergedTemplate);

                NewsItemCreationParameters.NewsItemTemplateName = string.Empty;

                if (strMergedTemplate.Contains("לא נמצא ערך"))
                    strMergedTemplate = string.Empty;

                return strMergedTemplate;
            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("NewsItemCreationParameters", NewsItemCreationParameters));
                list.Add(new KeyValuePair<string, object>("SetScoreStatistics", SetScoreStatistics));
                Logger.Log(Errors.Error_6005005 + " - " + ex.Message, 6005005, Logger.LogCategories.Business, ex, list);
                return null;
            }
           
        }

        /// <summary>
        /// mismus calculation after fixed grade
        /// </summary>
        /// <param name="BeforeCompanyScore"></param>
        /// <param name="AfterCompanyScore"></param>
        /// <param name="CompanyScoreStatistics"></param>
        /// <returns></returns>
        public static bool Mismus(CompanyScore BeforeCompanyScore, CompanyScore AfterCompanyScore, CompanyScoreStatistics CompanyScoreStatistics)
        {
            try
            {
                if (BeforeCompanyScore != null)
                {
                    if (BeforeCompanyScore.FinalGrade.HasValue)
                    {
                        if (AfterCompanyScore.FinalGrade.HasValue && BeforeCompanyScore.NewGradeDate.HasValue && BeforeCompanyScore.EconomistGrade.HasValue)
                        {
                            if (AfterCompanyScore.FinalRank == (int)CompanyScore_PickListField.FinalRank.NQ || 
                                AfterCompanyScore.FinalRank == (int)CompanyScore_PickListField.FinalRank.NA)
                                return true;
                            if (CompanyScoreStatistics.Mismus > 0) return true;

                            int Grade = BeforeCompanyScore.EconomistGrade.Value;
                            int ForceGrade = AfterCompanyScore.FinalGrade.Value;
                           
                            DateTime startTime = BeforeCompanyScore.NewGradeDate.Value;
                            DateTime endTime = DateTime.Now;
                            TimeSpan span = endTime.Subtract(startTime);
                            int Month = span.Days / 30;

                            
                            if (span.Days > 186 && span.Days <= 365)
                            {
                                #region OldMismus
                               // #region Mismus
                               // if (Month == 6)
                               // {
                               //     CompanyScoreStatistics.Mismus = (ForceGrade * (Month - 5) + Grade * (12 - Month - 1)) / 6;
                               // }
                               // else
                               // {
                               //     CompanyScoreStatistics.Mismus = (ForceGrade * (Month - 6) + Grade * (12 - Month)) / 6;
                               // }

                               // if (CompanyScoreStatistics.Mismus > 98)
                               // {
                               //     CompanyScoreStatistics.Mismus = 98;
                               // }
                               // AfterCompanyScore.FinalGrade = CompanyScoreStatistics.Mismus;
                               // AfterCompanyScore.RunStatus = (int)CompanyScore_PickListField.RunStatus.Mismus;
                               // AfterCompanyScore.RunStatusDate = BeforeCompanyScore.NewGradeDate.Value;
                               // AfterCompanyScore.NewGradeDate = BeforeCompanyScore.NewGradeDate;
                               // AfterCompanyScore.EconomistGrade = BeforeCompanyScore.EconomistGrade;
                               // AfterCompanyScore.EconomistName = BeforeCompanyScore.EconomistName;
                               // AfterCompanyScore.EconomistRank = BeforeCompanyScore.FinalRank;
                               // if (BeforeCompanyScore.FinalRank.HasValue
                               //&& BeforeCompanyScore.FinalRank.Value == (int)CompanyScore_PickListField.FinalRank.Rank4
                               //)
                               // {
                               //     if (AfterCompanyScore.FinalGrade.HasValue && AfterCompanyScore.FinalGrade.Value > 15)
                               //     {
                               //         AfterCompanyScore.FinalGrade = 15;
                               //         CompanyScoreStatistics.Mismus = 15;
                               //     }
                               //     return true;

                               // }
                               // if ((BeforeCompanyScore.FinalRank == (int)CompanyScore_PickListField.FinalRank.Rank3 ||
                               //     BeforeCompanyScore.FinalRank == (int)CompanyScore_PickListField.FinalRank.MD ||
                               //     BeforeCompanyScore.FinalRank == (int)CompanyScore_PickListField.FinalRank.NB ||
                               //     BeforeCompanyScore.FinalRank == (int)CompanyScore_PickListField.FinalRank.Rank2 ||
                               //     BeforeCompanyScore.FinalRank == (int)CompanyScore_PickListField.FinalRank.Rank1)
                               //     && AfterCompanyScore.FinalGrade < 16)
                               // {
                               //     AfterCompanyScore.FinalGrade = 16;
                               //     CompanyScoreStatistics.Mismus = 16;
                               // }
                               // if (Math.Abs(CompanyScoreStatistics.Mismus - BeforeCompanyScore.FinalGrade.Value) > 5)
                               // {
                               //     if ((CompanyScoreStatistics.Mismus - BeforeCompanyScore.FinalGrade.Value) > 5)
                               //     {
                               //         CompanyScoreStatistics.Mismus = BeforeCompanyScore.FinalGrade.Value + 5;
                               //     }
                               //     if ((BeforeCompanyScore.FinalGrade.Value - CompanyScoreStatistics.Mismus) > 5)
                               //     {
                               //         CompanyScoreStatistics.Mismus = BeforeCompanyScore.FinalGrade.Value - 5;
                               //     }
                               // }

                               // if ((BeforeCompanyScore.FinalGrade.HasValue && BeforeCompanyScore.FinalGrade.Value < 16)
                               //     &&
                               //     (AfterCompanyScore.FinalGrade.HasValue && AfterCompanyScore.FinalGrade.Value > 15))
                               // {
                               //     AfterCompanyScore.FinalGrade = 15;
                               //     CompanyScoreStatistics.Mismus = 15;
                               // }

                               // if ((BeforeCompanyScore.FinalGrade.HasValue && BeforeCompanyScore.FinalGrade.Value > 15)
                               //    &&
                               //    (AfterCompanyScore.FinalGrade.HasValue && AfterCompanyScore.FinalGrade.Value < 16))
                               // {
                               //     AfterCompanyScore.FinalGrade = 16;
                               //     CompanyScoreStatistics.Mielsmus = 16;
                               // }

                               // #endregion Mismus
                               // return true; 
                                #endregion OldMismus

                                FinalScore(BeforeCompanyScore, AfterCompanyScore, CompanyScoreStatistics);
                                AfterCompanyScore.RunStatus = (int)CompanyScore_PickListField.RunStatus.Mismus;
                            }
                            else 
                           


                            if (span.Days <= 186)
                            {
                                //! auto4 who canceled economist rank
                                if (!(AfterCompanyScore.AutoRank.HasValue && AfterCompanyScore.AutoRank == (int)CompanyScore_PickListField.AutoRank.Auto4)
                                    )
                                {
                                    //no economist rank
                                    if (!(BeforeCompanyScore.NewGradeDate.HasValue && BeforeCompanyScore.EconomistGrade.HasValue))
                                    {
                                        Guid userid = AfterCompanyScore.CreatedBy;

                                        AfterCompanyScore = BeforeCompanyScore;
                                        AfterCompanyScore.CreationDate = DateTime.Now;
                                        AfterCompanyScore.UpdateDate = DateTime.Now;
                                        AfterCompanyScore.CreatedBy = userid;
                                        AfterCompanyScore.UpdatedBy = userid;
                                        AfterCompanyScore.RunStatusDate = BeforeCompanyScore.NewGradeDate.Value;
                                        AfterCompanyScore.NewGradeDate = BeforeCompanyScore.NewGradeDate;
                                        AfterCompanyScore.EconomistGrade = BeforeCompanyScore.EconomistGrade;
                                        AfterCompanyScore.EconomistName = BeforeCompanyScore.EconomistName;
                                        AfterCompanyScore.EconomistRank = BeforeCompanyScore.FinalRank;
                                    }
                                }

                                AfterCompanyScore.RunStatus = (int)CompanyScore_PickListField.RunStatus.Mismus_LessThan6Month;
                               
                                return false;
                            }
                        }
                    }
                }
                return false;
            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("BeforeCompanyScore", BeforeCompanyScore));
                list.Add(new KeyValuePair<string, object>("AfterCompanyScore", AfterCompanyScore));
                list.Add(new KeyValuePair<string, object>("CompanyScoreStatistics", CompanyScoreStatistics));
                Logger.Log(Errors.Error_6005006 + " - " + ex.Message, 6005006, Logger.LogCategories.Business, ex, list);
                return false;
            }
        }

       
        /// <summary>
        /// compare  BeforeCompanyScore and  AfterCompanyScore
        /// to set the Grade
        /// </summary>
        /// <param name="BeforeCompanyScore"></param>
        /// <param name="AfterCompanyScore"></param>
        /// <returns></returns>
        public static int FinalScore(CompanyScore BeforeCompanyScore, CompanyScore AfterCompanyScore, CompanyScoreStatistics companyScoreStatistics)
        {
            try
            {
                if (BeforeCompanyScore != null)
                {
                    if (BeforeCompanyScore.FinalGrade.HasValue && BeforeCompanyScore.FinalRank.HasValue)
                    {
                        if (AfterCompanyScore.FinalGrade.HasValue)
                        {
                            if (companyScoreStatistics.Mismus > 0) return companyScoreStatistics.Mismus;
                            
                            //ForceGrade & Rank
                            int Grade = AfterCompanyScore.FinalGrade.Value;
                            int ForceGrade = BeforeCompanyScore.FinalGrade.Value;
                            int? Rank = AfterCompanyScore.FinalRank;

                            //TimeSpan
                            DateTime startTime = BeforeCompanyScore.UpdateDate;
                            DateTime endTime = DateTime.Now;
                            TimeSpan span = endTime.Subtract(startTime);

                            //RunStatus
                            AfterCompanyScore.RunStatus = (int)CompanyScore_PickListField.RunStatus.SpecialGradeConditions;
                            AfterCompanyScore.RunStatusDate = AfterCompanyScore.CreationDate;

                            //span.Days
                            if (span.Days >= 30)
                            {
                                if (AfterCompanyScore.FinalGrade.Value > ForceGrade)
                                {
                                    #region AfterCompanyScore.FinalGrade.Value > ForceGrade
                                    int _grade = 0;

                                    if (AfterCompanyScore.FinalGrade.Value - ForceGrade < 5)
                                    {
                                        _grade = AfterCompanyScore.FinalGrade.Value;
                                    }
                                    else
                                    {
                                        _grade = ForceGrade + 5;

                                        if (_grade > 98)
                                        {
                                            _grade = 98;
                                        }

                                    }
                                    
                                    AfterCompanyScore.FinalGrade = _grade;

                                    if (ForceGrade < 16 && _grade >= 16 && !AfterCompanyScore.EconomistGrade.HasValue)
                                    {
                                        _grade = 15;
                                        AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.Rank4;
                                    }

                                    if (ForceGrade > 16 && _grade < 16 && !AfterCompanyScore.EconomistGrade.HasValue)
                                    {
                                        _grade = 16;
                                        if (Rank.Value == (int)CompanyScore_PickListField.FinalRank.MD)
                                        {
                                            AfterCompanyScore.FinalRank= Rank;
                                        }
                                        else
                                        {
                                            AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.Rank3;
                                        }
                                    }
                                    if (Rank.HasValue&& Rank.Value == (int)CompanyScore_PickListField.FinalRank.MD && ForceGrade <= 44 && _grade > 44)
                                    {
                                        _grade = 44;
                                    }
                                    companyScoreStatistics.Mismus = _grade;
                                    #endregion AfterCompanyScore.FinalGrade.Value > ForceGrade
                                    return _grade;
                                }
                                else if (AfterCompanyScore.FinalGrade.Value < ForceGrade)
                                {
                                    #region AfterCompanyScore.FinalGrade.Value < ForceGrade
                                    int _grade = 0;

                                    if (ForceGrade - AfterCompanyScore.FinalGrade.Value < 5)
                                    {
                                        _grade = AfterCompanyScore.FinalGrade.Value;
                                    }
                                    else
                                    {
                                        _grade = ForceGrade - 5;
                                        if (_grade < 0)
                                        {
                                            _grade = 0;
                                        }

                                        
                                    }
                                    AfterCompanyScore.FinalGrade = _grade;

                                    if (ForceGrade < 16 && _grade >= 16 && !AfterCompanyScore.EconomistGrade.HasValue)
                                    {
                                        _grade = 15;
                                        AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.Rank4;
                                    }

                                    if (ForceGrade > 16 && _grade < 16 && !AfterCompanyScore.EconomistGrade.HasValue)
                                    {
                                        _grade = 16;
                                        if (Rank.Value == (int)CompanyScore_PickListField.FinalRank.MD)
                                        {
                                            AfterCompanyScore.FinalRank = Rank;
                                        }
                                        else
                                        {
                                            AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.Rank3;
                                        }
                                        //AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.Rank3;
                                    }

                                    companyScoreStatistics.Mismus = _grade;
                                    #endregion AfterCompanyScore.FinalGrade.Value < ForceGrade

                                    return _grade;
                                }
                            }
                            else
                            {
                                AfterCompanyScore.FinalGrade = BeforeCompanyScore.FinalGrade.Value;
                                companyScoreStatistics.Mismus = BeforeCompanyScore.FinalGrade.Value;
                                return BeforeCompanyScore.FinalGrade.Value;
                            }
                        }
                    }
                }
                AfterCompanyScore.FinalGrade = companyScoreStatistics.StateFinalGrade.Value;
                return companyScoreStatistics.StateFinalGrade.Value;
            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("BeforeCompanyScore", BeforeCompanyScore));
                list.Add(new KeyValuePair<string, object>("AfterCompanyScore", AfterCompanyScore));
                Logger.Log(Errors.Error_6005007 + " - " + ex.Message, 6005007, Logger.LogCategories.Business, ex, list);
                return int.MinValue;
            }
        }

        /// <summary>
        ///  CalculateSic4Grade
        /// </summary>
        /// <param name="companyScoreStatistics"></param>
        /// <returns></returns>
        public static int CalculateSic4Grade(CompanyScoreStatistics companyScoreStatistics)
        {
            try
            {
                int Sic4Digits = 0;
                int iDPTScoreFactor = 0;

                if (companyScoreStatistics == null || !companyScoreStatistics.SicCode4Digits.HasValue)
                    Sic4Digits = 0;
                else
                    Sic4Digits = companyScoreStatistics.SicCode4Digits.Value;


                #region Load tables from Cache
                Cache cache = Cache.GetDefaultCache();

                if (ListSMdefinition == null)
                {
                    ListSMdefinition = new List<ScoreModelDefinition>();

                    if (cache.Contains(MEKADEM_ANAFI))
                    {
                        ListSMdefinition = (cache[MEKADEM_ANAFI] as IEnumerable<ScoreModelDefinition>).ToList<ScoreModelDefinition>();
                    }
                    else
                    {
                        iDPTScoreFactor = 21;
                    }
                }
                #endregion Load tables from Cache

                ScoreModelDefinition tempSMdefinitionRow = ListSMdefinition.Where(item => Convert.ToInt32(item.SicFrom) <= Sic4Digits &&
                                                               Convert.ToInt32(item.SicTo) >= Sic4Digits).FirstOrDefault();


                if (tempSMdefinitionRow != null)
                {
                    iDPTScoreFactor = tempSMdefinitionRow.DPTScoreFactor;
                }

                return iDPTScoreFactor;
            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("companyScoreStatistics", companyScoreStatistics));
                Logger.Log(Errors.Error_6005005 + " - " + ex.Message, 6005005, Logger.LogCategories.Business, ex, list);
                return int.MinValue;
            }
        }
       
        /// <summary>
        /// if the first object is null, return the second object
        /// </summary>
        /// <param name="val1">first value</param>
        /// <param name="val2">second value</param>
        /// <returns></returns>
        public static int Nvl(int val1, int val2)
        {
            return (val1==0 ? val2 : val1);
        }


        public static void SetNBScoreAndGrade(CompanyScoreStatistics companyScoreStatistics, CompanyScore AfterCompanyScore, ShanyScorePointsResult shanyScorePointsResult)
        {
            int Sic4 =((companyScoreStatistics.SicCode4Digits.HasValue && companyScoreStatistics.SicCode4Digits.Value>0)?companyScoreStatistics.SicCode4Digits.Value:(-1));
            #region getgrade
            int number = 26;
           
            #region
            Cache cache = Cache.GetDefaultCache();

            //tbl ScoreModelDefinition
            if (ListSMdefinition == null)
            {
                ListSMdefinition = new List<ScoreModelDefinition>();

                if (cache.Contains(MEKADEM_ANAFI))
                {
                    ListSMdefinition = (cache[MEKADEM_ANAFI] as IEnumerable<ScoreModelDefinition>).ToList<ScoreModelDefinition>();
                }
            }
            #endregion

            int num = 0;
            try
            {
                num = ListSMdefinition.Where(i => int.Parse(i.SicFrom) <= Sic4 && int.Parse(i.SicTo) >= Sic4).FirstOrDefault().DPTScore;
            }
            catch
            {
                num = 27;
            }
            #endregion getgrade
            number = getScoreByGrade((num - 1));

            AfterCompanyScore.Grade = (num < 26 ? 26 : num - 1);
            AfterCompanyScore.FinalGrade = (num < 26 ? 26 : num - 1);
            AfterCompanyScore.Score = getScoreByGrade((num < 26 ? 26 : num - 1));
            AfterCompanyScore.FinalScore = getScoreByGrade((num < 26 ? 26 : num - 1));
            int returnedCount = RemovePointsFromCompany(shanyScorePointsResult);
            AfterCompanyScore.SpecialConditions = null;

        }
        public static void SetNBFinal(Company Company, CompanyScore AfterCompanyScore)
        {
            if (AfterCompanyScore.Company_1.Count > 0 && AfterCompanyScore.Company_1.First().CompanyType.HasValue)
            {
                if (AfterCompanyScore.Company_1.First().CompanyType.Value == 2 ||
                        AfterCompanyScore.Company_1.First().CompanyType.Value == 4 ||
                        AfterCompanyScore.Company_1.First().CompanyType.Value == 6) //עמותות/שותפויות/עסקים
                {
                    AfterCompanyScore.Grade = 21;
                    AfterCompanyScore.FinalGrade = 21;
                    AfterCompanyScore.Score = 1256;
                    AfterCompanyScore.FinalScore = 1256;
                    if (!Company.EstablishDate.HasValue && Company.CreationDate > DateTime.Now.AddMonths(-18) && Company.CreationDate > DateTime.ParseExact("01/04/2021","dd/MM/yyyy",System.Globalization.CultureInfo.InvariantCulture))//liran ask that the changes will take efect only from 1/4/21
                    {
                        AfterCompanyScore.AutoRank = (int)CompanyScore_PickListField.FinalRank.MD;
                        AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.MD;
                    }
                    else if (AfterCompanyScore.CompanySeniority < 13 && AfterCompanyScore.CompanySeniority > -1)
                    {
                        AfterCompanyScore.AutoRank = (int)CompanyScore_PickListField.FinalRank.NB;
                        AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.NB;
                    }

                }
                else
                {
                    AfterCompanyScore.Grade = 26;
                    AfterCompanyScore.FinalGrade = 26;
                    AfterCompanyScore.Score = 1271;
                    AfterCompanyScore.FinalScore = 1271;
                    if (!Company.EstablishDate.HasValue && Company.CreationDate > DateTime.Now.AddMonths(-18) && Company.CreationDate > DateTime.ParseExact("01/04/2021","dd/MM/yyyy",System.Globalization.CultureInfo.InvariantCulture)) //liran ask that the changes will take efect only from 1/4/21
                    {
                        AfterCompanyScore.AutoRank = (int)CompanyScore_PickListField.FinalRank.MD;
                        AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.MD;
                    }
                    else if (AfterCompanyScore.CompanySeniority < 13 && AfterCompanyScore.CompanySeniority > -1)
                    {
                        AfterCompanyScore.AutoRank = (int)CompanyScore_PickListField.FinalRank.NB;
                        AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.NB;
                    }

                }

            }

        }

        public static void UpgradeForFour(CompanyScore AfterCompanyScore, CompanyScoreStatistics companyScoreStatistics)
        {
            if (AfterCompanyScore.FinalRank == null || AfterCompanyScore.FinalRank == (int)CompanyScore_PickListField.FinalRank.Rank4)
            {
                if (AfterCompanyScore.Company_1.Count > 0 && AfterCompanyScore.Company_1.First().CompanyType.HasValue)
                {
                    if ((AfterCompanyScore.Company_1.First().CompanyType.Value == 4 && AfterCompanyScore.Company_1.First().CompanySubType.Value == 41) ||
                            AfterCompanyScore.Company_1.First().CompanyType.Value == 6) //עוסקים מורשים ושותפויות לא רשומות
                    {
                        if (AfterCompanyScore.FinalGrade < 15)
                        {
                            AfterCompanyScore.Grade = 15;
                            AfterCompanyScore.FinalGrade = 15;
                            AfterCompanyScore.MaxCreditFactor = 0;
                        }
                        else if (AfterCompanyScore.FinalGrade == 15)
                        {
                            if (companyScoreStatistics != null)
                            {
                                if (companyScoreStatistics.NewsItemEssentialTypeNeg2YearsCount == 0)
                                {
                                    AfterCompanyScore.Grade = 20;
                                    AfterCompanyScore.FinalGrade = 20;
                                    AfterCompanyScore.Rank = (int)CompanyScore_PickListField.FinalRank.Rank3;
                                    AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.Rank3;
                                    AfterCompanyScore.MaxCreditFactor = 10;
                                }
                            }
                        }
                    }
                }
            }           
        }

        public static void UpgradeScoreForReturnChecks(CompanyScore BeforeCompanyScore,CompanyScore AfterCompanyScore, CompanyScoreStatistics companyScoreStatistics)
        {
            if (AfterCompanyScore.MDReason.HasValue && AfterCompanyScore.MDReason == 7 && companyScoreStatistics.ReturnCheckCount.HasValue && companyScoreStatistics.ReturnCheckCount > 0)
            {
                if (companyScoreStatistics.LastCalculationDateReturnCheck.HasValue)
                {
                    if (companyScoreStatistics.LastCalculationDateReturnCheck.Value.AddMonths(3) > DateTime.Now)
                    {
                        AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.Rank4;
                        AfterCompanyScore.Grade = 7;
                        AfterCompanyScore.FinalGrade = 7;
                    }
                    else if (companyScoreStatistics.LastCalculationDateReturnCheck.Value.AddMonths(3) < DateTime.Now && companyScoreStatistics.LastCalculationDateReturnCheck.Value.AddMonths(6) > DateTime.Now)
                    {
                        if (BeforeCompanyScore != null)
                        {
                            if (BeforeCompanyScore.FinalRank != (int)CompanyScore_PickListField.FinalRank.Rank4)
                            {
                                AfterCompanyScore.Grade = 16;
                                AfterCompanyScore.FinalGrade = 16;
                                AfterCompanyScore.MaxCreditFactor = 0;
                                AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.Rank3;
                                AfterCompanyScore.AutoRank = (int)CompanyScore_PickListField.FinalRank.Rank3;
                            }
                        }
                        else
                        {
                            AfterCompanyScore.Grade = 16;
                            AfterCompanyScore.FinalGrade = 16;
                            AfterCompanyScore.MaxCreditFactor = 0;
                            AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.Rank3;
                            AfterCompanyScore.AutoRank = (int)CompanyScore_PickListField.FinalRank.Rank3;
                        }
                    }
                    else if (companyScoreStatistics.LastCalculationDateReturnCheck.Value.AddMonths(6) < DateTime.Now && companyScoreStatistics.LastCalculationDateReturnCheck.Value.AddMonths(12) > DateTime.Now)
                    {
                        if (BeforeCompanyScore != null)
                        {
                            if (BeforeCompanyScore.FinalRank != (int)CompanyScore_PickListField.FinalRank.Rank4)
                            {
                                AfterCompanyScore.Grade = 20;
                                AfterCompanyScore.FinalGrade = 20;
                                AfterCompanyScore.MaxCreditFactor = 10;
                                AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.Rank3;
                                AfterCompanyScore.AutoRank = (int)CompanyScore_PickListField.FinalRank.Rank3;
                            }
                        }
                        else
                        {
                            AfterCompanyScore.Grade = 20;
                            AfterCompanyScore.FinalGrade = 20;
                            AfterCompanyScore.MaxCreditFactor = 10;
                            AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.Rank3;
                            AfterCompanyScore.AutoRank = (int)CompanyScore_PickListField.FinalRank.Rank3;
                        }
                    }


                }
            }
            else if (AfterCompanyScore.MDReason.HasValue && AfterCompanyScore.MDReason == 12 && companyScoreStatistics.ReturnCheckWithoutRefernceCount.HasValue && companyScoreStatistics.ReturnCheckWithoutRefernceCount > 0)
            {
                if (companyScoreStatistics.LastCalculationDateReturnCheck.HasValue)
                {
                    if (companyScoreStatistics.LastCalculationDateReturnCheck.Value.AddMonths(3) > DateTime.Now)
                    {
                        AfterCompanyScore.Grade = 16;
                        AfterCompanyScore.FinalGrade = 16;
                        AfterCompanyScore.MaxCreditFactor = 0;
                    }
                    else if (companyScoreStatistics.LastCalculationDateReturnCheck.Value.AddMonths(3) < DateTime.Now && companyScoreStatistics.LastCalculationDateReturnCheck.Value.AddMonths(6) > DateTime.Now)
                    {
                        if (BeforeCompanyScore != null)
                        {
                            if (BeforeCompanyScore.FinalRank != (int)CompanyScore_PickListField.FinalRank.Rank4)
                            {
                                AfterCompanyScore.Grade = 16;
                                AfterCompanyScore.FinalGrade = 16;
                                AfterCompanyScore.MaxCreditFactor = 0;
                            }
                        }
                        else
                        {
                            AfterCompanyScore.Grade = 16;
                            AfterCompanyScore.FinalGrade = 16;
                            AfterCompanyScore.MaxCreditFactor = 0;
                        }
                    }
                    else if (companyScoreStatistics.LastCalculationDateReturnCheck.Value.AddMonths(6) < DateTime.Now && companyScoreStatistics.LastCalculationDateReturnCheck.Value.AddMonths(12) > DateTime.Now)
                    {
                        if (BeforeCompanyScore != null)
                        {
                            if (BeforeCompanyScore.FinalRank != (int)CompanyScore_PickListField.FinalRank.Rank4)
                            {
                                AfterCompanyScore.Grade = 20;
                                AfterCompanyScore.FinalGrade = 20;
                                AfterCompanyScore.MaxCreditFactor = 10;
                            }
                        }
                        else
                        {
                            AfterCompanyScore.Grade = 20;
                            AfterCompanyScore.FinalGrade = 20;
                            AfterCompanyScore.MaxCreditFactor = 10;
                        }
                    }
                }
            }
            

        }

        public static void FourToNQ(Company Company, CompanyScore AfterCompanyScore, CompanyScoreStatistics companyScoreStatistics)
        {
            if (AfterCompanyScore.FinalRank == (int)CompanyScore_PickListField.FinalRank.Rank4)
            {
                if (AfterCompanyScore.Company_1.Count > 0 && AfterCompanyScore.Company_1.First().CompanyType.HasValue)
                { 
                    if ((Company.CompanyType.Value == 4 && Company.CompanySubType.Value == 41) ||
                            Company.CompanyType.Value == 6) //עוסקים מורשה ושותפות לא רשומה
                    {

                        if ((companyScoreStatistics.StartCalculationDateReturnCheck.HasValue && companyScoreStatistics.StartCalculationDateReturnCheck.Value.AddMonths(18) < DateTime.Now)
                            || (companyScoreStatistics.SevereLimitationEndDate.HasValue && companyScoreStatistics.SevereLimitationEndDate.Value.AddMonths(30) < DateTime.Now)
                            || (companyScoreStatistics.MaxLimitationEndDate.HasValue && companyScoreStatistics.MaxLimitationEndDate.Value.AddMonths(18) < DateTime.Now))
                        {
                            if (Company.InquiryStatus == (int)Company_PickListFiled.InquiryStatus.NOT_ACTIVE || Company.PrimaryStatus == (int)Company_PickListFiled.PrimaryStatus.Not_Active)
                            {
                                AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.NQ;

                            }
                        }
                    }

                    else if ((Company.CompanyType.Value == 4 && Company.CompanySubType.Value != 41) ||
                        Company.CompanyType.Value == 1 ||
                        Company.CompanyType.Value == 2 ||
                        Company.CompanyType.Value == 3)//שותפות רשומה חברה עמותה אגודה
                    {
                        if (Company.InquiryStatus == (int)Company_PickListFiled.InquiryStatus.NOT_ACTIVE && Company.PrimaryStatus != (int)Company_PickListFiled.PrimaryStatus.Not_Active)
                        {
                            AfterCompanyScore.FinalRank = (int)CompanyScore_PickListField.FinalRank.NQ;


                        }

                    }

                }
            }

        }
        /// <summary>
        /// if the first object is null, return the second object
        /// </summary>
        /// <param name="val1">first value</param>
        /// <param name="val2">second value</param>
        /// <returns></returns>
        public static int getScoreByGrade(string sType, int Sic4)
        {
            #region getgrade
            int number = 26;

            #region 
            Cache cache = Cache.GetDefaultCache();

            //tbl ScoreModelDefinition
            if (ListSMdefinition == null)
            {
                ListSMdefinition = new List<ScoreModelDefinition>();

                if (cache.Contains(MEKADEM_ANAFI))
                {
                    ListSMdefinition = (cache[MEKADEM_ANAFI] as IEnumerable<ScoreModelDefinition>).ToList<ScoreModelDefinition>();
                }
            }
            #endregion

            int num = 0;
            try
            {
                num = ListSMdefinition.Where(i => i.SicFrom == Sic4.ToString() && i.SicTo == Sic4.ToString()).FirstOrDefault().DPTScore;
            }
            catch
            {
                num = 27;
            }
            #endregion getgrade

            switch (sType)
            {
                case "Score":
                    {
                        number = getScoreByGrade((num - 1)); 
                    }
                    break;
                case "FinalScore":
                    {
                        number = getScoreByGrade((num - 1)); 
                    }
                    break;
                case "Grade":
                    {
                        number = num - 1;
                    }
                    break;
                case "FinalGrade":
                    {
                        number = num - 1;
                    }
                    break;
                default:
                    number = 26;
                    break;
            }
            return number;
        }

        public static int getScoreByGrade(int p)
        {
            int score = 1273;

            switch (p)
            {
                case 26:
                    {
                        score = 1273; break;
                    }
                case 28:
                    {
                        score = 1278; break;
                    }
                case 34:
                    {
                        score = 1294; break;
                    }
                case 36:
                    {
                        score = 1298; break;
                    }
                case 40:
                    {
                        score = 1306; break;
                    }
                case 41:
                    {
                        score = 1309; break;
                    }
                case 44:
                    {
                        score = 1315; break;
                    }
                case 43:
                    {
                        score = 1313; break;
                    }
                case 49:
                    {
                        score = 1325; break;
                    }
                case 52:
                    {
                        score = 1331; break;
                    }
                case 55:
                    {
                        score = 1336; break;
                    }
                case 45:
                    {
                        score = 1317; break;
                    }
                case 62:
                    {
                        score = 1349; break;
                    }
                case 50:
                    {
                        score = 1327; break;
                    }
                default:
                    {
                        score = 1273; break;
                    }
            }
            return score;
        }


        /// <summary>
        ///  Change Score QueueStatus
        /// </summary>
        /// <param name="companyScore"></param>
        /// <param name="statusName"></param>
        public static void ChangeScoreQueueStatus(CompanyScore companyScore, string statusName)
        {
            try
            {
                using (ShanyQueueEntities context = new ShanyQueueEntities())
                {
                    QueueRecord qRecord = context.QueueRecord.Include(typeof(Queue).Name).Where(item => item.BoxedEntityID == companyScore.ID).OrderByDescending(i => i.CreationDate).FirstOrDefault();

                    QueueStatus qStatus = context.QueueStatus.Where(item => item.Name == statusName && item.Queue.ID == qRecord.Queue.ID).FirstOrDefault();

                    if (qRecord != null)
                    {
                        qRecord.GetRelatedObjects();
                        if (qRecord.QueueStatusReference != null)
                        {
                            qRecord.QueueStatus = qStatus;
                            qRecord.Deleted = true;
                            context.RefreshEntityFromDeAttached(qRecord);
                            context.SaveChanges();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("companyScore", companyScore));
                list.Add(new KeyValuePair<string, object>("statusName", statusName));
                Logger.Log(Errors.Error_6005005 + " - " + ex.Message, 6005005, Logger.LogCategories.Business, ex, list);
            }

        }

        #endregion Public Functions

    }
}

