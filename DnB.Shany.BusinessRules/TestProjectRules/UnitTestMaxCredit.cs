using System;
using System.Text;
using System.Collections.Generic;
using System.Linq;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.Core.Security;
using DnB.Shany.Core.BusinessEntities;
using DnB.Shany.Core.BusinessEntities.QueryService;
using System.Security.Principal;
using System.Threading;
using DnB.Shany.QueueManager.BusinessEntities;
using System.Data.Objects.DataClasses;
using DnB.Shany.BusinessRules.Logic;
using DnB.Shany.BusinessRules.Entities;
using DnB.Shany.Data.Extentions;
using DnB.Shany.Core.BusinessLogic;
using DnB.Shany.Common;
using DnB.Shany.Core.Metadata;

namespace TestProjectRules
{
    [TestClass]
    public class UnitTestMaxCredit
    {
        public UnitTestMaxCredit()
        {
        }

        private TestContext testContextInstance;

        /// <summary>
        ///Gets or sets the test context which provides
        ///information about and functionality for the current test run.
        ///</summary>
        public TestContext TestContext
        {
            get
            {
                return testContextInstance;
            }
            set
            {
                testContextInstance = value;
            }
        }

        #region Additional test attributes
        //
        // You can use the following additional attributes as you write your tests:
        //
        // Use ClassInitialize to run code before running the first test in the class
        // [ClassInitialize()]
        // public static void MyClassInitialize(TestContext testContext) { }
        //
        // Use ClassCleanup to run code after all tests in a class have run
        // [ClassCleanup()]
        // public static void MyClassCleanup() { }
        //
        // Use TestInitialize to run code before running each test 
        // [TestInitialize()]
        // public void MyTestInitialize() { }
        //
        // Use TestCleanup to run code after each test has run
        [TestCleanup()]
        public void MyTestCleanup() 
        {
            // clean cache
            Cache.GetDefaultCache().Flush();
        }
        
        #endregion

