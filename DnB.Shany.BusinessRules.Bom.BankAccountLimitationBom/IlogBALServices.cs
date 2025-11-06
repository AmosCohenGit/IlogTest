using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DnB.Shany.Core.BusinessEntities;
using DnB.Shany.Application.BusinessEntities;
using System.Data.Entity;
using DnB.Shany.Common;

namespace DnB.Shany.BusinessRules.Bom.BankAccountLimitation
{
    public class IlogBALServices
    {

        //public static void BlockToExternalSystemsAction(BankAccount bankAccount,
        //                                            ExternalSystems bAExternalSystems,
        //                                            BankAccountLimitationHistory bankAccountLimitationHistory,
        //                                            ExternalSystems bALExternalSystems)
        //{
        //    try
        //    {

        //        #region Validations
        //        if (bankAccount == null)
        //        {
        //            throw new ApplicationException("BlockToExternalSystemsAction - bankAccount has no value");
        //        }
        //        if (bankAccountLimitationHistory == null)
        //        {
        //            throw new ApplicationException("BlockToExternalSystemsAction - bankAccountLimitationHistory has no value");
        //        }
        //        if (bAExternalSystems.CompareTo(default(ExternalSystems)) == 0 || bALExternalSystems.CompareTo(default(ExternalSystems)) == 0)
        //        {
        //            bAExternalSystems = ExternalSystems.Web;
        //        }

        //        #endregion Validations

        //        bankAccount.BlockedExternalSystems = (short)bAExternalSystems;
        //        bankAccountLimitationHistory.BlockedExternalSystems = (short)bALExternalSystems;
        //    }
        //    catch (Exception ex)
        //    {

        //        List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
        //        list.Add(new KeyValuePair<string, object>("bankAccount", bankAccount));
        //        list.Add(new KeyValuePair<string, object>("bAExternalSystems", bAExternalSystems));
        //        list.Add(new KeyValuePair<string, object>("bankAccountLimitationHistory", bankAccountLimitationHistory));
        //        list.Add(new KeyValuePair<string, object>("bALExternalSystems", bALExternalSystems));
        //        Logger.Log("Error occored on BlockToExternalSystemsAction - " + ex.Message, 777, Logger.LogCategories.Business, ex, list);
        //        throw;
        //    }
        //}          
    }
}
