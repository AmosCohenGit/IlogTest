using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.BusinessRules.Entities;
using DnB.Shany.Core.Metadata;
using DnB.Shany.Data.Extentions;
using System.Data.Objects.DataClasses;
using DnB.Shany.Common;

namespace DnB.Shany.BusinessRules.Bom.MaxCredit
{
    public static class IlogMaxCreditServices
    {
        #region Const

        private const string MEKADEM_ANAFI = "ScoreModelDefinition";
        private const string NIHUL_HAMLAZTAT_ASHRAI = "MaxCreditDefinition";
        private const string AVGTURNOVERFORSIC = "AvgTurnoverForSic";
        private const string MAXCREDITTRANSLATION = "MaxCreditTranslation";

        #endregion

        #region Private

        private static List<MaxCreditDefinition> ListMCdefinition;
        private static List<ScoreModelDefinition> ListSMdefinition;
        private static List<AvgTurnoverForSic> ListAvgTurnoverSic;

        #endregion

        #region Public

        
        /// <summary>
        /// Check if not to show the text of MC because economist wants to disable it
        /// </summary>
        /// <param name="FinalRank"></param>
        /// <param name="EconomistMaxCredit"></param>
        /// <returns></returns>
        public static bool CheckEconomistMCSum(DnB.Shany.Application.BusinessEntities.MaxCredit MCafter)
        {
             if (MCafter != null &&
                 MCafter.EconomistMaxCredit.HasValue &&
                 MCafter.MaxCreditDueDate.HasValue   &&
                MCafter.IsMaxCreditApproved == 3//המלצה ידנית
                )
                return true;
            else
                return false;
        }
        public static bool IsEconomistMCExists(DnB.Shany.Application.BusinessEntities.MaxCredit MCbefore, DnB.Shany.Application.BusinessEntities.MaxCredit MCafter)
        {
            if (MCafter != null &&
                 MCafter.EconomistMaxCredit.HasValue &&
                 MCafter.MaxCreditDueDate.HasValue   &&
                MCafter.IsMaxCreditApproved == 3//המלצה ידנית
                )
            {
                DateTime endTimea = DateTime.Now.Date;
                TimeSpan spana = endTimea.Subtract(MCafter.MaxCreditDueDate.Value);
                if (spana.Days < 0)
                {
                    MCafter.RecomandedMaxCredit = MCafter.EconomistMaxCredit;
                    return true;
                }
            }
            else if (MCbefore != null &&
                     MCbefore.EconomistMaxCredit.HasValue &&
                     MCbefore.MaxCreditDueDate.HasValue
                     )
            {
                DateTime endTime = DateTime.Now.Date;
                TimeSpan span = endTime.Subtract(MCbefore.MaxCreditDueDate.Value);
                if (span.Days < 0)
                {
                    MCafter.MaxCreditDueDate = MCbefore.MaxCreditDueDate;
                    MCafter.EconomistMaxCredit = MCbefore.EconomistMaxCredit;
                    MCafter.RecomandedMaxCredit = MCafter.EconomistMaxCredit;
                    return true;
                }
            }
            return false;
        }

        /// <summary>
        /// If Sic is null - No primery Sic -> minimum data
        /// Else { if there is a rank (1/2/3/4) or\and employee count or\and Turnovers sum -> no minimum data }
        /// </summary>        
        public static bool IsMDofMC(CompanyScore CurrentScore, CompanyScoreStatistics CompScoreStatistics, Company CurrentCompany)
        {
            try
            {
                bool result = true;

                if (CompScoreStatistics.SicCode8Digits.HasValue)
                {
                    if (CompScoreStatistics.SicCode8Digits.Value != 0)
                    {
                        if (CurrentScore.FinalRank.HasValue || //could be any rank, not just 1-4
                             (CompScoreStatistics.EmployeeStatisticUpdatedLast3Years.HasValue &&
                              CompScoreStatistics.EmployeeStatisticUpdatedLast3Years.Value == true) ||
                                                           (CompScoreStatistics.TurnoversUpdatedLast3Years.HasValue &&
                                                           CompScoreStatistics.TurnoversUpdatedLast3Years.Value == true))
                        {
                            result = false;
                        }
                    }
                }

                return result;
            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("CurrentScore", CurrentScore));
                list.Add(new KeyValuePair<string, object>("CompScoreStatistics", CompScoreStatistics));
                list.Add(new KeyValuePair<string, object>("CurrentCompany", CurrentCompany));
                Logger.Log(Errors.Errors.Error_6006001 + " - " + ex.Message, 6006001, Logger.LogCategories.Business, ex, list);
                throw;
            }
        }