        [TestMethod, Owner("Ran")]
        public void TestSpecialMaxCreditText()
        {
            try
            {
                Company MyCompany = null;
                Report myReport = new Report();

                RulesWrapper rulesWrapper = new RulesWrapper();
                Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                ShanyUserServices security = new ShanyUserServices();
                ShanyUser currentUser = security.GetUser();
                EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot)
                {
                    UserID = currentUser.ID
                };
                EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

                #region Score

                CompanyScore myScore = CompanyScore.CreateCompanyScore(Guid.NewGuid(), false,
                            "ran", DateTime.Now, Guid.Empty,DateTime.Now, Guid.Empty, false);
                //myScore.DnBRank = 1; //NQ
                //myScore.DnBRank = 2; //NA
                //myScore.DnBRank = 3; //NB

                myScore.DnBRank = 4; //1
                //myScore.DnBRank = 5; //2
                //myScore.DnBRank = 6; //3

                myScore.AutoRank = null;
                //myScore.AutoRank = 1;//NA

                myScore.Score = 20;

                #endregion

                #region MaxCredit

                //MaxCredit newMC = MaxCredit.CreateMaxCredit(Guid.NewGuid(), false, "", DateTime.Now,
                //                           Guid.NewGuid(),DateTime.Now,Guid.NewGuid(), false, 0, 0);

                MaxCredit newMC = MaxCredit.CreateMaxCredit(Guid.NewGuid(), false, "", DateTime.Now, Guid.NewGuid(), DateTime.Now, Guid.NewGuid(), false, 1);
                newMC.RecomandedMaxCredit = 10;
                #endregion

                #region GetCompany

                //string Id = "c1e13dde-6880-409f-b8c4-126a4edea60b";
                string Id = "A9FE2489-86A1-4DFB-A0FB-0B15E641EBA4";

                Query query = new Query
                {
                    EntityType = typeof(Company).Name,
                    Skip = 0,
                    Take = 1,
                    OrderBy = "ID",
                    Filter = new Condition
                    {
                        Field = "ID",
                        ConditionType = ConditionType.And,
                        Operator = QueryOperator.Equal,
                        Value = Id
                    }
                };
                query.EntitiesToInclude = new List<string>() { "Report", "PrimaryCompanyScoreID" };
                                
                List<EntityObject> list = entityService.Query(query, true);

                if (list != null && list.Count > 0)
                {
                    MyCompany = list[0] as Company;
                    //MyCompany.GuardianStatus = (int)DnB.Shany.Application.BusinessEntities.Company_PickListFiled.GuardianStatus.Receivership; // בכינוס נכסים
                    MyCompany.GuardianStatus = null;
                    //MyCompany.MainStatus = 29; // בכניסה למחיקה
                    MyCompany.MainStatus = 5; // םעילה
                    
                    //MyCompany.CompanyType = 14; // שותפות רשומה
                    //MyCompany.CompanyType = 11; // אגודה שיתופית
                    MyCompany.CompanyType = 3; // חברה

                    //MyCompany.ScoreStatus = 2; // לא פעיל
                    MyCompany.ScoreStatus = 1; // פעיל

                    //MyCompany.CompanySubType = (int)DnB.Shany.Application.BusinessEntities.Company_PickListFiled.CompanySubType.Company_Public;
                    MyCompany.CompanySubType = 4; // חברה פרטית

                    MyCompany.TradeInStockMarket = 2; // לא
                    //MyCompany.TradeInStockMarket = 1; // כן
                    
                    if (MyCompany.Report != null && MyCompany.Report.Count > 0)
                    {
                        myReport = MyCompany.Report.OrderBy(item=>item.CreationDate).FirstOrDefault();
                    }
                }
                #endregion

                #region Get MaxCreditTranslation table

                //query = new Query
                //{
                //    EntityType = typeof(MaxCreditTranslation).Name,
                //    Skip = 0,
                //    Take = int.MaxValue,
                //    OrderBy = "ID",                    
                //};
                //list = entityService.Query(query, true);

                //if (list != null && list.Count > 0)
                //{
                //    List<MaxCreditTranslation> listMCtranslation = new List<MaxCreditTranslation>();
                //    listMCtranslation = list.Cast<MaxCreditTranslation>().ToList();

                //    Cache cache = Cache.GetDefaultCache();
                //    cache.Insert("MaxCreditTranslation", listMCtranslation, DateTime.Now.AddDays(1));
                //}
                #endregion

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = MyCompany;
                newsItemCreationParameters.NewsItemTemplateName = "5";

                MaxCredit AfterEntity = newMC;
                MaxCredit BeforeEntity = newMC;

                RelatedEntities.Add(newMC.GetType(), newMC);
                RelatedEntities.Add(MyCompany.GetType(), MyCompany);
                RelatedEntities.Add(myReport.GetType(), myReport);
                RelatedEntities.Add(myScore.GetType(), myScore);

                string useCaseKey = "SpecialMaxCreditText";
                string folder = "MaxCredit";
                string assembly = "DnB.Shany.BusinessRules.RulesMaxCredit";

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, BeforeEntity, AfterEntity, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                //Assert.AreEqual(3, newMC.MaxCreditKey.Value);
                //Assert.AreEqual("CashORguaranteesCompanyType", newsItemCreationParameters.NewsItemTemplateName);
                Assert.AreEqual("NonCommercialCompanyType", newsItemCreationParameters.NewsItemTemplateName);
                //Assert.AreEqual("CashORguaranteesCompanyType", newMC.MaxCreditText);
                
                string T = newMC.MaxCreditText;
            }
            catch(Exception ex)
            {
                string msg = ex.Message;
            }
        }

