using System;
using System.Text;
using System.Collections.Generic;
using System.Linq;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using DnB.Shany.Core.BusinessLogic;
using DnB.Shany.Core.BusinessEntities;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.Data.Extentions;
using System.Security.Principal;
using System.Data.Objects.DataClasses;
using DnB.Shany.QueueManager.BusinessEntities;
using DnB.Shany.BusinessRules.Entities;
using DnB.Shany.BusinessRules.Logic;
using DnB.Shany.Core.BusinessEntities.QueryService;
using DnB.Shany.Core.Security;
using DnB.Shany.Core.BusinessEntities.MetadataItems;


namespace TestProjectRules
{
    /// <summary>
    /// Summary description for UnitTest1
    /// </summary>
    [TestClass]
    public class UnitTestCompany
    {
        public UnitTestCompany()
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

        [TestMethod]
        public void TestMethod1()
        {
            //
            // TODO: Add test logic	here
            //
        }

        [TestMethod, Owner("Erez")]
        public void ValidateProject()
        {
            //System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            //EntityValidation rules = new EntityValidation();
            //ShanyValidationResult res = new ShanyValidationResult();
            //bool isSuccess;

            //Project projectAfter = Project.CreateProject(
            //    Guid.NewGuid(),
            //    "Erez"
            //    , "Building"
            //    , "1"
            //    , false
            //    , false
            //    , DateTime.Now
            //    , Guid.NewGuid()
            //    , DateTime.Now
            //    , Guid.NewGuid()
            //    , "555"
            //    , 1);

            //projectAfter.EndProjectYear = "2004";

            //RulesWrapper rulesWrapper = new RulesWrapper();
            //rulesWrapper.ProcessUseCaseRules("Project", "Project", projectAfter, new Dictionary<Type, EntityObject>());
        }

        [TestMethod, Owner("Erez")]
        public void ValidateCompanyCompanyActivity()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            Company company = Company.CreateCompany
               (
                   Guid.NewGuid(),
                   false,
                   DateTime.Now,
                   Guid.NewGuid(),
                   DateTime.Now,
                   Guid.NewGuid(),
                   0,
                   false,
                   false,
                   0,// Primary status
                   0,// Main status
                   0// Score status
               );


            CompanyActivity companyCompanyActivity1 = CompanyActivity.CreateCompanyActivity(
            Guid.NewGuid(),
            false,
            DateTime.Now,
            new Guid(),
            DateTime.Now,
            new Guid(),
            false,
            -1,
            1,
            -1, false);

            CompanyActivity companyCompanyActivity2 = CompanyActivity.CreateCompanyActivity(
            Guid.NewGuid(),
            false,
            DateTime.Now,
            new Guid(),
            DateTime.Now,
            new Guid(),
            false,
            -1,
            1,
            -1, false);

            companyCompanyActivity1.Company = company;
            companyCompanyActivity2.Company = company;


            // set same Activity Type
            companyCompanyActivity1.ActivityType = 2;
            companyCompanyActivity2.ActivityType = 2;

            EntityValidation rules = new EntityValidation();
            ShanyValidationResult res = new ShanyValidationResult();
            bool isSuccess;

            //check rule 1
            isSuccess = rules.ValidateWithIlog(null, companyCompanyActivity1, null, ref res);

            Assert.AreEqual(res.ChildValidations.Count, 1);
        }

        [TestMethod, Owner("Erez")]
        public void ValidateRepresentedCompany()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            Company company = Company.CreateCompany
               (
                   Guid.NewGuid(),
                   false,
                   DateTime.Now,
                   Guid.NewGuid(),
                   DateTime.Now,
                   Guid.NewGuid(),
                   0,
                   false,
                   false,
                   0,// Primary status
                   0,// Main status
                   0// Score status
               );

            RepresentedCompany representedCompany1 = RepresentedCompany.CreateRepresentedCompany(
                Guid.NewGuid(),
               false,
               DateTime.Now,
               new Guid(),
               DateTime.Now,
               new Guid(),
               false,
               1);

            RepresentedCompany representedCompany2 = RepresentedCompany.CreateRepresentedCompany(
                Guid.NewGuid(),
               false,
               DateTime.Now,
               new Guid(),
               DateTime.Now,
               new Guid(),
               false,
               1);

            representedCompany1.Company = company;
            representedCompany2.Company = company;

            representedCompany1.RepCompany = new Company();
            representedCompany2.RepCompany = new Company();

            representedCompany1.RepCompany.Duns = 333;
            representedCompany2.RepCompany.Duns = 333;

            EntityValidation rules = new EntityValidation();
            ShanyValidationResult res = new ShanyValidationResult();
            bool isSuccess;

            //check rule 1
            isSuccess = rules.ValidateWithIlog(null, representedCompany1, null, ref res);

