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
using DnB.Shany.Core.BusinessLogic;
using DnB.Shany.Core.Metadata;
using DnB.Shany.Core.Security;
using DnB.Shany.Data.Extentions;
using DnB.Shany.Import.BusinessEntities;
using DnB.Shany.QueueManager.BusinessEntities;


namespace DnB.Shany.BusinessRules.IlogExtentions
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
                if(strValue.Contains("''"))
                    strValue = strValue.Replace("''", "\"");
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

        /// <summary>
        /// Get SubType Guid from MetadataEntitySubType
        /// </summary>
        /// <param name="entity"></param>
        /// <param name="fieldName"></param>
        /// <param name="strValue"></param>
        /// <returns></returns>
        public static void ChangeCompanySubType(object entity, string strValue, Company company)
        {
            try
            {

                #region Get User
                ShanyUserServices security = new ShanyUserServices();
                ShanyUser currentUser = security.GetUser();


                EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot)
                {
                    UserID = currentUser.ID
                };
                #endregion Get User

                #region Init EntityService
                EntityService<ShanyEntities> entityService =
                    new EntityService<ShanyEntities>(source);
                #endregion Init EntityService

                MetadataServices metadataServices = new MetadataServices();
                Dictionary<string, EntitySubTypeMetadata> list =
                    metadataServices.GetEntityMetadata(typeof(Company).Name).Subtypes;

                var SubType = from s in list.Values
                              where s.EntitySubTypeName == entity.GetType().Name
                              && s.EntitySubTypeDescription == strValue
                              select s.ID;

                company.CompanyType = int.Parse(SubType.ToString()); //new Guid(SubType.ToString());

                entityService.Save(company);

            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("entityType", entity.GetType().Name));
                list.Add(new KeyValuePair<string, object>("strValue", strValue));

                Logger.Log(Errors.Error_5401011 + " - " + ex.Message, 5401011, Logger.LogCategories.Business, ex, list);
                throw;
            }
        }

        /// <summary>
        /// Get entity by name - throw error if the entity didnt return one result
        /// </summary>
        /// <param name="entityType"></param>
        /// <param name="name"></param>
        /// <returns></returns>
        private static T GetEntitiyByName<T>(string name) where T : EntityObject
        {
            #region Get User
            ShanyUserServices security = new ShanyUserServices();
            ShanyUser currentUser = security.GetUser();


            EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot)
            {
                UserID = currentUser.ID
            };
            #endregion Get User

            #region Init EntityService
            EntityService<ShanyEntities> entityService =
                new EntityService<ShanyEntities>(source);
            #endregion Init EntityService

            #region Conditions

            Condition conditionName = new Condition()
            {
                Field = "Name",
                ConditionType = ConditionType.And,
                Operator = QueryOperator.Equal,
                Value = name
            };

            #endregion Conditions

            #region Query
            Query query = new Query
            {
                EntityType = typeof(T).Name,
                Skip = 0,
                Take = int.MaxValue,
                Filter = conditionName,
                OrderBy = "ID"
            };

            List<EntityObject> list = entityService.Query(query, true);

            if (list.Count != 1)
                throw new ApplicationException(string.Format("GetEntitiyByName Return {2} results for entity: {0} and Name: {1}. must by only one", typeof(T).Name, name, list.Count));


            return (T)list.First();

            #endregion Query


        }

        #endregion PickList

        #region Queues

        /// <summary>
        /// Creates queue record for the main entity
        /// </summary>
        /// <param name="queueName">queue name to set the record in</param>
        /// <param name="userName">username to assign</param>
        /// <param name="priority">priority of the queued  item</param>
        /// <param name="mainEntity">the main entity in the process to queue</param>
        /// <param name="statusName">status to set in the queue</param>
        /// <param name="record">queue record to set to the activity</param>    
        public static void SendToQueue(QueueRecord record, string queueName, string userName, byte priority, object entity, string statusName)
        {
            try
            {
                Logger.Log("Enter - DnB.Shany.Application.BusinessLogic.CreateQueueRecord", 0, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

                if (entity == null)
                    throw new ArgumentNullException("mainEntitiy parameter cannot be null");
                if (record == null)
                    throw new ArgumentNullException("record parameter cannot be null");

                if (record.ID == Guid.Empty) record.ID = Guid.NewGuid();

                EntityObject mainEntity = entity as EntityObject;
                if (mainEntity == null)
                    throw new ApplicationException("Cannot send to queue an object which is not inherited from EntityObject");

                DnB.Shany.QueueManager.BusinessEntities.Queue queue = new DnB.Shany.QueueManager.BusinessEntities.Queue();
                queue.Name = queueName;

                DnB.Shany.Core.Security.ShanyUserServices userSvc = new DnB.Shany.Core.Security.ShanyUserServices();
                if (!string.IsNullOrEmpty(userName.Trim()))
                {
                    Logger.Log(string.Format("DnB.Shany.Application.BusinessLogic.CreateQueueRecord,trying to get username {0}", userName), 5553, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
                    ShanyUser user = userSvc.GetUser(userName);
                    if (user == null)
                        throw new ApplicationException(string.Format("User {0} was not found", userName));
                    record.AssignTo = user.ID;
                }
                else
                {
                    Logger.Log(string.Format("DnB.Shany.Application.BusinessLogic.CreateQueueRecord,trying to get current username {0}", userName), 5553, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
                    ShanyUser user = userSvc.GetUser();
                    record.AssignTo = user.ID;
                }
                record.BoxedEntityID = mainEntity.GetID();
                record.QueueStatus = new QueueStatus() { Name = statusName };
                record.Queue = queue;
                record.Priority = priority;

                Logger.Log("Leave -  DnB.Shany.Application.BusinessLogic.CreateQueueRecord", 0, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("queueName", queueName));
                list.Add(new KeyValuePair<string, object>("priority", priority));
                //list.Add(new KeyValuePair<string, object>("objectID", record.BoxedEntityID));
                list.Add(new KeyValuePair<string, object>("statusName", statusName));
                //list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


                Logger.Log(Errors.Error_5401012 + " - " + ex.Message, 6001012, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(FriednlyMessages.Error_5401012 + " - " + ex.Message, ex.Message, ex);

            }
        }

        /// <summary>
        /// change the status of the QueueRecord by given Status Name
        /// </summary>
        /// <param name="record">QueueRecord</param>
        /// <param name="statusName">Status Name</param>
        public static void ChangeQueueStatus(QueueRecord record, string statusName)
        {

            using (ShanyQueueEntities context = new ShanyQueueEntities())
            {
                QueueRecord qRecord = context.QueueRecord.Include(typeof(Queue).Name).Where(item => item.ID == record.ID).FirstOrDefault();

                QueueStatus qStatus = context.QueueStatus.Where(item => item.Name == statusName && item.Queue.ID == qRecord.Queue.ID).FirstOrDefault();

                if (qRecord != null)
                {
                    qRecord.GetRelatedObjects();
                    if (qRecord.QueueStatusReference != null)
                    {
                        qRecord.QueueStatus = qStatus;
                        context.RefreshEntityFromDeAttached(qRecord);
                        context.SaveChanges();
                    }
                }
            }

        }


        #endregion Queues

        #region NewsItem

        /// <summary>
        /// Get NewsItemAnalystChapter by name - include NewsItemAnalystSectionDescription
        /// </summary>
        /// <param name="entityType"></param>
        /// <param name="name"></param>
        /// <returns></returns>
        private static NewsItemAnalystChapter GetNewsItemAnalystChapter(string name)
        {
            List<NewsItemAnalystChapter> listItems = null;
            NewsItemAnalystChapter chapter = null;
            Cache cache = Cache.GetDefaultCache();
            lock (_lockerChapters)
            {
                if (!cache.Contains("NewsItemChapters"))
                {
                    #region Get User
                    ShanyUserServices security = new ShanyUserServices();
                    ShanyUser currentUser = security.GetUser();


                    EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot)
                    {
                        UserID = currentUser.ID
                    };
                    #endregion Get User

                    #region Init EntityService
                    EntityService<ShanyEntities> entityService =
                        new EntityService<ShanyEntities>(source);
                    #endregion Init EntityService

                    #region Query
                    Query query = new Query
                    {
                        EntityType = "NewsItemAnalystChapter",
                        Skip = 0,
                        Take = int.MaxValue,
                        OrderBy = "ID",
                        EntitiesToInclude = new List<string> { "NewsItemAnalystSectionDescription" }
                    };

                    List<EntityObject> objs = entityService.Query(query, true);

                    #endregion Query
                    if (objs != null)
                    {
                        listItems = objs.ConvertAll(item => item as NewsItemAnalystChapter);
                        cache.Insert("NewsItemChapters", listItems, DateTime.Today.AddDays(1));
                    }
                }
                else
                    listItems = cache["NewsItemChapters"] as List<NewsItemAnalystChapter>;
            }

            if (listItems != null)
            {
                chapter = (from c in listItems where c.Name == name select c).FirstOrDefault();
            }


            if (chapter == null)
                throw new ApplicationException(string.Format("GetNewsItemAnalystChapter Return 0 results for entity: NewsItemAnalystChapter and Name: {0}", name));


            return chapter.CloneSerializingBinary();
        }

        /// <summary>
        /// Get NewsItemClassificationCategory by name 
        /// </summary>
        /// <param name="entityType"></param>
        /// <param name="name"></param>
        /// <returns></returns>
        private static NewsItemClassificationCategory GetNewsItemClassificationCategory(string name)
        {
            List<NewsItemClassificationCategory> listItems = null;
            NewsItemClassificationCategory cat = null;
            Cache cache = Cache.GetDefaultCache();
            lock (_lockerClassification)
            {
                if (!cache.Contains("NewsItemClassificationCategories"))
                {
                    #region Get User
                    ShanyUserServices security = new ShanyUserServices();
                    ShanyUser currentUser = security.GetUser();


                    EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot)
                    {
                        UserID = currentUser.ID
                    };
                    #endregion Get User

                    #region Init EntityService
                    EntityService<ShanyEntities> entityService =
                        new EntityService<ShanyEntities>(source);
                    #endregion Init EntityService

                    #region Query
                    Query query = new Query
                    {
                        EntityType = "NewsItemClassificationCategory",
                        Skip = 0,
                        Take = int.MaxValue,
                        OrderBy = "ID",
                    };

                    List<EntityObject> objs = entityService.Query(query, true);

                    #endregion Query
                    if (objs != null)
                    {
                        listItems = objs.ConvertAll(item => item as NewsItemClassificationCategory);
                        cache.Insert("NewsItemClassificationCategories", listItems, DateTime.Today.AddDays(1));
                    }
                }
                else
                    listItems = cache["NewsItemClassificationCategories"] as List<NewsItemClassificationCategory>;
            }

            if (listItems != null)
            {
                cat = (from c in listItems where c.Name == name select c).FirstOrDefault();
            }

            if (cat == null)
                throw new ApplicationException(string.Format("NewsItemClassificationCategory Return 0 results for entity: NewsItemClassificationCategory and Name: {0}. must by only one", name));


            return cat.CloneSerializingBinary();

        }

        /// <summary>
        /// Get summaryA = NewsItemClassificationSubCategory by name
        /// </summary>
        /// <param name="summaryA"></param>
        /// <returns></returns>
        private static NewsItemClassificationSubCategory GetSummaryA(string summaryA)
        {

            List<NewsItemClassificationSubCategory> listItems = null;
            NewsItemClassificationSubCategory subCat = null;
            Cache cache = Cache.GetDefaultCache();
            lock (_lockerSummeries)
            {
                if (!cache.Contains("NewsItemClassificationSubCategories"))
                {
                    #region Get User
                    ShanyUserServices security = new ShanyUserServices();
                    ShanyUser currentUser = security.GetUser();


                    EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot)
                    {
                        UserID = currentUser.ID
                    };
                    #endregion Get User

                    #region Init EntityService
                    EntityService<ShanyEntities> entityService =
                        new EntityService<ShanyEntities>(source);
                    #endregion Init EntityService

                    #region Query
                    Query query = new Query
                    {
                        EntityType = "NewsItemClassificationSubCategory",
                        Skip = 0,
                        Take = int.MaxValue,
                        OrderBy = "ID"
                    };

                    List<EntityObject> objs = entityService.Query(query, true);

                    #endregion Query

                    if (objs != null)
                    {
                        listItems = objs.ConvertAll(item => item as NewsItemClassificationSubCategory);
                        cache.Insert("NewsItemClassificationSubCategory", listItems, DateTime.Today.AddDays(1));
                    }
                }
                else
                    listItems = cache["NewsItemClassificationSubCategories"] as List<NewsItemClassificationSubCategory>;
            }

            if (listItems != null)
            {
                subCat = (from c in listItems where c.Name == summaryA select c).FirstOrDefault();
            }
            if (subCat == null)
                throw new ApplicationException(string.Format("GetSummaryA - Return 0 results for entity: NewsItemClassificationSubCategory and Name: {0}. must by only one", summaryA));

            return subCat.CloneSerializingBinary();

        }

        /// <summary>
        /// Creates news item to send
        /// </summary>
        /// <param name="newsItemEntity">news item to send</param>
        /// <param name="newsItemTemplateName">template name to set</param>
        /// <param name="title"></param>
        /// <param name="status"></param>
        /// <param name="origin"></param>
        /// <param name="destination"></param>
        /// <param name="summary"></param>
        /// <param name="essential"></param>
        /// <param name="essentialType"></param>
        /// <param name="articleSummary"></param>
        /// <param name="subOrigin">new item subOrigin</param>
        /// <param name="mainChapterName">name of main chapter - can be empty</param>
        /// <param name="mainChapterSection">name of main chapter section - can be empty</param>
        /// <param name="isPending">set to true if you want to news item to wait to be approve</param>
        /// <param name="company">company to relate the news item to</param>
        /// <returns>news item creation parameters</returns>
        public static void SendNewsItem(
            NewsItemCreationParameters newsItemprms,
            string newsItemTemplateName,
            string title,
            NewsItem_PickListField.Status status,
            NewsItem_PickListField.ItemOrigin origin,
            NewsItem_PickListField.Destination destination,
            string summary,
            NewsItem_PickListField.Essential essential,
            NewsItem_PickListField.EssentialType essentialType,
            string articleSummary,
            NewsItem_PickListField.SubOrigin subOrigin,
            string mainChapterName,
            string mainChapterSection,
            bool isPending,
            Company company)
        {
            SendNewsItem(newsItemprms, newsItemTemplateName, title, status, origin, destination, summary, essential, essentialType, articleSummary, company);
            newsItemprms.NewsItemToSend.SubOrigin = Convert.ToInt32(subOrigin);
            newsItemprms.NewsItemToSend.IsPending = isPending;
            if (!string.IsNullOrEmpty(mainChapterName))
            {
                newsItemprms.NewsItemToSend.NewsItemAnalystChapter = GetNewsItemAnalystChapter(mainChapterName);
            }
            if (!string.IsNullOrEmpty(mainChapterSection))
            {
                NewsItemAnalystSectionDescription newsItemAnalystSectionDescription = newsItemprms.NewsItemToSend.NewsItemAnalystChapter.NewsItemAnalystSectionDescription.Where(dec => dec.Name == mainChapterSection).FirstOrDefault();
                if (newsItemAnalystSectionDescription == default(NewsItemAnalystSectionDescription))
                {
                    throw new ApplicationException(string.Format("SendNewsItem: NewsItemAnalystChapter {0} doen not contain  NewsItemAnalystSectionDescription {1}", mainChapterName, mainChapterSection));

                }

                if (newsItemprms.NewsItemToSend.Summary == null ||   newsItemprms.NewsItemToSend.Summary.Trim() == string.Empty)
                {
                    newsItemprms.NewsItemToSend.Summary = newsItemprms.NewsItemToSend.Title;
                }

                newsItemprms.NewsItemToSend.NewsItemAnalystSectionDescription = newsItemAnalystSectionDescription;
            }

        }

        /// <summary>
        /// Creates news item to send
        /// </summary>
        /// <param name="newsItemEntity">news item to send</param>
        /// <param name="newsItemTemplateName">template name to set</param>
        /// <param name="title"></param>
        /// <param name="status"></param>
        /// <param name="origin"></param>
        /// <param name="destination"></param>
        /// <param name="summary"></param>
        /// <param name="essential"></param>
        /// <param name="essentialType"></param>
        /// <param name="articleSummary"></param>
        /// <param name="subOrigin">new item subOrigin</param>
        /// <param name="mainChapterName">name of main chapter - can be empty</param>
        /// <param name="mainChapterSection">name of main chapter section - can be empty</param>
        /// <param name="isPending">set to true if you want to news item to wait to be approve</param>
        /// <param name="company">company to relate the news item to</param>
        /// <returns>news item creation parameters</returns>
        public static void SendNewsItem(
            NewsItemCreationParameters newsItemprms,
            string newsItemTemplateName,
            string title,
            NewsItem_PickListField.Status status,
            NewsItem_PickListField.ItemOrigin origin,
            NewsItem_PickListField.Destination destination,
            string summary,
            NewsItem_PickListField.Essential essential,
            NewsItem_PickListField.EssentialType essentialType,
            string articleSummary,
            string mainChapterName,
            string mainChapterSection,
            Company company)
        {
            SendNewsItem(newsItemprms, newsItemTemplateName, title, status, origin, destination, summary, essential, essentialType, articleSummary, company);

            if (!string.IsNullOrEmpty(mainChapterName))
            {
                newsItemprms.NewsItemToSend.NewsItemAnalystChapter = GetNewsItemAnalystChapter(mainChapterName);
            }
            if (!string.IsNullOrEmpty(mainChapterSection))
            {
                NewsItemAnalystSectionDescription newsItemAnalystSectionDescription = newsItemprms.NewsItemToSend.NewsItemAnalystChapter.NewsItemAnalystSectionDescription.Where(dec => dec.Name == mainChapterSection).FirstOrDefault();
                if (newsItemAnalystSectionDescription == default(NewsItemAnalystSectionDescription))
                {
                    throw new ApplicationException(string.Format("SendNewsItem: NewsItemAnalystChapter {0} doen not contain  NewsItemAnalystSectionDescription {1}", mainChapterName, mainChapterSection));

                }
                newsItemprms.NewsItemToSend.NewsItemAnalystSectionDescription = newsItemAnalystSectionDescription;
            }
            if 
                (newsItemprms.NewsItemToSend.Summary == null || newsItemprms.NewsItemToSend.Summary.Trim() == string.Empty)
            {
                newsItemprms.NewsItemToSend.Summary = newsItemprms.NewsItemToSend.Title;
            }
        }

        public static void SendNewsItem(
            NewsItemCreationParameters newsItemprms,
            string newsItemTemplateName,
            string title,
            NewsItem_PickListField.Status status,
            NewsItem_PickListField.ItemOrigin origin,
            NewsItem_PickListField.Destination destination,
            string summary,
            NewsItem_PickListField.Essential essential,
            NewsItem_PickListField.EssentialType essentialType,
            string articleSummary,
            string mainChapterName,
            string mainChapterSection,
            DateTime publishDate,
            Company company)
        {
            SendNewsItem(newsItemprms, newsItemTemplateName, title, status, origin, destination, summary, essential, essentialType, articleSummary, company);

            if (!string.IsNullOrEmpty(mainChapterName))
            {
                newsItemprms.NewsItemToSend.NewsItemAnalystChapter = GetNewsItemAnalystChapter(mainChapterName);
            }
            if (!string.IsNullOrEmpty(mainChapterSection))
            {
                NewsItemAnalystSectionDescription newsItemAnalystSectionDescription = newsItemprms.NewsItemToSend.NewsItemAnalystChapter.NewsItemAnalystSectionDescription.Where(dec => dec.Name == mainChapterSection).FirstOrDefault();
                if (newsItemAnalystSectionDescription == default(NewsItemAnalystSectionDescription))
                {
                    throw new ApplicationException(string.Format("SendNewsItem: NewsItemAnalystChapter {0} doen not contain  NewsItemAnalystSectionDescription {1}", mainChapterName, mainChapterSection));

                }
                newsItemprms.NewsItemToSend.NewsItemAnalystSectionDescription = newsItemAnalystSectionDescription;
            }

            if (newsItemprms.NewsItemToSend.Summary == null || newsItemprms.NewsItemToSend.Summary.Trim() == string.Empty)
            {
                newsItemprms.NewsItemToSend.Summary = newsItemprms.NewsItemToSend.Title;
            }

            newsItemprms.NewsItemToSend.PublishDate = publishDate;
        }



        public static void SendNewsItem(
            NewsItemCreationParameters newsItemprms,
            string newsItemTemplateName,
            string title,
            NewsItem_PickListField.Status status,
            NewsItem_PickListField.ItemOrigin origin,
            NewsItem_PickListField.Destination destination,
            string summary,
            NewsItem_PickListField.Essential essential,
            NewsItem_PickListField.EssentialType essentialType,
            string articleSummary,
            string mainChapterName,
            string mainChapterSection,
            DateTime publishDate,
            Company company,
            NewsItem_PickListField.NewsItemType newsItemType
            )
        {
            SendNewsItem(newsItemprms, newsItemTemplateName, title, status, origin, destination, summary, essential, essentialType, articleSummary, company);

            if (!string.IsNullOrEmpty(mainChapterName))
            {
                newsItemprms.NewsItemToSend.NewsItemAnalystChapter = GetNewsItemAnalystChapter(mainChapterName);
            }
            if (!string.IsNullOrEmpty(mainChapterSection))
            {
                NewsItemAnalystSectionDescription newsItemAnalystSectionDescription = newsItemprms.NewsItemToSend.NewsItemAnalystChapter.NewsItemAnalystSectionDescription.Where(dec => dec.Name == mainChapterSection).FirstOrDefault();
                if (newsItemAnalystSectionDescription == default(NewsItemAnalystSectionDescription))
                {
                    throw new ApplicationException(string.Format("SendNewsItem: NewsItemAnalystChapter {0} doen not contain  NewsItemAnalystSectionDescription {1}", mainChapterName, mainChapterSection));

                }
                newsItemprms.NewsItemToSend.NewsItemAnalystSectionDescription = newsItemAnalystSectionDescription;
            }

            if (newsItemprms.NewsItemToSend.Summary == null || newsItemprms.NewsItemToSend.Summary.Trim() == string.Empty)
            {
                newsItemprms.NewsItemToSend.Summary = newsItemprms.NewsItemToSend.Title;
            }

            newsItemprms.NewsItemToSend.PublishDate = publishDate;
            newsItemprms.NewsItemToSend.NewsItemType = Convert.ToInt32(newsItemType);
        }

        /// <summary>
        /// Creates news item to send
        /// </summary>
        /// <param name="newsItemEntity">news item to send</param>
        /// <param name="newsItemTemplateName">template name to set</param>
        /// <param name="title"></param>
        /// <param name="status"></param>
        /// <param name="origin"></param>
        /// <param name="destination"></param>
        /// <param name="summary"></param>
        /// <param name="essential"></param>
        /// <param name="essentialType"></param>
        /// <param name="articleSummary"></param>
        /// <param name="subOrigin">new item subOrigin</param>
        /// <param name="mainChapterName">name of main chapter - can be empty</param>
        /// <param name="mainChapterSection">name of main chapter section - can be empty</param>
        /// <param name="newsItemAnalystChapter1">name of secondary chapter - can be empty</param>
        /// <param name="sectionDescription1">name of secondary section - can be empty</param>
        /// <param name="isPending">set to true if you want to news item to wait to be approve</param>
        /// <param name="company">company to relate the news item to</param>
        /// <returns>news item creation parameters</returns>
        public static void SendNewsItem(
            NewsItemCreationParameters newsItemprms,
            string newsItemTemplateName,
            string title,
            NewsItem_PickListField.Status status,
            NewsItem_PickListField.ItemOrigin origin,
            NewsItem_PickListField.Destination destination,
            string summary,
            NewsItem_PickListField.Essential essential,
            NewsItem_PickListField.EssentialType essentialType,
            string articleSummary,
            NewsItem_PickListField.SubOrigin subOrigin,
            string mainChapterName,
            string mainChapterSection,
            string newsItemAnalystChapter1,
            string sectionDescription1,
            bool isPending,
            Company company)
        {
            SendNewsItem(newsItemprms, newsItemTemplateName, title, status, origin, destination, summary, essential, essentialType, articleSummary, subOrigin, mainChapterName, mainChapterSection, isPending, company);
            if (!string.IsNullOrEmpty(newsItemAnalystChapter1))
            {
                newsItemprms.NewsItemToSend.NewsItemAnalystChapter1 = GetNewsItemAnalystChapter(newsItemAnalystChapter1);
            }
            if (!string.IsNullOrEmpty(sectionDescription1))
            {
                NewsItemAnalystSectionDescription newsItemAnalystSectionDescription = newsItemprms.NewsItemToSend.NewsItemAnalystChapter1.NewsItemAnalystSectionDescription.Where(dec => dec.Name == sectionDescription1).FirstOrDefault();
                if (newsItemAnalystSectionDescription == default(NewsItemAnalystSectionDescription))
                {
                    throw new ApplicationException(string.Format("SendNewsItem: NewsItemAnalystChapter {0} doen not contain  NewsItemAnalystSectionDescription {1}", newsItemAnalystChapter1, sectionDescription1));

                }
                if (newsItemprms.NewsItemToSend.Summary == null || newsItemprms.NewsItemToSend.Summary.Trim() == string.Empty)
                {
                    newsItemprms.NewsItemToSend.Summary = newsItemprms.NewsItemToSend.Title;
                }

                newsItemprms.NewsItemToSend.NewsItemAnalystSectionDescription1 = newsItemAnalystSectionDescription;
            }



        }






        /// <summary>
        /// Creates news item to send
        /// </summary>
        /// <param name="newsItemEntity">news item to send</param>
        /// <param name="newsItemTemplateName">template name to set</param>
        /// <param name="title"></param>
        /// <param name="status"></param>
        /// <param name="origin"></param>
        /// <param name="destination"></param>
        /// <param name="summary"></param>
        /// <param name="essential"></param>
        /// <param name="essentialType"></param>
        /// <param name="articleSummary"></param>
        /// <param name="subOrigin">new item subOrigin</param>
        /// <param name="mainChapterName">name of main chapter - can be empty</param>
        /// <param name="StatusSummary">name of StatusSummary from   NewsItemClassificationCategory table - can be empty</param>
        /// <param name="mainChapterSection">name of main chapter section - can be empty</param>
        /// <param name="newsItemAnalystChapter1">name of secondary chapter - can be empty</param>
        /// <param name="sectionDescription1">name of secondary section - can be empty</param>
        /// <param name="isPending">set to true if you want to news item to wait to be approve</param>
        /// <param name="company">company to relate the news item to</param>
        /// <returns>news item creation parameters</returns>
        public static void SendNewsItem(
            NewsItemCreationParameters newsItemprms,
            string newsItemTemplateName,
            string title,
            NewsItem_PickListField.Status status,
            NewsItem_PickListField.ItemOrigin origin,
            NewsItem_PickListField.Destination destination,
            string summary,
            NewsItem_PickListField.Essential essential,
            NewsItem_PickListField.EssentialType essentialType,
            string articleSummary,
            NewsItem_PickListField.SubOrigin subOrigin,
            string StatusSummary,
            string mainChapterName,
            string mainChapterSection,
            string newsItemAnalystChapter1,
            string sectionDescription1,
            bool isPending,
            Company company)
        {
            SendNewsItem(
                newsItemprms,
                newsItemTemplateName,
                title,
                status,
                origin,
                destination,
                summary,
                essential,
                essentialType,
                articleSummary,
                subOrigin,
                mainChapterName,
                mainChapterSection,
                newsItemAnalystChapter1,
                sectionDescription1,
                isPending,
                company);

            if (!string.IsNullOrEmpty(StatusSummary))
            {
                newsItemprms.NewsItemToSend.NewsItemClassificationCategory = GetNewsItemClassificationCategory(StatusSummary);
            }

            if (newsItemprms.NewsItemToSend.Summary == null || newsItemprms.NewsItemToSend.Summary.Trim() == string.Empty)
            {
                newsItemprms.NewsItemToSend.Summary = newsItemprms.NewsItemToSend.Title;
            }
        }

        /// <summary>
        /// Creates news item to send
        /// </summary>
        /// <param name="newsItemEntity">news item to send</param>
        /// <param name="newsItemTemplateName">template name to set</param>
        /// <param name="title"></param>
        /// <param name="status"></param>
        /// <param name="origin"></param>
        /// <param name="destination"></param>
        /// <param name="summary"></param>
        /// <param name="essential"></param>
        /// <param name="essentialType"></param>
        /// <param name="articleSummary"></param>
        /// <param name="subOrigin">new item subOrigin</param>
        /// <param name="mainChapterName">name of main chapter - can be empty</param>
        /// <param name="mainChapterSection">name of main chapter section - can be empty</param>
        /// <param name="newsItemAnalystChapter1">name of secondary chapter - can be empty</param>
        /// <param name="sectionDescription1">name of secondary section - can be empty</param>
        /// <param name="summaryA">name of NewsItemClassificationSubCategory - can be empty</param>
        /// <param name="summaryB">summary B - pick list value</param>
        /// <param name="isPending">set to true if you want to news item to wait to be approve</param>
        /// <param name="company">company to relate the news item to</param>
        /// <returns>news item creation parameters</returns>
        public static void SendNewsItem(
            NewsItemCreationParameters newsItemprms,
            string newsItemTemplateName,
            string title,
            NewsItem_PickListField.Status status,
            NewsItem_PickListField.ItemOrigin origin,
            NewsItem_PickListField.Destination destination,
            string summary,
            NewsItem_PickListField.Essential essential,
            NewsItem_PickListField.EssentialType essentialType,
            string articleSummary,
            NewsItem_PickListField.SubOrigin subOrigin,
            string mainChapterName,
            string mainChapterSection,
            string newsItemAnalystChapter1,
            string sectionDescription1,
            string summaryA,
            NewsItem_PickListField.SummaryB summaryB,
            bool isPending,
            Company company)
        {
            SendNewsItem(newsItemprms, newsItemTemplateName, title, status, origin, destination, summary, essential, essentialType, articleSummary, subOrigin, mainChapterName, mainChapterSection, isPending, company);
            if (!string.IsNullOrEmpty(newsItemAnalystChapter1))
            {
                newsItemprms.NewsItemToSend.NewsItemAnalystChapter1 = GetNewsItemAnalystChapter(newsItemAnalystChapter1);
            }
            if (!string.IsNullOrEmpty(sectionDescription1))
            {
                NewsItemAnalystSectionDescription newsItemAnalystSectionDescription = newsItemprms.NewsItemToSend.NewsItemAnalystChapter1.NewsItemAnalystSectionDescription.Where(dec => dec.Name == sectionDescription1).FirstOrDefault();
                if (newsItemAnalystSectionDescription == default(NewsItemAnalystSectionDescription))
                {
                    throw new ApplicationException(string.Format("SendNewsItem: NewsItemAnalystChapter {0} doen not contain  NewsItemAnalystSectionDescription {1}", newsItemAnalystChapter1, sectionDescription1));

                }
                newsItemprms.NewsItemToSend.NewsItemAnalystSectionDescription1 = newsItemAnalystSectionDescription;
            }
            if (!string.IsNullOrEmpty(summaryA))
            {
                newsItemprms.NewsItemToSend.SummaryA = GetSummaryA(summaryA);
            }
            if (newsItemprms.NewsItemToSend.Summary == null || newsItemprms.NewsItemToSend.Summary.Trim() == string.Empty)
            {
                newsItemprms.NewsItemToSend.Summary = newsItemprms.NewsItemToSend.Title;
            }
            newsItemprms.NewsItemToSend.SummaryB = Convert.ToInt32(summaryB);
        }

        /// <summary>
        /// Creates news item to send
        /// </summary>
        /// <param name="newsItemEntity">news item to send</param>
        /// <param name="newsItemTemplateName">template name to set</param>
        /// <param name="title"></param>
        /// <param name="status"></param>
        /// <param name="origin"></param>
        /// <param name="destination"></param>
        /// <param name="summary"></param>
        /// <param name="essential"></param>
        /// <param name="essentialType"></param>
        /// <param name="articleSummary"></param>
        /// <param name="subOrigin">new item subOrigin</param>
        /// <param name="mainChapterName">name of main chapter - can be empty</param>
        /// <param name="mainChapterSection">name of main chapter section - can be empty</param>
        /// <param name="isPending">set to true if you want to news item to wait to be approve</param>
        /// <param name="company">company to relate the news item to</param>
        /// <returns>news item creation parameters</returns>
        public static void SendNewsItem(
            NewsItemCreationParameters newsItemprms,
            string newsItemTemplateName,
            string title,
            NewsItem_PickListField.Status status,
            NewsItem_PickListField.ItemOrigin origin,
            NewsItem_PickListField.Destination destination,
            string summary,
            NewsItem_PickListField.Essential essential,
            NewsItem_PickListField.EssentialType essentialType,
            string articleSummary,
            string mainChapterName,
            string mainChapterSection,
            string summaryA,
            NewsItem_PickListField.SummaryB summaryB,
            Company company)
        {
            SendNewsItem(newsItemprms, newsItemTemplateName, title, status, origin, destination, summary, essential, essentialType, articleSummary, company);

            if (!string.IsNullOrEmpty(mainChapterName))
            {
                newsItemprms.NewsItemToSend.NewsItemAnalystChapter = GetNewsItemAnalystChapter(mainChapterName);
                newsItemprms.NewsItemToSend.NewsItemAnalystChapterName = mainChapterName;
            }
            if (!string.IsNullOrEmpty(mainChapterSection))
            {
                NewsItemAnalystSectionDescription newsItemAnalystSectionDescription = newsItemprms.NewsItemToSend.NewsItemAnalystChapter.NewsItemAnalystSectionDescription.Where(dec => dec.Name == mainChapterSection).FirstOrDefault();
                if (newsItemAnalystSectionDescription == default(NewsItemAnalystSectionDescription))
                {
                    throw new ApplicationException(string.Format("SendNewsItem: NewsItemAnalystChapter {0} doen not contain  NewsItemAnalystSectionDescription {1}", mainChapterName, mainChapterSection));

                }
                newsItemprms.NewsItemToSend.NewsItemAnalystSectionDescription = newsItemAnalystSectionDescription;
                newsItemprms.NewsItemToSend.NewsItemAnalystSectionDescriptionName = mainChapterSection;
            }
            if (!string.IsNullOrEmpty(summaryA))
            {
                newsItemprms.NewsItemToSend.SummaryA = GetSummaryA(summaryA);
            }
            newsItemprms.NewsItemToSend.SummaryB = Convert.ToInt32(summaryB);
            if (newsItemprms.NewsItemToSend.Summary == null || newsItemprms.NewsItemToSend.Summary.Trim() == string.Empty)
            {
                newsItemprms.NewsItemToSend.Summary = newsItemprms.NewsItemToSend.Title;
            }
        }


        /// <summary>
        /// Creates news item to send
        /// </summary>
        /// <param name="newsItemEntity">news item to send</param>
        /// <param name="newsItemTemplateName">template name to set</param>
        /// <param name="title"></param>
        /// <param name="status"></param>
        /// <param name="origin"></param>
        /// <param name="destination"></param>
        /// <param name="summary"></param>
        /// <param name="essential"></param>
        /// <param name="essentialType"></param>
        /// <param name="articleSummary"></param>
        /// <param name="subOrigin">new item subOrigin</param>
        /// <param name="mainChapterName">name of main chapter - can be empty</param>
        /// <param name="mainChapterSection">name of main chapter section - can be empty</param>
        /// <param name="isPending">set to true if you want to news item to wait to be approve</param>
        /// <param name="company">company to relate the news item to</param>
        /// <returns>news item creation parameters</returns>
        public static void SendNewsItem(
            NewsItemCreationParameters newsItemprms,
            string newsItemTemplateName,
            string title,
            NewsItem_PickListField.Status status,
            NewsItem_PickListField.ItemOrigin origin,
            NewsItem_PickListField.Destination destination,
            string summary,
            NewsItem_PickListField.Essential essential,
            NewsItem_PickListField.EssentialType essentialType,
            string articleSummary,
            string mainChapterName,
            string mainChapterSection,
            string StatusSummary,
            string summaryA,
            NewsItem_PickListField.SummaryB summaryB,
            NewsItem_PickListField.NewsItemType newsItemType,
            NewsItem_PickListField.NewsItemSubType newsItemSubType,
            Company company)
        {
            SendNewsItem(newsItemprms, newsItemTemplateName, title, status, origin, destination, summary, essential, essentialType, articleSummary, company);

            if (!string.IsNullOrEmpty(mainChapterName))
            {
                newsItemprms.NewsItemToSend.NewsItemAnalystChapter = GetNewsItemAnalystChapter(mainChapterName);
            }
            if (!string.IsNullOrEmpty(mainChapterSection))
            {
                NewsItemAnalystSectionDescription newsItemAnalystSectionDescription = newsItemprms.NewsItemToSend.NewsItemAnalystChapter.NewsItemAnalystSectionDescription.Where(dec => dec.Name == mainChapterSection).FirstOrDefault();
                if (newsItemAnalystSectionDescription == default(NewsItemAnalystSectionDescription))
                {
                    throw new ApplicationException(string.Format("SendNewsItem: NewsItemAnalystChapter {0} doen not contain  NewsItemAnalystSectionDescription {1}", mainChapterName, mainChapterSection));

                }
                newsItemprms.NewsItemToSend.NewsItemAnalystSectionDescription = newsItemAnalystSectionDescription;
            }

            if (!string.IsNullOrEmpty(StatusSummary))
            {
                newsItemprms.NewsItemToSend.NewsItemClassificationCategory = GetNewsItemClassificationCategory(StatusSummary);
            }

            if (!string.IsNullOrEmpty(summaryA))
            {
                newsItemprms.NewsItemToSend.SummaryA = GetSummaryA(summaryA);
            }

            newsItemprms.NewsItemToSend.SummaryB = Convert.ToInt32(summaryB);
            newsItemprms.NewsItemToSend.NewsItemType = Convert.ToInt32(newsItemType);
            newsItemprms.NewsItemToSend.NewsItemSubType = Convert.ToInt32(newsItemSubType);
        }

        //CourtHouse
        public static void SendNewsItem(
           NewsItemCreationParameters newsItemprms,
           string newsItemTemplateName,
           string title,
           NewsItem_PickListField.Status status,
           NewsItem_PickListField.ItemOrigin origin,
           NewsItem_PickListField.Destination destination,
           string summary,
           NewsItem_PickListField.Essential essential,
           NewsItem_PickListField.EssentialType essentialType,
           string articleSummary,
            string StatusSummary,
            string summaryA,
            NewsItem_PickListField.SummaryB summaryB,
           NewsItem_PickListField.NewsItemType newsItemType,
           NewsItem_PickListField.NewsItemSubType newsItemSubType,
           float Sum,
           string InternalNote,
           Company company)
        {
            SendNewsItem(newsItemprms, newsItemTemplateName, title, status, origin, destination, summary, essential, essentialType, articleSummary, company);

            if (!string.IsNullOrEmpty(StatusSummary))
            {
                newsItemprms.NewsItemToSend.NewsItemClassificationCategory = GetNewsItemClassificationCategory(StatusSummary);
            }

            if (!string.IsNullOrEmpty(summaryA))
            {
                newsItemprms.NewsItemToSend.SummaryA = GetSummaryA(summaryA);
            }

            newsItemprms.NewsItemToSend.SummaryB = Convert.ToInt32(summaryB);
            newsItemprms.NewsItemToSend.NewsItemType = Convert.ToInt32(newsItemType);
            newsItemprms.NewsItemToSend.NewsItemSubType = Convert.ToInt32(newsItemSubType);
            if (newsItemprms.NewsItemToSend.Summary == null || newsItemprms.NewsItemToSend.Summary.Trim() == string.Empty)
            {
                newsItemprms.NewsItemToSend.Summary = newsItemprms.NewsItemToSend.Title;
            }
            newsItemprms.NewsItemToSend.Sum = Sum;
            newsItemprms.NewsItemToSend.InternalNote = InternalNote; 

        }


        //Meir
        /// <summary>
        ///   SendNewsItem with newsItemType, newsItemSubType without summaryA, summaryB
        /// </summary>
        /// <param name="newsItemprms"></param>
        /// <param name="newsItemTemplateName"></param>
        /// <param name="title"></param>
        /// <param name="status"></param>
        /// <param name="origin"></param>
        /// <param name="destination"></param>
        /// <param name="summary"></param>
        /// <param name="essential"></param>
        /// <param name="essentialType"></param>
        /// <param name="articleSummary"></param>
        /// <param name="newsItemType"></param>
        /// <param name="newsItemSubType"></param>
        /// <param name="company">company to relate the news item to</param>
        public static void SendNewsItem(
            NewsItemCreationParameters newsItemprms,
            string newsItemTemplateName,
            string title,
            NewsItem_PickListField.Status status,
            NewsItem_PickListField.Destination destination,
            string summary,
            NewsItem_PickListField.Essential essential,
            NewsItem_PickListField.EssentialType essentialType,
            string articleSummary,
            NewsItem_PickListField.NewsItemType newsItemType,
            NewsItem_PickListField.NewsItemSubType newsItemSubType,
            Company company)
        {

            // if dnbSource == null throw exption

            NewsItem_PickListField.ItemOrigin origin = NewsItem_PickListField.ItemOrigin.ItemOrigin_RashmCompany; //Enum.GetValues(typeof(NewsItem_PickListField.ItemOrigin)).Cast<NewsItem_PickListField.ItemOrigin>().Where(it => (int)it == company.DnBSource).FirstOrDefault();
            SendNewsItem(newsItemprms, newsItemTemplateName, title, status, origin, destination, summary, essential, essentialType, articleSummary, company);

            newsItemprms.NewsItemToSend.NewsItemType = Convert.ToInt32(newsItemType);
            newsItemprms.NewsItemToSend.NewsItemSubType = Convert.ToInt32(newsItemSubType);

            if (newsItemprms.NewsItemToSend.Summary == null || newsItemprms.NewsItemToSend.Summary.Trim() == string.Empty)
            {
                newsItemprms.NewsItemToSend.Summary = newsItemprms.NewsItemToSend.Title;
            }

        }


        /// <summary>
        ///   SendNewsItem with newsItemType, newsItemSubType without summaryA, summaryB
        /// </summary>
        /// <param name="newsItemprms"></param>
        /// <param name="newsItemTemplateName"></param>
        /// <param name="title"></param>
        /// <param name="status"></param>
        /// <param name="origin"></param>
        /// <param name="destination"></param>
        /// <param name="summary"></param>
        /// <param name="essential"></param>
        /// <param name="essentialType"></param>
        /// <param name="articleSummary"></param>
        /// <param name="mainChapterName">name of main chapter - can be empty</param>
        /// <param name="mainChapterSection">name of main chapter section - can be empty</param>
        /// <param name="newsItemType"></param>
        /// <param name="newsItemSubType"></param>
        /// <param name="company">company to relate the news item to</param>
        public static void SendNewsItem(
            NewsItemCreationParameters newsItemprms,
            string newsItemTemplateName,
            string title,
            NewsItem_PickListField.Status status,
            NewsItem_PickListField.ItemOrigin origin,
            NewsItem_PickListField.Destination destination,
            string summary,
            NewsItem_PickListField.Essential essential,
            NewsItem_PickListField.EssentialType essentialType,
            string articleSummary,
            string mainChapterName,
            string mainChapterSection,
            NewsItem_PickListField.NewsItemType newsItemType,
            NewsItem_PickListField.NewsItemSubType newsItemSubType,
            Company company)
        {
            SendNewsItem(newsItemprms, newsItemTemplateName, title, status, origin, destination, summary, essential, essentialType, articleSummary, company);

            if (!string.IsNullOrEmpty(mainChapterName))
            {
                newsItemprms.NewsItemToSend.NewsItemAnalystChapter = GetNewsItemAnalystChapter(mainChapterName);
            }
            if (!string.IsNullOrEmpty(mainChapterSection))
            {
                NewsItemAnalystSectionDescription newsItemAnalystSectionDescription = newsItemprms.NewsItemToSend.NewsItemAnalystChapter.NewsItemAnalystSectionDescription.Where(dec => dec.Name == mainChapterSection).FirstOrDefault();
                if (newsItemAnalystSectionDescription == default(NewsItemAnalystSectionDescription))
                {
                    throw new ApplicationException(string.Format("SendNewsItem: NewsItemAnalystChapter {0} doen not contain  NewsItemAnalystSectionDescription {1}", mainChapterName, mainChapterSection));

                }
                newsItemprms.NewsItemToSend.NewsItemAnalystSectionDescription = newsItemAnalystSectionDescription;
            }
            newsItemprms.NewsItemToSend.NewsItemType = Convert.ToInt32(newsItemType);
            newsItemprms.NewsItemToSend.NewsItemSubType = Convert.ToInt32(newsItemSubType);
            if (newsItemprms.NewsItemToSend.Summary == null || newsItemprms.NewsItemToSend.Summary.Trim() == string.Empty)
            {
                newsItemprms.NewsItemToSend.Summary = newsItemprms.NewsItemToSend.Title;
            }
        }

        public static void SetSourcerRecordStatus(SourceRecord sourceRecord, SourceRecord_PickListField.SourceRecordStatus status)
        {
            Logger.Log("Enter - DnB.Shany.Application.BusinessLogic.SetSourcerRecordStatus", 343, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
            try
            {
                if (sourceRecord == null)
                {
                    throw new ArgumentNullException("SourceRecord Entity cannot be null");
                }

                sourceRecord.Status = (byte)status;
            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("SourceRecord", sourceRecord));

                Logger.Log(Errors.Error_5401016 + status.ToString() + " - " + ex.Message, 5401016, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(FriednlyMessages.Error_5401016 + " - " + ex.Message, ex.Message, ex);
            }
            Logger.Log("Enter - DnB.Shany.Application.BusinessLogic.SetSourcerRecordStatus", 343, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
        }


        //public static bool CheckCompanyNameItemOrigin(CompanyName companyName, CompanyName_PickListField.ItemOrigin itemOrigin)
        //{
        //    Logger.Log("Enter - DnB.Shany.Application.BusinessLogic.CheckCompanyNameItemOrigin", 343, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
        //    try
        //    {
        //        if (companyName == null)
        //        {
        //            throw new ArgumentNullException("companyName Entity cannot be null");
        //        }

        //        if (companyName.ItemOrigin == (int)itemOrigin)
        //        {
        //            return true;
        //        }
        //        else
        //        {
        //            return false;
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
        //        list.Add(new KeyValuePair<string, object>("companyName", companyName));

        //        Logger.Log(Errors.Error_5401016 + itemOrigin.ToString() + " - " + ex.Message, 5401016, Logger.LogCategories.Business, ex, list);
        //        throw new ShanyException(FriednlyMessages.Error_5401016 + " - " + ex.Message, ex.Message, ex);
        //    }
        //    Logger.Log("Enter - DnB.Shany.Application.BusinessLogic.SetSourcerRecordStatus", 343, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
        //}

        /// <summary>
        /// Creates news item to send
        /// </summary>
        /// <param name="newsItemEntity">news item to send</param>
        /// <param name="newsItemTemplateName">template name to set</param>
        /// <param name="title">title to set</param>
        /// <param name="status"></param>
        /// <param name="origin"></param>
        /// <param name="destination"></param>
        /// <param name="summary"></param>
        /// <param name="essential"></param>
        /// <param name="essentialType"></param>
        /// <param name="company">company to relate the news item to</param>
        /// <returns>news item creation parameters</returns>
        public static void SendNewsItem(
            NewsItemCreationParameters newsItemprms,
            string newsItemTemplateName,
            string title,
            NewsItem_PickListField.Status status,
            NewsItem_PickListField.ItemOrigin origin,
            NewsItem_PickListField.Destination destination,
            string summary,
            NewsItem_PickListField.Essential essential,
            NewsItem_PickListField.EssentialType essentialType,
            string articleSummary,
            Company company)
        {

            try
            {
                Logger.Log("Enter - DnB.Shany.Application.BusinessLogic.CreateNewsItem", 343, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
                if (company == null)
                {
                    throw new ArgumentNullException("Company Entity cannot be null");
                }

                if (string.IsNullOrEmpty(newsItemTemplateName))
                {
                    throw new ArgumentNullException("newsItemTemplateName cannot be null or empty");
                }

                if (newsItemprms == null)
                {
                    throw new ArgumentNullException("newsItemprms cannot be null");
                }

                newsItemprms.NewsItemTemplateName = newsItemTemplateName;


                DnB.Shany.Core.Security.ShanyUserServices svc = new DnB.Shany.Core.Security.ShanyUserServices();
                ShanyUser currentUser = svc.GetUser();
                ShanyUser createdBy = currentUser;

                if (newsItemprms.NewsItemToSend == null)
                {
                    NewsItem newsitem = NewsItem.CreateNewsItem(Guid.NewGuid(), false, DateTime.Now, createdBy.ID, DateTime.Now
                        , currentUser.ID, DateTime.Now, Convert.ToInt32(status), title, Convert.ToInt32(origin), Convert.ToInt32(destination), summary, Convert.ToInt32(essential), Convert.ToInt32(essentialType)
                        , 0, false, false, false);//עד לעדכון כל הידיעות לפי סוג ותת סוג הערך בסוג ידיעה נקבע ל1 כדיפולט
                    newsItemprms.NewsItemToSend = newsitem;
                    newsItemprms.NewsItemToSend.ArticleSummary = articleSummary;
                }
                else if (newsItemprms.NewsItemToSend.ID == Guid.Empty)
                {
                    newsItemprms.NewsItemToSend.ID = Guid.NewGuid();
                    newsItemprms.NewsItemToSend.Deleted = false;
                    newsItemprms.NewsItemToSend.CreationDate = DateTime.Now;
                    newsItemprms.NewsItemToSend.CreatedBy = createdBy.ID;
                    newsItemprms.NewsItemToSend.UpdateDate = DateTime.Now;
                    newsItemprms.NewsItemToSend.UpdatedBy = createdBy.ID;
                    newsItemprms.NewsItemToSend.ArticleDate = DateTime.Now;
                    newsItemprms.NewsItemToSend.Status = Convert.ToInt32(status);
                    newsItemprms.NewsItemToSend.Title = title;
                    newsItemprms.NewsItemToSend.ItemOrigin = Convert.ToInt32(origin);
                    newsItemprms.NewsItemToSend.Destination = Convert.ToInt32(destination);
                    newsItemprms.NewsItemToSend.Summary = summary;
                    newsItemprms.NewsItemToSend.Essential = Convert.ToInt32(essential);
                    newsItemprms.NewsItemToSend.EssentialType = Convert.ToInt32(essentialType);
                    newsItemprms.NewsItemToSend.ArticleSummary = articleSummary;
                    newsItemprms.NewsItemToSend.ForTranslatation = false;
                    newsItemprms.NewsItemToSend.NewsItemNumber = 0;
                    newsItemprms.NewsItemToSend.IsTranslated = false;
                    newsItemprms.NewsItemToSend.IsPending = false;
                }

                if (newsItemprms.NewsItemToSend.Summary == null || newsItemprms.NewsItemToSend.Summary.Trim() == string.Empty)
                {
                    newsItemprms.NewsItemToSend.Summary = newsItemprms.NewsItemToSend.Title;
                }

                newsItemprms.Company = company;

                Logger.Log("Leave - DnB.Shany.Application.BusinessLogic.CreateNewsItem", 224, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);


            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("newsItemEntity", newsItemprms));
                list.Add(new KeyValuePair<string, object>("newsItemTemplateName", newsItemTemplateName));
                list.Add(new KeyValuePair<string, object>("company", company));
                //list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


                Logger.Log(Errors.Error_5401013 + " - " + ex.Message, 5401013, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(FriednlyMessages.Error_5401013 + " - " + ex.Message, ex.Message, ex);
            }

        }

        public static void SendNewsItem(
      NewsItemCreationParameters newsItemprms,
      string newsItemTemplateName,
      string title,
      NewsItem_PickListField.Status status,
      NewsItem_PickListField.ItemOrigin origin,
      NewsItem_PickListField.Destination destination,
      string summary,
      NewsItem_PickListField.Essential essential,
      NewsItem_PickListField.EssentialType essentialType,
      string articleSummary,
      Company company
            ,string SummaryA)
        {

            try
            {
                Logger.Log("Enter - DnB.Shany.Application.BusinessLogic.CreateNewsItem", 1381, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
                if (company == null)
                {
                    throw new ArgumentNullException("Company Entity cannot be null");
                }

                if (string.IsNullOrEmpty(newsItemTemplateName))
                {
                    throw new ArgumentNullException("newsItemTemplateName cannot be null or empty");
                }

                if (newsItemprms == null)
                {
                    throw new ArgumentNullException("newsItemprms cannot be null");
                }

                newsItemprms.NewsItemTemplateName = newsItemTemplateName;


                DnB.Shany.Core.Security.ShanyUserServices svc = new DnB.Shany.Core.Security.ShanyUserServices();
                ShanyUser currentUser = svc.GetUser();
                ShanyUser createdBy = currentUser;

                if (newsItemprms.NewsItemToSend == null)
                {
                    NewsItem newsitem = NewsItem.CreateNewsItem(Guid.NewGuid(), false, DateTime.Now, createdBy.ID, DateTime.Now
                        , currentUser.ID, DateTime.Now, Convert.ToInt32(status), title, Convert.ToInt32(origin), Convert.ToInt32(destination), summary, Convert.ToInt32(essential), Convert.ToInt32(essentialType)
                        , 0, false, false, false);//עד לעדכון כל הידיעות לפי סוג ותת סוג הערך בסוג ידיעה נקבע ל1 כדיפולט
                    newsItemprms.NewsItemToSend = newsitem;
                    newsItemprms.NewsItemToSend.ArticleSummary = articleSummary;
                }
                else if (newsItemprms.NewsItemToSend.ID == Guid.Empty)
                {
                    newsItemprms.NewsItemToSend.ID = Guid.NewGuid();
                    newsItemprms.NewsItemToSend.Deleted = false;
                    newsItemprms.NewsItemToSend.CreationDate = DateTime.Now;
                    newsItemprms.NewsItemToSend.CreatedBy = createdBy.ID;
                    newsItemprms.NewsItemToSend.UpdateDate = DateTime.Now;
                    newsItemprms.NewsItemToSend.UpdatedBy = createdBy.ID;
                    newsItemprms.NewsItemToSend.ArticleDate = DateTime.Now;
                    newsItemprms.NewsItemToSend.Status = Convert.ToInt32(status);
                    newsItemprms.NewsItemToSend.Title = title;
                    newsItemprms.NewsItemToSend.ItemOrigin = Convert.ToInt32(origin);
                    newsItemprms.NewsItemToSend.Destination = Convert.ToInt32(destination);
                    newsItemprms.NewsItemToSend.Summary = summary;
                    newsItemprms.NewsItemToSend.Essential = Convert.ToInt32(essential);
                    newsItemprms.NewsItemToSend.EssentialType = Convert.ToInt32(essentialType);
                    newsItemprms.NewsItemToSend.ArticleSummary = articleSummary;
                    newsItemprms.NewsItemToSend.ForTranslatation = false;
                    newsItemprms.NewsItemToSend.NewsItemNumber = 0;
                    newsItemprms.NewsItemToSend.IsTranslated = false;
                    newsItemprms.NewsItemToSend.IsPending = false;
                    newsItemprms.NewsItemToSend.SummaryA = GetSummaryA(SummaryA);
                }

                if (newsItemprms.NewsItemToSend.Summary == null || newsItemprms.NewsItemToSend.Summary.Trim() == string.Empty)
                {
                    newsItemprms.NewsItemToSend.Summary = newsItemprms.NewsItemToSend.Title;
                }

                newsItemprms.Company = company;

                Logger.Log("Leave - DnB.Shany.Application.BusinessLogic.CreateNewsItem", 1381, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);


            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("newsItemEntity", newsItemprms));
                list.Add(new KeyValuePair<string, object>("newsItemTemplateName", newsItemTemplateName));
                list.Add(new KeyValuePair<string, object>("company", company));
                //list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


                Logger.Log(Errors.Error_5401013 + " - " + ex.Message, 5401013, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(FriednlyMessages.Error_5401013 + " - " + ex.Message, ex.Message, ex);
            }

        }

        /// <summary>
        /// Creates news item with an existing news item entity
        /// </summary>
        /// <param name="newsItemEntity">news item to send</param>
        /// <param name="newsItemTemplateName">template name to set</param>
        /// <returns>NewsItemCreationParameters to return</returns>
        public static void SendNewsItem(
            NewsItemCreationParameters newsItemprms,
            string newsItemTemplateName)
        {
            try
            {
                Logger.Log("Enter - DnB.Shany.Application.BusinessLogic.CreateNewsItem", 332, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
                if (newsItemprms == null)
                {
                    throw new ArgumentNullException("newsItem parameters is null");
                }
                if (string.IsNullOrEmpty(newsItemTemplateName))
                {
                    throw new ArgumentNullException("newsItemTemplateName cannot be null or empty");
                }


                if (newsItemprms == null)
                    throw new ArgumentNullException("NewsItemCreationParameters argument passed to this ILOG function cannot be null");


                if (newsItemprms.NewsItemToSend.Summary == null ||  newsItemprms.NewsItemToSend.Summary.Trim() == string.Empty)
                {
                    newsItemprms.NewsItemToSend.Summary = newsItemprms.NewsItemToSend.Title;
                }

                newsItemprms.NewsItemTemplateName = newsItemTemplateName;

                Logger.Log("Leave - DnB.Shany.Application.BusinessLogic.CreateNewsItem", 224, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
                //return newsItemprms;

            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("newsItemEntity", newsItemprms));
                list.Add(new KeyValuePair<string, object>("newsItemTemplateName", newsItemTemplateName));
                //list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


                Logger.Log(Errors.Error_5401013 + " - " + ex.Message, 5401013, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(FriednlyMessages.Error_5401013 + " - " + ex.Message, ex.Message, ex);

            }
        }

        public static void SetNewTemplate(
            NewsItemCreationParameters newsItemprms,
            string newsItemTemplateName)
        {
            try
            {
                Logger.Log("Enter - DnB.Shany.Application.BusinessLogic.newsItemprms", 332, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
                if (newsItemprms == null)
                {
                    throw new ArgumentNullException("newsItem parameters is null");
                }
                if (string.IsNullOrEmpty(newsItemTemplateName))
                {
                    throw new ArgumentNullException("newsItemTemplateName cannot be null or empty");
                }


                if (newsItemprms == null)
                    throw new ArgumentNullException("NewsItemCreationParameters argument passed to this ILOG function cannot be null");
                newsItemprms.NewsItemTemplateName = newsItemTemplateName;

                Logger.Log("Leave - DnB.Shany.Application.BusinessLogic.newsItemprms", 224, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
                //return newsItemprms;

            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("newsItemEntity", newsItemprms));
                list.Add(new KeyValuePair<string, object>("newsItemTemplateName", newsItemTemplateName));
                //list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


                Logger.Log(Errors.Error_5401013 + " - " + ex.Message, 5401013, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(FriednlyMessages.Error_5401013 + " - " + ex.Message, ex.Message, ex);

            }
        }

        public static void SetTemplate(
            NewsItemCreationParameters newsItemprms,
            string newsItemTemplateName)
        {
            try
            {
                Logger.Log("Enter - DnB.Shany.Application.BusinessLogic.newsItemprms", 332, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
                if (newsItemprms == null)
                {
                    throw new ArgumentNullException("newsItem parameters is null");
                }
                if (string.IsNullOrEmpty(newsItemTemplateName))
                {
                    newsItemprms.NewsItemTemplateName = string.Empty;
                }
                else
                {
                    if (newsItemprms == null)
                        throw new ArgumentNullException("NewsItemCreationParameters argument passed to this ILOG function cannot be null");
                    newsItemprms.NewsItemTemplateName = newsItemTemplateName;
                }

                Logger.Log("Leave - DnB.Shany.Application.BusinessLogic.newsItemprms", 224, Logger.LogCategories.System, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);
                //return newsItemprms;

            }
            catch (Exception ex)
            {

                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("newsItemEntity", newsItemprms));
                list.Add(new KeyValuePair<string, object>("newsItemTemplateName", newsItemTemplateName));
                //list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


                Logger.Log(Errors.Error_5401013 + " - " + ex.Message, 5401013, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(FriednlyMessages.Error_5401013 + " - " + ex.Message, ex.Message, ex);

            }
        }
        #endregion NewsItem

        #region Dates
        /// <summary>
        ///  Get Date After Specified Years
        /// </summary>
        /// <param name="date">spesific date</param>
        /// <param name="numOfDays">num of Years to add to the Date</param>
        /// <returns></returns>
        public static DateTime AddYears(DateTime date, int numOfYears)
        {
            return date.AddYears(numOfYears);
        }

        /// <summary>
        ///  Get Date After Specified Months
        /// </summary>
        /// <param name="date">spesific date</param>
        /// <param name="numOfDays">num of Months to add to the Date</param>
        /// <returns></returns>
        public static DateTime AddMonths(DateTime date, int numOfMonths)
        {
            return date.AddMonths(numOfMonths);
        }
        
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

        #region Role
        /// <summary>
        /// ShanyRoleProvider  IsUserInRole
        /// </summary>
        /// <param name="role"></param>
        /// <returns></returns>
        public static bool IsAuthorized(string operation)
        {
            ShanyAuthorizationProvider provider = new ShanyAuthorizationProvider();
            return provider.IsAuthorized(operation);
        }
        #endregion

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

        /// <summary>
        /// method that helps to trace the location of the code in the desicion table
        /// </summary>
        /// <param name="location"> the row and the column in the desicion table for example: "3,5"</param>
    }

}