        [TestMethod, Owner("Ran")]
        public void TestMaxCreditPhase1()
        {
            try
            {   
                RulesWrapper rulesWrapper = new RulesWrapper();
                Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                ShanyUserServices security = new ShanyUserServices();
                ShanyUser currentUser = security.GetUser();
                EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot)
                {
                    UserID = currentUser.ID
                };
                EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

                #region Score 

                CompanyScore myScore = CompanyScore.CreateCompanyScore(Guid.NewGuid(), false,
                            "ran", DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, false);
                //myScore.DnBRank = 1; //NQ
                //myScore.DnBRank = 2; //NA
                //myScore.DnBRank = 3; //NB

                myScore.DnBRank = 4; //1
                //myScore.DnBRank = 5; //2
                //myScore.DnBRank = 6; //3
                //myScore.DnBRank = 9; //4

                myScore.AutoRank = null;
                //myScore.AutoRank = 1;//NA
                //myScore.AutoRank = 2;//NQ
                //myScore.AutoRank = 3;//MD
                //myScore.AutoRank = 4;//NB
                //myScore.AutoRank = 5;//4

                myScore.Score = 150;

                myScore.PENDINGDR = false;


                #endregion

                #region Company Score Statistics

                CompanyScoreStatistics myScoreStat = new CompanyScoreStatistics();
                //myScoreStat.EmployeeStatisticsExistsOnLast3Years = true;
                //myScoreStat.TurnoversExistsOnLast3Years = true;
                myScoreStat.TurnoversUpdatedLast3Years = true;
                myScoreStat.TurnoversSumLast3Years = 5000;                
                myScoreStat.SicCode4Digits = 7699;
                myScoreStat.SicCode8Digits = 76991302;

                #endregion

                #region MaxCredit

                MaxCredit newMC = MaxCredit.CreateMaxCredit(Guid.NewGuid(), false, "", DateTime.Now, Guid.NewGuid(), 
                                                            DateTime.Now, Guid.NewGuid(), false, 1);
                //newMC.MaxCreditDueDate = DateTime.Now.AddDays(10);
                newMC.MaxCreditDueDate = null;
                //newMC.EconomistMaxCredit = 15;
                newMC.EconomistMaxCredit = 0;

                newMC.RecomandedMaxCredit = 10;
                
                #endregion

                #region Get Company,last Report and set company type and status

                Company MyCompany = null;
                Report myReport = new Report();

                //string Id = "c1e13dde-6880-409f-b8c4-126a4edea60b";
                string Id = "A9FE2489-86A1-4DFB-A0FB-0B15E641EBA4";

                Query query = new Query
                {
                    EntityType = typeof(Company).Name,
                    Skip = 0,
                    Take = 1,
                    OrderBy = "ID",
                    Filter = new Condition
                    {
                        Field = "ID",
                        ConditionType = ConditionType.And,
                        Operator = QueryOperator.Equal,
                        Value = Id
                    }
                };
                query.EntitiesToInclude = new List<string>() { "Report", "PrimaryCompanyScoreID", "PrimaryCompanyScoreID.CompanyScoreStatistics" };

                List<EntityObject> list = entityService.Query(query, true);

                if (list != null && list.Count > 0)
                {
                    MyCompany = list[0] as Company;
                    //MyCompany.GuardianStatus = (int)DnB.Shany.Application.BusinessEntities.Company_PickListFiled.GuardianStatus.Receivership; // בכינוס נכסים
                    MyCompany.GuardianStatus = null;
                    //MyCompany.MainStatus = 29; // בכניסה למחיקה
                    MyCompany.MainStatus = 5; // פעילה

                    //MyCompany.CompanyType = 14; // שותפות רשומה
                    //MyCompany.CompanyType = 11; // אגודה שיתופית
                    MyCompany.CompanyType = 3; // חברה

                    //MyCompany.ScoreStatus = 2; // לא פעיל
                    MyCompany.ScoreStatus = 1; // פעיל

                    //MyCompany.CompanySubType = (int)DnB.Shany.Application.BusinessEntities.Company_PickListFiled.CompanySubType.Company_Public;
                    MyCompany.CompanySubType = 4; // חברה פרטית

                    MyCompany.TradeInStockMarket = 2; // לא
                    //MyCompany.TradeInStockMarket = 1; // כן

                    if (MyCompany.Report != null && MyCompany.Report.Count > 0)
                    {
                        myReport = MyCompany.Report.OrderBy(item => item.CreationDate).FirstOrDefault();
                    }                 
                    
                }
                #endregion                

                #region Get MaxCreditDefinition table and inset to cache

                query = new Query
                {
                    EntityType = typeof(MaxCreditDefinition).Name,
                    Skip = 0,
                    Take = int.MaxValue,
                    OrderBy = "ID",
                };
                list = entityService.Query(query, true);

                List<MaxCreditDefinition> listMCDefinition = new List<MaxCreditDefinition>();

                if (list != null && list.Count > 0)
                {                    
                    listMCDefinition = list.Cast<MaxCreditDefinition>().ToList();

                    Cache cache = Cache.GetDefaultCache();
                    cache.Insert("MaxCreditDefinition", listMCDefinition, DateTime.Now.AddDays(1));
                }

                #endregion

                #region Get ScoreModelDefinition table and inset to cache

                query = new Query
                {
                    EntityType = typeof(ScoreModelDefinition).Name,
                    Skip = 0,
                    Take = int.MaxValue,
                    OrderBy = "ID",
                };
                list = entityService.Query(query, true);

                List<ScoreModelDefinition> listScoreModelDefinition = new List<ScoreModelDefinition>();

                if (list != null && list.Count > 0)
                {                    
                    listScoreModelDefinition = list.Cast<ScoreModelDefinition>().ToList();

                    Cache cache = Cache.GetDefaultCache();
                    cache.Insert("ScoreModelDefinition", listScoreModelDefinition, DateTime.Now.AddDays(1));
                }

                #endregion

                //למצב שיש צורך בחישוב מקס קרדיט בסיסי
                #region get Specific MaxCreditDefinition and ScoreModelDefinition
                ScoreModelDefinition currentSM = new ScoreModelDefinition();
                MaxCreditDefinition currentMDD = new MaxCreditDefinition();

                //if (MyCompany.PrimarySic != null)
                if (myScoreStat != null && myScoreStat.SicCode4Digits != null && myScoreStat.SicCode4Digits != 0)                
                {
                    int sic4 = myScoreStat.SicCode4Digits.Value;

                    currentSM = listScoreModelDefinition.Where(item => Convert.ToInt32(item.SicFrom) <= sic4 &&
                                                                       Convert.ToInt32(item.SicTo) >= sic4).FirstOrDefault();

                    if (myScoreStat.EmployeeStatisticCountLast3Years.HasValue)
                    {
                        currentMDD = listMCDefinition.Where(item => item.ScoreModelDefinitionID == currentSM.ID &&
                                                      item.NumOfEmployeeFrom <= myScoreStat.EmployeeStatisticCountLast3Years.Value &&
                                                      item.NumOfEmployeeTo >= myScoreStat.EmployeeStatisticCountLast3Years.Value).FirstOrDefault();
                    }
                    else
                    {
                        if (myScoreStat.TurnoversSumLast3Years.HasValue)
                        {
                            currentMDD = listMCDefinition.Where(item => item.ScoreModelDefinitionID == currentSM.ID &&
                                                          item.TurnoverSumFrom <= myScoreStat.TurnoversSumLast3Years.Value &&
                                                          item.TurnoverSumTo >= myScoreStat.TurnoversSumLast3Years.Value).FirstOrDefault();
                        }
                        else // no turnovers and no employee stat - take record according to minimum employee count
                        {
                            currentMDD = listMCDefinition.Where(item => item.ScoreModelDefinitionID == currentSM.ID &&
                                                       item.NumOfEmployeeFrom <= 1 &&
                                                       item.NumOfEmployeeTo >= 1).FirstOrDefault();
                        }
                    }

                    if (currentMDD == null)
                    {
                        currentMDD = listMCDefinition.Where(item => item.ScoreModelDefinitionID == currentSM.ID &&
                                                       item.NumOfEmployeeFrom <= 1 &&
                                                       item.NumOfEmployeeTo >= 1).FirstOrDefault();
                    }
                    
                }

                #endregion

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = MyCompany;

                MaxCredit AfterEntity = newMC;
                MaxCredit BeforeEntity = newMC;

                //RelatedEntities.Add(newMC.GetType(), newMC);
                RelatedEntities.Add(MyCompany.GetType(), MyCompany);
                RelatedEntities.Add(myReport.GetType(), myReport);
                RelatedEntities.Add(myScore.GetType(), myScore);
                RelatedEntities.Add(myScoreStat.GetType(), myScoreStat);

                //למצב שיש צורך בחישוב מקס קרדיט בסיסי
                RelatedEntities.Add(currentSM.GetType(), currentSM);
                RelatedEntities.Add(currentMDD.GetType(), currentMDD);

                string useCaseKey = "SpecialMaxCreditText";
                string folder = "MaxCredit";
                string assembly = "DnB.Shany.BusinessRules.RulesMaxCredit";

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, BeforeEntity, AfterEntity, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                Assert.AreEqual("RecommendedCreditLine", newsItemCreationParameters.NewsItemTemplateName);
                //Assert.AreEqual("NonCommercialCompanyType", newsItemCreationParameters.NewsItemTemplateName);
                Assert.AreEqual(2, newMC.RowNum);
            }
            catch (Exception ex)
            {
                string msg = ex.Message;
            }

        }

        [TestMethod, Owner("Ran")]
        public void TestMaxCreditPhase2()
        {
            try
            {
                RulesWrapper rulesWrapper = new RulesWrapper();
                Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                ShanyUserServices security = new ShanyUserServices();
                ShanyUser currentUser = security.GetUser();
                EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot)
                {
                    UserID = currentUser.ID
                };
                EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);
                       
                #region MaxCredit

                MaxCredit newMC = MaxCredit.CreateMaxCredit(Guid.NewGuid(), false, "", DateTime.Now, Guid.NewGuid(), DateTime.Now, Guid.NewGuid(), false, 1);

                //newMC.MaxCreditDueDate = DateTime.Now.AddDays(-1);
                newMC.RecomandedMaxCredit = 10;

                #endregion

                #region Score
                CompanyScore myScore = new CompanyScore();
                //CompanyScore myScore = CompanyScore.CreateCompanyScore(Guid.NewGuid(), false,
                //            "ran", DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, false);
                ////myScore.DnBRank = 1; //NQ
                ////myScore.DnBRank = 2; //NA
                ////myScore.DnBRank = 3; //NB
                //myScore.DnBRank = 6; //3	
                ////myScore.DnBRank = 9; // 4
                ////myScore.AutoRank = 5; // auto 4 
                //myScore.Score = 12;
                //myScore.PENDINGDR = null;
                //myScore.AutoRank = null;
                ////myScore.PENDINGDR = false;
                //// myScore.AutoRank = 1; // NA 

                #endregion

                #region Company Score Statistics

                CompanyScoreStatistics myScoreStat = new CompanyScoreStatistics();
                //myScoreStat.SicCode4Digits = "7699";
                ////myScoreStat.SicCode4Digits = null;
                //myScoreStat.SicCode8Digits = "76991302";
                //myScoreStat.EmployeeStatisticCountLast3Years = 2000;
                //myScoreStat.EmployeeStatisticUpdatedLast3Years = false;
                //myScoreStat.TurnoversUpdatedLast3Years = false;
                

                #endregion                

                #region Get Company,last Report and set company type and status

                Company MyCompany = null;
                Report myReport = new Report();

                //string Id = "c1e13dde-6880-409f-b8c4-126a4edea60b";
                string Id = "a9fe2489-86a1-4dfb-a0fb-0b15e641eba4";

                Query query = new Query
                {
                    EntityType = typeof(Company).Name,
                    Skip = 0,
                    Take = 1,
                    OrderBy = "ID",
                    Filter = new Condition
                    {
                        Field = "ID",
                        ConditionType = ConditionType.And,
                        Operator = QueryOperator.Equal,
                        Value = Id
                    }
                };
                query.EntitiesToInclude = new List<string>() { "Report", "PrimaryCompanyScoreID", "PrimaryCompanyScoreID.CompanyScoreStatistics" };

                List<EntityObject> list = entityService.Query(query, true);

                if (list != null && list.Count > 0)
                {
                    MyCompany = list[0] as Company;
                    //MyCompany.Status = 9;// בהפסקת פעילות
                    //MyCompany.Status = 1;// פעיל
                    
                    //MyCompany.CompanyType = 3; // חברה			

                    if (MyCompany.Report != null && MyCompany.Report.Count > 0)
                    {
                        myReport = MyCompany.Report.OrderBy(item => item.CreationDate).FirstOrDefault();
                    }

                    if (MyCompany.PrimaryCompanyScoreID != null)
                    {
                        myScore = MyCompany.PrimaryCompanyScoreID;

                        //Get Company Score Statistics
                        if (MyCompany.PrimaryCompanyScoreID.CompanyScoreStatistics != null)
                        {
                            myScoreStat = MyCompany.PrimaryCompanyScoreID.CompanyScoreStatistics;
                        }
                    }
                }
                #endregion

                #region Get MaxCreditDefinition table and insert to cache

                query = new Query
                {
                    EntityType = typeof(MaxCreditDefinition).Name,
                    Skip = 0,
                    Take = int.MaxValue,
                    OrderBy = "ID",
                };
                list = entityService.Query(query, true);

                List<MaxCreditDefinition> listMCDefinition = new List<MaxCreditDefinition>();

                if (list != null && list.Count > 0)
                {
                    listMCDefinition = list.Cast<MaxCreditDefinition>().ToList();

                    Cache cache = Cache.GetDefaultCache();
                    cache.Insert("MaxCreditDefinition", listMCDefinition, DateTime.Now.AddDays(1));
                }

                #endregion

                #region Get ScoreModelDefinition table and insert to cache

                query = new Query
                {
                    EntityType = typeof(ScoreModelDefinition).Name,
                    Skip = 0,
                    Take = int.MaxValue,
                    OrderBy = "ID",
                };
                list = entityService.Query(query, true);

                List<ScoreModelDefinition> listScoreModelDefinition = new List<ScoreModelDefinition>();

                if (list != null && list.Count > 0)
                {
                    listScoreModelDefinition = list.Cast<ScoreModelDefinition>().ToList();

                    Cache cache = Cache.GetDefaultCache();
                    cache.Insert("ScoreModelDefinition", listScoreModelDefinition, DateTime.Now.AddDays(1));
                }

                #endregion

                #region Get AvgTurnoverForSic table and insert to cache

                query = new Query
                {
                    EntityType = typeof(AvgTurnoverForSic).Name,
                    Skip = 0,
                    Take = int.MaxValue,
                    OrderBy = "ID",
                };
                list = entityService.Query(query, true);

                List<AvgTurnoverForSic> listAvgTurnovers = new List<AvgTurnoverForSic>();

                if (list != null && list.Count > 0)
                {
                    listAvgTurnovers = list.Cast<AvgTurnoverForSic>().ToList();

                    Cache cache = Cache.GetDefaultCache();
                    cache.Insert("AvgTurnoverForSic", listAvgTurnovers, DateTime.Now.AddDays(1));
                }

                #endregion

                //למצב שיש צורך בחישוב מקס קרדיט בסיסי
                #region get Specific MaxCreditDefinition and ScoreModelDefinition
                ScoreModelDefinition currentSM = new ScoreModelDefinition();
                MaxCreditDefinition currentMDD = new MaxCreditDefinition();
               
                // if (myScoreStat != null && myScoreStat.SicCode4Digits != string.Empty)
               
                if (myScoreStat != null && myScoreStat.SicCode4Digits != 0)
                {
                    int sic4 = Convert.ToInt32(myScoreStat.SicCode4Digits);

                    currentSM = listScoreModelDefinition.Where(item => Convert.ToInt32(item.SicFrom) <= sic4 &&
                                                                       Convert.ToInt32(item.SicTo) >= sic4).FirstOrDefault();

                    if (myScoreStat.EmployeeStatisticCountLast3Years.HasValue)
                    {
                        currentMDD = listMCDefinition.Where(item => item.ScoreModelDefinitionID == currentSM.ID &&
                                                      item.NumOfEmployeeFrom <= myScoreStat.EmployeeStatisticCountLast3Years.Value &&
                                                      item.NumOfEmployeeTo >= myScoreStat.EmployeeStatisticCountLast3Years.Value).FirstOrDefault();
                    }
                    else
                    {
                        if (myScoreStat.TurnoversSumLast3Years.HasValue)
                        {
                            currentMDD = listMCDefinition.Where(item => item.ScoreModelDefinitionID == currentSM.ID &&
                                                          item.TurnoverSumFrom <= myScoreStat.TurnoversSumLast3Years.Value &&
                                                          item.TurnoverSumTo >= myScoreStat.TurnoversSumLast3Years.Value).FirstOrDefault();
                        }
                        else // no turnovers and no employee stat
                        {
                            currentMDD = listMCDefinition.Where(item => item.ScoreModelDefinitionID == currentSM.ID &&
                                                       item.NumOfEmployeeFrom <= 1 &&
                                                       item.NumOfEmployeeTo >= 1).FirstOrDefault();
                        }
                    }

                }

                #endregion

                #region ilog prop
                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = MyCompany;

                MaxCredit AfterEntity = newMC;
                MaxCredit BeforeEntity = newMC;

                RelatedEntities.Add(newMC.GetType(), newMC);
                RelatedEntities.Add(MyCompany.GetType(), MyCompany);
                if (myReport != null)
                {
                    RelatedEntities.Add(myReport.GetType(), myReport);
                }
                RelatedEntities.Add(myScore.GetType(), myScore);
                RelatedEntities.Add(myScoreStat.GetType(), myScoreStat);

                //למצב שיש צורך בחישוב מקס קרדיט בסיסי
                RelatedEntities.Add(currentSM.GetType(), currentSM);
                RelatedEntities.Add(currentMDD.GetType(), currentMDD);

                string useCaseKey = "SpecialMaxCreditText";
                string folder = "MaxCredit";
                string assembly = "DnB.Shany.BusinessRules.RulesMaxCredit";
                #endregion

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, BeforeEntity, AfterEntity, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                Assert.AreEqual("OneHundredThousandRecommendedCreditLine", newsItemCreationParameters.NewsItemTemplateName);
                Assert.AreEqual(13, newMC.RowNum);

                string T = newMC.MaxCreditText;
            }
            catch (Exception ex)
            {
                string msg = ex.Message;
            }

        }

        [TestMethod, Owner("Ran")]
        public void TestMaxCreditPhase3()
        {
            try
            {
                Company MyCompany = null;
                Report myReport = new Report();

                RulesWrapper rulesWrapper = new RulesWrapper();
                Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                ShanyUserServices security = new ShanyUserServices();
                ShanyUser currentUser = security.GetUser();
                EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot)
                {
                    UserID = currentUser.ID
                };
                EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false); 
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);



                #region Score

                CompanyScore myScore = CompanyScore.CreateCompanyScore(Guid.NewGuid(), false,
                            "ran", DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, false);
                //myScore.DnBRank = 1; //NQ
                //myScore.DnBRank = 2; //NA
                //myScore.DnBRank = 3; //NB

                myScore.DnBRank = 4; //1
                //myScore.DnBRank = 5; //2
                //myScore.DnBRank = 6; //3

                myScore.AutoRank = null;
                //myScore.AutoRank = 1;//NA

                myScore.Score = 20;

                #endregion

                #region MaxCredit

                MaxCredit newMC = MaxCredit.CreateMaxCredit(Guid.NewGuid(), false, "", DateTime.Now, Guid.NewGuid(), DateTime.Now, Guid.NewGuid(), false, 1);
                #endregion

                #region GetCompany

                string Id = "c1e13dde-6880-409f-b8c4-126a4edea60b";

                Query query = new Query
                {
                    EntityType = typeof(Company).Name,
                    Skip = 0,
                    Take = 1,
                    OrderBy = "ID",
                    Filter = new Condition
                    {
                        Field = "ID",
                        ConditionType = ConditionType.And,
                        Operator = QueryOperator.Equal,
                        Value = Id
                    }
                };
                query.EntitiesToInclude = new List<string>() { "Report" };

                List<EntityObject> list = entityService.Query(query, true);

                if (list != null && list.Count > 0)
                {
                    MyCompany = list[0] as Company;
                    //MyCompany.GuardianStatus = (int)DnB.Shany.Application.BusinessEntities.Company_PickListFiled.GuardianStatus.Receivership; // בכינוס נכסים
                    MyCompany.GuardianStatus = null;
                    MyCompany.MainStatus = 29; // בכניסה למחיקה

                    //MyCompany.CompanyType = 14; // שותפות רשומה
                    //MyCompany.CompanyType = 11; // אגודה שיתופית
                    MyCompany.CompanyType = 3; // חברה

                    //MyCompany.ScoreStatus = 2; // לא פעיל
                    MyCompany.ScoreStatus = 1; // פעיל

                    MyCompany.CompanySubType = (int)DnB.Shany.Application.BusinessEntities.Company_PickListFiled.CompanySubType.Company_Public;

                    MyCompany.TradeInStockMarket = 2; // לא
                    //MyCompany.TradeInStockMarket = 1; // כן
                    if (MyCompany.Report != null && MyCompany.Report.Count > 0)
                    {
                        myReport = MyCompany.Report.OrderBy(item => item.CreationDate).FirstOrDefault();
                    }
                }
                #endregion

                #region Get MaxCreditTranslation table

                //query = new Query
                //{
                //    EntityType = typeof(MaxCreditTranslation).Name,
                //    Skip = 0,
                //    Take = int.MaxValue,
                //    OrderBy = "ID",
                //};
                //list = entityService.Query(query, true);

                //if (list != null && list.Count > 0)
                //{
                //    List<MaxCreditTranslation> listMCtranslation = new List<MaxCreditTranslation>();
                //    listMCtranslation = list.Cast<MaxCreditTranslation>().ToList();

                //    Cache cache = Cache.GetDefaultCache();
                //    cache.Insert("MaxCreditTranslation", listMCtranslation, DateTime.Now.AddDays(1));
                //}
                #endregion

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = MyCompany;

                MaxCredit AfterEntity = newMC;
                MaxCredit BeforeEntity = newMC;

                RelatedEntities.Add(newMC.GetType(), newMC);
                RelatedEntities.Add(MyCompany.GetType(), MyCompany);
                RelatedEntities.Add(myReport.GetType(), myReport);
                RelatedEntities.Add(myScore.GetType(), myScore);

                string useCaseKey = "SpecialMaxCreditText";
                string folder = "MaxCredit";
                string assembly = "DnB.Shany.BusinessRules.RulesMaxCredit";

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, BeforeEntity, AfterEntity, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                //Assert.AreEqual(3, newMC.MaxCreditKey.Value);
                Assert.AreEqual("", newMC.MaxCreditText);

                string T = newMC.MaxCreditText;
            }
            catch (Exception ex)
            {
                string msg = ex.Message;
            }

        }
    }
}
