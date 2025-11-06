using System;
using System.Collections.Generic;
using System.Data.Objects.DataClasses;
using System.Linq;
using System.Reflection;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.BusinessRules.Entities;
using DnB.Shany.Common;
using DnB.Shany.Core.BusinessEntities;
using DnB.Shany.Core.BusinessEntities.MetadataItems;
using DnB.Shany.Core.BusinessEntities.QueryService;
using DnB.Shany.Core.Metadata;
using DnB.Shany.Data.Extentions;
using DnB.Shany.Import.BusinessEntities;
using DnB.Shany.QueueManager.BusinessEntities;
using DnB.Shany.BusinessRules.Bom.Validation;

namespace DnB.Shany.BusinessRules.IlogBaseExtentions
{
    /// <summary>
    /// Extends shany operation
    /// </summary>
    public class IlogShanyOperations
    {
        private static object _lockerChapters = new object();
        private static object _lockerClassification = new object();
        private static object _lockerSummeries = new object();

        #region String

        /// <summary>
        /// Return true if the value in not null or empty
        /// </summary>
        /// <param name="value"></param>
        /// <returns></returns>
        public static bool HasValue(string value)
        {
            return !String.IsNullOrEmpty(value);
        }

        #endregion

        #region PickList
        /// <summary>
        /// Get String value from Picklist
        /// </summary>
        /// <param name="fieldName">Name of a field</param>
        /// <param name="entityType">Compnay \bank</param>
        /// <param name="key">key id of the picklist </param>        
        /// <returns></returns>
        public static string GetPickListValueFromKey(object entity, string fieldName)
        {
            try
            {
                int key = -1;
                if (entity == null)
                    throw new ApplicationException("Cannot GetPickListValueFromKey for an object which is not inherited from EntityObject");

                PropertyInfo prop = entity.GetType().GetProperty(fieldName);
                object oKey = prop.GetValue(entity, null);
                if (oKey == null)
                    return string.Empty;

                bool result = int.TryParse(oKey.ToString(), out key);
                if (result == false)
                    throw new ApplicationException(string.Format("GetPickListValueFromKey -field {0} has a non integer value", fieldName));
                MetadataServices metadataServices = new MetadataServices();

                string str = metadataServices.GetPickListValueFromKey(entity.GetType().Name, fieldName, key);
                return str;
            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("entityType", entity.GetType().Name));
                list.Add(new KeyValuePair<string, object>("fieldName", fieldName));
                //list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


                Logger.Log(Errors.Error_5401011 + " - " + ex.Message, 5401011, Logger.LogCategories.Business, ex, list);
                return ex.Message;

            }
        }

        /// <summary>
        ///  Get Int value from Picklist
        /// </summary>
        /// <param name="fieldName">Name of a field</param>
        /// <param name="entityType">Compnay \bank</param>
        /// <param name="strValue">Value to get its key</param>
        /// <returns>key (int)</returns>
        public static int GetPickListKeyFromValue(string entityType, string fieldName, string strValue)
        {
            try
            {

                MetadataServices metadataServices = new MetadataServices();
                int val = metadataServices.GetPickListKeyFromValue(entityType, fieldName, strValue);
                return val;
            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("entityType", entityType));
                list.Add(new KeyValuePair<string, object>("fieldName", fieldName));
                //list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


                Logger.Log(Errors.Error_5401011 + " - " + ex.Message, 5401011, Logger.LogCategories.Business, ex, list);
                return -1;

            }
        }

    
        #endregion PickList     

        #region Dates
        /// <summary>
        /// Get Date After Specified Days
        /// </summary>
        /// <param name="numOfDays">num of days to add to the DateTime.Now</param>
        /// <returns></returns>
        public static DateTime AddDays(Double numOfDays)
        {
            return DateTime.Now.AddDays(numOfDays);
        }

        /// <summary>
        ///  Get Date After Specified Days
        /// </summary>
        /// <param name="date">spesific date</param>
        /// <param name="numOfDays">num of days to add to the Date</param>
        /// <returns></returns>
        public static DateTime AddDays(DateTime date, Double numOfDays)
        {
            return date.AddDays(numOfDays);
        }

        /// <summary>
        /// Get Min Date
        /// </summary>
        /// <returns></returns>
        public static DateTime MinDate()
        {
            return DateTime.MinValue;
        }

        /// <summary>
        /// Get Max Date
        /// </summary>
        /// <returns></returns>
        public static DateTime MaxDate()
        {
            return DateTime.MaxValue;
        }

        /// <summary>
        /// Get the date of Today
        /// </summary>
        /// <returns></returns>
        public static DateTime Today()
        {
            return DateTime.Now;
        }

        /// <summary>
        /// Get Year From Date
        /// </summary>
        /// <param name="date"></param>
        /// <returns></returns>
        public static int Year(DateTime date)
        {
            return date.Year;
        }

        /// <summary>
        /// Get Month From Date
        /// </summary>
        /// <param name="date"></param>
        /// <returns></returns>
        public static int Month(DateTime date)
        {
            return date.Month;
        }
        #endregion Dates

       
        #region Percentage

        /// <summary>
        /// Return the perentage of the given number
        /// </summary>
        /// <param name="number">number</param>
        /// <param name="percentage">percentage</param>
        /// <returns></returns>
        public static double GetPercantage(double number, double percentage)
        {
            return number * (percentage / 100);
        }

        public static double GetPercantageChange(double before, double after)
        {
            return Math.Abs((1 - (after / before)) * 100);
        }


        #endregion Percentage

        public static int GetDifferenceBetweenAmounts(int before, int after)
        {
            return Math.Abs(before - after);
        }
        
    }

}
