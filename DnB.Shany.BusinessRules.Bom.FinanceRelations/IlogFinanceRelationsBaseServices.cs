using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DnB.Shany.Core.BusinessEntities;
using DnB.Shany.NewsItems.BusinessLogic;
using System.Data.Objects.DataClasses;
using DnB.Shany.Common;
using DnB.Shany.BusinessRules.Entities;

namespace DnB.Shany.BusinessRules.Bom.FinanceRelations
{
    public class IlogFinanceRelationsBaseServices
    {
        /// <summary>
        /// the merge function for converting templatename with the output text
        /// </summary>
        /// <param name="NewsItemCreationParameters"></param>
        /// <param name="SetScoreStatistics">if PrimaryCompanyScoreID is needed</param>
        /// <returns></returns>
        public static string MergeText(NewsItemCreationParameters NewsItemCreationParameters)
        {
            try
            {
                #region validations
                if (NewsItemCreationParameters == null)
                    return string.Empty;
                if (NewsItemCreationParameters.Company == null)
                    return string.Empty;
                if (NewsItemCreationParameters.NewsItemToSend == null)
                    return string.Empty;
                #endregion validations

                EntitySource source = new EntitySource(EntitySource.SourceTypes.ShanyUser);
                DnB.Shany.Core.Security.ShanyUserServices security = new DnB.Shany.Core.Security.ShanyUserServices();
                source.UserID = security.GetUser().ID;
                NewsItemsService target = new NewsItemsService(source);

                List<EntityObject> entitiyLst = new List<EntityObject>() { NewsItemCreationParameters.NewsItemToSend, NewsItemCreationParameters.Company };
                
                if (NewsItemCreationParameters != null &&
                    NewsItemCreationParameters.Company != null &&
                    NewsItemCreationParameters.Company.PrimaryCompanyScoreID != null &&
                    NewsItemCreationParameters.Company.PrimaryCompanyScoreID.CompanyScoreStatistics != null)
                {
                    entitiyLst.Add(NewsItemCreationParameters.Company.PrimaryCompanyScoreID.CompanyScoreStatistics);
                }

                string strMergedTemplate = string.Empty;

                // merge template with data            
                target.MergeTemplate(NewsItemCreationParameters.NewsItemTemplateName
                    , entitiyLst
                    , null, null, 1037, NewsItemCreationParameters.Company.IsMale, out strMergedTemplate);

                NewsItemCreationParameters.NewsItemTemplateName = string.Empty;
                return strMergedTemplate;
            }
            catch (Exception ex)
            {
                //List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                //list.Add(new KeyValuePair<string, object>("NewsItemCreationParameters", NewsItemCreationParameters));
                //Logger.Log(Errors.Error_6005005 + " - " + ex.Message, 6005005, Logger.LogCategories.Business, ex, list);
                return null;
            }

        }

    }
}