            Assert.AreEqual(res.ChildValidations.Count, 1);
        }

        [TestMethod, Owner("Erez")]
        public void ValidateCompanySic()
        {
            try
            {
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                Company company = Company.CreateCompany
                   (
                       Guid.NewGuid(),
                       false,
                       DateTime.Now,
                       Guid.NewGuid(),
                       DateTime.Now,
                       Guid.NewGuid(),
                       0,
                       false,
                   false,
                   0,// Primary status
                   0,// Main status
                   0// Score status
                   );

                CompanySic companySic1 = CompanySic.CreateCompanySic(
                 Guid.NewGuid(),
                 false,
                 DateTime.Now,
                 new Guid(),
                 DateTime.Now,
                 new Guid(),
                 1,
                 false,
                 false
                 , false);

                companySic1.SicReference.SetEndRefernce(new Guid("D72C7628-C1C1-4C67-BB85-743E7A1C4BC5"));
                //companySic1.Sic = Sic.CreateSic(
                //Guid.NewGuid(),
                //false,
                //DateTime.Now,
                //new Guid(),
                //DateTime.Now,
                //new Guid(),
                //"222",
                //"",
                //false
                //);

                CompanySic companySic2 = CompanySic.CreateCompanySic(
                Guid.NewGuid(),
                false,
                DateTime.Now,
                new Guid(),
                DateTime.Now,
                new Guid(),
                2,
                false,
                false
                , false);

                companySic2.SicReference.SetEndRefernce(new Guid("D72C7628-C1C1-4C67-BB85-743E7A1C4BC5"));
                //companySic2.Sic = Sic.CreateSic(
                //Guid.NewGuid(),
                //false,
                //DateTime.Now,
                //new Guid(),
                //DateTime.Now,
                //new Guid(),
                //"111",
                //"",
                //false
                //);

                companySic1.Company = company;
                companySic2.Company = company;

                EntityValidation rules = new EntityValidation();
                ShanyValidationResult res = new ShanyValidationResult();

                // rule 1
                companySic1.ActivityPercentage = 100;
                companySic2.ActivityPercentage = 80;

                rules.ValidateWithIlog(null, companySic1, null, ref res);
                Assert.AreEqual(res.ChildValidations.Count, 1);
                res.ChildValidations.Clear();

                // rule 2
                companySic1.Sic.SicCode = "99993333";

                rules.ValidateWithIlog(null, companySic1, null, ref res);
                Assert.AreEqual(res.ChildValidations.Count, 2);
                res.ChildValidations.Clear();

                // rule 3,5
                //companySic1.Priority = 5;
                //companySic2.Priority = 5;

                rules.ValidateWithIlog(null, companySic1, null, ref res);
                Assert.AreEqual(res.ChildValidations.Count, 4);
                res.ChildValidations.Clear();

                // rule 4
                companySic1.Sic.SicCode = "99993333";
                companySic2.Sic.SicCode = "99993333";

                rules.ValidateWithIlog(null, companySic1, null, ref res);

                Assert.AreEqual(res.ChildValidations.Count, 5);
            }
            catch (Exception ex)
            {

                throw;
            }
        }

        [TestMethod, Owner("Anna")]
        public void ValidateBR()
        {

            DnB.Shany.Core.BusinessLogic.EntityValidation rules = new DnB.Shany.Core.BusinessLogic.EntityValidation();


            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";
            company.EstablishYear = 1900;
            company.EstablishDate = DateTime.Now;
            company.StartActivityYear = 1800;

            Company company2 = new Company();
            company2.ID = Guid.NewGuid();
            company2.Name = "Test";
            company2.EstablishYear = 1900;
            company2.EstablishDate = DateTime.Now;
            company2.StartActivityYear = 1800;
            // company2.ILCompanyId = "013755210";
            company2.ILCompanyId = null;

            ShanyValidationResult res = new ShanyValidationResult();

            try
            {
                bool isSuccess = rules.ValidateWithIlog(company, company2, null, ref res);
            }
            catch (Exception e)
            {
            }

            //NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            //QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, DateTime.Now, 0, Guid.Empty, false);

            //Company company = new Company();
            //RulesWrapper rulesWrapper = new RulesWrapper();
            //rulesWrapper.ProcessUseCaseRules("Company", "Company", company, company,new Dictionary<Type,EntityObject>()
            //                                , ref newsItemCreationParameters, ref tempQueueRecord);

        }

        [TestMethod, Owner("Anna")]
        public void ValidateCompanyInquiryStatus()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());


            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();//{ Company = BeforeEntity, NewsItemToSend = tempNewsItem };



            //----------------

            //Company company = new Company();
            //company.ID = Guid.NewGuid();
            //company.Name = "Test";
            //company.EstablishYear = 1900;
            //company.EstablishDate = DateTime.Now;
            //company.StartActivityYear = 1800;
            //company.InquiryStatus = 1;
            //company.InquiryStatusUpdateDate = DateTime.Now.AddYears(-100);

            //Company company2 = new Company();
            //company2.ID = Guid.NewGuid();
            //company2.Name = "Test";
            //company2.EstablishYear = 1900;
            //company2.EstablishDate = DateTime.Now;
            //company2.StartActivityYear = 1800;
            //company2.InquiryStatus = 2;
            //company2.InquiryStatusUpdateDate = company.InquiryStatusUpdateDate;

            Company company = Company.CreateCompany(
                Guid.NewGuid(),
                false,
                DateTime.Now,
                Guid.NewGuid(),
                DateTime.Now,
                Guid.NewGuid(),
                900030151,
                false,
                   false,
                   0,// Primary status
                   0,// Main status
                   0// Score status
                   );

            company.EstablishYear = 1900;
            company.EstablishDate = DateTime.Now;
            company.StartActivityYear = 1800;
            company.InquiryStatus = 1;
            company.InquiryStatusUpdateDate = DateTime.Now.AddYears(-100);

            Company company1 = Company.CreateCompany(
                Guid.NewGuid(),
                false,
                DateTime.Now,
                Guid.NewGuid(),
                DateTime.Now,
                Guid.NewGuid(),
                900030151,
                false,
                   false,
                   0,// Primary status
                   0,// Main status
                   0// Score status
                   );

            company1.EstablishYear = 1900;
            company1.EstablishDate = DateTime.Now;
            company1.StartActivityYear = 1800;
            company1.InquiryStatus = 2;
            company1.InquiryStatusUpdateDate = company.InquiryStatusUpdateDate;
            company1.ILCompanyId = "570004259";
            company1.CompanyType = null;

            QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

            rulesWrapper.ProcessUseCaseRules("Company", "Company", "DnB.Shany.BusinessRules.RulesCompany", company, company1, new Dictionary<Type, EntityObject>()
                                            , ref newsItemCreationParameters, ref tempQueueRecord);
            //Assert.AreNotEqual(company, company2);

        }
        [TestMethod, Owner("Anna")]
        public void ValidateCompanyType()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();//{ Company = BeforeEntity, NewsItemToSend = tempNewsItem };

            Company company = Company.CreateCompany(
                Guid.NewGuid(),
                false,
                DateTime.Now,
                Guid.NewGuid(),
                DateTime.Now,
                Guid.NewGuid(),
                900030151,
                false,
                   false,
                   0,// Primary status
                   0,// Main status
                   0// Score status
                   );

            company.EstablishYear = 1900;
            company.EstablishDate = DateTime.Now;
            company.StartActivityYear = 1800;
            company.InquiryStatus = 1;
            company.InquiryStatusUpdateDate = DateTime.Now.AddYears(-100);

            Company company1 = Company.CreateCompany(
                Guid.NewGuid(),
                false,
                DateTime.Now,
                Guid.NewGuid(),
                DateTime.Now,
                Guid.NewGuid(),
                900030151,
                false,
                   false,
                   0,// Primary status
                   0,// Main status
                   0// Score status
                   );

            company1.EstablishYear = 1900;
            company1.EstablishDate = DateTime.Now;
            company1.StartActivityYear = 1800;
            company1.InquiryStatus = 2;
            company1.InquiryStatusUpdateDate = company.InquiryStatusUpdateDate;
            company1.ILCompanyId = "570004259";
            company1.CompanyType = null;

            QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

            rulesWrapper.ProcessUseCaseRules("Company", "Company", "DnB.Shany.BusinessRules.RulesCompany", company, company1, new Dictionary<Type, EntityObject>()
                                            , ref newsItemCreationParameters, ref tempQueueRecord);
            //Assert.AreNotEqual(company, company2);

        }
        [TestMethod, Owner("Anna")]
        public void ValidateCOmpanyNameMain()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());
            QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);
            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();

            EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot);
            Guid companyId = new Guid("C1E13DDE-6880-409F-B8C4-126A4EDEA60B");

            EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

            Query query = new Query
            {
                EntityType = typeof(Company).Name,
                Skip = 0,
                Take = 1,
                EntitiesToInclude = new List<string>() { "PrimaryCompanyName", },
                OrderBy = "ID",
                Filter = new Condition
                {
                    Field = "ID",
                    ConditionType = ConditionType.And,
                    Operator = QueryOperator.Equal,
                    Value = companyId.ToString()
                }
            };

            Company companyAfter = entityService.Query(query, true).First() as Company;
            Company companyBefore = companyAfter.CloneSerializing() as Company;

            //query = new Query
            //{
            //    EntitiesToInclude = new List<string>() { "City", "Street" },
            //    EntityType = typeof(Company).Name,
            //    Skip = 0,
            //    Take = 1,
            //    OrderBy = "ID",
            //    Filter = new Condition
            //    {
            //        Field = "ID",
            //        ConditionType = ConditionType.And,
            //        Operator = QueryOperator.Equal,
            //        Value = "2D9C6A8F-B77A-4B8E-9441-319A998F87E5"
            //    }
            //};

            //Address address = entityService.Query(query, true).First() as Address;
            companyAfter.PrimaryCompanyName.Name = "omer";

            try
            {
                rulesWrapper.ProcessUseCaseRules("CompanyName", "CompanyName", "DnB.Shany.BusinessRules.Rules", 
                    companyBefore, companyAfter, new Dictionary<Type, EntityObject>()
                    , ref newsItemCreationParameters, ref tempQueueRecord);
            }
            catch (Exception ex)
            {
            }
        }

        [TestMethod, Owner("Anna")]
        public void ValidateCOmpanyAddressMain()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);
            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            

            EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot);

            Guid companyId = new Guid("8F108D28-71F4-446D-95C1-05DDE1898076");

            EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

            Query query = new Query
            {
                EntityType = typeof(Company).Name,
                Skip = 0,
                Take = 1,


                EntitiesToInclude = new List<string>() { "PrimaryAddress","PrimaryAddress.City","PrimaryAddress.Street" },
                OrderBy = "ID",
                Filter = new Condition
                {
                    Field = "ID",
                    ConditionType = ConditionType.And,
                    Operator = QueryOperator.Equal,
                    Value = companyId.ToString()
                }
            };

            Company companyBefore = entityService.Query(query, true).First() as Company;
            Company companyAfter = companyBefore.CloneSerializing() as Company;


            //companyBefore.PrimaryAddress.City = null;
            //companyBefore.PrimaryAddress.Street = null;
            companyBefore.PrimaryAddress.Street = null;

            //companyAfter.PrimaryAddress.Street = null;

            newsItemCreationParameters.Company = companyAfter;
            try
            {
                rulesWrapper.ProcessUseCaseRules("Address", "Address", "DnB.Shany.BusinessRules.Rules", companyBefore, companyAfter, new Dictionary<Type, EntityObject>()
                                                , ref newsItemCreationParameters, ref tempQueueRecord);
            }
            catch (Exception ex)
            {
            }

            Assert.IsNotNull(companyAfter.PrimaryCompanyName);
        }

        [TestMethod, Owner("omer")]
        public void ILCompanyType()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();//{ Company = BeforeEntity, NewsItemToSend = tempNewsItem };

            Company company = Company.CreateCompany(
                Guid.NewGuid(),
                false,
                DateTime.Now,
                Guid.NewGuid(),
                DateTime.Now,
                Guid.NewGuid(),
                900030151,
                false,
                   false,
                   0,// Primary status
                   0,// Main status
                   0// Score status
                   );

            //company.ILCompanyId = "570004259";
            //company.CompanyType = null;

            QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

            try
            {
                rulesWrapper.ProcessUseCaseRules(
                    "Company",
                    "Company", "DnB.Shany.BusinessRules.RulesCompany",
                    null,
                    company,
                    new Dictionary<Type, EntityObject>(),
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);
            }
            catch (Exception ex)
            {
            }

            //Assert.IsNotNull(newsItemCreationParameters..CompanyNameMain);
        }

        [TestMethod, Owner("Erez")]
        public void ValidateEmployeesStatisticsUpdate()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            EntityValidation rules = new EntityValidation();

            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";
            company.CompanyType = 12;

            EmployeesStatistics before = new EmployeesStatistics();
            before.ID = new Guid();

            EmployeesStatistics after = new EmployeesStatistics();
            after.ID = new Guid();
            after.Company = company;
            after.TotalEmployeesAmount = 30;

            ShanyValidationResult res = new ShanyValidationResult();
            bool isSuccess;

            //check rule 1
            isSuccess = rules.ValidateWithIlog(before, after, null, ref res);

            Assert.AreEqual(res.ChildValidations.Count, 1);

            Assert.AreEqual(
                res.ChildValidations[0].DebugMessage,
                "נדרש אישור בהקלדת 30 מועסקים ומעלה עבור עסק בבעלות יחיד");

            //check rule 2
            res.ChildValidations.Clear();

            after.Company.ManualEmployeesCount = 2;

            isSuccess = rules.ValidateWithIlog(before, after, null, ref res);

            Assert.AreEqual(res.ChildValidations.Count, 2);

            Assert.AreEqual(
             res.ChildValidations[0].DebugMessage,
             "הערך שהוזן בשדה 'מאוחד לקבוצה  לעדכון' קטן מסך המועסקים בחברה");


            //check rule 3
            res.ChildValidations.Clear();
            before.TotalEmployeesAmount = 150;
            after.TotalEmployeesAmount = 70;
            isSuccess = rules.ValidateWithIlog(before, after, null, ref res);

            Assert.AreEqual(res.ChildValidations.Count, 3);

            Assert.AreEqual(
             res.ChildValidations[0].DebugMessage,
             "חל שינוי חריג בנתוני המועסקים בחברה");

        }

        [TestMethod, Owner("Erez")]
        public void ValidateCompanyPrimaryPhone()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();

            ShanyUserServices security = new ShanyUserServices();
            ShanyUser currentUser = security.GetUser();
            EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot)
            {
                UserID = currentUser.ID
            };

            EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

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
                    Value = "AD8DAA36-0F47-496C-BABA-4EC3CCCD5F99"
                }
            };

            Company company = entityService.Query(query, true).First() as Company;

            string caseToCheck = "2";// (1-9)

            switch (caseToCheck)
            {
                case "1":
                    {
                        newsItemCreationParameters = Save(rulesWrapper, newsItemCreationParameters, company);
                    }
                    break;
                case "2":
                    {
                        FillCompanyContacts(entityService, company);
                        newsItemCreationParameters = Save(rulesWrapper, newsItemCreationParameters, company);
                    }
                    break;
                case "3":
                    {
                        Guid guid1 = Guid.NewGuid();
                        Phone phone1 = Phone.CreatePhone(
                            guid1,
                            false,
                            DateTime.Now.AddYears(-5),
                            Guid.NewGuid(),
                            DateTime.Now,
                            Guid.NewGuid(),
                            "1111",
                            false,
                            0,
                            false, false, false);

                        company.Phones.Add(phone1);

                        Guid guid2 = Guid.NewGuid();
                        Phone phone2 = Phone.CreatePhone(
                            guid1,
                            false,
                            DateTime.Now,
                            Guid.NewGuid(),
                            DateTime.Now,
                            Guid.NewGuid(),
                            "33333",
                            false,
                            0,
                            false, false, false);

                        company.Phones.Add(phone2);

                        newsItemCreationParameters = Save(rulesWrapper, newsItemCreationParameters, company);
                    }
                    break;
                case "4":
                    {
                        Guid guid1 = Guid.NewGuid();
                        Phone phone1 = Phone.CreatePhone(
                            guid1,
                            false,
                            DateTime.Now,
                            Guid.NewGuid(),
                            DateTime.Now,
                            Guid.NewGuid(),
                            "1111",
                            false,
                            0,
                            false, false, false);


                        company.Phones.Add(phone1);
                        newsItemCreationParameters = Save(rulesWrapper, newsItemCreationParameters, company);
                    }
                    break;
                case "5":
                    {
                        Guid guid1 = Guid.NewGuid();
                        Phone phone1 = Phone.CreatePhone(
                            guid1,
                            false,
                            DateTime.Now,
                            Guid.NewGuid(),
                            DateTime.Now,
                            Guid.NewGuid(),
                            "1111",
                            false,
                            0,
                            false, false, false);


                        company.Phones.Add(phone1);
                        newsItemCreationParameters = Save(rulesWrapper, newsItemCreationParameters, company);
                    }
                    break;
                case "6":
                    {
                        Guid guid1 = Guid.NewGuid();
                        Phone phone1 = Phone.CreatePhone(
                            guid1,
                            false,
                            DateTime.Now,
                            Guid.NewGuid(),
                            DateTime.Now.AddYears(-5),
                            Guid.NewGuid(),
                            "1111",
                            false,
                            0,
                            true, false, false);

                        company.Phones.Add(phone1);
                        newsItemCreationParameters = Save(rulesWrapper, newsItemCreationParameters, company);
                    }
                    break;
                case "7": // need to be not updated
                    {
                        Guid guid1 = Guid.NewGuid();
                        Phone phone1 = Phone.CreatePhone(
                            guid1,
                            false,
                            DateTime.Now,
                            Guid.NewGuid(),
                            DateTime.Now.AddYears(-5),
                            Guid.NewGuid(),
                            "1111",
                            false,
                            0,
                            true, false, false);


                        Guid guid2 = Guid.NewGuid();
                        Phone phone2 = Phone.CreatePhone(
                            guid2,
                            false,
                            DateTime.Now,
                            Guid.NewGuid(),
                            DateTime.Now.AddYears(-5),
                            Guid.NewGuid(),
                            "3333",
                            false,
                            0,
                            true, false, false);


                        company.Phones.Add(phone1);
                        company.Phones.Add(phone2);
                        newsItemCreationParameters = Save(rulesWrapper, newsItemCreationParameters, company);
                    }
                    break;
                case "8":
                    {
                        Guid guid1 = Guid.NewGuid();
                        Phone phone1 = Phone.CreatePhone(
                            guid1,
                            false,
                            DateTime.Now,
                            Guid.NewGuid(),
                            DateTime.Now,
                            Guid.NewGuid(),
                            "1111",
                            false,
                            0,
                            true, false, false);


                        Guid guid2 = Guid.NewGuid();
                        Phone phone2 = Phone.CreatePhone(
                            guid2,
                            false,
                            DateTime.Now,
                            Guid.NewGuid(),
                            DateTime.Now.AddYears(-5),
                            Guid.NewGuid(),
                            "1111",
                            false,
                            0,
                            true, false, false);

                        company.Phones.Add(phone1);
                        company.Phones.Add(phone2);
                        newsItemCreationParameters = Save(rulesWrapper, newsItemCreationParameters, company);

                    }
                    break;
                case "9":
                    {
                        Guid guid1 = Guid.NewGuid();
                        Phone phone1 = Phone.CreatePhone(
                            guid1,
                            false,
                            DateTime.Now,
                            Guid.NewGuid(),
                            DateTime.Now,
                            Guid.NewGuid(),
                            "1111",
                            false,
                            0,
                            true, false, false);

                        Guid guid2 = Guid.NewGuid();
                        Phone phone2 = Phone.CreatePhone(
                            guid2,
                            false,
                            DateTime.Now,
                            Guid.NewGuid(),
                            DateTime.Now,
                            Guid.NewGuid(),
                            "1111",
                            false,
                            0,
                            true, false, false); //מתפעל


                        company.Phones.Add(phone1);
                        company.Phones.Add(phone2);
                        newsItemCreationParameters = Save(rulesWrapper, newsItemCreationParameters, company);

                    }
                    break;
            }



        }

        [TestMethod, Owner("Omer")]
        public void ValidateAddressMainSendNewsItem()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            try
            {
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(
                    Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(),
                    false, Guid.Empty, 0, Guid.Empty, false);

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();

                EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot);

                Guid companyId = new Guid("15155350-5D71-4ED9-9662-BA2DC4C849C4");
                Guid addressId = new Guid("2A0A61FC-4490-4686-AE2A-95BE408F2DD0");

                EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

                Query query = new Query
                {
                    EntityType = typeof(Company).Name,
                    Skip = 0,
                    Take = 1,
                    EntitiesToInclude = new List<string>() { 
                    "Addresses", 
                    "Addresses.Street", 
                    "Addresses.City"
                    },
                    OrderBy = "ID",
                    Filter = new Condition
                    {
                        Field = "ID",
                        ConditionType = ConditionType.And,
                        Operator = QueryOperator.Equal,
                        Value = "15155350-5D71-4ED9-9662-BA2DC4C849C4"
                    }
                };

                Company company = entityService.Query(query, true).First() as Company;
                Company companybefore = company.CloneSerializing() as Company;

                company.PrimaryAddress.StreetNo = "123";
                //Address add = Address.CreateAddress(
                //    addressId,
                //    false,
                //    DateTime.Now,
                //    Guid.NewGuid(),
                //    DateTime.Now,
                //    Guid.NewGuid(),
                //    false);

                //add.CompanyReference.SetEndRefernce(companyId);
                //add.Category = 2;
                //add.DnBSource = 1;
                //add.AddressType = 1;
                //add.State = 1;

                //if (company != null)
                //{
                //    if (company.Addresses == null || company.Addresses.Count == 0)
                //    {
                //        company.Addresses = new EntityCollection<Address>();
                //    }

                //    company.Addresses.Add(add);
                //}

                //RelatedEntities.Add(typeof(Company), company);
                //RelatedEntities.Add(typeof(Address), add);

                newsItemCreationParameters.Company = company;

                rulesWrapper.ProcessUseCaseRules(
                    "Address",
                    "Address", "DnB.Shany.BusinessRules.Rules",
                    companybefore,
                    company,
                    RelatedEntities,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);
            }
            catch (Exception ex)
            {
            }
        }

        [TestMethod, Owner("Omer")]
        public void ValidateCompanyNameMainSendNewsItem()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            try
            {
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(
                    Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(),
                    false, Guid.Empty, 0, Guid.Empty, false);

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();

                EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot);

                Guid companyId = new Guid("15155350-5D71-4ED9-9662-BA2DC4C849C4");

                EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

                Query query = new Query
                {
                    EntityType = typeof(Company).Name,
                    Skip = 0,
                    Take = 1,
                    EntitiesToInclude = new List<string>() { "CompanyNames" },
                    OrderBy = "ID",
                    Filter = new Condition
                    {
                        Field = "ID",
                        ConditionType = ConditionType.And,
                        Operator = QueryOperator.Equal,
                        Value = "CC8EBB58-08E7-4E60-8339-0000D0EAE718"
                    }
                };

                Company company = entityService.Query(query, true).First() as Company;
                Company companybefore = company.CloneSerializing() as Company;
                company.PrimaryCompanyName.DnBSource = (int)DnBSource.BankIsrael;
                company.PrimaryCompanyName.Name = "";

                newsItemCreationParameters.Company = company;

                rulesWrapper.ProcessUseCaseRules(
                    "CompanyName",
                    "CompanyName", "DnB.Shany.BusinessRules.Rules",
                    companybefore,
                    company,
                    RelatedEntities,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);

                Assert.IsNull(newsItemCreationParameters.NewsItemToSend, "error");
            }
            catch (Exception ex)
            {
            }
        }

        [TestMethod, Owner("Omer")]
        public void ValidateDelayAndAccuracyReportSendNewsItem()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            try
            {
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(
                    Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(),
                    false, Guid.Empty, 0, Guid.Empty, false);

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot);
                EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

                Query query = new Query
                {
                    EntityType = typeof(DelayAndAccuracyReport).Name,
                    Skip = 0,
                    Take = 1,
                    EntitiesToInclude = new List<string>() { "CompanyClient" },
                    OrderBy = "ID",
                    Filter = new Condition
                    {
                        Field = "ID",
                        ConditionType = ConditionType.And,
                        Operator = QueryOperator.Equal,
                        Value = "B2EA1117-C31B-4849-A1B7-FE264A8116CF"
                    }
                };

                DelayAndAccuracyReport delayAndAccuracyReport = entityService.Query(query, true).First() as DelayAndAccuracyReport;
                DelayAndAccuracyReport delayAndAccuracyReportbefore = delayAndAccuracyReport.CloneSerializing() as DelayAndAccuracyReport;


                newsItemCreationParameters.Company = delayAndAccuracyReport.CompanyClient;

                rulesWrapper.ProcessUseCaseRules(
                    "SendNewsItem",
                    "DelayAndAccuracyReport",
                    "DnB.Shany.BusinessRules.RulesCompany",
                    delayAndAccuracyReportbefore,
                    delayAndAccuracyReport,
                    RelatedEntities,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);

                Assert.IsNull(newsItemCreationParameters.NewsItemToSend, "error");
            }
            catch (Exception ex)
            {
            }
        }

        [TestMethod, Owner("Omer")]
        public void ValidateCompanyTradeRelationsProviderSendNewsItem()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            try
            {
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(
                    Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(),
                    false, Guid.Empty, 0, Guid.Empty, false);

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot);
                EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

                Query query = new Query
                {
                    EntityType = typeof(CompanyTradeRelations).Name,
                    Skip = 0,
                    Take = 1,
                    EntitiesToInclude = new List<string>() { "CompanyClient", "CompanyProvider" },
                    OrderBy = "ID",
                    Filter = new Condition
                    {
                        Field = "ID",
                        ConditionType = ConditionType.And,
                        Operator = QueryOperator.Equal,
                        Value = "8DAC2CEE-3753-456A-9B0B-1DB6AECCC669"
                    }
                };

                CompanyTradeRelations companyTradeRelations = entityService.Query(query, true).First() as CompanyTradeRelations;

                newsItemCreationParameters.Company = companyTradeRelations.CompanyProvider;

                rulesWrapper.ProcessUseCaseRules(
                    "CompanyTradeRelationsProvider",
                    "CompanyTradeRelations",
                    "DnB.Shany.BusinessRules.RulesCompany",
                    null,
                    companyTradeRelations,
                    RelatedEntities,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);

                Assert.IsNull(newsItemCreationParameters.NewsItemToSend, "error");
            }
            catch (Exception ex)
            {
            }
        }

        [TestMethod, Owner("Meir")]
        public void TestCompanyMainStatusChangingILog()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            try
            {
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(
                    Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(),
                    false, Guid.Empty, 0, Guid.Empty, false);

               
                EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot);
                EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

                Company company = new Company();
                company.MainStatus = 27;//נמחקה
                company.PrimaryStatus = 0;
                company.InquiryStatus = null;
                company.GuardianStatus = null;
                company.ScoreStatus = 0;

                NewsItemCreationParameters newsItemCreationParameters = null;


                rulesWrapper.ProcessUseCaseRules(
                    "CompanyMainStatusChanging",
                    "Company",
                    "DnB.Shany.BusinessRules.RulesCompany",
                    null,
                    company,
                    RelatedEntities,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);


                //PrimaryStatus == 2  = לא פעיל
                //company.ScoreStatus == 2 לא פעיל
                Assert.IsTrue(company.PrimaryStatus == 2 && company.ScoreStatus == 2);

                company = new Company();
                company.MainStatus = 8;//החזרה לפנקס החברות
                company.PrimaryStatus = 0;
                company.InquiryStatus = null;
                company.GuardianStatus = null;
                company.ScoreStatus = 0;


                rulesWrapper.ProcessUseCaseRules(
                    "CompanyMainStatusChanging",
                    "Company",
                    "DnB.Shany.BusinessRules.RulesCompany",
                    null,
                    company,
                    RelatedEntities,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);

                Assert.IsTrue(company.PrimaryStatus == 1 && company.ScoreStatus == 1);

                company = new Company();
                company.MainStatus = 8;//החזרה לפנקס החברות
                company.PrimaryStatus = 0;
                company.InquiryStatus = 1;
                company.GuardianStatus = null;
                company.ScoreStatus = 0;

                rulesWrapper.ProcessUseCaseRules(
                   "CompanyMainStatusChanging",
                   "Company",
                   "DnB.Shany.BusinessRules.RulesCompany",
                   null,
                   company,
                   RelatedEntities,
                   ref newsItemCreationParameters,
                   ref tempQueueRecord);


                Assert.IsTrue(company.PrimaryStatus == 1 && company.ScoreStatus == 2);

                company = new Company();
                company.MainStatus = 8;//החזרה לפנקס החברות
                company.PrimaryStatus = 0;
                company.InquiryStatus = 18;
                company.GuardianStatus = null;
                company.ScoreStatus = 0;

                rulesWrapper.ProcessUseCaseRules(
                   "CompanyMainStatusChanging",
                   "Company",
                   "DnB.Shany.BusinessRules.RulesCompany",
                   null,
                   company,
                   RelatedEntities,
                   ref newsItemCreationParameters,
                   ref tempQueueRecord);


                Assert.IsTrue(company.PrimaryStatus == 1 && company.ScoreStatus ==1);

                company = new Company();
                company.MainStatus = 8;//החזרה לפנקס החברות
                company.PrimaryStatus = 0;
                company.InquiryStatus = 18;
                company.GuardianStatus = 1;
                company.ScoreStatus = 0;

                rulesWrapper.ProcessUseCaseRules(
                   "CompanyMainStatusChanging",
                   "Company",
                   "DnB.Shany.BusinessRules.RulesCompany",
                   null,
                   company,
                   RelatedEntities,
                   ref newsItemCreationParameters,
                   ref tempQueueRecord);


                Assert.IsTrue(company.PrimaryStatus == 1 && company.ScoreStatus == 2);


            }
            catch (Exception ex)
            {
            }
        }

        [TestMethod, Owner("Omer")]
        public void TestDelayAndAccuracyReportValidationILog()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            try
            {
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(
                    Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(),
                    false, Guid.Empty, 0, Guid.Empty, false);
                
                EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot);
                EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

                ShanyValidationResult shanyValidationResult = new ShanyValidationResult();
                
                #region Company
                Query query = new Query
                        {
                            EntityType = typeof(Company).Name,
                            Skip = 0,
                            Take = 1,
                            OrderBy = "ID",
                            Filter = new Condition
                            {
                                Field = "Duns",
                                ConditionType = ConditionType.And,
                                Operator = QueryOperator.Equal,
                                Value = "100000022"
                            }
                        };

                Company company = entityService.Query(query, true).First() as Company; 
                #endregion

                #region CompanyManagement
                query = new Query
                        {
                            EntityType = typeof(CompanyManagement).Name,
                            Skip = 0,
                            Take = 1,
                            OrderBy = "ID",
                            Filter = new Condition
                            {
                                Field = "Company",
                                ConditionType = ConditionType.And,
                                Operator = QueryOperator.Equal,
                                Value = company.ID.ToString()
                            }
                        };

                CompanyManagement companyManagement = entityService.Query(query, true).First() as CompanyManagement; 
                #endregion

                RelatedEntities.Add(typeof(CompanyManagement), companyManagement);
                
                NewsItemCreationParameters newsItemCreationParameters = null;                

                rulesWrapper.ProcessUseCaseRules(
                    "DelayAndAccuracyReportValidation",
                    "DelayAndAccuracyReport",
                    "DnB.Shany.BusinessRules.RulesCompany",
                    null,
                    company,
                    RelatedEntities,
                    null,
                    null,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord,
                    ref shanyValidationResult);
            }
            catch (Exception ex)
            {
            }
        }


        [TestMethod, Owner("Meir")]
        public void TestCompanyType()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            try
            {
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(
                    Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(),
                    false, Guid.Empty, 0, Guid.Empty, false);


                EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot);
                EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);

                Company company = new Company();
                company.ILCompanyId = "591023239";
                company.CompanyType = 1; //שותפות
                company.CompanySubType =null;
         

                NewsItemCreationParameters newsItemCreationParameters = null;


                rulesWrapper.ProcessUseCaseRules(
                    "Company",
                    "Company",
                    "DnB.Shany.BusinessRules.RulesCompany",
                    null,
                    company,
                    RelatedEntities,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);


                //PrimaryStatus == 2  = לא פעיל
                //company.ScoreStatus == 2 לא פעיל
                Assert.IsTrue(company.CompanyType == 5 && company.CompanySubType == 32);

              

            }
            catch (Exception ex)
            {
            }
        }

        [TestMethod, Owner("Meir")]
        public void TestMainStatusChangedNewsItem()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            try
            {
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(
                    Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(),
                    false, Guid.Empty, 0, Guid.Empty, false);


                EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot);
                EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);


                //
                #region הרעה מהותית
                Company beforeCompany = new Company();
                beforeCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_ActiveF;
                beforeCompany.DnBSource = 5;


                Company afterCompany = new Company();
                afterCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_NotActive;
                afterCompany.DnBSource = 5;

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = new NewsItem();


                rulesWrapper.ProcessUseCaseRules(
                    "MainStatusChangedNewsItem",
                    "Company",
                    "DnB.Shany.BusinessRules.RulesCompany",
                    beforeCompany,
                    afterCompany,
                    RelatedEntities,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);


                Assert.IsTrue(newsItemCreationParameters.NewsItemTemplateName == "MainStatusChanged" && newsItemCreationParameters.NewsItemToSend.Title == "הרעה בסטאטוס הישות");

                #endregion

                #region הטבה מהותית
                 beforeCompany = new Company();
                beforeCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_NotActive;
                beforeCompany.DnBSource = 5;


                 afterCompany = new Company();
                afterCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_ActiveF;
                afterCompany.DnBSource = 5;

                 newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = new NewsItem();


                rulesWrapper.ProcessUseCaseRules(
                    "MainStatusChangedNewsItem",
                    "Company",
                    "DnB.Shany.BusinessRules.RulesCompany",
                    beforeCompany,
                    afterCompany,
                    RelatedEntities,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);


                Assert.IsTrue(newsItemCreationParameters.NewsItemTemplateName == "MainStatusChanged" && newsItemCreationParameters.NewsItemToSend.Title == "הטבה בסטאטוס הישות");

                #endregion

                //שינוי בסטאטוס ישות חיובי
                #region
                beforeCompany = new Company();
                beforeCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_ActiveM;
                beforeCompany.DnBSource = 5;


                 afterCompany = new Company();
                afterCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_ActiveF;
                afterCompany.DnBSource = 5;

                 newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = new NewsItem();


                rulesWrapper.ProcessUseCaseRules(
                    "MainStatusChangedNewsItem",
                    "Company",
                    "DnB.Shany.BusinessRules.RulesCompany",
                    beforeCompany,
                    afterCompany,
                    RelatedEntities,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);


                Assert.IsTrue(newsItemCreationParameters.NewsItemTemplateName == "MainStatusChanged" && newsItemCreationParameters.NewsItemToSend.Title == "שינוי בסטאטוס הישות" && newsItemCreationParameters.NewsItemToSend.EssentialType == 1);

                #endregion


                //שינוי בסטאטוס ישות שלילי
                #region
                beforeCompany = new Company();
                beforeCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_Deleted;
                beforeCompany.DnBSource = 5;


                afterCompany = new Company();
                afterCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_NotActive;
                afterCompany.DnBSource = 5;

                newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = new NewsItem();


                rulesWrapper.ProcessUseCaseRules(
                    "MainStatusChangedNewsItem",
                    "Company",
                    "DnB.Shany.BusinessRules.RulesCompany",
                    beforeCompany,
                    afterCompany,
                    RelatedEntities,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);


                Assert.IsTrue(newsItemCreationParameters.NewsItemTemplateName == "MainStatusChanged" && newsItemCreationParameters.NewsItemToSend.Title == "שינוי בסטאטוס הישות" && newsItemCreationParameters.NewsItemToSend.EssentialType == 2);

                #endregion



            }
            catch (Exception ex)
            {
            }
        }


        [TestMethod, Owner("Meir")]
        public void TestAddressSendNewsItem()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            try
            {



                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(
                    Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(),
                    false, Guid.Empty, 0, Guid.Empty, false);


                EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot);
                EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);


                //
                #region הרעה מהותית
                Company beforeCompany = new Company();
                beforeCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_ActiveF;
                beforeCompany.DnBSource = 5;


                Company afterCompany = new Company();
                afterCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_NotActive;
                afterCompany.DnBSource = 5;

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = new NewsItem();


                rulesWrapper.ProcessUseCaseRules(
                    "MainStatusChangedNewsItem",
                    "Company",
                    "DnB.Shany.BusinessRules.RulesCompany",
                    beforeCompany,
                    afterCompany,
                    RelatedEntities,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);


                Assert.IsTrue(newsItemCreationParameters.NewsItemTemplateName == "MainStatusChanged" && newsItemCreationParameters.NewsItemToSend.Title == "הרעה בסטאטוס הישות");

                #endregion

                #region הטבה מהותית
                beforeCompany = new Company();
                beforeCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_NotActive;
                beforeCompany.DnBSource = 5;


                afterCompany = new Company();
                afterCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_ActiveF;
                afterCompany.DnBSource = 5;

                newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = new NewsItem();


                rulesWrapper.ProcessUseCaseRules(
                    "MainStatusChangedNewsItem",
                    "Company",
                    "DnB.Shany.BusinessRules.RulesCompany",
                    beforeCompany,
                    afterCompany,
                    RelatedEntities,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);


                Assert.IsTrue(newsItemCreationParameters.NewsItemTemplateName == "MainStatusChanged" && newsItemCreationParameters.NewsItemToSend.Title == "הטבה בסטאטוס הישות");

                #endregion

                //שינוי בסטאטוס ישות חיובי
                #region
                beforeCompany = new Company();
                beforeCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_ActiveM;
                beforeCompany.DnBSource = 5;


                afterCompany = new Company();
                afterCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_ActiveF;
                afterCompany.DnBSource = 5;

                newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = new NewsItem();


                rulesWrapper.ProcessUseCaseRules(
                    "MainStatusChangedNewsItem",
                    "Company",
                    "DnB.Shany.BusinessRules.RulesCompany",
                    beforeCompany,
                    afterCompany,
                    RelatedEntities,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);


                Assert.IsTrue(newsItemCreationParameters.NewsItemTemplateName == "MainStatusChanged" && newsItemCreationParameters.NewsItemToSend.Title == "שינוי בסטאטוס הישות" && newsItemCreationParameters.NewsItemToSend.EssentialType == 1);

                #endregion


                //שינוי בסטאטוס ישות שלילי
                #region
                beforeCompany = new Company();
                beforeCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_Deleted;
                beforeCompany.DnBSource = 5;


                afterCompany = new Company();
                afterCompany.MainStatus = (int)Company_PickListFiled.MainStatus.Status_NotActive;
                afterCompany.DnBSource = 5;

                newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = new NewsItem();


                rulesWrapper.ProcessUseCaseRules(
                    "MainStatusChangedNewsItem",
                    "Company",
                    "DnB.Shany.BusinessRules.RulesCompany",
                    beforeCompany,
                    afterCompany,
                    RelatedEntities,
                    ref newsItemCreationParameters,
                    ref tempQueueRecord);


                Assert.IsTrue(newsItemCreationParameters.NewsItemTemplateName == "MainStatusChanged" && newsItemCreationParameters.NewsItemToSend.Title == "שינוי בסטאטוס הישות" && newsItemCreationParameters.NewsItemToSend.EssentialType == 2);

                #endregion



            }
            catch (Exception ex)
            {
            }
        }


        private void FillCompanyContacts(EntityService<ShanyEntities> entityService, Company company)
        {
            Query query = new Query
            {
                EntityType = typeof(CompanyContact).Name,
                Skip = 0,
                Take = 1,
                OrderBy = "ID",
                Filter = new Condition()
                    {

                        ConditionType = ConditionType.Or
                            ,
                        Field = "ID"
                            ,
                        Operator = QueryOperator.Equal
                            ,
                        Value = "077CF3BA-BFDD-4B06-9FE8-FF4A71E29CB4"
                    },
                EntitiesToInclude = new List<string>()
                {
                    "Contact"
                    ,"Contact.Phones"
                }
            };

            CompanyContact companyContact1 = entityService.Query(query, false).Cast<CompanyContact>().ToList().First() as CompanyContact;
            query.Filter.Value = "916E1811-F986-470D-A768-67C60CBC05ED";

            CompanyContact companyContact2 = entityService.Query(query, false).Cast<CompanyContact>().ToList().First() as CompanyContact;

            companyContact1.Deleted = true;
            companyContact2.Deleted = true;

            company.CompanyContacts.Add(companyContact1.CloneSerializing() as CompanyContact);
            company.CompanyContacts.Add(companyContact2.CloneSerializing() as CompanyContact);
        }

        private static NewsItemCreationParameters Save(RulesWrapper rulesWrapper, NewsItemCreationParameters newsItemCreationParameters, Company company)
        {
            QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

            try
            {
                rulesWrapper.ProcessUseCaseRules("Phone", "Phone", "DnB.Shany.BusinessRules.Rules", company, company, new Dictionary<Type, EntityObject>()
                                                , ref newsItemCreationParameters, ref tempQueueRecord);
            }
            catch (Exception ex)
            {
            }
            return newsItemCreationParameters;
        }

    }
}
