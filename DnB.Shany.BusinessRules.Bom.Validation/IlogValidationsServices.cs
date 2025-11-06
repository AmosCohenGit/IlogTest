using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DnB.Shany.Core.BusinessEntities;
using DnB.Shany.Common;
using DnB.Shany.BusinessRules.Bom.Validation;

namespace DnB.Shany.BusinessRules.IlogBaseExtentions
{
    public class IlogValidationsServices
    {
        #region ValidationsRequest
        /// <summary>
        /// 
        /// 
        /// </summary>
        /// <param name="validator"></param>
        /// <param name="key"></param>
        /// <param name="debugMessage"></param>
        /// <param name="friendlyMessage"></param>
        /// <param name="priority"></param>
        public static void ValidationRequest(ShanyValidationResult validator, string key, string debugMessage, string friendlyMessage, int priority)
        {
            if (validator == null)
            {
                throw new ApplicationException(string.Format("ValidationRequest - {0} has value", validator.GetType().Name));
            }
            if (validator.ChildValidations == null)
            {
                throw new ApplicationException(string.Format("ValidationRequest - {0} has value", validator.ChildValidations.GetType().Name));
            }

            try
            {
                validator.ChildValidations.Add(new ShanyValidationResult() { Validator = ShanyValidators.ILOG, Isvalid = false, DebugMessage = debugMessage, Key = key, Priority = priority, FriendlyMessage = friendlyMessage });
            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("validator", validator));
                list.Add(new KeyValuePair<string, object>("key", key));
                list.Add(new KeyValuePair<string, object>("debugMessage", debugMessage));
                list.Add(new KeyValuePair<string, object>("friendlyMessage", friendlyMessage));
                list.Add(new KeyValuePair<string, object>("priority", priority));
                Logger.Log(Errors.Error_5401011 + " - " + ex.Message, 5401011, Logger.LogCategories.Business, ex, list);
                throw;
            }

        }
        #endregion ValidationsRequest
    }
}
