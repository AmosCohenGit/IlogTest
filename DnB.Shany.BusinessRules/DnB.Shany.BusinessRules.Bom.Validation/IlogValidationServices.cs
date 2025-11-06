using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DnB.Shany.Common;

namespace DnB.Shany.BusinessRules.Bom.Validation
{
    public class IlogValidationServices
    {
        //public static bool IsThereDeviationMoreThen20InTurnover(int EstimatedSum, int CalculatedSum)
        public static bool IsThereDeviationMoreThen20InTurnover(DnB.Shany.Application.BusinessEntities.Turnovers CurrentTurnover)
        {
            bool DeviationExists = false;

            if (CurrentTurnover != null && CurrentTurnover.Company != null)
            {
                if (CurrentTurnover.Company.EstimatedTurnover.HasValue)
                {
                    double EstimatedSum = CurrentTurnover.Company.EstimatedTurnover.Value;
                    double CalculatedSum = CurrentTurnover.CalculatedSum;

                    double percent = CalculatedSum * 100 / EstimatedSum;

                    percent = percent - 100;
                    percent = Math.Abs(percent);
                    if (percent > 20)
                        DeviationExists = true;

                }
                else
                {
                    Logger.Log(string.Format("No Estimated Turnover to Current Company {0}", CurrentTurnover.Company.Name),
                        0, Logger.LogCategories.Business, null, null);
                }

                return DeviationExists;
            }
            else
            {
                return DeviationExists;
            }
        }

        public static bool Before(string startYear, string endYear)
        {
            int startYearNumber;
            int endYearNumber;

            if (int.TryParse(startYear, out startYearNumber) && int.TryParse(endYear, out endYearNumber))
            {
                return (startYearNumber < endYearNumber);
            }

            return false;
        }
    }
}
