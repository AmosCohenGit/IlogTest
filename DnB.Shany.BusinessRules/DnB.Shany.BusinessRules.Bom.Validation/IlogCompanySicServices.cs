using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.Data.Extentions;
using DnB.Shany.Core.BusinessEntities;

using DnB.Shany.Core.BusinessEntities.QueryService;
using System.Data.Objects.DataClasses;

namespace DnB.Shany.BusinessRules.Bom.Validation
{
    public class IlogCompanySicServices
    {
        #region CompanySic

        // sic1
        public static bool SumOfCompanySicsActivityPercentagesIsMoreThan100(CompanySic companySic)
        {
            if (companySic.Company == null || companySic.Company.CompanySics == null)
            {
                return false;
            }

            decimal percentageSum = 0;

            // calculate the sum of the Company Sics Activity Percentages
            foreach (CompanySic item in companySic.Company.CompanySics)
            {
                if (!item.Deleted && item.ActivityPercentage.HasValue)
                {
                    percentageSum += item.ActivityPercentage.Value;
                }
            }

            return percentageSum > 100;
        }

        // sic2
        public static bool IsSicCodeEqualsTo(CompanySic companySic, string sicCode)
        {
            if (companySic != null && companySic.Sic != null)
            {
                return (companySic.Sic.SicCode.ToString() == sicCode);
            }
            else
            {
                return false;
            }
        }

        // sic 3
        

        // sic5
     

        #endregion CompanySic

        #region CompanyName
        
        //public static bool IsCompanyNameTypeExists(Company company, int typeId, int rank)
        //{
        //    if (company.CompanyNames == null)
        //        return false;
        //    else
        //    {
        //        var res = (from item in company.CompanyNames
        //                   where ((CompanyName)item).Type == typeId
        //                   select item).FirstOrDefault();

        //        if (res != default(CompanyName))
        //        {
        //            ((CompanyName)res).Rank = rank;
        //            return true;
        //        }
        //        else
        //            return false;
        //    }
        //}

        public static bool IsCompanyNameDnBSourceAndCategoryExists(Company company, int dnbSourceId
                                                                    , int categoryId, int rank)
        {
            //#region Get User
            //ShanyUserServices security = new ShanyUserServices();
            //ShanyUser currentUser = security.GetUser();


            //EntitySource source = new EntitySource(EntitySource.SourceTypes.ShanyUser)
            //{
            //    UserID = currentUser.ID
            //};
            //#endregion Get User

            //#region Init EntityService
            //EntityService<ShanyEntities> entityService =
            //    new EntityService<ShanyEntities>(source);
            //#endregion Init EntityService

            //#region Conditions

            //Condition conditionName = new Condition()
            //{
            //    Field = "Company",
            //    ConditionType = ConditionType.And,
            //    Operator = QueryOperator.Equal,
            //    Value = company.ID.ToString()
            //};

            //#endregion Conditions

            //#region Query
            //Query query = new Query
            //{
            //    EntityType = typeof(CompanyName).Name,
            //    Skip = 0,
            //    Take = int.MaxValue,
            //    Filter = conditionName,
            //    OrderBy = "ID",
            //    //EntitiesToInclude = new List<string> { "CompanyName" }
            //};

            //List<EntityObject> list = entityService.Query(query, true);

            //if (list.Count != 1)
            //    throw new ApplicationException(string.Format("IsCompanyNameDnBSourceAndCategoryExists Return {1} results for entity: CompanyName ", list.Count));
            //#endregion Query

            if (company.CompanyNames == null)
                return false;
            else
            {
                var res = (from item in company.CompanyNames
                           where ((CompanyName)item).DnBSource == dnbSourceId
                                    && ((CompanyName)item).Category == categoryId
                           select item).FirstOrDefault();

                if (res != default(CompanyName))
                {
                    ((CompanyName)res).Rank = rank;
                    return true;
                }
                else
                    return false;
            }
        }

        //public static void SetCompanyNameMain(Company company, int rank)
        //{
        //    if (company.CompanyNames == null)
        //        return;
        //    else
        //    {
        //        CompanyName res;
        //        if (rank == -1)
        //        {
        //            DateTime currYear = DateTime.Now.AddYears(-1);

        //            res = (from item in company.CompanyNames
        //                   orderby ((CompanyName)item).Rank
        //                   where ((CompanyName)item).Rank != null && ((CompanyName)item).UpdateDate >= currYear
        //                   select item).FirstOrDefault();
        //        }
        //        else
        //        {
        //            res = (from item in company.CompanyNames
        //                   where ((CompanyName)item).Rank == rank
        //                   select item).FirstOrDefault();
        //        }

