using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.Core.Metadata;
using DnB.Shany.Data.Extentions;

namespace DnB.Shany.BusinessRules.IlogExtentions
{
    public class IlogPhoneServices
    {

        #region Phone

        public static bool isTherePhoneForTheCompanyContact(Company company)
        {
            bool retVal = false;

            if (company.CompanyContacts == null)
                return retVal;

            foreach (CompanyContact companyContact in company.CompanyContacts)
            {
                if (companyContact.Contact != null
                    && !companyContact.Deleted
                    && companyContact.Contact.Phones.Count > 0)
                {
                    retVal = true;
                    break;
                }
            }

            return retVal;
        }

        //public static bool isTherePhoneFromCategoryAndItsPrimary(Company company, string category)
        //{
        //    bool retVal;

        //    if (company.Phones == null || company.Phones.Count == 0)
        //        return false;

        //    MetadataServices metaData = new MetadataServices();
        //    int categoryId = metaData.GetPickListKeyFromValue(typeof(Phone).Name, "Category", category);

        //    retVal = (from item in company.Phones
        //              where item.Category == categoryId
        //              && !item.Deleted
        //              && item.Primary
        //              orderby item.UpdateDate descending
        //              select item).Any();

        //    return retVal;
        //}

        ///// <summary>
        ///// Check if one of the phones contains the category
        ///// </summary>
        ///// <param name="company"></param>
        ///// <param name="category"></param>
        ///// <returns></returns>
        //public static bool IsPhoneCategoryExists(Company company, string category, bool isUpToDateCheck)
        //{
        //    bool retVal = GetPhoneCategory(company, category, isUpToDateCheck) == null ? false : true;
        //    return retVal;
        //}

        /// <summary>
        /// Get the most updated phones that contains the category if exists
        /// </summary>
        /// <param name="company"></param>
        /// <param name="categoryId"></param>
        /// <param name="isUpToDateCheck"></param>
        /// <returns></returns>
        //public static Phone GetPhoneCategory(Company company, string category, bool isUpToDateCheck)
        //{
        //    if (company.Phones == null)
        //        return null;
        //    else
        //    {
        //        MetadataServices metaData = new MetadataServices();
        //        int categoryId = metaData.GetPickListKeyFromValue(typeof(Phone).Name, "Category", category);

        //        Phone res;
        //        if (!isUpToDateCheck)
        //            res = (from item in company.Phones
        //                   where item.Category == categoryId
        //                   && item.Deleted == false
        //                   orderby item.UpdateDate descending
        //                   select item).FirstOrDefault();
        //        else
        //            res = (from item in company.Phones
        //                   where item.Category == categoryId
        //                   && item.Deleted == false
        //                   && item.UpdateDate >= DateTime.Now.AddYears(-1)
        //                   orderby item.UpdateDate descending
        //                   select item).FirstOrDefault();

        //        return res;

        //    }
        //}

        /// <summary>
        /// set the primary phone of the company to be the most updated phone in a given categories
        /// </summary>
        /// <param name="company"></param>
        /// <param name="category"></param>
        //public static void SetPrimaryPhoneMostUpdatedInCategories(Company company, string categoryValues)
        //{
        //    if (company == null || string.IsNullOrEmpty(categoryValues) || company.Phones == null)
        //        return;

        //    company.PrimaryPhone = null;

        //    // split the given string to arrat of strings that holds the category values
        //    string[] categoriesValuesArray = categoryValues.Split('#');

        //    // create list of Category keys according to given values
        //    List<int> lstCategoryIds = new List<int>(); ;
        //    MetadataServices metaData = new MetadataServices();
        //    int categoryKeyId;

        //    foreach (string categoryValue in categoriesValuesArray)
        //    {
        //        categoryKeyId = metaData.GetPickListKeyFromValue(typeof(Phone).Name, "Category", categoryValue);
        //        lstCategoryIds.Add(categoryKeyId);
        //    }

        //    // get most updated phone in the given categories
        //    List<Phone> phonesOrderedByUpdateDate = company.Phones.Where(p => p.Category.HasValue
        //                                         && lstCategoryIds.Contains(p.Category.Value))
        //                                        .OrderByDescending(p => p.UpdateDate).ToList();

