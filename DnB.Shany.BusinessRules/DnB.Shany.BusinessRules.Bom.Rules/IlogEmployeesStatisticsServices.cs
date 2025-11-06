using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DnB.Shany.Application.BusinessEntities;

namespace DnB.Shany.BusinessRules.Bom.Rules
{
    public class IlogEmployeesStatisticsServices
    {
        /// <summary>
        /// check if the difference between the total emloyees numbers is bigger then the percentage
        /// </summary>
        /// <param name="before"></param>
        /// <param name="after"></param>
        /// <param name="percentage"></param>
        /// <returns></returns>
        public static bool IsTotalEmplyeesStatisticChangeBiggerThenPercentage(int before, int after, double percentage)
        {
            bool rtn = false;


            if (before  > 0   && after == 0)
                return true;

            if (after > 0)
            {
                double percent = before * 100 / after;

                percent = percent - 100;
                percent = Math.Abs(percent);

                if (percent >= percentage)
                    rtn = true;
            }

            return rtn;
        }
    }
}
