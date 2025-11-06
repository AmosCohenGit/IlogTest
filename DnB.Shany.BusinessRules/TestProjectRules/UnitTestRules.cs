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

namespace TestProjectRules
{
    /// <summary>
    /// Summary description for UnitTest1
    /// </summary>
    [TestClass]
    public class UnitTestRules
    {
        public UnitTestRules()
        {
            //
            // TODO: Add constructor logic here
            //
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

        //[TestMethod, Owner("Adi")]
        //public void ProcessUseCaseRulesForNewsItem()
        //{

        //    RulesWrapper rulesWrapper = new RulesWrapper();
        //    Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
        //    System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

        //    NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.NewGuid(), false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now, 0, String.Empty, 0, 0, String.Empty, 0, 0, true, 1, false, true, false);
        //    QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

        //    Company BeforeEntity = Company.CreateCompany(Guid.NewGuid(), false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, 1, new Random().Next(1, 999999999), false);
        //    Company AfterEntity = Company.CreateCompany(Guid.NewGuid(), false, DateTime.Now.AddDays(1), Guid.Empty, DateTime.Now, Guid.Empty, 1, new Random().Next(1, 999999999), false);
        //    BeforeEntity.Name = "אדוונטק";
        //    Address address = Address.CreateAddress(Guid.NewGuid(), false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, false);
        //    NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters() { Company = BeforeEntity, NewsItemToSend = tempNewsItem };
        //    Bank bankLeumi = Bank.CreateBank(Guid.NewGuid(), false, DateTime.Now, Guid.NewGuid(), DateTime.Now, Guid.NewGuid(), 0, 5, 2, false, false, DateTime.Now);
        //    bankLeumi.Name = "לאומי";
        //    Bank bankYahav = Bank.CreateBank(Guid.NewGuid(), false, DateTime.Now, Guid.NewGuid(), DateTime.Now, Guid.NewGuid(), 0, 5, 2, false, false, DateTime.Now);
        //    bankYahav.Name = "בנק יהב";


        //    newsItemCreationParameters.Company = BeforeEntity;
        //    rulesWrapper.ProcessUseCaseRules("RuleflowNewsItem1Test", "Test", "DnB.Shany.BusinessRules.Rules", bankLeumi, bankLeumi, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
        //    Assert.AreEqual("Template2", newsItemCreationParameters.NewsItemTemplateName);


        //    newsItemCreationParameters = new NewsItemCreationParameters();
        //    newsItemCreationParameters.NewsItemToSend = new NewsItem();
        //    RelatedEntities.Clear();
        //    newsItemCreationParameters.Company = BeforeEntity;
        //    RelatedEntities.Add(typeof(Company), BeforeEntity);
        //    rulesWrapper.ProcessUseCaseRules("RuleflowTestNewsItemDetail", "Test","DnB.Shany.BusinessRules.Rules", bankLeumi, bankLeumi, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
        //    Assert.AreEqual("Template1", newsItemCreationParameters.NewsItemTemplateName);
        //}



        //[TestMethod, Owner("Adi")]
        //public void ProcessUseCaseRulesForQueueRecord()
        //{

        //    RulesWrapper rulesWrapper = new RulesWrapper();
        //    Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
        //    System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

        //    NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.NewGuid(), false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now, 0, String.Empty, 0, 0, String.Empty, 0, 0, true, 1, false, true, false);
        //    QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);
        //    Company BeforeEntity = Company.CreateCompany(Guid.NewGuid(), false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, 1, new Random().Next(1, 999999999), false);
        //    Company AfterEntity = Company.CreateCompany(Guid.NewGuid(), false, DateTime.Now.AddDays(1), Guid.Empty, DateTime.Now, Guid.Empty, 1, new Random().Next(1, 999999999), false);
        //    BeforeEntity.Name = "אדוונטק";
        //    //Address address = Address.CreateAddress(Guid.NewGuid(), false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, null, Guid.NewGuid(), false);
        //    NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters() { Company = BeforeEntity, NewsItemToSend = tempNewsItem };
        //    Bank bankLeumi = Bank.CreateBank(Guid.NewGuid(), false, DateTime.Now, Guid.NewGuid(), DateTime.Now, Guid.NewGuid(), 0, 5, 2, false, false, DateTime.Now);
        //    bankLeumi.Name = "לאומי";
        //    Bank bankYahav = Bank.CreateBank(Guid.NewGuid(), false, DateTime.Now, Guid.NewGuid(), DateTime.Now, Guid.NewGuid(), 0, 5, 2, false, false, DateTime.Now);
        //    bankYahav.Name = "בנק יהב";

        //    RelatedEntities.Clear();
        //    RelatedEntities.Add(typeof(Bank), bankLeumi);
        //    rulesWrapper.ProcessUseCaseRules("RuleflowQueueRecord", "Test","DnB.Shany.BusinessRules.Rules", bankLeumi, bankLeumi, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

        //    Assert.AreEqual(bankLeumi.ID, tempQueueRecord.BoxedEntityID);


        //}

        //[TestMethod, Owner("Adi")]
        //public void ProcessUseCaseRulesForPickList()
        //{

        //    RulesWrapper rulesWrapper = new RulesWrapper();
        //    Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
        //    System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

        //    NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.NewGuid(), false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now, 0, String.Empty, 0, 0, String.Empty, 0, 0, true, 1, false, true, false);
        //    QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty,0, Guid.Empty, false);

        //    Company BeforeEntity = Company.CreateCompany(Guid.NewGuid(), false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, 1, new Random().Next(1, 999999999), false);
        //    Company AfterEntity = Company.CreateCompany(Guid.NewGuid(), false, DateTime.Now.AddDays(1), Guid.Empty, DateTime.Now, Guid.Empty, 1, new Random().Next(1, 999999999), false);
        //    BeforeEntity.Name = "אדוונטק";
        //    //Address address = Address.CreateAddress(Guid.NewGuid(), false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, null, Guid.NewGuid(), false);
        //    NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters() { Company = BeforeEntity, NewsItemToSend = tempNewsItem };
        //    Bank bankLeumi = Bank.CreateBank(Guid.NewGuid(), false, DateTime.Now, Guid.NewGuid(), DateTime.Now, Guid.NewGuid(), 0, 5, 2, false, false, DateTime.Now);
        //    bankLeumi.Name = "לאומי";
        //    Bank bankYahav = Bank.CreateBank(Guid.NewGuid(), false, DateTime.Now, Guid.NewGuid(), DateTime.Now, Guid.NewGuid(), 0, 5, 2, false, false, DateTime.Now);
        //    bankYahav.Name = "בנק יהב";

        //    RelatedEntities.Clear();
        //    RelatedEntities.Add(typeof(Bank), bankLeumi);
        //    bankLeumi.Status = 0;
        //    rulesWrapper.ProcessUseCaseRules("RuleflowPickList", "Test", "DnB.Shany.BusinessRules.Rules", bankLeumi, bankLeumi, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

        //    Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "TemplateActive");


        //}

        /// <summary>
        /// Test Court House Alerts
        /// </summary>
        [TestMethod, Owner("Ran")]
        public void TestAlerts()
        {
            // RulesWrapper rulesWrapper = new RulesWrapper();
            // Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            // System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            // Court mycourt = new Court();
            // mycourt.ID = new Guid("995F731E-3FD9-42BE-AB2A-7C4B0CF41437");
            // mycourt.Name = "בית משפט לתעבורה";

            // Guid CaseID = new Guid("6D641633-67BA-4D0B-AD58-A09B833F9CEA");

            // #region Get Case

            // ShanyUserServices security = new ShanyUserServices();
            // ShanyUser currentUser = security.GetUser();
            // EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot)
            // {
            //     UserID = currentUser.ID
            // };
            // EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

            // CourtCase MyCase = new CourtCase();

            // Query query = new Query
            // {
            //     EntityType = typeof(CourtCase).Name,
            //     Skip = 0,
            //     Take = 20,
            //     OrderBy = "ID",
            //     Filter = new Condition
            //     {
            //         Field = "ID",
            //         ConditionType = ConditionType.And,
            //         Operator = QueryOperator.Equal,
            //         Value = CaseID.ToString()
            //     }
            // };

            // query.EntitiesToInclude = new List<string>() { "Court" };
            // query.EntitiesToInclude.Add("CaseSide");
            // List<EntityObject> list = entityService.Query(query, true);
            // if (list[0] != null)
            // {
            //     MyCase = list[0] as CourtCase;
            // }
            // #endregion

            // CourtCase BeforeEntity = CourtCase.CreateCourtCase(CaseID, false, "שם תיק א", DateTime.Now, Guid.Empty,
            //                               DateTime.Now, Guid.Empty, false, "ד-2505/700", 1, "שם תיק א", "פתוח לציבור", string.Empty,
            //                               DateTime.Now, DateTime.Now, string.Empty, "כספית", "סוג", "נושא", "נושא", 1, "בית משפט לתעבורה");

            // BeforeEntity.CourtReference.SetEndRefernce(mycourt.ID);

            // CourtCase AfterEntity = CourtCase.CreateCourtCase(Guid.NewGuid(), false, "ran", DateTime.Now, Guid.Empty,
            //                        DateTime.Now, Guid.Empty, false, "11", 2, string.Empty, string.Empty, string.Empty,
            //                         DateTime.Now, DateTime.Now, string.Empty, "very", "none", "none none", "big", 1, "123");

            // NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now, 0, String.Empty, 0, 0, String.Empty, 0, 0, true, 1, false, true, false);
            // QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty,0, Guid.Empty, false);

            // CaseSide myCaseSide = new CaseSide();

            // myCaseSide.ID = new Guid("21A79437-B951-4106-AEFA-66BB19EB1DA5");
            // Guid cmpId = new Guid("4293FCD1-90B2-411F-B7CC-0025833EEEB7");
            // myCaseSide.CompanyReference.SetEndRefernce(cmpId);
            // myCaseSide.PartyStatus = 4;
            // myCaseSide.StandName = 2;
            // myCaseSide.Name = "פרומין";

            // Company comp = new Company();
            // comp.ID = new Guid("4293FCD1-90B2-411F-B7CC-0025833EEEB7");
            //// comp.InformativeInformation = false;
            // comp.IsAstrategic = true;
            // comp.Deleted = false;
            //// comp.Rank = 2;

            // ProviderReport prov = new ProviderReport();
            // prov = null;

            // Alert myAlert = new Alert();

            // NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            // newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            // newsItemCreationParameters.Company = comp;

            // string useCaseKey = "CourtHouseAlerts";
            // string folder = "CourtHouse";
            // string assembly = "DnB.Shany.BusinessRules.RulesCourtHouse";

            // MyCase.RecordStatus = 1;

            // RelatedEntities.Clear();
            // RelatedEntities.Add(comp.GetType(), comp);
            // RelatedEntities.Add(mycourt.GetType(), mycourt);
            // RelatedEntities.Add(myCaseSide.GetType(), myCaseSide);
            // RelatedEntities.Add(MyCase.GetType(), MyCase);
            // RelatedEntities.Add(myAlert.GetType(), myAlert);
            // //RelatedEntities.Add(prov.GetType(), prov);

            // try
            // {


            //     rulesWrapper.ProcessUseCaseRules(useCaseKey, folder,assembly, BeforeEntity, AfterEntity, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
            //     //rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, null, AfterEntity, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

            //     Assert.AreEqual("BusinessInformation", tempQueueRecord.Queue.Name);

            //     //Assert.AreEqual(2, BeforeEntity.Status);
            // }
            // catch (Exception ex)
            // {
            //     string m = ex.Message;
            // }
        }

        [TestMethod, Owner("Ran")]
        public void CourtHouseWFTest()
        {
            //try
            //{
            //    RulesWrapper rulesWrapper = new RulesWrapper();
            //    Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            //    System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            //    //Court mycourt = new Court();
            //    //mycourt.ID = new Guid("995F731E-3FD9-42BE-AB2A-7C4B0CF41437");
            //    //mycourt.Name = "בית משפט לתעבורה";

            //    //Guid CaseID = new Guid("6D641633-67BA-4D0B-AD58-A09B833F9CEA");

            //    //#region Get Case

            //    ShanyUserServices security = new ShanyUserServices();
            //    ShanyUser currentUser = security.GetUser();
            //    EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot)
            //    {
            //        UserID = currentUser.ID
            //    };
            //    EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

            //    string Id = "4C90299E-A5A1-41FB-8A06-CB02FF42EC4B";



            //    Query query = new Query
            //    {
            //        EntityType = typeof(CourtCase).Name,
            //        Skip = 0,
            //        Take = 20,
            //        OrderBy = "ID",
            //        Filter = new Condition
            //        {
            //            Field = "ID",
            //            ConditionType = ConditionType.And,
            //            Operator = QueryOperator.Equal,
            //            Value = Id
            //        }
            //    };
            //    //query.EntitiesToInclude = new List<string>() { "CourtCase.Court,CourtCase.CaseSide,CourtCase.CaseSide.Company,CourtCase.CaseSide.Company.Address,CourtCase.CaseSide.Company.ProviderReport" };
            //    query.EntitiesToInclude = new List<string>() { "Court" };
            //    query.EntitiesToInclude.Add("CaseSide");
            //    query.EntitiesToInclude.Add("CaseSide.Company");
            //    query.EntitiesToInclude.Add("CaseSide.Company.AddressMain");
            //    query.EntitiesToInclude.Add("CaseSide.Company.ProviderReport");
            //    List<EntityObject> list = entityService.Query(query, true);



            //    if (list[0] != null)
            //    {
            //        CourtCase MyCase = list[0] as CourtCase;



            //        EntityCollection<CaseSide> currentCaseSide = MyCase.CaseSide;

            //        //Theres suppose to be only 2 sides and 1 of them is accused
            //        CaseSide MyCaseSide = currentCaseSide.First(cs => cs.StandName == 2);


            //        //Get the court 
            //        Court myCourtHouse = MyCase.Court;

            //        Company MyCompany = MyCaseSide.Company;

            //        //get all provider reports of company
            //        EntityCollection<ProviderReport> currentReportCollection = MyCompany.ProviderReport;

            //        // get last Provider Report for the company 
            //        ProviderReport LastProviderReport = MyCompany.ProviderReport.OrderByDescending(pr => pr.CreationDate).FirstOrDefault();

            //        //should return the last address update
            //        Address MyCompanyAddress = MyCompany.Addresses.OrderByDescending(ca => ca.UpdateDate).FirstOrDefault();

            //        //create related entities dictionary and add entities
            //        Dictionary<Type, EntityObject> entityDic = new Dictionary<Type, EntityObject>();
            //        entityDic.Add(MyCase.GetType(), MyCase);
            //        entityDic.Add(MyCaseSide.GetType(), MyCaseSide);
            //        entityDic.Add(myCourtHouse.GetType(), myCourtHouse);

            //        if (MyCompany != null)
            //        {
            //            entityDic.Add(MyCompany.GetType(), MyCompany);
            //        }


            //        if (MyCompanyAddress != null)
            //        {
            //            entityDic.Add(MyCompanyAddress.GetType(), MyCompanyAddress);
            //        }


            //        if (LastProviderReport != null)
            //        {
            //            entityDic.Add(LastProviderReport.GetType(), LastProviderReport);
            //        }






            //    }
            //}
            //catch (Exception ex)
            //{
            //    string m = ex.Message;
            //}

        }

        /// <summary>
        /// Test Court House 
        /// </summary>
        [TestMethod, Owner("Ran")]
        public void CourtHouseTest()
        {
            try
            {

                RulesWrapper rulesWrapper = new RulesWrapper();
                Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                CourtCase BeforeEntity = CourtCase.CreateCourtCase(Guid.NewGuid(), false, "ran", DateTime.Now, Guid.Empty,
                                          DateTime.Now, Guid.Empty, false, "ג-2005/09", 1, string.Empty, string.Empty, string.Empty,
                                          DateTime.Now, DateTime.Now, string.Empty, "very", "none", "none none", "big", 1, "123");

                CourtCase AfterEntity = CourtCase.CreateCourtCase(Guid.NewGuid(), false, "ran", DateTime.Now, Guid.Empty,
                                       DateTime.Now, Guid.Empty, false, "ג-2005/09", 2, string.Empty, string.Empty, string.Empty,
                                        DateTime.Now, DateTime.Now, string.Empty, "very", "none", "none none", "big", 1, "123");

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

                string useCaseKey = "CaseStatusAndCaseDecision";
                string folder = "CourtHouse";
                string assembly = "DnB.Shany.BusinessRules.RulesCourtHouse";

                Company company = new Company();
                company.ID = Guid.NewGuid();
                company.Name = "Test";

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;

                RelatedEntities.Clear();
                RelatedEntities.Add(company.GetType(), company);
                //RelatedEntities.Add(BeforeEntity.GetType(), BeforeEntity);

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, BeforeEntity, AfterEntity, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                //rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, null, AfterEntity, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);




                Assert.AreEqual(2, BeforeEntity.Status);


            }
            catch (Exception e)
            {
                string s = e.Message;

            }
        }

        /// <summary>
        /// Test Court House Decisions
        /// </summary>
        [TestMethod, Owner("Ran")]
        public void CaseDecisionTest()
        {
            try
            {
                RulesWrapper rulesWrapper = new RulesWrapper();
                Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                CourtCase Case = CourtCase.CreateCourtCase(Guid.NewGuid(), false, "RanE", DateTime.Now, Guid.Empty,
                                          DateTime.Now, Guid.NewGuid(), false, "א-2500/700", 1, "שם תיק זמני", "פתוח לציבור", "שח",
                                          DateTime.Now, DateTime.Now, "פלילי", "כספית", " שו שו", " שו שו", " שו שו", 1, "בית משפט לתעבורה");
                //CaseDocuments before = CaseDocuments.CreateCaseDocuments(Guid.NewGuid(), false, "ran", DateTime.Now, Guid.NewGuid(),
                //                        DateTime.Now, Guid.NewGuid(), false, "11", 23, "", DateTime.Now, DateTime.Now, "moshe", "", "one");

                CaseDocuments after = CaseDocuments.CreateCaseDocuments(Guid.NewGuid(), false, "החלטה חדשה", DateTime.Now, Guid.NewGuid(),
                                                                        DateTime.Now, Guid.NewGuid(), false, "א-2500/700", 23,
                                                                        DateTime.Now, DateTime.Now, "יוריק", "לא", "החלטה חדשה");

                CaseDocuments before = null;

                //CaseDocuments after = null;


                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

                Company company = new Company();
                company.ID = Guid.NewGuid();
                company.Name = "Test";

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;

                RelatedEntities.Clear();
                RelatedEntities.Add(Case.GetType(), Case);

                string useCaseKey = "CaseDecision";
                string folder = "CourtHouse";
                string assembly = "DnB.Shany.BusinessRules.RulesCourtHouse";

                //rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, before, after, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);                
                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, before, after, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);


                //Assert.AreEqual(2, BeforeEntity.Status);
                Assert.AreEqual("UpdateCaseDecisionToCaseSides", newsItemCreationParameters.NewsItemTemplateName);


            }
            catch (Exception e)
            {
                string s = e.Message;
                throw;
            }
        }

