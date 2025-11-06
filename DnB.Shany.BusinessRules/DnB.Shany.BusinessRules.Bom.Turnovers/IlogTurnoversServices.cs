using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.Core.Metadata;
using DnB.Shany.Data.Extentions;
using System.Data.Objects.DataClasses;

namespace DnB.Shany.BusinessRules.Bom.Turnovers
{
    public static class IlogTurnoversServices
    {
        //public static long CalcEstimatedTurnoverSalesSum(double AverageTurnoverForSic, int EmployeeAmount)
        public static void CalcEstimatedTurnoverSalesSum(Company CurrentCompany, double AverageTurnoverForSic)
        {
            int EmployeeAmount = CurrentCompany.PrimaryEmpoyeesStatistic.EmployeeAmount.Value;
            int n = Convert.ToInt32(AverageTurnoverForSic * 1000 * EmployeeAmount);
            long result = 0;
            long mm = 0;
            int i = n.ToString().Length;

            if (n < 50000)
            {
                result = 50000;
            }
            else if (i == 5)
            {
                double m = n / Math.Pow(10, i);
                mm = Convert.ToInt64(Math.Round(m, 1 - (Convert.ToInt32(m))));
                result = Convert.ToInt32(mm * Math.Pow(10, i));
            }
            else if (i == 6)
            {
                double m1 = n / Math.Pow(10, i - 1);
                double mm1 = 0;
                if (n <= 200000)
                {
                    int converted = Convert.ToInt32(m1);
                    if (converted == 2)
                    {
                        result = Convert.ToInt32(converted * Math.Pow(10, i - 1));
                    }
                    else
                    {
                        mm1 = Math.Round(m1, 1 - converted);
                        if (mm1 == 1 && Math.Round(m1, 5) > 1)
                            mm1 = 1.5;
                        result = Convert.ToInt32(mm1 * Math.Pow(10, i - 1));
                    }
                }
                else
                {
                    result = Round(n, i);
                }
            }
            else if (i == 7)
            {
                result = Round(n, i);
            }
            else if (i == 8 && n <= 50000000)
            {
                double r = n / Math.Pow(10, i - 1);
                long div = 0;
                long rem = 0;
                double remZero = 0;
                if (r.ToString().Length > 2)
                    remZero = int.Parse(r.ToString().Substring(2, r.ToString().Length - 2));

                remZero = remZero * Math.Pow(10, i - 1 - remZero.ToString().Length);
                double g = remZero / Math.Pow(10, i - 2);
                if (g < 9)
                {
                    g = Math.Ceiling(g);
                    div = Math.DivRem(Convert.ToInt64(n), 10000000, out rem);
                    r = Convert.ToDouble(string.Format("{0}.{1}", div, g));
                    r = r * Math.Pow(10, i - 1);
                    result = Convert.ToInt32(r);
                }
                else
                {
                    div = Math.DivRem(n, 10000000, out rem);
                    div++;
                    div = div * Convert.ToInt32(Math.Pow(10, i - 1));
                    result = Convert.ToInt32(div);
                }
            }
            else if (i == 8 || (i == 9 && n > 500000000))
            {
                double f = n / Math.Pow(10, i - 1);
                int rem = 0;
                int calcRem = 0;
                int remZero = 0;

                if (f.ToString().Length > 2)
                    remZero = int.Parse(f.ToString().Substring(2, f.ToString().Length - 2));

                double ff = Math.Round(f, 1);
                int nn = Convert.ToInt32(ff * 10);
                int div = Math.DivRem(nn, 10, out rem);
                int ii = f.CompareTo(div);

                switch (rem)
                {
                    case 0:
                        if (remZero > 0 && ii >= 0) calcRem = 5;
                        break;
                    case 1:
                    case 2:
                    case 3:
                    case 4:
                        calcRem = 5;
                        break;
                    default:
                        div++;
                        calcRem = 0;
                        break;
                }
                f = Convert.ToDouble(string.Format("{0}.{1}", div, calcRem));
                result = Convert.ToInt32(f * Math.Pow(10, i - 1));
            }
            else if (i == 9 && n <= 500000000 || (i > 9 && i <= 11))
            {
                long f = n / Convert.ToInt64(Math.Pow(10, i - 1));
                long rem = 0;
                long div = Math.DivRem(n, Convert.ToInt64(Math.Pow(10, i - 2)), out rem);
                f = Convert.ToInt32(n.ToString().Remove(2));
                if (rem != 0)
                {
                    f++;
                }
                result = f * Convert.ToInt64(Math.Pow(10, i - 2));
            }
            else if (i > 11)
            {
                int t = i - 9;
                long rem = 0;
                long div = Math.DivRem(n, Convert.ToInt64(Math.Pow(10, i - t)), out rem);
                int remLength = rem.ToString().Length;
                double remb = rem / Math.Pow(10, remLength - 1);
                if (remb >= 9)
                {
                    div++;
                    result = div * Convert.ToInt64(Math.Pow(10, i - t));
                }
                else
                {
                    remb = Math.Ceiling(remb);
                    int temp = Convert.ToInt32(remb);
                    remb = Convert.ToDouble(string.Format("{0}.{1}", div, temp));
                    result = Convert.ToInt64(remb * Math.Pow(10, i - t));
                }

            }

            CurrentCompany.EstimatedTurnover = result;
            CurrentCompany.EstimatedTurnoverDate = DateTime.Now;
            //return result;
        }

