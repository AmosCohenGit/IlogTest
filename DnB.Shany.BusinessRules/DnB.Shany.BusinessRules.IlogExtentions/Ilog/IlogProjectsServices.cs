using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace DnB.Shany.BusinessRules.IlogExtentions
{
    public class IlogProjectsServices
    {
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