        //        if (res != default(CompanyName))
        //        {
        //            company.CompanyNameMain = res;
        //            company.Name = res.Name;
        //        }
        //        else
        //        {
        //            res = company.CompanyNames.First();
        //            company.CompanyNameMain = res;
        //            company.Name = res.Name;
        //        }
        //    }
        //}

        //public static bool IsCompanyNameItemOriginExists(Company company, CompanyName_PickListField.ItemOrigin itemOrigin, int rank)
        //{
        //    if (company.CompanyNames == null)
        //        return false;
        //    else
        //    {
        //        var res = default(CompanyName);
        //        if (itemOrigin == CompanyName_PickListField.ItemOrigin.ItemOrigin_AmutotKablanim)
        //        {
        //            res = (from item in company.CompanyNames
        //                   where (((CompanyName)item).ItemOrigin == (int)itemOrigin
        //                            || ((CompanyName)item).ItemOrigin == (int)CompanyName_PickListField.ItemOrigin.ItemOrigin_RashamAmutot
        //                            || ((CompanyName)item).ItemOrigin == (int)CompanyName_PickListField.ItemOrigin.ItemOrigin_RobotRashamKablanim)
        //                   select item).FirstOrDefault();
        //        }
        //        else
        //        {
        //            res = (from item in company.CompanyNames
        //                   where ((CompanyName)item).ItemOrigin == (int)itemOrigin
        //                   select item).FirstOrDefault();
        //        }

        //        if (res != default(CompanyName))
        //        {
        //            ((CompanyName)res).Rank = rank;
        //            return true;
        //        }
        //        else
        //            return false;
        //    }

        //}

        /// <summary>
        /// check if ItemOrigin Is Not Equal to parameter CompanyName_PickListField.ItemOrigin
        /// </summary>
        /// <param name="name"></param>
        /// <param name="itemOrigin"></param>
        /// <returns></returns>
        //public static bool IsCompanyNameItemOriginIsNotEqual(CompanyName name, CompanyName_PickListField.ItemOrigin itemOrigin)
        //{
        //    if (name == null)
        //        return false;
        //    else
        //    {
        //        if (name.ItemOrigin == (int)itemOrigin)
        //        {
        //            return false;
        //        }
        //        else
        //            return true;
        //    }
        //}

        public static bool IsCompanyNameUpdatedHighPriorityExists(Company company)
        {
            if (company.CompanyNames == null)
                return false;
            else
            {
                var res = (from item in company.CompanyNames
                           orderby item.Rank
                           where item.Rank != null
                           select item).FirstOrDefault();

                if (res != default(CompanyName))
                {
                    if (res.UpdateDate >= DateTime.Now.AddYears(-1))
                        return true;
                    else
                        return false;
                }
                else
                    return false;
            }

        }

        public static bool IsCompanyNameUpdatedLowPriorityExists(Company company)
        {
            if (company.CompanyNames == null)
                return false;
            else
            {
                DateTime currYear = DateTime.Now.AddYears(-1);
                var res = (from item in company.CompanyNames
                           orderby item.Rank
                           where item.UpdateDate >= currYear && item.Rank != null
                           select item).FirstOrDefault();

                if (res != default(CompanyName))
                {
                    return true;
                }
                else
                    return false;
            }

        }
        #endregion CompanyName

        #region RepresnetedCompany

        public static bool AreThereTwoRepresentedCompaniesWithTheSameDuns(RepresentedCompany repCompany)
        {
            if (repCompany.RepCompany == null
                || repCompany.Company == null
                || repCompany.Company.RepresentedCompanies == null)
                return false;
            else
            {
                bool retVal = !repCompany.Deleted &&

                    repCompany.Company.RepresentedCompanies.Any
                    (r => r.RepCompany != null
                        && !r.Deleted
                        && repCompany.RepCompany.Duns == r.RepCompany.Duns
                        && r.ID != repCompany.ID
                        );

                return retVal;
            }
        }

        #endregion RepresnetedCompany

        #region CompanyActivity

        public static bool AreThereTwoCompanyActivitiesWithTheSameActivityType(CompanyActivity companyActivity)
        {
            if (companyActivity == null
                || companyActivity.Company == null
                || companyActivity.Deleted)
            {
                return false;
            }

            bool retVal = !companyActivity.Company.Deleted &&
                companyActivity.Company.CompanyActivities.Any
                (c => !c.Deleted
                    && c.ActivityType == companyActivity.ActivityType
                    && companyActivity.ID != c.ID
                    );

            return retVal;
        }

        #endregion CompanyActivity

    }
}