        private static int Round(int n, int i)
        {
            double f = n / Math.Pow(10, i - 1);
            f = Math.Ceiling(f);
            return Convert.ToInt32(f * Math.Pow(10, i - 1));
        }

        ////////////public static bool IsThereDeviationMoreThen20InTurnover(int EstimatedSum, int CalculatedSum)
        //////////public static bool IsThereDeviationMoreThen20InTurnover(DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        //////////{
        //////////    bool DeviationExists = false;

        //////////    if (CurrentTurnover != null && CurrentTurnover.Company != null)
        //////////    {
        //////////        double EstimatedSum = CurrentTurnover.Company.EstimatedTurnover.Value;
        //////////        double CalculatedSum = CurrentTurnover.CalculatedSum;

        //////////        double percent = CalculatedSum * 100 / EstimatedSum;

        //////////        percent = percent - 100;
        //////////        percent = Math.Abs(percent);
        //////////        if (percent > 20)
        //////////            DeviationExists = true;

        //////////        return DeviationExists;
        //////////    }
        //////////    else
        //////////    {
        //////////        return DeviationExists;
        //////////    }
        //////////}

        #region Validations For 40% Deviation check

        public static bool IsThereAnotherturoverFromSameYearRecordAndType(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;

            if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            {
                List<DnB.Shany.Application.BusinessEntities.Turnovers> list = company.Turnovers.ToList();

                var TurnoverList = from turnover in list
                                   where turnover.RecordType == CurrentTurnover.RecordType
                                   && turnover.TurnoverType == CurrentTurnover.TurnoverType
                                   && turnover.TurnoverYear == CurrentTurnover.TurnoverYear
                                   && turnover.Deleted == false
                                   select turnover;

                if (TurnoverList.Count() > 0)
                {
                    replay = true;
                    company.Turnovers.Clear();
                    foreach (var item in TurnoverList)
                    {
                        company.Turnovers.Add(item);
                    }
                }
            }

            return replay;
        }

        public static bool IsThereAnotherturoverFromSameRecordAndType(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;

            if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            {
                List<DnB.Shany.Application.BusinessEntities.Turnovers> list = company.Turnovers.ToList();
                var TurnoverList = from turnover in list
                                   where turnover.RecordType == CurrentTurnover.RecordType
                                   && turnover.TurnoverType == CurrentTurnover.TurnoverType
                                   && turnover.TurnoverYear < CurrentTurnover.TurnoverYear
                                   && turnover.Deleted == false
                                   select turnover;

                if (TurnoverList.Count() > 0)
                {
                    replay = true;
                    company.Turnovers.Clear();
                    foreach (var item in TurnoverList)
                    {
                        company.Turnovers.Add(item);
                    }
                }
            }

            return replay;
        }

