using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.Core.Security;
using DnB.Shany.Core.BusinessEntities;
using DnB.Shany.Core.BusinessLogic;
using DnB.Shany.Core.BusinessEntities.QueryService;
using System.Data.Objects.DataClasses;
using DnB.Shany.Common;
using System.Text.RegularExpressions;
using DnB.Shany.Core.Metadata;
using DnB.Shany.BusinessRules.IlogExtentions;

namespace DnB.Shany.BusinessRules.Bom.CourtHouse
{
    public static class ILogCaseServices
    {
        #region Alerts
        ///// <summary>
        ///// This method returns if a Case has up to 2 Case Sides
        ///// </summary>
        ///// <param name="CourtCase"></param>
        ///// <returns></returns>
        //public static bool DoesCaseHave2CaseSideOrLess(CourtCase CourtCase)
        //{
        //    Logger.Log("Enter - DnB.Shany.Application.BusinessLogic.DoesCaseHave2CaseSideOrLess", 0, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

        //    try
        //    {
        //        //List<EntityObject> list = entityService.Query(query, true);
        //        //if (list.Count <= 2)
        //        if (CourtCase.CaseSide.Count <= 2)
        //            return true;
        //        else
        //            return false;
        //    }
        //    catch (Exception ex)
        //    {
        //        List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
        //        list.Add(new KeyValuePair<string, object>("CourtCase.ID", CourtCase.ID.ToString()));
        //        list.Add(new KeyValuePair<string, object>("CourtCase.CaseNumber", CourtCase.CaseNumber));
        //        list.Add(new KeyValuePair<string, object>("CourtCase.Name", CourtCase.Name));
        //        Logger.Log(string.Format(Errors.Error_5401017, "DoesCaseHave2CaseSideOrLess") + " - " + ex.Message, 5401017, Logger.LogCategories.Business, ex, list);
        //        throw;
        //    }
        //}

        ///// <summary>
        ///// This method updates the Alert entity with relevant data
        ///// </summary>
        ///// <param name="alertToCreate"></param>
        ///// <param name="Sum"></param>
        ///// <param name="CourtCase"></param>
        //public static void CreatNewAlert(Alert alertToCreate, int Sum, CourtCase CourtCase)
        //{
        //    Logger.Log("Enter - DnB.Shany.Application.BusinessLogic.CreatNewAlert", 0, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

        //    try
        //    {
        //        Logger.Log("Get user ID for Alert Entity", 0, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

        //        DnB.Shany.Core.Security.ShanyUserServices userSvc = new DnB.Shany.Core.Security.ShanyUserServices();
        //        ShanyUser user = userSvc.GetUser();

        //        alertToCreate.ID = Guid.NewGuid();
        //        alertToCreate.Name = CourtCase.Name;
        //        alertToCreate.CreationDate = DateTime.Today;
        //        alertToCreate.CreatedBy = user.ID;
        //        alertToCreate.UpdateDate = DateTime.Today;
        //        alertToCreate.UpdatedBy = user.ID;
        //        alertToCreate.Deleted = false;
        //        alertToCreate.IsPending = false;

        //        alertToCreate.AlertDate = DateTime.Today;
        //        alertToCreate.AlertStatus = 1; // לטיפול 

        //        if (Sum <= 1999 || Sum > 100000)
        //        {
        //            alertToCreate.AlertSumShow = 3;
        //        }
        //        else if (Sum >= 2000 && Sum <= 19999)
        //        {
        //            alertToCreate.AlertSumShow = 1;
        //        }
        //        else
        //        {
        //            alertToCreate.AlertSumShow = 2;
        //        }

