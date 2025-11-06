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
using DnB.Shany.BusinessRules.IlogExtentions;

namespace TestProjectRules
{
    /// <summary>
    /// Summary description for UnitTest1
    /// </summary>
    [TestClass]
    public class UnitTestTurnovers
    {
        public UnitTestTurnovers()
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
        // [TestCleanup()]
        // public void MyTestCleanup() { }
        //
        #endregion

        [TestMethod, Owner("Ran")]
        public void ValidatePreSavingTurnover()
        {
            try
            {
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                EntityValidation rules = new EntityValidation();

                Turnovers after = Turnovers.CreateTurnovers(Guid.NewGuid(),
                    false, "", DateTime.Now, Guid.NewGuid(), DateTime.Now, Guid.NewGuid(), false, 1,
                    1, 2010, 2, // מכירות = 2
                    200, 8, 200, 1, 1,false);

                after.ExportSum = 300;
                after.CalculatedExportSum = 600;                

                Guid guidID = new Guid("BAD21A1A-9399-495A-8EDA-1248047677E7");
                Company company = new Company();
                company.ID = guidID;
                company.Name = "Test";
                company.EstablishDate = null;// new DateTime(2010, 12, 01);
                company.EstablishYear = 2011;
                company.SalesStartDate = new DateTime(2010, 09, 01);
                company.EstimatedTurnover = 300;

                after.Company = company;                

                Turnovers before = null;

                RulesWrapper rrr = new RulesWrapper();
                

                ShanyValidationResult res = new ShanyValidationResult();
                bool isSuccess;
                
                isSuccess = rules.ValidateWithIlog(before, after, null, ref res);

                //Assert.Equals(res.ChildValidations.Count(),3);

            }
            catch (Exception ex)
            {
                string msg = ex.Message;
            }

        }

        [TestMethod, Owner("Ran")]
        public void TestDeviation()
        {
            try
            {
                Company MyCompany = null;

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

                #region Query

                string Id = "9239ADBF-3ED7-4208-AF08-3B9FE3C1DF68";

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
                query.EntitiesToInclude = new List<string>() { "Turnovers" };

                #endregion

                List<EntityObject> list = entityService.Query(query, true);                

                if (list != null && list.Count > 0)
                {
                    MyCompany = list[0] as Company;
                    RelatedEntities.Add(MyCompany.GetType(), MyCompany);

                    NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                    newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                    newsItemCreationParameters.Company = MyCompany;

                    Turnovers BeforeEntity = null;
                    Turnovers AfterEntity = Turnovers.CreateTurnovers(Guid.NewGuid(),
                    false, "", DateTime.Now, Guid.NewGuid(), DateTime.Now, Guid.NewGuid(), false, 1, // מחזורים
                    1, 2011, 2, // מכירות = 2
                    800, 8, 800, 1, 1, false);

                    AfterEntity.SaveWithDeviation = true;

                    string useCaseKey = "TurnoversNewsItem";
                    string folder = "Turnovers";
                    string assembly = "DnB.Shany.BusinessRules.RulesTurnovers";

                    rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, BeforeEntity, AfterEntity, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                    Assert.AreEqual("A", AfterEntity.CheckDeviation);

                    

                    
                }

                

            }
            catch (Exception ex)
            {
                string msg = ex.Message;
            }
        }