        public static bool IsThereTuroverWithPeriodYear(Company company)
        {
            bool replay = false;

            if (company != null && company.Turnovers != null && company.Turnovers.Count > 0)
            {
                if (company.Turnovers.Select(item => item.Period == 1 && item.Deleted == false).Count() > 0)
                {
                    replay = true;
                }
            }

            return replay;
        }

        public static bool IsThereTuroverWithPeriodNotYear(Company company)
        {
            bool replay = false;

            if (company != null && company.Turnovers != null && company.Turnovers.Count > 0)
            {
                if (company.Turnovers.Select(item => item.Period != 1 && item.Deleted == false).Count() > 1)
                {
                    replay = true;
                }
            }

            return replay;
        }

        public static bool CheckDeviationForResultB(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;
            bool increase = false; // which is decrease

            if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            {
                DnB.Shany.Application.BusinessEntities.Turnovers compareTo = company.Turnovers.FirstOrDefault();
                double turnover = compareTo.TurnoverSum / 4;

                double percent = CurrentTurnover.TurnoverSum * 100 / turnover;
                percent = percent - 100;

                if (percent > 0)
                    increase = true;

                percent = Math.Abs(percent);
                if (percent > 40)
                {
                    replay = true;
                }

            }

            return replay;
        }

        public static bool CheckDeviationForResultC(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;
            bool increase = false; // which is decrease

            if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            {
                DnB.Shany.Application.BusinessEntities.Turnovers compareTo = company.Turnovers.Where(it=>it.Period ==1).OrderByDescending(it=>it.TurnoverYear).FirstOrDefault();
                if (compareTo != null)
                {
                    double percent = CurrentTurnover.TurnoverSum * 100 / compareTo.TurnoverSum;
                    percent = percent - 100;

                    if (percent > 0)
                        increase = true;

                    percent = Math.Abs(percent);
                    if (percent > 40)
                    {
                        replay = true;
                    }
                }
            }

            return replay;
        }

        public static bool CheckDeviationForResultD(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;
            bool increase = false; // which is decrease

            if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            {
                double sumOtrunovers = 0;
                double avg = 0;

                foreach (DnB.Shany.Application.BusinessEntities.Turnovers item in company.Turnovers)
                {
                    sumOtrunovers = sumOtrunovers + item.TurnoverSum;
                }

                avg = sumOtrunovers / company.Turnovers.Count;

                double percent = CurrentTurnover.TurnoverSum * 100 / avg;
                percent = percent - 100;

                if (percent > 0)
                    increase = true;

                percent = Math.Abs(percent);
                if (percent > 40)
                {
                    replay = true;
                }


            }

            return replay;
        }
        #endregion

        #region NewsItem

        //NewsItem would be published if this method returns false
        public static bool AnotherTurnoverWithPeriodYearFromSameYearOrAbove(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = true;

            if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            {
                if (company.Turnovers.Select(item => item.Period == 1 &&
                                             item.RecordType == 1 &&
                                             item.TurnoverYear >= CurrentTurnover.TurnoverYear).Count() > 0)
                {
                    replay = false;
                }
            }
            return replay;
        }

        // condition 1
        //public static bool AnotherTurnoverFromSameYearOrBeforeWithSameType(Company company, Turnovers CurrentTurnover)
        public static bool AnotherTurnoverFromYearBeforeWithSameType(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;

            if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            {
                DnB.Shany.Application.BusinessEntities.Turnovers t = company.Turnovers.Where(item => item.TurnoverYear == CurrentTurnover.TurnoverYear - 1 &&
                                                    item.RecordType == 1 && item.TurnoverType == CurrentTurnover.TurnoverType
                                                    && item.Deleted == false).FirstOrDefault();
                //int condition1 = company.Turnovers.Where(item => item.TurnoverYear == CurrentTurnover.TurnoverYear-1 &&
                //                                    item.RecordType == 1 && item.TurnoverType == CurrentTurnover.TurnoverType
                //                                    && item.Deleted == false).Count();

                //if (condition1 > 0)
                if (t != null)
                {
                    company.Turnovers.Clear();
                    company.Turnovers.Add(t);
                    replay = true;
                }
            }

            return replay;
        }