        /// <summary>
        /// Test Court House Decisions
        /// </summary>
        [TestMethod, Owner("Ran")]
        public void UploadCaseToQueue()
        {
            try
            {
                RulesWrapper rulesWrapper = new RulesWrapper();
                //Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
                Dictionary<Type, EntityObject> RelatedEntities = null;
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                //CourtCase BeforeEntity = CourtCase.CreateCourtCase(Guid.NewGuid(), false, "ran", DateTime.Now, Guid.NewGuid(),
                //                          DateTime.Now, Guid.NewGuid(), false, "11", 1, "שם תיק זמני", string.Empty, 200000, string.Empty,
                //                          DateTime.Now, DateTime.Now, string.Empty, "very", "none", "none none", "big", "evil", 3, "בית משפט לתעבורה");

                //CourtCase AfterEntity = CourtCase.CreateCourtCase(Guid.NewGuid(), false, "ran", DateTime.Now, Guid.NewGuid(),
                //                       DateTime.Now, Guid.NewGuid(), false, "11", 2, "שם תיק זמני", string.Empty, 200000, string.Empty,
                //                        DateTime.Now, DateTime.Now, string.Empty, "very", "none", "none none", "big", "evil", 1, "בית משפט לתעבורה");
                CourtCase AfterEntity = CourtCase.CreateCourtCase(Guid.NewGuid(), false, "ran", DateTime.Now, Guid.NewGuid(),
                                       DateTime.Now, Guid.NewGuid(), false, "א-3185/694", 1, "אישור פחחות תיק זמני", "פתוח לציבור", "שח",
                                        DateTime.Now, DateTime.Now, "פלילי", "כספית", "עמה", " ", "אזרחי", 3, "בית משפט לתעבורה");

                AfterEntity.Court = Court.CreateCourt(Guid.NewGuid(), false, "בית משפט לתעבורה", DateTime.Now, Guid.NewGuid(),
                                                      DateTime.Now, Guid.NewGuid(), 1, false, "");
                //BeforeEntity.Court = Court.CreateCourt(Guid.NewGuid(), false, "בית משפט לתעבורה", DateTime.Now, Guid.NewGuid(),
                //                                      DateTime.Now, Guid.NewGuid(), 1, false, "");

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

                string useCaseKey = "LoadCaseToQueue";
                //string useCaseKey = "LoadCourtCase2Q";
                string folder = "CourtHouse";
                string assembly = "DnB.Shany.BusinessRules.RulesCourtHouse";

                Company company = new Company();
                company.ID = Guid.NewGuid();
                company.Name = "Test";

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;

                //RelatedEntities.Clear();
                //RelatedEntities.Add(company.GetType(), company);

                //string p = tempQueueRecord.Priority.ToString();
                Guid id = tempQueueRecord.BoxedEntityID;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, null, AfterEntity, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                //Assert.AreEqual("3", tempQueueRecord.Priority.ToString());
                Assert.AreEqual(tempQueueRecord.Queue.Name, "CourtsQueue");
            }
            catch (Exception ex)
            {
                string f = ex.Message;
            }
        }