        //        Logger.Log("Leave - DnB.Shany.Application.BusinessLogic.CreatNewAlert", 0, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
        //    }
        //    catch (Exception ex)
        //    {
        //        List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
        //        list.Add(new KeyValuePair<string, object>("CourtCase.ID", CourtCase.ID.ToString()));
        //        list.Add(new KeyValuePair<string, object>("CourtCase.CaseNumber", CourtCase.CaseNumber));
        //        list.Add(new KeyValuePair<string, object>("CourtCase.Name", CourtCase.Name));
        //        Logger.Log(string.Format(Errors.Error_5401017, "CreatNewAlert") + " - " + ex.Message, 5401017, Logger.LogCategories.Business, ex, list);
        //        throw;
        //    }
        //}

        ///// <summary>
        ///// This method check if a company has a delayed payment 
        ///// provider report in the last year
        ///// </summary>
        ///// <param name="company"></param>
        ///// <returns></returns>
        //public static bool CheckAProviderReportForCompany(Company company)
        //{
        //    ShanyUserServices security = new ShanyUserServices();
        //    ShanyUser currentUser = security.GetUser();
        //    EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot)
        //    {
        //        UserID = currentUser.ID
        //    };
        //    Guid CompanyID = company.ID;
        //    EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

        //    Query query = new Query
        //    {
        //        EntityType = typeof(DelayAndAccuracyReport).Name,
        //        Skip = 0,
        //        Take = 20,
        //        Filter = new Condition
        //        {
        //            Field = "CompanyID",
        //            ConditionType = ConditionType.And,
        //            Operator = QueryOperator.Equal,
        //            Value = CompanyID.ToString()

        //        }
        //    };
        //    query.Filter.Conditions = new List<Condition>();
        //    query.Filter.Conditions.Add(new Condition
        //    {
        //        Field = "PaymentExecution",
        //        ConditionType = ConditionType.And,
        //        Operator = QueryOperator.Equal,
        //        Value = "1"
        //    }
        //    );

        //    List<EntityObject> list = entityService.Query(query, true);
        //    if (list.Count == 0)
        //    {
        //        return false; // no report
        //    }
        //    else // check the dates
        //    {
        //        IEnumerable<DelayAndAccuracyReport> providerReportList = list.Cast<DelayAndAccuracyReport>();
        //        IEnumerable<DelayAndAccuracyReport> result;
        //        result = providerReportList.Where(pr => pr.CreationDate <= DateTime.Today.Date.AddDays(-365)); // in the last year
        //        if (result.Count() > 0)
        //        {
        //            return true;
        //        }
        //        else
        //        {
        //            return false;
        //        }

        //    }
        //}
        #endregion
        private static string _type {get;set;}
        
        public static string GetCourtCaseType(string CaseName)
        {
            try
            {
                string type = string.Empty;

                if (CaseName.Trim() != string.Empty)
                {
                    type = CaseName;

                    //type = Regex.Replace(type, @"[^A-Z]+", String.Empty);

                    //remove - or " "
                    type = type.Replace(" ", string.Empty).Replace("-", string.Empty).Replace("\"", "''").Trim();

                    ////remove digits
                    type = Regex.Replace(type, @"\d", "");                    
                }

                return type;
            }
            catch (Exception ex)
            {
                return CaseName;
            }
        }
        public static string GetCaseType(string CaseSubject)
        {
            try
            {
               
                if (!string.IsNullOrEmpty(CaseSubject))
                {
                    return Regex.Replace(CaseSubject.Replace(" ", string.Empty).Replace("-", string.Empty).Replace("\"", "''").Trim(), @"\d", "");       
                }

                return string.Empty;
            }
            catch (Exception ex)
            {
                return string.Empty;
            }
        }

        public static bool Prosecutors(string standName )
        {
            try
            {

                if (standName.Trim() != string.Empty)
                {
                    return standName.Trim().Contains("תובע") || standName.Trim().Contains("מבקש") || standName.Trim().Contains("טוע") || standName.Trim().Contains("מאשי") || standName.Trim().Contains("עותר");
                }

                return false;
            }
            catch (Exception ex)
            {
                return false;
            }
        }

    }
}