        // condition 2 - old
        public static bool AnotherTurnoverAndForecastFromSameYear(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;

            //if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            //{                
            //    int condition1 = company.Turnovers.Where(item => item.TurnoverYear == CurrentTurnover.TurnoverYear &&
            //                                        item.RecordType == 1).Count();

            //    int condition2 = company.Turnovers.Where(item => item.TurnoverYear == CurrentTurnover.TurnoverYear &&
            //                                        item.RecordType == 2).Count();

            //    if (condition1 > 0 && condition2 > 0)
            //    {
            //        replay = true;
            //    }
            //}

            return replay;
        }

        // condition 2 
        public static bool ForecastFromSameYear(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;

            if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            {
                DnB.Shany.Application.BusinessEntities.Turnovers t = company.Turnovers.Where(item => item.TurnoverYear == CurrentTurnover.TurnoverYear &&
                                                        item.Period == 1 &&
                                                        item.RecordType == 2
                                                        && item.Deleted == false).FirstOrDefault();
                //int condition = company.Turnovers.Where(item => item.TurnoverYear == CurrentTurnover.TurnoverYear &&
                //                                        item.Period == 1 &&
                //                                        item.RecordType == 2
                //                                        && item.Deleted == false).Count();

                //if (condition > 0)
                if (t != null)
                {
                    company.Turnovers.Clear();
                    company.Turnovers.Add(t);
                    replay = true;
                }
            }

            return replay;
        }

        // condition 3 - old
        public static bool AnotherTurnoverFromCurrentAndFormerYearDifferentType(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;

            //int i1 = company.Turnovers.Where(item => (item.TurnoverYear == CurrentTurnover.TurnoverYear &&
            //                                         item.TurnoverType == CurrentTurnover.TurnoverType &&
            //                                         item.RecordType == CurrentTurnover.RecordType)).Count();

            //int i2 = company.Turnovers.Where(item => (item.TurnoverYear < CurrentTurnover.TurnoverYear &&
            //                                         item.TurnoverType == CurrentTurnover.TurnoverType &&
            //                                         item.RecordType == CurrentTurnover.RecordType                                                                                                          
            //                                         )).Count();


            //int i3 = company.Turnovers.Where(item => (item.TurnoverYear < CurrentTurnover.TurnoverYear &&
            //                                         item.TurnoverType != CurrentTurnover.TurnoverType &&
            //                                         item.RecordType == CurrentTurnover.RecordType                                                                                                         
            //                                         )).Count();


            //if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            //{
            //    if (i1>0  && i2==0 && i3>0)
            //    {
            //        replay = true;
            //    }
            //}

            return replay;
        }

        // condition 3
        public static bool AnotherTurnoverFromFormerYearDifferentType(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;

            if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            {
                DnB.Shany.Application.BusinessEntities.Turnovers t = company.Turnovers.Where(item => item.TurnoverYear == CurrentTurnover.TurnoverYear - 1 &&
                                                        item.Period == 1 && item.RecordType == 1 &&
                                                        item.TurnoverType != CurrentTurnover.TurnoverType
                                                        && item.Deleted == false).FirstOrDefault();
                //int condition = company.Turnovers.Where(item => item.TurnoverYear == CurrentTurnover.TurnoverYear - 1  &&
                //                                        item.Period == 1 && item.RecordType == 1 &&
                //                                        item.TurnoverType != CurrentTurnover.TurnoverType
                //                                        && item.Deleted == false).Count();
                //if (condition > 0)
                if (t != null)
                {
                    company.Turnovers.Clear();
                    company.Turnovers.Add(t);
                    replay = true;
                }
            }

            return replay;
        }

        // condition 4 - old
        public static bool AnotherTurnoverFromCurrentYearOnly(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;

            //if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            //{                
            //    int condition1 = company.Turnovers.Where(item => item.TurnoverYear == CurrentTurnover.TurnoverYear &&
            //                                        item.RecordType == 1).Count();

            //    int condition2 = company.Turnovers.Where(item => item.TurnoverYear != CurrentTurnover.TurnoverYear &&
            //                                       item.RecordType == 1).Count();

            //    if (condition1 > 0 && condition2 > 0)
            //    {
            //        replay = true;
            //    }
            //}

            return replay;
        }