        [TestMethod, Owner("Ran")]
        public void TestEstimatedTurnover()
        {
            try
            {
                Company MyCompany = null;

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

                CompanySic myCmpSic = null;
                AvgTurnoverForSic avgForSic = null;                

                #region Queries

                string Id = "896CEE9F-39C1-488D-ABCC-0001615F7E1F";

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
                query.EntitiesToInclude = new List<string>() { "PrimaryEmpoyeesStatistic", "PrimarySic", "CompanySics" };
                                
                List<EntityObject> list = entityService.Query(query, true);

                if (list != null && list.Count > 0)
                {
                    MyCompany = list[0] as Company;
                    RelatedEntities.Add(MyCompany.GetType(), MyCompany);                   

                    if (MyCompany.CompanySics != null && MyCompany.CompanySics.Count > 0)
                    {
                        myCmpSic = MyCompany.CompanySics.Where(cs => cs.IsPrimary).FirstOrDefault();
                    }

                    if (MyCompany.PrimarySic != null)
                    {
                        string SicCode = MyCompany.PrimarySic.SicCode;

                        Query query1 = new Query
                        {
                            EntityType = typeof(AvgTurnoverForSic).Name,
                            Skip = 0,
                            Take = 1,
                            OrderBy = "ID",
                            Filter = new Condition
                            {
                                Field = "SicCode",
                                ConditionType = ConditionType.And,
                                Operator = QueryOperator.Equal,
                                Value = SicCode
                            }
                        };
                        List<EntityObject> AvgTurnoverForSiclist = entityService.Query(query1, true);

                        if (AvgTurnoverForSiclist != null && AvgTurnoverForSiclist.Count > 0)
                        {
                            avgForSic = AvgTurnoverForSiclist[0] as AvgTurnoverForSic;
                        }
                    }            

                }

                #endregion

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = MyCompany;

                Company BeforeEntity = null;
                Company AfterEntity = MyCompany;

               // RelatedEntities.Add(avgForSic.GetType(), avgForSic);
               // RelatedEntities.Add(myCmpSic.GetType(), myCmpSic);
                
                string useCaseKey = "EstimatedSalesTurnover";
                string folder = "Turnovers";
                string assembly = "DnB.Shany.BusinessRules.RulesTurnovers";

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, BeforeEntity, AfterEntity, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                Assert.AreEqual(2000000, AfterEntity.EstimatedTurnover);
            }
            catch (Exception ex)
            {
                string msg = ex.Message;                
            }

        }

        [TestMethod, Owner("Ran")]
        public void TestNews()
        {
            try
            {
                Company MyCompany = null;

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

                #region Query
                             
                //string Id = "9239ADBF-3ED7-4208-AF08-3B9FE3C1DF68";
                string Id = "04721a40-fa65-46da-8ef9-2dfa6172329c";//"10338CCC-4F76-4FBD-AB2F-5A366786E7A4";//"D0EE6377-7CC2-4E36-ACC8-A063760B7133";

                Query query = new Query
                {
                    EntityType = typeof(Company).Name,
                    Skip = 0,
                    Take = 1,
                    OrderBy = "ID",
                    IsLoadDeleted = false,
                    Filter = new Condition
                    {
                        Field = "ID",
                        ConditionType = ConditionType.And,
                        Operator = QueryOperator.Equal,
                        Value = Id
                    }
                };
                query.EntitiesToInclude = new List<string>() { "Turnovers" };

                #endregion

                List<EntityObject> list = entityService.Query(query, true);

                if (list != null && list.Count > 0)
                {
                    MyCompany = list[0] as Company;                    
                    RelatedEntities.Add(MyCompany.GetType(), MyCompany);
                                        
                    //ProfitAndLoss myProfitAndLoss = new ProfitAndLoss() { TaxYear = 2011 }; //MyCompany.ProfitAndLoss.FirstOrDefault();
                    //RelatedEntities.Add(myProfitAndLoss.GetType(), myProfitAndLoss);

                    NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                    newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                    newsItemCreationParameters.Company = MyCompany;

                    Turnovers BeforeEntity = null;
                    Turnovers AfterEntity = Turnovers.CreateTurnovers(Guid.NewGuid(),
                    false, "", DateTime.Now, Guid.NewGuid(), DateTime.Now, Guid.NewGuid(), false, 1, // מחזורים
                    //false, "", DateTime.Now, Guid.NewGuid(), DateTime.Now, Guid.NewGuid(), false, 2, // תחזית
                    1,// שנתי
                    2007, 1, // turnover type
                    300, 8, 300, 1, 1, false);
                    AfterEntity.DeviationPercent = 0;
                    AfterEntity.ShowOnWeb = false;
                    
                    string useCaseKey = "TurnoversNewsItem";
                    string folder = "Turnovers";
                    string assembly = "DnB.Shany.BusinessRules.RulesTurnovers";

                    rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, BeforeEntity, AfterEntity, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                    int c = MyCompany.Turnovers.Count;
                    Assert.AreEqual("OnlyCurrentTurnover", newsItemCreationParameters.NewsItemTemplateName);
                    
                }
            }
            catch (Exception ex)
            {
                string msg = ex.Message;
            }
        }


        [TestMethod, Owner("Ran")]
        public void TestIlogPickList()
        {
            try
            {
               int value =  IlogShanyOperations.GetPickListKeyFromValue("Turnovers", "Period", "שנתי");
               Assert.AreEqual(1, value);
                
            }
            catch (Exception ex)
            {
                string msg = ex.Message;
            }
        }
    
    }
}