        /// <summary>
        /// Test Court House CaseSide rule table
        /// </summary>
        [TestMethod, Owner("Ran")]
        public void TestCaseSides()
        {
            try
            {
                RulesWrapper rulesWrapper = new RulesWrapper();
                Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
                //Dictionary<Type, EntityObject> RelatedEntities = null;
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());


                CourtCase myCourtCase = CourtCase.CreateCourtCase(Guid.NewGuid(), false, "ran", DateTime.Now, Guid.NewGuid(),
                                       DateTime.Now, Guid.NewGuid(), false, "א-3185/694", 1, "שם תיק זמני", "פתוח לציבור", "שח",
                                        DateTime.Now, DateTime.Now, "פלילי", "כספית", " בלה בלה", " בלה בלה", "אזרחי", 1, "בית משפט לתעבורה");

                RelatedEntities.Add(myCourtCase.GetType(), myCourtCase);
                /// for new case side                                
                //CaseSide before = null;                

                //CaseSide after = CaseSide.CreateCaseSide(Guid.NewGuid(), false, "rane", DateTime.Now, Guid.NewGuid(),
                //                          DateTime.Now, Guid.NewGuid(), false, 2, "בני", "פינתי", "דודו", 1, 2, "לא");
                ////**********************************************

                /// for existing case side
                Guid b = Guid.NewGuid();

                Guid f = new Guid("A7F29627-B577-4707-991F-50DC8442E312");
                Company bcompany = new Company();
                bcompany.ID = f;
                bcompany.Name = "אספלט צפון תשתיות בעמ";

                CaseSide before = CaseSide.CreateCaseSide(b, false, "rane", DateTime.Now, Guid.NewGuid(), DateTime.Now, Guid.NewGuid(), false,
                                            "", "דוד", "אספלט צפון תשתיות בעמ", "דוד", 4, 1, "");
                before.DunsNumber = 900039889;
                before.Company = bcompany;
                before.CourtCase = myCourtCase;

                //CaseSide after = CaseSide.CreateCaseSide(Guid.Empty, false, "rane", DateTime.Now, Guid.Empty,
                //                         DateTime.Now, Guid.Empty, false, 2, "בני", "אספלט צפון תשתיות בעמ", "דודו", 1, 2, "לא");
                ///*****************************************************
                ///
                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

                string useCaseKey = "CaseSides";
                string folder = "CourtHouse";
                string assembly = "DnB.Shany.BusinessRules.RulesCourtHouse";

                Company company = new Company();
                company.ID = Guid.NewGuid();
                company.Name = "Test";

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;

                //rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, before, after, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, before, null, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                //Assert.AreEqual(3, (RelatedEntities[myCourtCase.GetType()] as CourtCase).RecordStatus);
                //Assert.AreEqual(tempQueueRecord.Queue.Name, "CourtsQueue");
                Assert.AreEqual(3, before.PartyStatus);
            }
            catch (Exception ex)
            {
                string f = ex.Message;

            }
        }

