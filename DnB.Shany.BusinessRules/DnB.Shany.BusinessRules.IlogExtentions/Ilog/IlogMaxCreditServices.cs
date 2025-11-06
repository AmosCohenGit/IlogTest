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

namespace DnB.Shany.BusinessRules.IlogExtentions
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
        //private static List<MaxCreditTranslation> ListMCtranslation;

        #endregion

        /// <summary>
        /// If Sic is null - No primery Sic -> minimum data
        /// Else { if there is a rank (1/2/3/4) or\and employee count or\and Turnovers sum -> no minimum data }
        /// </summary>        
        public static bool IsMDofMC(CompanyScore CurrentScore, CompanyScoreStatistics CompScoreStatistics, Company CurrentCompany)
        {
            bool result = false;

            if (CompScoreStatistics.SicCode8Digits != null && CompScoreStatistics.SicCode8Digits != "0")
            {
                if (!RankNot1234(CurrentScore) || 
                    (CompScoreStatistics.EmployeeStatisticUpdatedLast3Years.HasValue &&
                     CompScoreStatistics.EmployeeStatisticUpdatedLast3Years.Value == true) ||
                                                  (CompScoreStatistics.TurnoversUpdatedLast3Years.HasValue &&
                                                  CompScoreStatistics.TurnoversUpdatedLast3Years.Value == true))
                {
                    result = true;
                }
            }    

            return result;
        }
                
        private static bool RankNot1234(CompanyScore CurrentScore)
        {
            bool result = false;
            if (!CurrentScore.DnBRank.HasValue)
            {
                result = true;
            }
            else
            {                
                MetadataServices metadataServices = new MetadataServices();
                int dnbRank = CurrentScore.DnBRank.Value;
                string tempRank = metadataServices.GetPickListValueFromKey(CurrentScore.GetType().Name, "DnBRank", dnbRank);
                if (tempRank != "1" &&
                    tempRank != "2" &&
                    tempRank != "3" &&
                    tempRank != "4")
                {
                    result = true;
                }
            }
            return result;
        }
                
        //public static void SetTemplateName(MaxCredit CurrentMaxCredit, string TemplateName)
        //{
        //    if (TemplateName != string.Empty)
        //    {                
        //        CurrentMaxCredit.MaxCreditText = TemplateName;
        //    }
        //}

        public static void SetRecomendedMaxCreditToNull(MaxCredit CurrentMaxCredit)
        {
            if (CurrentMaxCredit.RecomandedMaxCredit.HasValue)
            {
                CurrentMaxCredit.RecomandedMaxCredit = null;
            }
        }

        //public static void SetMaxCreditText(MaxCredit CurrentMaxCredit,Report CompanyReport,string MaxCreditText,int LCID)
        //{
        //    if (MaxCreditText != string.Empty)
        //    {
        //        #region Load MaxCreditTranslation from Cache
        //        Cache cache = Cache.GetDefaultCache();

        //        if (ListMCtranslation == null)
        //        {
        //            ListMCtranslation = new List<MaxCreditTranslation>();

        //            if (cache.Contains(MAXCREDITTRANSLATION))
        //            {
        //                ListMCtranslation = (cache[MAXCREDITTRANSLATION] as IEnumerable<MaxCreditTranslation>).ToList<MaxCreditTranslation>();
        //            }
        //            else
        //            {
        //                throw new Exception("IlogMaxCreditServices.SetMaxCreditText() - The table MaxCreditTranslation is not loaded to Cache, Cant continue");
        //            }
        //        }
        //        #endregion

        //        #region Set Key according to String

        //        if (CompanyReport.IsToTranslate.HasValue && CompanyReport.IsToTranslate.Value == false)
        //        {
        //            MaxCreditTranslation row = ListMCtranslation.Where(item => item.Value == MaxCreditText && item.LCID == 1037).FirstOrDefault();
        //            if (row != null)
        //            {
        //                //CurrentMaxCredit.MaxCreditKey = row.Key;
        //            }
        //            else
        //            {
        //                Logger.Log("IlogMaxCreditServices.SetMaxCreditText() - No row with given Max Credit text to print out exist in DB",
        //                    0, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
        //                throw new Exception("IlogMaxCreditServices.SetMaxCreditText() - No row with given Max Credit text to print out exist in DB");
        //            }
        //        }
        //        else
        //        {
        //            MaxCreditTranslation row = ListMCtranslation.Where(item => item.Value == MaxCreditText && item.LCID == CompanyReport.LcID).FirstOrDefault();
        //            if (row != null)
        //            {
        //                //CurrentMaxCredit.MaxCreditKey = row.Key;
        //            }
        //            else
        //            {
        //                Logger.Log("IlogMaxCreditServices.SetMaxCreditText() - No row with given Max Credit text to print out exist in DB",
        //                    0, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
        //                throw new Exception("IlogMaxCreditServices.SetMaxCreditText() - No row with given Max Credit text to print out exist in DB");
        //            }
        //        }
        //        #endregion
        //    }
        //}

        public static void SetBasicMaxCredit(MaxCredit CurrentMaxCredit, CompanyScore CurrentScore, MaxCreditDefinition RecomendedCredit, ScoreModelDefinition SicFactor)
        {
            int dnbRank = 0;
            if (CurrentScore.DnBRank.HasValue)
            {
                dnbRank = CurrentScore.DnBRank.Value;

                MetadataServices metadataServices = new MetadataServices();

                string tempRank = metadataServices.GetPickListValueFromKey(CurrentScore.GetType().Name, "DnBRank", dnbRank);
                if (!int.TryParse(tempRank, out dnbRank))
                {
                    dnbRank = 0;
                }
            }            

            switch (dnbRank)
            {
                case 1:
                    {
                        CurrentMaxCredit.RecomandedMaxCredit =
                            Convert.ToInt32(RecomendedCredit.CREDIT1) * SicFactor.DPTScoreFactor * 1000;
                    }
                    break;
                case 2:
                    {
                        CurrentMaxCredit.RecomandedMaxCredit =
                            Convert.ToInt32(RecomendedCredit.CREDIT2) * SicFactor.DPTScoreFactor * 1000;
                    }
                    break;
                case 0: // in case of no DnBRank
                case 3:
                    {
                        CurrentMaxCredit.RecomandedMaxCredit =
                            Convert.ToInt32(RecomendedCredit.CREDIT3) * SicFactor.DPTScoreFactor * 1000;
                    }
                    break;                
                default:
                    break;
            }
        }

        /// <summary>
        /// In Case Score is at most 23
        /// </summary>        
        public static void SetBasicMaxCreditB(MaxCredit CurrentMaxCredit, CompanyScore CurrentScore, ScoreModelDefinition SicFactor)
        {
            MetadataServices metadataServices = new MetadataServices();

            // get the credit
            CurrentMaxCredit.RecomandedMaxCredit = CurrentMaxCredit.RecomandedMaxCredit / SicFactor.DPTScoreFactor;

            // calcualte Credit
            if (CurrentMaxCredit.RecomandedMaxCredit.HasValue)
            {                
                double tempRecomandedMaxCredit = CurrentMaxCredit.RecomandedMaxCredit.Value;
                double tempScore = CurrentScore.Score.Value;
                double tempDPTScore = SicFactor.DPTScore;
                double? temp = tempRecomandedMaxCredit * (tempScore / tempDPTScore) * 0.33;               

                //check if dnb rank of company is MD
                int MDKey = metadataServices.GetPickListKeyFromValue("CompanyScore", "DnBRank", "MD");
                if (CurrentScore.DnBRank == MDKey && temp > 10000)
                {
                    CurrentMaxCredit.RecomandedMaxCredit = 10000 * SicFactor.DPTScoreFactor;
                }
                else
                {
                    CurrentMaxCredit.RecomandedMaxCredit = Convert.ToInt32(temp.Value);
                }
            }
        }

        /// <summary>
        /// In Case Score is more then 23
        /// </summary>   
        public static void SetBasicMaxCreditC(MaxCredit CurrentMaxCredit, CompanyScore CurrentScore, ScoreModelDefinition SicFactor)
        {
            MetadataServices metadataServices = new MetadataServices();
            
            // calcualte Credit
            if (CurrentMaxCredit.RecomandedMaxCredit.HasValue)
            {
                //check if dnb rank of company is MD
                int MDKey = metadataServices.GetPickListKeyFromValue("CompanyScore", "DnBRank", "MD");
                if (CurrentScore.DnBRank == MDKey && CurrentMaxCredit.RecomandedMaxCredit.Value > 10000)
                {
                    CurrentMaxCredit.RecomandedMaxCredit = 10000 * SicFactor.DPTScoreFactor;
                }                
            }
        }

        public static void CalculateTempMaxCredit(MaxCredit CurrentMaxCredit, CompanyScore CurrentScore, CompanyScoreStatistics CompScoreStatistics)
        {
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
                    throw new Exception("IlogMaxCreditServices.CalculateTempMaxCredit() - The table ScoreModelDefinition is not loaded to Cache, Cant continue");
                }
            }

            if (ListMCdefinition == null)
            {
                ListMCdefinition = new List<MaxCreditDefinition>();

                if (cache.Contains(NIHUL_HAMLAZTAT_ASHRAI))
                {
                    ListMCdefinition = (cache[NIHUL_HAMLAZTAT_ASHRAI] as IEnumerable<MaxCreditDefinition>).ToList<MaxCreditDefinition>();
                }
                else
                {
                    throw new Exception("IlogMaxCreditServices.CalculateTempMaxCredit() - The table MaxCreditDefinition is not loaded to Cache, Cant continue");
                }
            }

            if (ListAvgTurnoverSic == null)
            {
                ListAvgTurnoverSic = new List<AvgTurnoverForSic>();

                if (cache.Contains(AVGTURNOVERFORSIC))
                {
                    ListAvgTurnoverSic = (cache[AVGTURNOVERFORSIC] as IEnumerable<AvgTurnoverForSic>).ToList<AvgTurnoverForSic>();
                }
                else
                {
                    throw new Exception("IlogMaxCreditServices.CalculateTempMaxCredit() - The table AvgTurnoverForSic is not loaded to Cache, Cant continue");
                }
            }

            #endregion

            int dnbRank = 0;
            int Digits4SicNumber = 0;
            int AvgTurnover = 0;
            Guid tempCategorID = Guid.Empty;

            if (CompScoreStatistics != null && CompScoreStatistics.SicCode4Digits != null && CompScoreStatistics.SicCode4Digits != "0")
            {
                Digits4SicNumber = Convert.ToInt32(CompScoreStatistics.SicCode4Digits);
            }

            if (CurrentScore != null && CurrentScore.DnBRank.HasValue)
            {
                dnbRank = CurrentScore.DnBRank.Value;
            }

            ScoreModelDefinition tempRow = ListSMdefinition.Where(item => Convert.ToInt32(item.SicFrom) <= Digits4SicNumber &&
                                                               Convert.ToInt32(item.SicTo) >= Digits4SicNumber).FirstOrDefault();
            if (tempRow != null)
            {
                tempCategorID = tempRow.ID;
            }

            AvgTurnoverForSic tempAvg = ListAvgTurnoverSic.Where(item => item.SicCode == CompScoreStatistics.SicCode4Digits).FirstOrDefault();
            if (tempAvg != null)
            {
                AvgTurnover = Convert.ToInt32(tempAvg.AvgTurnover * 1000);

                MaxCreditDefinition tempMCRow = ListMCdefinition.Where(item => item.ScoreModelDefinitionID == tempCategorID &&
                                                                   item.TurnoverSumFrom <= AvgTurnover &&
                                                                   item.TurnoverSumTo >= AvgTurnover).FirstOrDefault();
                if (tempMCRow != null)
                {
                    MetadataServices metadataServices = new MetadataServices();

                    string tempRank = metadataServices.GetPickListValueFromKey(CurrentScore.GetType().Name, "DnBRank", dnbRank);
                    if (!int.TryParse(tempRank, out dnbRank))
                    {
                        dnbRank = 0;
                    }

                    switch (dnbRank)
                    {
                        case 1:
                            {
                                CurrentMaxCredit.MaxCreditCalculated = Convert.ToInt32(tempMCRow.CREDIT1.Value);
                            }
                            break;
                        case 2:
                            {
                                CurrentMaxCredit.MaxCreditCalculated = Convert.ToInt32(tempMCRow.CREDIT2.Value);
                            }
                            break;
                        case 3:
                            {
                                CurrentMaxCredit.MaxCreditCalculated = Convert.ToInt32(tempMCRow.CREDIT3.Value);
                            }
                            break;
                        default:
                            {
                                if (dnbRank != 4)
                                {
                                    CurrentMaxCredit.RecomandedMaxCredit = Convert.ToInt32(80 * tempMCRow.CREDIT3.Value / 100);
                                }
                            }
                            break;
                    }
                }
            }
            else
            {
                CurrentMaxCredit.MaxCreditCalculated = 0;
            }
        }

        public static bool IsRankMDandCreditMoreThen10000(MaxCredit CurrentMaxCredit, CompanyScore CurrentScore)
        {
            MetadataServices metadataServices = new MetadataServices();
            //check if dnb rank of company is MD
            int MDKey = metadataServices.GetPickListKeyFromValue("CompanyScore", "DnBRank", "MD");
            if (CurrentMaxCredit.RecomandedMaxCredit > 10000 && CurrentScore.DnBRank == MDKey)
            {
                return true;
            }
            else
            {
                return false;
            }
        }

        public static bool IsMCrelationSmallerThen10Percent(MaxCredit CurrentMaxCredit)
        {
            if (CurrentMaxCredit.MaxCreditCalculated != 0)
            {
                double tempValue = CurrentMaxCredit.RecomandedMaxCredit.Value * 100 / CurrentMaxCredit.MaxCreditCalculated;
                if (tempValue < 10)
                {
                    return true;
                }
                else
                {
                    return false;
                }
            }
            else
            {
                return true;
            }
        }

        public static string TheDnbRankIs(CompanyScore CurrentScore)
        {
            string Key = string.Empty;
            if (CurrentScore.DnBRank.HasValue)
            {
                MetadataServices metadataServices = new MetadataServices();
                Key = metadataServices.GetPickListValueFromKey("CompanyScore", "DnBRank", CurrentScore.DnBRank.Value);            
            }
            return Key;
        }

        public static bool IsMCtoTurnoverSmallerThen10Percent(MaxCredit CurrentMaxCredit, CompanyScoreStatistics CompScoreStatistics)
        {
            double tempMC = CurrentMaxCredit.RecomandedMaxCredit.Value;
            double turover = CompScoreStatistics.TurnoversSumLast3Years.Value * 1000;
            double relation = CompScoreStatistics.TurnoversSumLast3Years.Value / tempMC * 100;
            if (relation < 10)
            {
                return true;
            }
            else
            {
                return false;
            }            
        }

        public static void SetMCtoTurnoverX10(MaxCredit CurrentMaxCredit, CompanyScoreStatistics CompScoreStatistics)
        {
            double temp = CompScoreStatistics.TurnoversSumLast3Years.Value * 1.1*1000;
            CurrentMaxCredit.RecomandedMaxCredit = Convert.ToInt32(temp);
        }
    }
}