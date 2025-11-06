using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DnB.Shany.Application.BusinessEntities;

namespace DnB.Shany.BusinessRules.IlogExtentions
{
   public  class IlogAddressServices
    {

        #region Address
        /// <summary>
        /// Check if one of the addresses contains the category
        /// </summary>
        /// <param name="company"></param>
        /// <param name="categoryId"></param>
        /// <returns></returns>
        //public static bool IsAddressCategoryExists(Company company, int categoryId, bool isUpToDateCheck)
        //{
        //    return GetAddressCategory(company, categoryId, isUpToDateCheck) == default(Address) ? false : true;
        //}

        /// <summary>
        /// Get the most updated address that contains the category if exists
        /// </summary>
        /// <param name="company"></param>
        /// <param name="categoryId"></param>
        /// <param name="isUpToDateCheck"></param>
        /// <returns></returns>
        //public static Address GetAddressCategory(Company company, int categoryId, bool isUpToDateCheck)
        //{
        //    if (company.Addresses == null)
        //        return default(Address);
        //    else
        //    {
        //        Address res;
        //        if (!isUpToDateCheck)
        //            res = (from item in company.Addresses
        //                   where item.Category == categoryId
        //                   && item.Deleted == false
        //                   orderby item.UpdateDate descending
        //                   select item).FirstOrDefault();
        //        else
        //            res = (from item in company.Addresses
        //                   where item.Category == categoryId
        //                   && item.Deleted == false
        //                   && item.UpdateDate >= DateTime.Now.AddYears(-1)
        //                   orderby item.UpdateDate descending
        //                   select item).FirstOrDefault();

        //        return res;

        //    }
        //}

        /// <summary>
        /// Check if one of the addresses contains the category
        /// </summary>
        /// <param name="company"></param>
        /// <param name="categoryId"></param>
        /// <returns></returns>
        //public static bool IsAddressCategoryTypeExists(Company company, int categoryId, int addressTypeId, bool isUpToDateCheck)
        //{
        //    return GetAddressCategoryType(company, categoryId, addressTypeId, isUpToDateCheck) == default(Address) ? false : true;
        //}

        /// <summary>
        /// Get the most updated address that contains the category if exists
        /// </summary>
        /// <param name="company"></param>
        /// <param name="categoryId"></param>
        /// <param name="isUpToDateCheck"></param>
        /// <returns></returns>
        //public static Address GetAddressCategoryType(Company company, int categoryId, int addressTypeId, bool isUpToDateCheck)
        //{
        //    //if (company.Addresses == null)
        //    //    return default(Address);
        //    //else
        //    //{
        //    //    Address res;
        //    //    if (!isUpToDateCheck)
        //    //        res = (from item in company.Addresses
        //    //               where item.Category == categoryId
        //    //               && item.AddressType == addressTypeId
        //    //               && item.Deleted == false
        //    //               orderby item.UpdateDate descending
        //    //               select item).FirstOrDefault();
        //    //    else
        //    //        res = (from item in company.Addresses
        //    //               where item.Category == categoryId
        //    //               && item.Deleted == false
        //    //               && item.UpdateDate >= DateTime.Now.AddYears(-1)
        //    //               orderby item.UpdateDate descending
        //    //               select item).FirstOrDefault();

        //    //    return res;

        //    //}
        //}



        //public static void SetAddressMain(Company company, int categoryId)
        //{
        //    SetAddressMain(company, categoryId, -1);
        //}

        //public static void SetAddressMain(Company company, int categoryId, int addressTypeId)
        //{
        //    if (company.Addresses == null)
        //        return;
        //    else
        //    {
        //        Address address;
        //        if (addressTypeId == -1)
        //        {
        //            address = GetAddressCategory(company, categoryId, false);
        //        }
        //        else
        //        {
        //            address = GetAddressCategoryType(company, categoryId, addressTypeId, false);
        //        }

        //        if (address != default(Address))
        //        {
        //            //Clean current primary address
        //            if (company.AddressMain != default(Address))
        //            {
        //                company.AddressMain.Primary = false;
        //            }
        //            address.Primary = true;
        //            company.AddressMain = address;
        //        }
        //    }

        //}

        #endregion Address
    }
}