        /// <summary>
        /// Test Alerts table
        /// </summary>
        [TestMethod, Owner("Ran")]
        public void TestAlertsToQueue()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            //Dictionary<Type, EntityObject> RelatedEntities = null;
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());


            CourtCase myCourtCase = CourtCase.CreateCourtCase(Guid.NewGuid(), false, "ran", DateTime.Now, Guid.NewGuid(),
                                   DateTime.Now, Guid.NewGuid(), false, "א-3185/694", 1, "שם תיק זמני", "פתוח לציבור", "שח",
                                    DateTime.Now, DateTime.Now, "פלילי", "כספית", " בלה בלה", " בלה בלה", "אזרחי", 1, "בית משפט לתעבורה");

            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";

            NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

            string useCaseKey = "CourtHouseAlerts";
            string folder = "CourtHouse";
        }



        /// <summary>
        /// Test Save
        /// </summary>
        [TestMethod, Owner("Ran")]
        public void TestSaveCaseSideWithEntities()
        {
            try
            {
                RulesWrapper rulesWrapper = new RulesWrapper();
                Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
                //Dictionary<Type, EntityObject> RelatedEntities = null;
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                Guid gcase = new Guid("7FC71DBD-AF24-4C77-B27A-019332D6C281");
                CourtCase myCourtCase = CourtCase.CreateCourtCase(gcase, false, "ran", DateTime.Now, Guid.NewGuid(),
                                       DateTime.Now, Guid.NewGuid(), false, "א-3185/694", 1, "שם תיק זמני", "פתוח לציבור", "שח",
                                        DateTime.Now, DateTime.Now, "פלילי", "כספית", " בלה בלה", " בלה בלה", "אזרחי", 1, "בית משפט לתעבורה");

                Guid c = new Guid("995F731E-3FD9-42BE-AB2A-7C4B0CF41437");
                Court myCourt = new Court();
                myCourt.ID = c;
                myCourt.Name = "בית משפט לתעבורה";
                //myCourtCase.Court = myCourt;
                //myCourtCase.CourtReference.SetEndRefernce(c);

                RelatedEntities.Add(myCourtCase.GetType(), myCourtCase);
                /// for new case side                                
                //CaseSide before = null;                

                //CaseSide after = CaseSide.CreateCaseSide(Guid.NewGuid(), false, "rane", DateTime.Now, Guid.NewGuid(),
                //                          DateTime.Now, Guid.NewGuid(), false, 2, "בני", "פינתי", "דודו", 1, 2, "לא");
                ////**********************************************

                /// for existing case side
                Guid b = Guid.NewGuid();

                Guid f = new Guid("A7F29627-B577-4707-991F-50DC8442E312");
                Company bcompany = new Company();
                bcompany.ID = f;
                bcompany.Name = "אספלט צפון תשתיות בעמ";

                CaseSide before = CaseSide.CreateCaseSide(b, false, "rane", DateTime.Now, Guid.NewGuid(), DateTime.Now, Guid.NewGuid(), false,
                                            "", "דוד", "אספלט צפון תשתיות בעמ", "דוד", 4, 1, "");
                before.DunsNumber = 900039889;
                //before.Company = bcompany;
                before.CompanyReference.SetEndRefernce(f);

                //before.CourtCase = myCourtCase;
                before.CourtCaseReference.SetEndRefernce(gcase);
                before.CourtCase.CourtReference.SetEndRefernce(c);
                //CaseSide after = CaseSide.CreateCaseSide(Guid.Empty, false, "rane", DateTime.Now, Guid.Empty,
                //                          DateTime.Now, Guid.Empty, false, 2, "בני", "אספלט צפון תשתיות בעמ", "דודו", 1, 2, "לא");
                /////*****************************************************
                /////
                //NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now, 0, String.Empty, 0, 0, String.Empty, 0, 0, true, 1, false, true, false);
                //QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, DateTime.Now, 0, Guid.Empty);

                //string useCaseKey = "CaseSides";
                //string folder = "CourtHouse";

                //Company company = new Company();
                //company.ID = Guid.NewGuid();
                //company.Name = "Test";

                //NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                //newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                //newsItemCreationParameters.Company = company;

                //rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, before, after, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                //Assert.AreEqual(3, (RelatedEntities[myCourtCase.GetType()] as CourtCase).RecordStatus);
                ////Assert.AreEqual(tempQueueRecord.Queue.Name, "CourtsQueue");

                EntitySource source = new EntitySource(EntitySource.SourceTypes.ShanyUser);
                DnB.Shany.Core.Security.ShanyUserServices security = new DnB.Shany.Core.Security.ShanyUserServices();
                source.UserID = security.GetUser().ID;
                DnB.Shany.Core.BusinessLogic.EntityService<DnB.Shany.Application.BusinessEntities.ShanyEntities> entityService = entityService = new DnB.Shany.Core.BusinessLogic.EntityService<DnB.Shany.Application.BusinessEntities.ShanyEntities>(source);

                entityService.Save(before);

            }
            catch (Exception ex)
            {
                string err = ex.Message;
            }
        }

        /// <summary>
        /// Test ContractorAmountLimit Use Kase
        /// </summary>
        [TestMethod, Owner("Meir")]
        public void ContractorAmountLimitTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";

            string useKaseKey = "ContractorAmountLimitRuleflow";
            string folder = "Contractor";
            string assembly = "DnB.Shany.BusinessRules.Rules";

            NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
            QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

            Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
            ContractorClassification contractorClassification = new ContractorClassification();
            contractorClassification.KnownRegistered = false;
            contractorClassification.Company = company;
            company.ContractorClassification.Add(contractorClassification);




            relatedEntities.Add(typeof(ContractorClassification), contractorClassification);


            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;

            //ContractorClassificationAmountLimit beforAmountLimit = new ContractorClassificationAmountLimit();
            //beforAmountLimit.ID = Guid.NewGuid();
            //beforAmountLimit.Type = 1;
            //beforAmountLimit.Group = "א";
            //beforAmountLimit.Amount = 5000;

            //ContractorClassificationAmountLimit afterAmountLimit = new ContractorClassificationAmountLimit();
            //afterAmountLimit.ID = Guid.NewGuid();
            //afterAmountLimit.Type = 3;
            //afterAmountLimit.Group = "ב";
            //afterAmountLimit.Amount = 8000;

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;




            //rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforAmountLimit, afterAmountLimit, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
            //Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_ContructorClassificationAmountUp");


            //beforAmountLimit.Amount = 90000;
            //afterAmountLimit.Amount = 8000;
            //newsItemCreationParameters.NewsItemToSend.ID = Guid.Empty;


            //rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforAmountLimit, afterAmountLimit, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
            //Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_ContructorClassificationAmountDown");



            //beforAmountLimit.Amount = int.MaxValue;
            //afterAmountLimit.Amount = int.MaxValue;
            //newsItemCreationParameters.NewsItemTemplateName = null;
            //rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforAmountLimit, afterAmountLimit, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
            //Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, null);


            //newsItemCreationParameters.NewsItemToSend.ID = Guid.Empty;

            //rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, afterAmountLimit, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
            //Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_ContructorClassificationAdded");

            //newsItemCreationParameters.NewsItemToSend.ID = Guid.Empty;

            //rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforAmountLimit, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
            //Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_ContructorClassificationRemuved");

            //newsItemCreationParameters.NewsItemToSend.ID = Guid.Empty;


            //relatedEntities.Clear();
            //contractorClassification.KnownRegistered = true;
            //newsItemCreationParameters.NewsItemTemplateName = null;
            //rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforAmountLimit, afterAmountLimit, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
            //Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, null);

        }




        [TestMethod, Owner("Ran")]
        public void TestCourtCaseValidation()
        {
            try
            {
                //DnB.Shany.Core.BusinessLogic.EntityValidation rules =
                //    new DnB.Shany.Core.BusinessLogic.EntityValidation();


                //ShanyValidationResult res = new ShanyValidationResult();

                CourtCase beforeEntity = null;
                //CourtCase.CreateCourtCase(Guid.NewGuid(), false, "ran", DateTime.Now, Guid.Empty,
                //                           DateTime.Now, Guid.Empty, false, "11", 1, string.Empty, string.Empty, string.Empty,
                //                           DateTime.Now, DateTime.Now, string.Empty, "very", "none", "none none", "evil", 1, "123");

                CourtCase afterEntity = CourtCase.CreateCourtCase(Guid.NewGuid(), false, "ran", DateTime.Now, Guid.Empty,
                                       DateTime.Now, Guid.Empty, false, "11", 1, string.Empty, string.Empty, string.Empty,
                                        DateTime.Now, DateTime.Now, string.Empty, "very", "none", "big", "evil", 1, "123");
                ShanyValidationResult valResults = new ShanyValidationResult();
                DnB.Shany.BusinessRules.ValidationLogic.RulesWrapper rules = new DnB.Shany.BusinessRules.ValidationLogic.RulesWrapper();
                string assembly = "DnB.Shany.BusinessRules.Validation";
                //bool isSuccess = rules.ValidateWithIlog(BeforeEntity, AfterEntity, null, ref res);
                bool isValid = rules.IsValid(typeof(CourtCase).Name, typeof(CourtCase).Name, assembly, beforeEntity, afterEntity, null, ref valResults);

            }
            catch (Exception ex)
            {
                string err = ex.Message;
            }
        }



        //public void TestMethod_ProcessUseCaseRules2()
        //{
        //    try
        //    {
        //        RulesWrapper rulesWrapper = new RulesWrapper();

        //        Company MainEntity = Company.CreateCompany(Guid.NewGuid(), false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, 1, new Random().Next(1, 999999999), false);
        //        Address address = Address.CreateAddress(Guid.NewGuid(), false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, null, Guid.NewGuid(), false);
        //        Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
        //        RelatedEntities.Add(address.GetType(), address);
        //        Company MainEntity_ = MainEntity;
        //        Assert.IsNotNull(MainEntity);
        //        rulesWrapper.ProcessUseCaseRules("Ruleflow_Test2", "Test", MainEntity, RelatedEntities);
        //        Assert.ReferenceEquals(MainEntity, MainEntity_);
        //    }
        //    catch
        //    {
        //        throw;
        //    }
        //    finally
        //    {
        //    }
        //}

        ////[TestMethod, Owner("Adi")]
        ////public void TestMethod_IsValid()
        ////{
        ////    try
        ////    {
        ////        DnB.Shany.BusinessRules.ValidationLogic.RulesWrapper rulesWrapper = new DnB.Shany.BusinessRules.ValidationLogic.RulesWrapper();

        ////        Company MainEntity = Company.CreateCompany(Guid.NewGuid(), false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, 1, new Random().Next(1, 999999999), false);
        ////        Address address = Address.CreateAddress(Guid.NewGuid(), false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty, null, Guid.NewGuid(), false);
        ////        Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
        ////        RelatedEntities.Add(address.GetType(), address);
        ////        var isValid = rulesWrapper.IsValid("Ruleflow_Test", "Test", MainEntity, RelatedEntities);
        ////        Assert.IsTrue(isValid);
        ////    }
        ////    catch
        ////    {
        ////        throw;
        ////    }
        ////    finally
        ////    {
        ////    }
        ////}

        [TestMethod, Owner("Erez")]
        public void TestEMployeeStatisticsNewsItems()
        {
            #region RoleFlow
            string useKaseKey = "EmployeesStatistics";
            string folder = "NewsItemsParts";
            string assembly = "DnB.Shany.BusinessRules.Rules";
            #endregion

            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            NewsItem tempNewsItem =
                            NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                           QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty
                         , Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

            Dictionary<Type, EntityObject> relatedEntities = null;

            Company company = new Company()
            {
                ID = new Guid("C1E13DDE-6880-409F-B8C4-126A4EDEA60B"),
                //DenyNewsItem = false,
                CompanyType = 1
            };

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;

            EmployeesStatistics beforeEmpStat = new EmployeesStatistics();
            beforeEmpStat.TotalEmployeesAmount = 3;
            beforeEmpStat.IsPending = false;

            EmployeesStatistics afterEmpStat = new EmployeesStatistics();
            afterEmpStat.TotalEmployeesAmount = 6;
            afterEmpStat.Company = company;
            afterEmpStat.IsPending = false;

            RulesWrapper rulesWrapper = new RulesWrapper();
            rulesWrapper.ProcessUseCaseRules(
                useKaseKey,
                folder, assembly,
                beforeEmpStat,
                afterEmpStat,
                relatedEntities,
                ref newsItemCreationParameters,
                ref tempQueueRecord);
        }


        [TestMethod, Owner("Erez")]
        public void ValidateEmployeesStatisticsUpdate()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            EntityValidation rules = new EntityValidation();

            Company company = Company.CreateCompany(
                Guid.NewGuid()
                , false
                , DateTime.Now
                , Guid.Empty
                , DateTime.Now
                , Guid.Empty
                , new Random().Next(1, 999999999)
                , false,
                   false,
                   0,// Primary status
                   0,// Main status
                   0// Score status
                   );

            company.Name = "Test";
            company.CompanyType = 12;

            EmployeesStatistics before = null;

            EmployeesStatistics after = EmployeesStatistics.CreateEmployeesStatistics
                (
                     Guid.NewGuid()
                    , DateTime.Now
                    , false
                    , false
                    , DateTime.Now
                    , Guid.Empty
                    , Guid.Empty
                );

            after.Company = company;
            after.TotalEmployeesAmount = 30;

            ShanyValidationResult res = new ShanyValidationResult();
            bool isSuccess;

            //check rule CompanyOneOwner
            isSuccess = rules.ValidateWithIlog(before, after, null, ref res);

            Assert.AreEqual(res.ChildValidations.Any(
               a => a.DebugMessage == "נדרש אישור בהקלדת 30 מועסקים ומעלה עבור עסק בבעלות יחיד"), true);


            //check rule ManualEmployeesCount
            res.ChildValidations.Clear();

            after.Company.ManualEmployeesCount = 2;

            isSuccess = rules.ValidateWithIlog(before, after, null, ref res);

            Assert.AreEqual(res.ChildValidations.Any(
               a => a.DebugMessage == "הערך שהוזן בשדה 'מאוחד לקבוצה  לעדכון' קטן מסך המועסקים בחברה"), true);

            //check rule TotalEmployeesCountPercent
            res.ChildValidations.Clear();
            before = EmployeesStatistics.CreateEmployeesStatistics
                (
                     Guid.NewGuid()
                    , DateTime.Now
                    , false
                    , false
                    , DateTime.Now
                    , Guid.Empty
                    , Guid.Empty
                );

            before.Company = company;
            before.TotalEmployeesAmount = 150;
            after.TotalEmployeesAmount = 70;
            isSuccess = rules.ValidateWithIlog(before, after, null, ref res);

            Assert.AreEqual(res.ChildValidations.Any(
               a => a.DebugMessage == "חל שינוי חריג בנתוני המועסקים בחברה"), true);

            //check rule TotalEmployeesCount
            Assert.AreEqual(res.ChildValidations.Any(
              a => a.DebugMessage == "חל שינוי בנתוני המועסקים לחברה, האם להפיק ידיעה אוטומאטית?"), true);
        }


        [TestMethod, Owner("Meir")]
        public void ContractorAmountLimit1Test()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();


            string useKaseKey = "TotalEmployeesChanged";
            string folder = "EmployeesStatistics";
            string assembly = "DnB.Shany.BusinessRules.Rules";

            NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
            QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);
            Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();



            Company bCompany = new Company();
            bCompany.ID = Guid.NewGuid();
            bCompany.Name = "Test";

            EmployeesStatistics BEmployeesStatistics = new EmployeesStatistics();
            BEmployeesStatistics.TotalEmployeesAmount = 20;

            EmployeesStatistics AEmployeesStatistics = new EmployeesStatistics();
            AEmployeesStatistics.TotalEmployeesAmount = 10;

            Company aCompany = new Company();
            aCompany.ID = Guid.NewGuid();
            aCompany.Name = "Test";
            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = aCompany;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, BEmployeesStatistics, AEmployeesStatistics, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

        }



        [TestMethod, Owner("Meir")]
        public void ttttrt()
        {
            try
            {

                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                RulesWrapper rulesWrapper = new RulesWrapper();


                string useCaseKey = "GuardianPasharStatus";
                string folder = "Guardian";
                string assembly = "DnB.Shany.BusinessRules.RulesGuardian";

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                           , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                           , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                           , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);
                Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();

                Company bCompany;
                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                GuardianBankruptcy guardianBankruptcy = new GuardianBankruptcy();

                //1
                bCompany = new Company();
                guardianBankruptcy = new GuardianBankruptcy();
                relatedEntities.Clear();

                guardianBankruptcy.PasharOrderCancelationDate = DateTime.Now;
                guardianBankruptcy.PasharOrderDate = DateTime.Now;

                relatedEntities.Add(typeof(Company), bCompany);
                relatedEntities.Add(typeof(GuardianBankruptcy), guardianBankruptcy);
                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                Assert.AreEqual("ביטול צו פש\"ר", bCompany.GuardianStatus);

                //2
                bCompany = new Company();
                guardianBankruptcy = new GuardianBankruptcy();
                relatedEntities.Clear();

                guardianBankruptcy.PasharOrderCancelationDate = DateTime.Now;
                guardianBankruptcy.ReceivershipOrderDate = DateTime.Now;

                relatedEntities.Add(typeof(Company), bCompany);
                relatedEntities.Add(typeof(GuardianBankruptcy), guardianBankruptcy);
                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual("ביטול צו כינוס", bCompany.GuardianStatus);

                //3
                bCompany = new Company();
                guardianBankruptcy = new GuardianBankruptcy();
                relatedEntities.Clear();


                guardianBankruptcy.ReceivershipOrderDate = DateTime.Now;

                relatedEntities.Add(typeof(Company), bCompany);
                relatedEntities.Add(typeof(GuardianBankruptcy), guardianBankruptcy);
                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual("בכינוס נכסים", bCompany.GuardianStatus);

                //4
                bCompany = new Company();
                guardianBankruptcy = new GuardianBankruptcy();
                relatedEntities.Clear();


                guardianBankruptcy.ReceivershipOrderDate = DateTime.Now;
                guardianBankruptcy.PasharOrderDate = DateTime.Now;

                relatedEntities.Add(typeof(Company), bCompany);
                relatedEntities.Add(typeof(GuardianBankruptcy), guardianBankruptcy);
                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual("בפשיטת רגל", bCompany.GuardianStatus);


                //5
                bCompany = new Company();
                guardianBankruptcy = new GuardianBankruptcy();
                relatedEntities.Clear();

                guardianBankruptcy.PasharOrderDate = DateTime.Now;

                relatedEntities.Add(typeof(Company), bCompany);
                relatedEntities.Add(typeof(GuardianBankruptcy), guardianBankruptcy);
                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual("בפשיטת רגל", bCompany.GuardianStatus);

            }
            catch (Exception ex)
            {

                throw;
            }

        }


        [TestMethod, Owner("Meir")]
        public void yyyyy()
        {
            try
            {

                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                RulesWrapper rulesWrapper = new RulesWrapper();


                string useCaseKey = "GuardianPasharNewsItem";
                string folder = "Guardian";
                string assembly = "DnB.Shany.BusinessRules.RulesGuardian";

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                           , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                           , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                           , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);
                Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();

                Company bCompany;
                Company aCompany;
                NewsItemCreationParameters newsItemCreationParameters;
                GuardianBankruptcy guardianBankruptcy = new GuardianBankruptcy();

                //1
                bCompany = new Company();
                aCompany = new Company();
                newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.Company = aCompany;

                bCompany.GuardianStatus = null;
                aCompany.GuardianStatus = (int)Company_PickListFiled.GuardianStatus.Receivership;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, bCompany, aCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                Assert.AreEqual("ReceivershipOrderDate", newsItemCreationParameters.NewsItemTemplateName);

                //2
                bCompany = new Company();
                aCompany = new Company();
                newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.Company = aCompany;

                bCompany.GuardianStatus = (int)Company_PickListFiled.GuardianStatus.Receivership_Canceled;
                aCompany.GuardianStatus = (int)Company_PickListFiled.GuardianStatus.Receivership;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, bCompany, aCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                Assert.AreEqual("ReceivershipOrderDate", newsItemCreationParameters.NewsItemTemplateName);

                //3
                bCompany = new Company();
                aCompany = new Company();
                newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.Company = aCompany;

                bCompany.GuardianStatus = null;
                aCompany.GuardianStatus = (int)Company_PickListFiled.GuardianStatus.Bankruptcy;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, bCompany, aCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                Assert.AreEqual("PasharOrderDate", newsItemCreationParameters.NewsItemTemplateName);



                //4
                bCompany = new Company();
                aCompany = new Company();
                newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.Company = aCompany;

                bCompany.GuardianStatus = (int)Company_PickListFiled.GuardianStatus.Receivership;
                aCompany.GuardianStatus = (int)Company_PickListFiled.GuardianStatus.Bankruptcy;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, bCompany, aCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                Assert.AreEqual("PasharOrderDate", newsItemCreationParameters.NewsItemTemplateName);


                //5
                bCompany = new Company();
                aCompany = new Company();
                newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.Company = aCompany;

                bCompany.GuardianStatus = (int)Company_PickListFiled.GuardianStatus.Receivership;
                aCompany.GuardianStatus = (int)Company_PickListFiled.GuardianStatus.Receivership_Canceled;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, bCompany, aCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                Assert.AreEqual("LiquidationCancelation", newsItemCreationParameters.NewsItemTemplateName);


                //6
                bCompany = new Company();
                aCompany = new Company();
                newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.Company = aCompany;

                bCompany.GuardianStatus = null;
                aCompany.GuardianStatus = (int)Company_PickListFiled.GuardianStatus.Receivership_Canceled;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, bCompany, aCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                Assert.AreEqual("LiquidationCancelation", newsItemCreationParameters.NewsItemTemplateName);

                //7
                bCompany = new Company();
                aCompany = new Company();
                newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.Company = aCompany;


                bCompany.GuardianStatus = null;
                aCompany.GuardianStatus = (int)Company_PickListFiled.GuardianStatus.Pashar_Canceled;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, bCompany, aCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                Assert.AreEqual("PasharCancelationTypeInList", newsItemCreationParameters.NewsItemTemplateName);


                //8
                bCompany = new Company();
                aCompany = new Company();
                newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.Company = aCompany;

                bCompany.GuardianStatus = (int)Company_PickListFiled.GuardianStatus.Bankruptcy;
                aCompany.GuardianStatus = (int)Company_PickListFiled.GuardianStatus.Pashar_Canceled;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, bCompany, aCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                Assert.AreEqual("PasharCancelationTypeInList", newsItemCreationParameters.NewsItemTemplateName);
              
             
            }
            catch (Exception ex)
            {

                
            }

        }
    }
}