        /// <summary>
        /// This method is used when no MaxCredit should be returned to user
        /// </summary>        
        public static void SetRecomendedMaxCreditToNull(DnB.Shany.Application.BusinessEntities.MaxCredit CurrentMaxCredit)
        {
            try
            {
                if (CurrentMaxCredit.RecomandedMaxCredit.HasValue)
                {
                    CurrentMaxCredit.RecomandedMaxCredit = 0;
                    CurrentMaxCredit.EconomistMaxCredit = null;
                    CurrentMaxCredit.MaxCreditDueDate = null;
                }
            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("CurrentMaxCredit", CurrentMaxCredit));
                Logger.Log(Errors.Errors.Error_6006002 + " - " + ex.Message, 6006002, Logger.LogCategories.Business, ex, list);
                throw;
            }
        }
         public static void CancelEconomistCredit(DnB.Shany.Application.BusinessEntities.MaxCredit CurrentMaxCredit)
         {
             if (CurrentMaxCredit != null)
             {
                 CurrentMaxCredit.EconomistMaxCredit = null;
                 CurrentMaxCredit.MaxCreditDueDate = null;
             }
         }
        /// <summary>
        /// this method caculates basic max credit:
        /// if there is an economist MC or a recomended MC then its the final MC,
        /// else its only a basic calculation.
        /// </summary>
        /// <param name="CurrentMaxCredit">new max credit entity</param>
        /// <param name="formerMaxCredit">last calculated max credit entity</param>        
        public static void SetBasicMaxCredit(DnB.Shany.Application.BusinessEntities.MaxCredit CurrentMaxCredit, DnB.Shany.Application.BusinessEntities.MaxCredit formerMaxCredit, CompanyScore CurrentScore, MaxCreditDefinition RecomendedCredit, ScoreModelDefinition SicFactor)
        {
            try
            {
                int FinalRank = 0;
                int temp = 0;

                if (CurrentScore.FinalRank.HasValue)
                {
                    #region Set FinalRank
                    MetadataServices metadataServices = new MetadataServices();
                    FinalRank = CurrentScore.FinalRank.Value;
                    //string tempRank = metadataServices.GetPickListValueFromKey(CurrentScore.GetType().Name, "FinalRank", FinalRank);
                    //if (!int.TryParse(tempRank, out FinalRank))
                    //    FinalRank = 0;
                    #endregion Set FinalRank
                }

                if (CurrentMaxCredit != null && CurrentMaxCredit.RowNum == 10 && CurrentMaxCredit.EconomistMaxCredit.HasValue && CurrentScore.FinalRank != (int)CompanyScore_PickListField.FinalRank.NB) // we have an economist MC recomendation
                {
                    CurrentMaxCredit.RecomandedMaxCredit = CurrentMaxCredit.EconomistMaxCredit;
                }
                else if (CurrentMaxCredit != null && CurrentMaxCredit.RowNum == 13 && CurrentMaxCredit.RecomandedMaxCredit.HasValue && CurrentMaxCredit.MaxCreditDueDate.HasValue && CurrentMaxCredit.MaxCreditDueDate.Value >= DateTime.Now.Date && CurrentScore.FinalRank != (int)CompanyScore_PickListField.FinalRank.NB) // no MD of MC
                {
                    temp = CurrentMaxCredit.RecomandedMaxCredit.Value;
                }
                else if (CurrentMaxCredit != null && CurrentMaxCredit.RowNum == 13 && formerMaxCredit != null && formerMaxCredit.RecomandedMaxCredit.HasValue && formerMaxCredit.MaxCreditDueDate.HasValue && formerMaxCredit.MaxCreditDueDate.Value >= DateTime.Now.Date && CurrentScore.FinalRank != (int)CompanyScore_PickListField.FinalRank.NB) // no MD of MC
                {
                    temp = formerMaxCredit.RecomandedMaxCredit.Value;
                }
                else
                {
                    #region Get temp
                    if (RecomendedCredit != null
                        && RecomendedCredit.CREDIT1 != null
                        && RecomendedCredit.CREDIT2 != null
                        && RecomendedCredit.CREDIT3 != null)
                    {
                        #region switch (FinalRank)
                        switch (FinalRank)
                        {
                            case (int)CompanyScore_PickListField.FinalRank.Rank1:
                                {
                                    temp = Convert.ToInt32(RecomendedCredit.CREDIT1);
                                }
                                break;
                            case (int)CompanyScore_PickListField.FinalRank.Rank2:
                                {
                                    temp = Convert.ToInt32(RecomendedCredit.CREDIT2);
                                }
                                break;

                            case (int)CompanyScore_PickListField.FinalRank.Rank3:
                                {
                                    temp = Convert.ToInt32(RecomendedCredit.CREDIT3);
                                }
                                break;
                            case (int)CompanyScore_PickListField.FinalRank.Rank4:
                                {
                                    temp = 0;
                                }
                                break;
                            case (int)CompanyScore_PickListField.FinalRank.NB:
                                    {
                                        temp=0;
                                    }
                                    break;
                            case (int)CompanyScore_PickListField.FinalRank.NQ:
                                    {
                                        temp = 0;
                                    }
                                    break;
                            case (int)CompanyScore_PickListField.FinalRank.NA:
                                    {
                                        temp = 0;
                                    }
                                    break;
                            default: // in case of no FinalRank or FinalRank is not between 1 to 4
                                {
                                    double per80 = RecomendedCredit.CREDIT3.Value * 0.8;
                                    temp = Convert.ToInt32(per80);
                                }
                                break;
                        }
                        #endregion switch (FinalRank)
                    }
                    else
                    {
                        temp = 0;
                    }
                    #endregion Get temp

                    double calc = temp * SicFactor.DPTScoreFactor;
                    calc = calc / 100;
                    CurrentMaxCredit.RecomandedMaxCredit = Convert.ToInt32(calc);


                }
            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("CurrentMaxCredit", CurrentMaxCredit));
                list.Add(new KeyValuePair<string, object>("formerMaxCredit", formerMaxCredit));
                list.Add(new KeyValuePair<string, object>("CurrentScore", CurrentScore));
                list.Add(new KeyValuePair<string, object>("RecomendedCredit", RecomendedCredit));
                list.Add(new KeyValuePair<string, object>("SicFactor", SicFactor));
                Logger.Log(Errors.Errors.Error_6006004 + " - " + ex.Message, 6006004, Logger.LogCategories.Business, ex, list);
                throw;
            }
        }

        /// <summary>
        /// In Case Score is at most 23
        /// </summary>        
        public static void SetBasicMaxCreditB(DnB.Shany.Application.BusinessEntities.MaxCredit CurrentMaxCredit,DnB.Shany.Application.BusinessEntities.MaxCredit formerMaxCredit, CompanyScore CurrentScore, ScoreModelDefinition SicFactor, CompanyScoreStatistics CompScoreStatistics)
        {
            try
            {
                MetadataServices metadataServices = new MetadataServices();

                // calcualte Credit
                if (CurrentMaxCredit.RecomandedMaxCredit.HasValue)
                {
                    double tempRecomandedMaxCredit = CurrentMaxCredit.RecomandedMaxCredit.Value;
                    double tempScore = CurrentScore.FinalGrade.Value;
                    double tempDPTScore = SicFactor.DPTScore;
                    double? temp = 0;
                    if (tempScore > 23)
                    {
                        temp = tempRecomandedMaxCredit;
                    }
                    else
                    {
                        //tempDPTScore = tempDPTScore / 100; // DPT should be in percentage
                        temp = tempRecomandedMaxCredit * (tempScore / tempDPTScore) * 0.33;
                    }
                    //check if dnb rank of company is MD
                    //if (CurrentScore.FinalRank.Value == (int)CompanyScore_PickListField.FinalRank.MD && temp > 10000) 
                    if (CurrentScore.FinalRank.Value == (int)CompanyScore_PickListField.FinalRank.MD
                        && temp > 10)
                    {
                        //tempDPTScore = 10000 * tempDPTScore;
                        tempDPTScore = (10 * (SicFactor.DPTScoreFactor / 100));
                        CurrentMaxCredit.RecomandedMaxCredit = Convert.ToInt32(tempDPTScore);
                    }
                    else if (CurrentScore.FinalRank.Value == (int)CompanyScore_PickListField.FinalRank.Rank4
                        || CurrentScore.FinalRank.Value == (int)CompanyScore_PickListField.FinalRank.NA
                        || CurrentScore.FinalRank.Value == (int)CompanyScore_PickListField.FinalRank.NQ
                        || CurrentScore.FinalRank.Value == (int)CompanyScore_PickListField.FinalRank.NB)
                    {
                        CurrentMaxCredit.EconomistMaxCredit = null;
                        CurrentMaxCredit.MaxCreditDueDate = DateTime.Now.Date;                
                    }
                    else
                    {
                        CurrentMaxCredit.RecomandedMaxCredit = Convert.ToInt32(temp.Value);
                    }
                    if ((!CompScoreStatistics.EmployeeStatisticUpdatedLast3Years.HasValue || CompScoreStatistics.EmployeeStatisticUpdatedLast3Years.Value == false) &&
                                         (!CompScoreStatistics.TurnoversUpdatedLast3Years.HasValue || CompScoreStatistics.TurnoversUpdatedLast3Years.Value == false))
                    {
                        if ((!CompScoreStatistics.LastTurnoverTaxYear.HasValue || DateTime.Now.Year >= CompScoreStatistics.LastTurnoverTaxYear.Value + 3) && (!CompScoreStatistics.EmployeeStatisticCurrentUpdateDate.HasValue || DateTime.Now.Year >= CompScoreStatistics.EmployeeStatisticCurrentUpdateDate.Value.Year + 3))
                        {
                            if (DateTime.Now.Year == (CompScoreStatistics.LastTurnoverTaxYear ?? DateTime.MinValue.Year) + 3 || DateTime.Now.Year == (CompScoreStatistics.EmployeeStatisticCurrentUpdateDate ?? DateTime.MinValue).Year + 3)
                            {
                                int result = Mismus(CurrentMaxCredit.RecomandedMaxCredit ?? 0, 1, formerMaxCredit.RecomandedMaxCredit ?? 0);
                                CurrentMaxCredit.RecomandedMaxCredit = result > CurrentMaxCredit.RecomandedMaxCredit ? result : CurrentMaxCredit.RecomandedMaxCredit;
                            }
                            else
                            {
                                int yearsForMismus = 0;
                                int tempYearsForMismus = 0;
                                if (CompScoreStatistics.LastTurnoverTaxYear.HasValue && CompScoreStatistics.LastTurnoverTaxYear > 0)
                                    yearsForMismus = (DateTime.Now.Year - (CompScoreStatistics.LastTurnoverTaxYear.Value)) - 3;
                                if (CompScoreStatistics.EmployeeStatisticCurrentUpdateDate.HasValue)
                                    tempYearsForMismus = yearsForMismus > 0 && yearsForMismus < (DateTime.Now.Year - (CompScoreStatistics.EmployeeStatisticCurrentUpdateDate.Value.Year)) - 3 ? yearsForMismus : (DateTime.Now.Year - (CompScoreStatistics.EmployeeStatisticCurrentUpdateDate.Value.Year)) - 3;
                                yearsForMismus = tempYearsForMismus > yearsForMismus ? yearsForMismus : tempYearsForMismus;
                                if (!formerMaxCredit.MismusBaseRecomandedMaxCredit.HasValue || formerMaxCredit.MismusBaseRecomandedMaxCredit == 0) //&& yearsForMismus == 1
                                    formerMaxCredit.MismusBaseRecomandedMaxCredit = formerMaxCredit.RecomandedMaxCredit;
                                int mismusBaseRecomandedMaxCredit = formerMaxCredit.MismusBaseRecomandedMaxCredit ?? 0;
                                int recomandedMaxCredit = CurrentMaxCredit.RecomandedMaxCredit ?? 0;
                                if (yearsForMismus > 0 && yearsForMismus < 4 && recomandedMaxCredit > 0 && mismusBaseRecomandedMaxCredit > 0)
                                {
                                    int result = Mismus(recomandedMaxCredit, yearsForMismus, mismusBaseRecomandedMaxCredit);
                                    CurrentMaxCredit.RecomandedMaxCredit = result > CurrentMaxCredit.RecomandedMaxCredit ? result : CurrentMaxCredit.RecomandedMaxCredit;//לחברות קימות שכבר בוצעה הורדת דירוג למנימום (לפני השנה הרביעים מתחילת המיסמוס)על מנת לא לבצע עוד הפחתה 
                                }
                                if (formerMaxCredit.MismusBaseRecomandedMaxCredit.HasValue && formerMaxCredit.MismusBaseRecomandedMaxCredit > 0)
                                    CurrentMaxCredit.MismusBaseRecomandedMaxCredit = formerMaxCredit.MismusBaseRecomandedMaxCredit;
                            }
                        }

                    }

                }

                
            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("CurrentMaxCredit", CurrentMaxCredit));
                list.Add(new KeyValuePair<string, object>("CurrentScore", CurrentScore));
                list.Add(new KeyValuePair<string, object>("SicFactor", SicFactor));
                Logger.Log(Errors.Errors.Error_6006005 + " - " + ex.Message, 6006005, Logger.LogCategories.Business, ex, list);
                throw;
            }
        }

        /// <summary>
        /// In Case Score is more then 23
        /// </summary>   
        public static void SetBasicMaxCreditC(DnB.Shany.Application.BusinessEntities.MaxCredit CurrentMaxCredit,DnB.Shany.Application.BusinessEntities.MaxCredit formerMaxCredit, CompanyScore CurrentScore, ScoreModelDefinition SicFactor, CompanyScoreStatistics CompScoreStatistics)
        {
            try
            {
                //MetadataServices metadataServices = new MetadataServices();

                // calcualte Credit
                if (CurrentMaxCredit.RecomandedMaxCredit.HasValue)
                {
                    //check if dnb rank of company is MD
                    if (CurrentScore.FinalRank.Value == (int)CompanyScore_PickListField.FinalRank.MD
                        && CurrentMaxCredit.RecomandedMaxCredit.Value > 10)
                    {
                        CurrentMaxCredit.RecomandedMaxCredit = (10 * (SicFactor.DPTScoreFactor / 100));
                    }
                    if ((!CompScoreStatistics.EmployeeStatisticUpdatedLast3Years.HasValue || CompScoreStatistics.EmployeeStatisticUpdatedLast3Years.Value == false) &&
                                         (!CompScoreStatistics.TurnoversUpdatedLast3Years.HasValue || CompScoreStatistics.TurnoversUpdatedLast3Years.Value == false))
                    {
                        if ((!CompScoreStatistics.LastTurnoverTaxYear.HasValue || DateTime.Now.Year >= CompScoreStatistics.LastTurnoverTaxYear.Value + 3) && (!CompScoreStatistics.EmployeeStatisticCurrentUpdateDate.HasValue || DateTime.Now.Year >= CompScoreStatistics.EmployeeStatisticCurrentUpdateDate.Value.Year + 3))
                        {
                            if (DateTime.Now.Year == (CompScoreStatistics.LastTurnoverTaxYear ?? DateTime.MinValue.Year) + 3 || DateTime.Now.Year == (CompScoreStatistics.EmployeeStatisticCurrentUpdateDate ?? DateTime.MinValue).Year + 3)
                            {
                                int result = Mismus(CurrentMaxCredit.RecomandedMaxCredit ?? 0, 1, formerMaxCredit.RecomandedMaxCredit ?? 0);
                                CurrentMaxCredit.RecomandedMaxCredit = result > CurrentMaxCredit.RecomandedMaxCredit ? result : CurrentMaxCredit.RecomandedMaxCredit;
                            }
                            else
                            {
                                int yearsForMismus = 0;
                                int tempYearsForMismus = 0;
                                if (CompScoreStatistics.LastTurnoverTaxYear.HasValue && CompScoreStatistics.LastTurnoverTaxYear > 0)
                                    yearsForMismus = (DateTime.Now.Year - (CompScoreStatistics.LastTurnoverTaxYear.Value)) - 3;
                                if (CompScoreStatistics.EmployeeStatisticCurrentUpdateDate.HasValue)
                                    tempYearsForMismus = yearsForMismus > 0 && yearsForMismus < (DateTime.Now.Year - (CompScoreStatistics.EmployeeStatisticCurrentUpdateDate.Value.Year)) - 3 ? yearsForMismus : (DateTime.Now.Year - (CompScoreStatistics.EmployeeStatisticCurrentUpdateDate.Value.Year)) - 3;
                                yearsForMismus = tempYearsForMismus > yearsForMismus ? yearsForMismus  : tempYearsForMismus;
                                if (!formerMaxCredit.MismusBaseRecomandedMaxCredit.HasValue || formerMaxCredit.MismusBaseRecomandedMaxCredit == 0) //&& yearsForMismus == 1
                                    formerMaxCredit.MismusBaseRecomandedMaxCredit = formerMaxCredit.RecomandedMaxCredit;
                                int mismusBaseRecomandedMaxCredit = formerMaxCredit.MismusBaseRecomandedMaxCredit ?? 0;
                                int recomandedMaxCredit = CurrentMaxCredit.RecomandedMaxCredit ?? 0;
                                if (yearsForMismus > 0 && yearsForMismus < 4 && recomandedMaxCredit > 0 && mismusBaseRecomandedMaxCredit > 0)
                                {
                                    int result = Mismus(recomandedMaxCredit, yearsForMismus, mismusBaseRecomandedMaxCredit);
                                    CurrentMaxCredit.RecomandedMaxCredit = result > CurrentMaxCredit.RecomandedMaxCredit ? result : CurrentMaxCredit.RecomandedMaxCredit;//לחברות קימות שכבר בוצעה הורדת דירוג למנימום (לפני השנה הרביעים מתחילת המיסמוס)על מנת לא לבצע עוד הפחתה 
                                }
                                if (formerMaxCredit.MismusBaseRecomandedMaxCredit.HasValue && formerMaxCredit.MismusBaseRecomandedMaxCredit > 0)
                                    CurrentMaxCredit.MismusBaseRecomandedMaxCredit = formerMaxCredit.MismusBaseRecomandedMaxCredit;
                            }
                        }

                    }
                }
            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("CurrentMaxCredit", CurrentMaxCredit));
                list.Add(new KeyValuePair<string, object>("CurrentScore", CurrentScore));
                list.Add(new KeyValuePair<string, object>("SicFactor", SicFactor));
                Logger.Log(Errors.Errors.Error_6006006 + " - " + ex.Message, 6006006, Logger.LogCategories.Business, ex, list);
                throw;
            }
        }

        /// <summary>
        ///   CalculateTempMaxCredit
        /// </summary>
        /// <param name="CurrentMaxCredit"></param>
        /// <param name="CurrentScore"></param>
        /// <param name="CompScoreStatistics"></param>
        public static void CalculateTempMaxCredit(DnB.Shany.Application.BusinessEntities.MaxCredit CurrentMaxCredit, CompanyScore CurrentScore, CompanyScoreStatistics CompScoreStatistics)
        {
            try
            {
                int FinalRank = 0;
                int Digits4SicNumber = 0;
                Guid tempCategorID = Guid.Empty;
                int? numOfEmployees = CompScoreStatistics.EmployeeStatisticCountLast3Years;
                double? turover = CompScoreStatistics.TurnoversSumLast3Years;
                MaxCreditDefinition tempMCRow = null;

                LoadTablesFromCache(); //load from cache ListMCdefinition

                #region SicCode4Digits
                if (CompScoreStatistics != null && (CompScoreStatistics.SicCode4Digits.HasValue
                    && CompScoreStatistics.SicCode4Digits != 0))
                {
                    Digits4SicNumber = Convert.ToInt32(CompScoreStatistics.SicCode4Digits);
                }
                else
                {
                    //throw new Exception(Errors.Errors.Error_6006009);
                }
                #endregion SicCode4Digits

                if (CurrentScore != null && CurrentScore.FinalRank.HasValue)
                {
                    FinalRank = CurrentScore.FinalRank.Value;
                }

                if (Digits4SicNumber > 0)
                {
                    #region tempCategoryRow
                    ScoreModelDefinition tempRow = ListSMdefinition.Where(item => Convert.ToInt32(item.SicFrom) <= Digits4SicNumber &&
                                                                       Convert.ToInt32(item.SicTo) >= Digits4SicNumber).FirstOrDefault();
                    if (tempRow != null)
                    {
                        tempCategorID = tempRow.ID;
                    }
                    #endregion tempCategoryRow



                    #region Set MaxCreditCalculated

                    #region Set tempMCRow
                    if (turover.HasValue || numOfEmployees.HasValue)
                    {
                        if (turover.HasValue)
                        {
                            List<MaxCreditDefinition> turnoverListMCdefinition;
                            turnoverListMCdefinition = ListMCdefinition.Where(item => item.ScoreModelDefinitionID == tempCategorID &&
                                                                                  item.TurnoverSumFrom <= turover &&
                                                                                  item.TurnoverSumTo >= turover).ToList();
                            if (numOfEmployees.HasValue && turnoverListMCdefinition != null && turnoverListMCdefinition.Count > 1)
                            {

                                tempMCRow = turnoverListMCdefinition.Where(item => item.ScoreModelDefinitionID == tempCategorID &&
                                                                               item.NumOfEmployeeFrom <= numOfEmployees &&
                                                                               item.NumOfEmployeeTo >= numOfEmployees).FirstOrDefault();
                            }
                            else
                            {
                                tempMCRow = turnoverListMCdefinition.FirstOrDefault();
                            }
                        }
                        else if (numOfEmployees.HasValue)
                        {

                            tempMCRow = ListMCdefinition.Where(item => item.ScoreModelDefinitionID == tempCategorID &&
                                                                                  item.NumOfEmployeeFrom <= numOfEmployees &&
                                                                                  item.NumOfEmployeeTo >= numOfEmployees).FirstOrDefault();
                        }
                    #endregion Set tempMCRow

                        if (tempMCRow == null)
                        {
                            //sic2 = 15 / 16 ==   not relevant for max credit
                            CurrentMaxCredit.MaxCreditCalculated = 0;
                        }
                        else //!=null
                        {
                            #region switch (FinalRank)
                            switch (FinalRank)
                            {
                                case (int)CompanyScore_PickListField.FinalRank.Rank1:
                                    {
                                        CurrentMaxCredit.MaxCreditCalculated = Convert.ToInt32(tempMCRow.CREDIT1.Value);
                                    }
                                    break;
                                case (int)CompanyScore_PickListField.FinalRank.Rank2:
                                    {
                                        CurrentMaxCredit.MaxCreditCalculated = Convert.ToInt32(tempMCRow.CREDIT2.Value);
                                    }
                                    break;
                                case (int)CompanyScore_PickListField.FinalRank.Rank3:
                                    {
                                        CurrentMaxCredit.MaxCreditCalculated = Convert.ToInt32(tempMCRow.CREDIT3.Value);
                                    }
                                    break;
                                case (int)CompanyScore_PickListField.FinalRank.Rank4:
                                    {
                                        CurrentMaxCredit.MaxCreditCalculated = 0;
                                    }
                                    break;
                                default:
                                    {

                                        CurrentMaxCredit.RecomandedMaxCredit = Convert.ToInt32(tempMCRow.CREDIT3.Value * 0.8);
                                    }
                                    break;
                            }
                            #endregion switch (FinalRank)
                        }
                    #endregion Set MaxCreditCalculated
                    }
                    else
                    {
                        CurrentMaxCredit.MaxCreditCalculated = 0;
                    }
                }
                else
                {
                    CurrentMaxCredit.MaxCreditCalculated = 0;
                }
            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("CurrentMaxCredit", CurrentMaxCredit));
                list.Add(new KeyValuePair<string, object>("CompScoreStatistics", CompScoreStatistics));
                list.Add(new KeyValuePair<string, object>("CurrentScore", CurrentScore));
                Logger.Log(Errors.Errors.Error_6006010 + " - " + ex.Message, 6006010, Logger.LogCategories.Business, ex, list);
                throw;
            }
        }

        /// <summary>
        /// IsRankMDandCreditMoreThen10000
        /// check if dnb rank of company is MD
        /// and RecomandedMaxCredit > 10000
        /// </summary>
        /// <param name="CurrentMaxCredit"></param>
        /// <param name="CurrentScore"></param>
        /// <returns></returns>
        public static bool IsRankMDandCreditMoreThen10000(DnB.Shany.Application.BusinessEntities.MaxCredit CurrentMaxCredit, CompanyScore CurrentScore)
        {
            try
            {
                MetadataServices metadataServices = new MetadataServices();

                if (CurrentMaxCredit.RecomandedMaxCredit.HasValue)
                {
                    //check if dnb rank of company is MD
                    return (CurrentMaxCredit.RecomandedMaxCredit > 10 && CurrentScore.FinalRank.Value == (int)CompanyScore_PickListField.FinalRank.MD);
                }
                else
                {
                    throw new Exception(Errors.Errors.Error_6006011);
                }
            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("CurrentMaxCredit", CurrentMaxCredit));
                list.Add(new KeyValuePair<string, object>("CurrentScore", CurrentScore));
                Logger.Log(Errors.Errors.Error_6006012 + " - " + ex.Message, 6006012, Logger.LogCategories.Business, ex, list);
                throw;
            }
        }

        /// <summary>
        ///  IsMCrelationSmallerThen10Percent
        /// </summary>
        /// <param name="CurrentMaxCredit"></param>
        /// <returns></returns>
        public static bool IsMCrelationSmallerThen10Percent(DnB.Shany.Application.BusinessEntities.MaxCredit CurrentMaxCredit)
        {
            try
            {
                if (!CurrentMaxCredit.RecomandedMaxCredit.HasValue)
                {
                    throw new Exception(Errors.Errors.Error_6006013);
                }

                if (CurrentMaxCredit.MaxCreditCalculated == 0) return true;

                double tempValue = CurrentMaxCredit.RecomandedMaxCredit.Value * 100 / CurrentMaxCredit.MaxCreditCalculated;
                return (tempValue < 10);
            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("CurrentMaxCredit", CurrentMaxCredit));
                Logger.Log(Errors.Errors.Error_6006014 + " - " + ex.Message, 6006014, Logger.LogCategories.Business, ex, list);
                throw;
            }
        }

        /// <summary>
        ///  Get the value of FinalRank
        /// </summary>
        /// <param name="CurrentScore"></param>
        /// <returns></returns>
        public static string TheDnbRankIs(CompanyScore CurrentScore)
        {
            try
            {
                string Key = string.Empty;
                if (CurrentScore.FinalRank.HasValue)
                {
                    MetadataServices metadataServices = new MetadataServices();
                    Key = metadataServices.GetPickListValueFromKey("CompanyScore", "FinalRank", CurrentScore.FinalRank.Value);
                }
                return Key;
            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("CurrentScore", CurrentScore));
                Logger.Log(Errors.Errors.Error_6006015 + " - " + ex.Message, 6006015, Logger.LogCategories.Business, ex, list);
                throw;
            }
        }

        /// <summary>
        /// IsMCtoTurnoverSmallerThen10Percent
        /// </summary>
        /// <param name="CurrentMaxCredit"></param>
        /// <param name="CompScoreStatistics"></param>
        /// <returns></returns>
        public static bool IsMCtoTurnoverSmallerThen10Percent(DnB.Shany.Application.BusinessEntities.MaxCredit CurrentMaxCredit, CompanyScoreStatistics CompScoreStatistics)
        {
            try
            {
                bool result = false;
                double relation = 0;
                double tempMC = 0;

                #region CurrentMaxCredit.RecomandedMaxCredit
                if (CurrentMaxCredit.RecomandedMaxCredit.HasValue)
                {
                    tempMC = CurrentMaxCredit.RecomandedMaxCredit.Value;
                }
                else
                {
                    throw new Exception(Errors.Errors.Error_6006016);
                }
                #endregion CurrentMaxCredit.RecomandedMaxCredit

                if (CompScoreStatistics.TurnoversUpdatedLast3Years.HasValue && CompScoreStatistics.TurnoversUpdatedLast3Years.Value)
                {
                    #region CompScoreStatistics.TurnoversUpdatedLast3Years exists
                    double turover = CompScoreStatistics.TurnoversSumLast3Years.Value;
                    relation = turover * 0.1;
                    result = (tempMC > relation);
                    #endregion CompScoreStatistics.TurnoversUpdatedLast3Years exists
                }
                else
                {
                    if (CompScoreStatistics.EmployeeStatisticUpdatedLast3Years.HasValue && CompScoreStatistics.EmployeeStatisticUpdatedLast3Years.Value)
                    {
                        #region EmployeeStatisticUpdatedLast3Years exists

                        int AvgTurnover = 0;

                        LoadAvgTurnoverForSicFromCache();

                        AvgTurnoverForSic tempAvg = ListAvgTurnoverSic.Where(item => item.SicCode == CompScoreStatistics.SicCode4Digits.ToString()).FirstOrDefault();

                        if (tempAvg != null)
                        {
                            AvgTurnover = Convert.ToInt32(tempAvg.AvgTurnover);
                            relation = AvgTurnover * 0.1;
                            if (tempMC > relation)
                            {
                                //limit mc to 10% of avg Turnover per sic                            
                                CurrentMaxCredit.RecomandedMaxCredit = Convert.ToInt32(relation);
                                result = true;
                            }
                            else
                            {
                                result = false;
                            }
                        }
                        #endregion EmployeeStatisticUpdatedLast3Years exists
                    }
                }

                return result;
            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("CurrentMaxCredit", CurrentMaxCredit));
                list.Add(new KeyValuePair<string, object>("CompScoreStatistics", CompScoreStatistics));
                Logger.Log(Errors.Errors.Error_6006018 + " - " + ex.Message, 6006018, Logger.LogCategories.Business, ex, list);
                throw;
            }
        }

        private static void LoadAvgTurnoverForSicFromCache()
        {
            Cache cache = Cache.GetDefaultCache();
            if (ListAvgTurnoverSic == null)
            {
                ListAvgTurnoverSic = new List<AvgTurnoverForSic>();

                if (cache.Contains(AVGTURNOVERFORSIC))
                {
                    ListAvgTurnoverSic = (cache[AVGTURNOVERFORSIC] as IEnumerable<AvgTurnoverForSic>).ToList<AvgTurnoverForSic>();
                }
                else
                {
                    throw new Exception(Errors.Errors.Error_6006017);
                }
            }
        }

        public static void SetMCtoTurnoverX10(DnB.Shany.Application.BusinessEntities.MaxCredit CurrentMaxCredit, CompanyScoreStatistics CompScoreStatistics)
        {
            try
            {

                if (CompScoreStatistics.TurnoversSumLast3Years.HasValue)
                {
                    double temp = CompScoreStatistics.TurnoversSumLast3Years.Value * 0.1;
                    CurrentMaxCredit.RecomandedMaxCredit = Convert.ToInt32(temp);
                }
                else
                {
                    throw new Exception(Errors.Errors.Error_6006019);
                }
            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("CurrentMaxCredit", CurrentMaxCredit));
                list.Add(new KeyValuePair<string, object>("CompScoreStatistics", CompScoreStatistics));
                Logger.Log(Errors.Errors.Error_6006020 + " - " + ex.Message, 6006020, Logger.LogCategories.Business, ex, list);
                throw;
            }
        }

        /// <summary>
        /// This method is used when no MaxCredit should be returned to user
        /// </summary>        
        public static void SetFactorRecomendedMaxCredit(DnB.Shany.Application.BusinessEntities.MaxCredit CurrentMaxCredit,CompanyScore CurrentScore)
        {
            try
            {

                //if (CurrentMaxCredit.RecomandedMaxCredit.HasValue)
                //{
                    if(CurrentScore.MaxCreditFactor.HasValue)
                        CurrentMaxCredit.RecomandedMaxCredit = CurrentScore.MaxCreditFactor;
                    if (CurrentScore.MDReason == (int)CompanyScore_PickListField.MDReason.ReturnCheckWithoutRefernce && CurrentScore.FinalRank == (int)CompanyScore_PickListField.FinalRank.Rank3)
                    {
                        CurrentMaxCredit.RecomandedMaxCredit = 0;
                        CurrentMaxCredit.EconomistMaxCredit = null;
                        CurrentMaxCredit.MaxCreditDueDate = null;
                    }
               // }
            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("CurrentMaxCredit", CurrentMaxCredit));
                Logger.Log(Errors.Errors.Error_6006002 + " - " + ex.Message, 6006002, Logger.LogCategories.Business, ex, list);
                throw;
            }
        }

        private static void LoadTablesFromCache()
        {
            #region Load tables from Cache
            Cache cache = Cache.GetDefaultCache();

            //tbl ScoreModelDefinition
            if (ListSMdefinition == null)
            {
                ListSMdefinition = new List<ScoreModelDefinition>();

                if (cache.Contains(MEKADEM_ANAFI))
                {
                    ListSMdefinition = (cache[MEKADEM_ANAFI] as IEnumerable<ScoreModelDefinition>).ToList<ScoreModelDefinition>();
                }
                else
                {
                    throw new Exception(Errors.Errors.Error_6006007);
                }
            }


            //tbl MaxCreditDefinition
            if (ListMCdefinition == null)
            {
                ListMCdefinition = new List<MaxCreditDefinition>();

                if (cache.Contains(NIHUL_HAMLAZTAT_ASHRAI))
                {
                    ListMCdefinition = (cache[NIHUL_HAMLAZTAT_ASHRAI] as IEnumerable<MaxCreditDefinition>).ToList<MaxCreditDefinition>();
                }
                else
                {
                    throw new Exception(Errors.Errors.Error_6006008);
                }
            }

            #endregion
        }
        public static int Mismus(int recomandedMaxCredit, int yearsForMismus, int mismusBaseRecomandedMaxCredit)
        {
            int result = recomandedMaxCredit;
            try
            {
                if (yearsForMismus < 4 && yearsForMismus > 0)
                {
                    double res = mismusBaseRecomandedMaxCredit / Math.Pow(2, yearsForMismus);
                    result = Convert.ToInt32(res);
                    
                }
                return result;   

            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("RecomandedMaxCredit", recomandedMaxCredit));
                list.Add(new KeyValuePair<string, object>("yearsForMismus", yearsForMismus));
                Logger.Log("DnB.Shany.BusinessRules.Bom.MaxCredit.IlogMaxCreditServices.Mismus " + ex.Message, 0, Logger.LogCategories.Business, ex, list);
            }
            return 1;
        }
        #endregion Public
    }
}