        // condition 5 - for Forecasts only
        public static bool ForeCastWithNoTurnoverFromSameYearOrAbove(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;

            if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            {
                if (company.Turnovers.Where(item => item.RecordType == 1 && item.Period == 1 &&
                                           item.TurnoverYear >= CurrentTurnover.TurnoverYear
                                           && item.Deleted == false).Count() == 0)
                {
                    DnB.Shany.Application.BusinessEntities.Turnovers t = company.Turnovers.Where(item => item.RecordType == 1 && item.Period == 1 &&
                        item.TurnoverYear == CurrentTurnover.TurnoverYear - 1
                        && item.Deleted == false).FirstOrDefault();
                    //if (company.Turnovers.Where(item => item.RecordType == 1 && item.Period == 1 &&
                    //    item.TurnoverYear == CurrentTurnover.TurnoverYear - 1
                    //    && item.Deleted == false).Count() > 0)
                    if (t != null)
                    {
                        company.Turnovers.Clear();
                        company.Turnovers.Add(t);
                        replay = true;
                    }
                }
            }

            return replay;
        }

        // condition 6 - for Forecasts only
        public static bool ForeCastFromFormerYearNoTurnovers(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;

            if (ForeCastFromFormerYearExists(company, CurrentTurnover) &&
                NoTurnoversExists(company, CurrentTurnover))
            {
                replay = true;
            }

            return replay;
        }

        // condition 6 - for Forecasts only -- should be Private
        public static bool ForeCastFromFormerYearExists(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;

            if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            {
                DnB.Shany.Application.BusinessEntities.Turnovers t = company.Turnovers.Where(item => item.TurnoverYear == CurrentTurnover.TurnoverYear - 1
                                            && item.Period == 1
                                            && item.RecordType == 2
                                            && item.Deleted == false).FirstOrDefault();
                //if (company.Turnovers.Where(item => item.TurnoverYear == CurrentTurnover.TurnoverYear-1
                //                            && item.Period == 1 
                //                            && item.RecordType==2
                //                            && item.Deleted == false).Count() > 0)
                if (t != null)
                {
                    company.Turnovers.Clear();
                    company.Turnovers.Add(t);
                    replay = true;
                }
            }

            return replay;
        }

        // Condition 4 + condition 6 
        public static bool NoTurnoversExists(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;

            if (company != null && company.Turnovers == null)
            {
                replay = true;
            } 
            else if (company != null && company.Turnovers != null && company.Turnovers.Count == 0)
            {
                replay = true;
            }
            else if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            {
                if (company.Turnovers.Where(item => item.RecordType == 1 && item.Deleted == false).Count() == 0)
                {
                    replay = true;
                }
            }

            return replay;
        }

        // condition 7 - for Forecasts only
        public static bool NoTurnoversAndNoOtherForecastsExists(Company company, DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool replay = false;

            if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && CurrentTurnover != null)
            {
                if (NoTurnoversExists(company, CurrentTurnover) &&
                    !ForeCastFromFormerYearExists(company, CurrentTurnover))
                {
                    replay = true;
                }
            }

            return replay;
        }

        public static int CheckForGrowthReduction(Company company, DnB.Shany.Application.BusinessEntities.Turnovers After)
        {
            int ChangeNature = 0;
            double percent = 0;
            if (company != null && company.Turnovers != null && company.Turnovers.Count > 0 && After != null)
            {
                DnB.Shany.Application.BusinessEntities.Turnovers found = company.Turnovers.First();
                percent = After.CalculatedSum * 100 / found.CalculatedSum;

                if (found.CalculatedSum == After.CalculatedSum)
                {
                    ChangeNature = 3; // אין שינוי
                }

                else if (After.CalculatedSum > found.CalculatedSum)
                {
                    percent = percent - 100;
                    ChangeNature = percent > 10 ? 1 : 3;         // גידול           
                }
                else
                {
                    percent = Math.Abs(percent - 100);
                    ChangeNature = percent > 10 ? 2 : 3;      // קיטון 
                }
            }

            return ChangeNature;
        }

        #endregion



    }
}