        //    if (phonesOrderedByUpdateDate != null)
        //    {
        //        company.PrimaryPhone = phonesOrderedByUpdateDate.FirstOrDefault();
        //    }
        //}

        /// <summary>
        /// Set the most updated phone that its category is 'מתפעל' and that is Primary
        /// </summary>
        /// <param name="company"></param>
        //public static void SetPrimaryPhoneOperatorPrimary(Company company)
        //{
        //    if (company == null || company.Phones == null)
        //        return;

        //    company.PrimaryPhone = null;
        //    MetadataServices metaData = new MetadataServices();
        //    int categoryId = metaData.GetPickListKeyFromValue(typeof(Phone).Name, "Category", "מתפעל");

        //    // get phone that is primary and in category 'מתפעל'
        //    company.PrimaryPhone = company.Phones.Where(p => p.Category == categoryId && p.Primary).FirstOrDefault();
        //}

        /// <summary>
        /// set the leading phone of the company to be the most updated contacts's phone
        /// </summary>
        /// <param name="company"></param>
        public static void SetPrimaryPhoneMostUpdatedPhoneOfContacts(Company company)
        {
            if (company == null || company.Phones == null || company.CompanyContacts == null)
                return;

            company.PrimaryPhone = null;
            //List<Contact> lstContacts = GetCompanyContacts(company);
            Phone mostUpdatedPhone = null;

            if (company.CompanyContacts.Count != 0)
            {
                DateTime dt = new DateTime();

                // run on all the contacts
                foreach (CompanyContact companyContact in company.CompanyContacts)
                {
                    Contact contact = companyContact.Contact;
                    if (contact.Phones != null)
                    {
                        // get the most updated phone of the contact
                        foreach (Phone phone in contact.Phones)
                        {
                            if (phone.UpdateDate >= dt
                                && phone.CompanyReference.GetEndRefernceID() == company.ID)
                            {
                                mostUpdatedPhone = phone.CloneSerializing() as Phone;
                                dt = phone.UpdateDate;
                            }
                        }
                    }
                }
            }
            company.PrimaryPhoneReference.SetEndRefernce(mostUpdatedPhone.ID);
        }

        /// <summary>
        /// Retrieve the contacts of a given company
        /// </summary>
        /// <param name="companyId"></param>
        /// <returns></returns>
        //private static List<Contact> GetCompanyContacts(Company company)
        //{
        //    EntityService<ShanyEntities> entityService;
        //    Query query;

        //    ShanyUserServices security = new ShanyUserServices();
        //    ShanyUser currentUser = security.GetUser();
        //    EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot)
        //    {
        //        UserID = currentUser.ID
        //    };

        //    entityService = new EntityService<ShanyEntities>(source);

        //    query = new Query
        //    {

        //        EntityType = typeof(Company).Name,
        //        Skip = 0,
        //        Take = int.MaxValue,
        //        OrderBy = "ID",
        //        Filter = new Condition
        //        {
        //            Field = "ID",
        //            ConditionType = ConditionType.And,
        //            Operator = QueryOperator.Equal,
        //            Value = company.ID.ToString()
        //        },
        //        EntitiesToInclude = new List<string>()
        //        {
        //            "CompanyContacts"
        //            ,"CompanyContacts.Contact"
        //            ,"CompanyContacts.Contact.Phones"
        //        }
        //    };

        //    List<EntityObject> retVal = entityService.Query(query, true);

        //    if (retVal != null)
        //    {
        //        Company loadedCompanyObject = retVal.First() as Company;

        //        List<Contact> lstContacts = (from item in loadedCompanyObject.CompanyContacts
        //                                     select item.Contact).ToList();

        //        return lstContacts;
        //    }

        //    return null;
        //}

        /// <summary>
        /// Set the primary phone to NULL
        /// </summary>
        public static void DeletePrimaryPhone(Company company)
        {
            company.PrimaryPhone = null;
        }

        #endregion Phone
    }
}
