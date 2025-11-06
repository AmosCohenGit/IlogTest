using System;
using System.Text;
using System.Collections.Generic;
using System.Linq;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using DnB.Shany.BusinessRules.Logic;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.BusinessRules.Entities;
using System.Data.Objects.DataClasses;
using DnB.Shany.QueueManager.BusinessEntities;
using System.Security.Principal;

namespace TestProjectRules
{
    /// <summary>
    /// Summary description for UnitTestBankOfIsraeRules
    /// </summary>
    [TestClass]
    public class UnitTestBankOfIsraeRules
    {
        public UnitTestBankOfIsraeRules()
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
        
        #region Account Limitation Queue Tests
        [TestMethod, Owner("Adi")]
        public void QueueRecordNotValidTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "AccountLimitationQueueRecordNotValid";
            string folder = "BankOfIsrael";
            string assembly = "DnB.Shany.BusinessRules.RulesBankOfIsrael";
            #endregion

            #region Init Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";

            CompanyBankAccount companyBankAccount = new CompanyBankAccount();
            companyBankAccount.Company = company;

            NewsItem tempNewsItem =
                 NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(new Guid("2E66BFD9-E7D0-4006-840A-02E66A5306D8"), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

            QueueStatus tempQueueStatus = new QueueStatus();
            tempQueueStatus.Queue = new Queue();
            Dictionary<Type, EntityObject> relatedEntities = null;

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            #endregion Init Entities

            try
            {

                #region v1

                //CompanyBankAccount: AccountStatus-> Deleted
                tempQueueStatus.ID = new Guid("FBB7C481-E2CD-49EC-A4F1-114A7D4BF239");
                tempQueueStatus.Name = "שיוך חשוד";
                tempQueueStatus.Queue.ID = new Guid("37F3A242-E5BE-463A-B48E-5173473CBFB8");

                tempQueueRecord.QueueStatus = tempQueueStatus;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_Deleted;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                
                #endregion v1

                #region v2

                //CompanyBankAccount: AccountStatus-> Not Deleted
                //AccountStatus -> Suspected
                tempQueueStatus.ID = new Guid("FBB7C481-E2CD-49EC-A4F1-114A7D4BF239");
                tempQueueStatus.Name = "שיוך חשוד";
                tempQueueStatus.Queue.ID = new Guid("37F3A242-E5BE-463A-B48E-5173473CBFB8");

                tempQueueRecord.QueueStatus = tempQueueStatus;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_Suspected;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                #endregion v2

                #region v3

                //CompanyBankAccount: AccountStatus-> Not Deleted
                //AccountStatus -> SuspectedFromSupplier
                tempQueueStatus.ID = new Guid("FBB7C481-E2CD-49EC-A4F1-114A7D4BF239");
                tempQueueStatus.Name = "שיוך חשוד מספק מידע";
                tempQueueStatus.Queue.ID = new Guid("9B3D08C3-DEE5-4A4D-B936-A682609A48BD");

                tempQueueRecord.QueueStatus = tempQueueStatus;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_SuspectedFromSupplier;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                #endregion v3

                #region v4

                //CompanyBankAccount: AccountStatus-> Not Deleted
                //AccountStatus -> OldLimitation
                tempQueueStatus.ID = new Guid("FBB7C481-E2CD-49EC-A4F1-114A7D4BF239");
                tempQueueStatus.Name = "קשר חשוד עם הגבלה ישנה לבירור";
                tempQueueStatus.Queue.ID = new Guid("F6184D37-75E7-49E6-BF78-613A757EB1CA");

                tempQueueRecord.QueueStatus = tempQueueStatus;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_OldLimitation;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                  
                #endregion v4

            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        [TestMethod, Owner("Adi")]
        public void QueueRecordValidTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "AccountLimitationQueueRecordValid";
            string folder = "BankOfIsrael";
            string assembly = "DnB.Shany.BusinessRules.RulesBankOfIsrael";
            #endregion

            #region Init Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";

            CompanyBankAccount companyBankAccount = new CompanyBankAccount();
            companyBankAccount.Company = company;

            NewsItem tempNewsItem =
                NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(new Guid("2E66BFD9-E7D0-4006-840A-02E66A5306D8"), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

            QueueStatus tempQueueStatus = new QueueStatus();
            tempQueueStatus.Queue = new Queue();
            Dictionary<Type, EntityObject> relatedEntities = null;

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            #endregion Init Entities

            try
            {

                #region v1

                //CompanyBankAccount: AccountStatus-> Deleted
                tempQueueStatus.ID = new Guid("FBB7C481-E2CD-49EC-A4F1-114A7D4BF239");
                tempQueueStatus.Name = "שיוך חשוד";
                tempQueueStatus.Queue.ID = new Guid("37F3A242-E5BE-463A-B48E-5173473CBFB8");

                tempQueueRecord.QueueStatus = tempQueueStatus;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_Deleted;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                #endregion v1

                #region v2

                //CompanyBankAccount: AccountStatus-> Not Deleted
                //AccountStatus -> Suspected
                tempQueueStatus.ID = new Guid("FBB7C481-E2CD-49EC-A4F1-114A7D4BF239");
                tempQueueStatus.Name = "שיוך חשוד";
                tempQueueStatus.Queue.ID = new Guid("37F3A242-E5BE-463A-B48E-5173473CBFB8");

                tempQueueRecord.QueueStatus = tempQueueStatus;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_Suspected;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                #endregion v2

                #region v3

                //CompanyBankAccount: AccountStatus-> Not Deleted
                //AccountStatus -> SuspectedFromSupplier
                tempQueueStatus.ID = new Guid("FBB7C481-E2CD-49EC-A4F1-114A7D4BF239");
                tempQueueStatus.Name = "שיוך חשוד מספק מידע";
                tempQueueStatus.Queue.ID = new Guid("9B3D08C3-DEE5-4A4D-B936-A682609A48BD");

                tempQueueRecord.QueueStatus = tempQueueStatus;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_SuspectedFromSupplier;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                #endregion v3

                #region v4

                //CompanyBankAccount: AccountStatus-> Not Deleted
                //AccountStatus -> OldLimitation
                tempQueueStatus.ID = new Guid("FBB7C481-E2CD-49EC-A4F1-114A7D4BF239");
                tempQueueStatus.Name = "קשר חשוד עם הגבלה ישנה לבירור";
                tempQueueStatus.Queue.ID = new Guid("F6184D37-75E7-49E6-BF78-613A757EB1CA");

                tempQueueRecord.QueueStatus = tempQueueStatus;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_OldLimitation;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                #endregion v4

            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        [TestMethod, Owner("Adi")]
        public void QueueRecordNewsItemTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "QueueRecordNewsItem";
            string folder = "BankOfIsrael";
            string assembly = "DnB.Shany.BusinessRules.RulesBankOfIsrael";
            #endregion

            #region Init Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";

            CompanyBankAccount companyBankAccount = new CompanyBankAccount();
            companyBankAccount.Company = company;

            NewsItem tempNewsItem =
                NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(new Guid("2E66BFD9-E7D0-4006-840A-02E66A5306D8"), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty,0, Guid.Empty, false);

            QueueStatus tempQueueStatus = new QueueStatus();
            tempQueueStatus.Queue = new Queue();
            Dictionary<Type, EntityObject> relatedEntities = null;

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            #endregion Init Entities

            try
            {

                #region v1

                //CompanyBankAccount: AccountStatus-> Deleted
                tempQueueStatus.ID = new Guid("FBB7C481-E2CD-49EC-A4F1-114A7D4BF239");
                tempQueueStatus.Name = "שיוך חשוד";
                tempQueueStatus.Queue.ID = new Guid("37F3A242-E5BE-463A-B48E-5173473CBFB8");

                tempQueueRecord.QueueStatus = tempQueueStatus;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_Deleted;

                newsItemCreationParameters.NewsItemToSend.Destination = (int)NewsItem_PickListField.Destination.Destination_Internal;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName,string.Empty);

                #endregion v1

                #region v2

                //CompanyBankAccount: AccountStatus-> Not Deleted
                //AccountStatus -> Suspected
                tempQueueStatus.ID = new Guid("FBB7C481-E2CD-49EC-A4F1-114A7D4BF239");
                tempQueueStatus.Name = "שיוך חשוד";
                tempQueueStatus.Queue.ID = new Guid("37F3A242-E5BE-463A-B48E-5173473CBFB8");

                tempQueueRecord.QueueStatus = tempQueueStatus;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_Suspected;

                newsItemCreationParameters.NewsItemToSend.Destination = (int)NewsItem_PickListField.Destination.Destination_Internal;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_AccoutLimitationSuspected");
                #endregion v2

                #region v3

                //CompanyBankAccount: AccountStatus-> Not Deleted
                //AccountStatus -> SuspectedFromSupplier
                tempQueueStatus.ID = new Guid("FBB7C481-E2CD-49EC-A4F1-114A7D4BF239");
                tempQueueStatus.Name = "שיוך חשוד מספק מידע";
                tempQueueStatus.Queue.ID = new Guid("9B3D08C3-DEE5-4A4D-B936-A682609A48BD");

                tempQueueRecord.QueueStatus = tempQueueStatus;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_SuspectedFromSupplier;

                newsItemCreationParameters.NewsItemToSend.Destination = (int)NewsItem_PickListField.Destination.Destination_External;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_AccoutLimitationCallDNB");
                
                #endregion v3

            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        
        [TestMethod, Owner("Adi")]
        public void QueueRecordDeleteCompanyRelationTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "DeleteCompanyRelation";
            string folder = "BankOfIsrael";
            string assembly = "DnB.Shany.BusinessRules.RulesBankOfIsrael";
            #endregion

            #region Init Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";

            CompanyBankAccount companyBankAccount = new CompanyBankAccount();
            companyBankAccount.Company = company;

            BankAccountValidationHistory bankAccountValidationHistory = 
                BankAccountValidationHistory.CreateBankAccountValidationHistory(Guid.NewGuid(),
                false, DateTime.Now, Guid.Empty, DateTime.Now, Guid.Empty,  1, false);

            NewsItem tempNewsItem =
                 NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(new Guid("2E66BFD9-E7D0-4006-840A-02E66A5306D8"), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty,0, Guid.Empty, false);

            QueueStatus tempQueueStatus = new QueueStatus();
            tempQueueStatus.Queue = new Queue();
            Dictionary<Type, EntityObject> relatedEntities = null;

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            #endregion Init Entities

            try
            {

                #region v1

                //CompanyBankAccount: AccountStatus-> Deleted
                tempQueueStatus.ID = new Guid("FBB7C481-E2CD-49EC-A4F1-114A7D4BF239");
                tempQueueStatus.Name = "שיוך חשוד";
                tempQueueStatus.Queue.ID = new Guid("37F3A242-E5BE-463A-B48E-5173473CBFB8");

                tempQueueRecord.QueueStatus = tempQueueStatus;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_Deleted;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);


                #endregion v1

                #region v2

                //CompanyBankAccount: AccountStatus-> Not Deleted
                //AccountStatus -> Suspected
                tempQueueStatus.ID = new Guid("FBB7C481-E2CD-49EC-A4F1-114A7D4BF239");
                tempQueueStatus.Name = "שיוך חשוד";
                tempQueueStatus.Queue.ID = new Guid("37F3A242-E5BE-463A-B48E-5173473CBFB8");

                tempQueueRecord.QueueStatus = tempQueueStatus;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_Suspected;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                #endregion v2

                #region v3

                //CompanyBankAccount: AccountStatus-> Not Deleted
                //AccountStatus -> SuspectedFromSupplier
                tempQueueStatus.ID = new Guid("FBB7C481-E2CD-49EC-A4F1-114A7D4BF239");
                tempQueueStatus.Name = "שיוך חשוד מספק מידע";
                tempQueueStatus.Queue.ID = new Guid("9B3D08C3-DEE5-4A4D-B936-A682609A48BD");

                tempQueueRecord.QueueStatus = tempQueueStatus;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_SuspectedFromSupplier;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                #endregion v3

            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }


        #endregion Account Limitation Queue Tests

        #region Account Limitation Tests
        [TestMethod, Owner("Adi")]
        public void CreateAccountLimitationTest()
       { 
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();
                        
            #region RoleFlow
            string useKaseKey = "CreateAccountLimitation";
            string folder = "BankOfIsrael";
            string assembly = "DnB.Shany.BusinessRules.RulesBankOfIsrael";
            #endregion

            #region Init Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";

            BankAccount bankAccount = new BankAccount();
            bankAccount.Name = "בנק לאומי";
            bankAccount.ID = new Guid();
           
            CompanyBankAccount companyBankAccount = new CompanyBankAccount();
            companyBankAccount.BankAccount = bankAccount;
            companyBankAccount.Company = company;
           
            BankAccountValidationHistory bankAccountValidationHistory = new BankAccountValidationHistory();
            bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;
           
            NewsItem tempNewsItem =
                 NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty,0, Guid.Empty,false);

            Dictionary<Type, EntityObject> relatedEntities = null;

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;

            BankAccountLimitationHistory beforeBankAccountLimitation = null;
           
            BankAccountLimitationHistory afterBankAccountLimitation = new BankAccountLimitationHistory();
           
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            #endregion Init Entities

            try
            {

                #region Create Account limitation v1
                //Check
                //Before Entity Exists = false
                //After Entity Exists = true
                //Future End Limitation = true
                //Reliabilty = Reliabilty_Low
                //data source one of { 1 , 2 } => 1=DataSource_SuplierMember, 2=DataSource_SuplierNotMember
                //If true
                //Set
                //After Entity Status
                //Account Limitation Status
                //Account EndLimitationDate
                //Company Bank Account Status
                //Create Queue
                //No News Item
                bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                bankAccount.AccountLimitationEndDate = DateTime.Now;
                       
                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_Low; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;

                bankAccountValidationHistory.DataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_SuplierNotMember;
                bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;
                        
                afterBankAccountLimitation.BankAccount = bankAccount;
                afterBankAccountLimitation.AccountLimitationStartDate = DateTime.Now;
                afterBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(49);
                afterBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;

                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(BankAccount), bankAccount);
                relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeBankAccountLimitation, afterBankAccountLimitation, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(tempQueueRecord.Queue.Name, "AccountLimitationQueue");
                #endregion Create Account limitation v1

                #region Create Account limitation v2
                //Check
                //Before Entity Exists = false
                //After Entity Exists = true
                //Future End Limitation = true
                //Reliabilty = Reliabilty_Low
                //data source not one of { 1 , 2 } => 1=DataSource_SuplierMember, 2=DataSource_SuplierNotMember
                //If true
                //Set
                //After Entity Status
                //Account Limitation Status
                //Account EndLimitationDate
                //Company Bank Account Status
                //Create Queue
                //No News Item
                bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                bankAccount.AccountLimitationEndDate = DateTime.Now.AddYears(-7);

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_Low; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;

                bankAccountValidationHistory.DataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_User;
                bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;

                afterBankAccountLimitation.BankAccount = bankAccount;
                afterBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                afterBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(49);
                afterBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;

                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(BankAccount), bankAccount);
                relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeBankAccountLimitation, afterBankAccountLimitation, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(tempQueueRecord.Queue.Name, "AccountLimitationQueue");
                #endregion Create Account limitation v2

                #region Create Account limitation v3
                //Check
                //Before Entity Exists = false
                //After Entity Exists = true
                //Future End Limitation = true
                //Reliabilty = Reliabilty_High
                //
                //If true
                //Set
                //After Entity Status
                //Account Limitation Status
                //Account EndLimitationDate
                //No Queue
                //Create News
                bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                bankAccount.AccountLimitationEndDate = DateTime.Now.AddYears(-7);

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;

                bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;

                afterBankAccountLimitation.BankAccount = bankAccount;
                afterBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                afterBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(49);
                afterBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;

                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(BankAccount), bankAccount);
                relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeBankAccountLimitation, afterBankAccountLimitation, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_AccoutLimitationCreationHighReliabilty");
                #endregion Create Account limitation v3

            }
            catch(Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        [TestMethod, Owner("Adi")]
        public void DeleteAccountLimitationTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "DeleteAccountLimitation";
            string folder = "BankOfIsrael";
            string assembly = "DnB.Shany.BusinessRules.RulesBankOfIsrael";
            #endregion

            #region Init Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";

            BankAccount bankAccount = new BankAccount();
            bankAccount.Name = "בנק לאומי";
            bankAccount.ID = new Guid();

            CompanyBankAccount companyBankAccount = new CompanyBankAccount();
            companyBankAccount.BankAccount = bankAccount;
            companyBankAccount.Company = company;

            BankAccountValidationHistory bankAccountValidationHistory = new BankAccountValidationHistory();
            //bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;
            bankAccountValidationHistory.DataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_User;

            NewsItem tempNewsItem =
              NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty,false);

            Dictionary<Type, EntityObject> relatedEntities = null;

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;

            BankAccountLimitationHistory beforeBankAccountLimitation = new BankAccountLimitationHistory();

            BankAccountLimitationHistory afterBankAccountLimitation = null;

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            #endregion Init Entities

            try
            {

                #region Delete Account limitation v1
                //Check
                //Before Entity Exists = true
                //After Entity Exists = false
                //End Limitation = true
                //Reliabilty = Reliabilty_Low
                //Establish Year none
                //If true
                //Set
                //Before Entity Status
                //Account Limitation Status
                bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                bankAccount.AccountLimitationEndDate = DateTime.Now.AddYears(-7);

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_Low; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;
                company.EstablishYear = 1900;

                bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;

                beforeBankAccountLimitation.BankAccount = bankAccount;
                beforeBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                beforeBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(-1);
                beforeBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;

                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;
                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(BankAccount), bankAccount);
                relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, beforeBankAccountLimitation, afterBankAccountLimitation, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                #endregion Delete Account limitation v1

                #region Delete Account limitation v2
                //Check
                //Before Entity Exists = true
                //After Entity Exists = false
                //End Limitation = true
                //Reliabilty = Reliabilty_High
                //Establish Year none
                //If true
                //Set
                //Before Entity Status
                //Account Limitation Status
                bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                bankAccount.AccountLimitationEndDate = DateTime.Now.AddYears(-7);

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;
                company.EstablishYear = 1900;

                bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;

                beforeBankAccountLimitation.BankAccount = bankAccount;

                beforeBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                beforeBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(-1);
                beforeBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;

                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(BankAccount), bankAccount);
                relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeBankAccountLimitation, afterBankAccountLimitation, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                #endregion Delete Account limitation v2

                #region Delete Account limitation v3
                //Check
                //Before Entity Exists = true
                //After Entity Exists = false
                //End Limitation = true
                //Reliabilty = Reliabilty_Low
                //Establish Year none
                //If true
                //Set
                //Before Entity Status
                //Account Limitation Status
                bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                bankAccount.AccountLimitationEndDate = DateTime.Now.AddYears(-7);

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_Low; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;
                company.EstablishYear = 1900;


                bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;

                beforeBankAccountLimitation.BankAccount = bankAccount;
                beforeBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                beforeBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(7);
                beforeBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;

                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(BankAccount), bankAccount);
                relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeBankAccountLimitation, afterBankAccountLimitation, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                #endregion Delete Account limitation v3

                #region Delete Account limitation v4
                //Check
                //Before Entity Exists = true
                //After Entity Exists = false
                //End Limitation = true
                //Reliabilty = Reliabilty_High
                //Establish Year none
                //If true
                //Set
                //Before Entity Status
                //Account Limitation Status
                bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                bankAccount.AccountLimitationEndDate = DateTime.Now.AddYears(7);

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;
                company.EstablishYear = 1900;

                bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;

                beforeBankAccountLimitation.BankAccount = bankAccount;
                beforeBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                beforeBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(7);
                beforeBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;

                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(BankAccount), bankAccount);
                relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeBankAccountLimitation, afterBankAccountLimitation, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_AccoutLimitationDelete");
               
                #endregion Delete Account limitation v4

                #region Delete Account limitation v5
                //Check
                //Before Entity Exists = true
                //After Entity Exists = false
                //End Limitation = true
                //Reliabilty = Reliabilty_High
                //Establish Year none
                //If true
                //Set
                //Before Entity Status
                //Account Limitation Status
                bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                bankAccount.AccountLimitationEndDate = DateTime.Now.AddYears(7);

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;
                company.EstablishYear = 2011;

                bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;

                beforeBankAccountLimitation.BankAccount = bankAccount;
                beforeBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                beforeBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(7);
                beforeBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;

                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(BankAccount), bankAccount);
                relatedEntities.Add(typeof(CompanyBankAccount), bankAccountValidationHistory);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeBankAccountLimitation, afterBankAccountLimitation, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                //Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_AccoutLimitationDelete");

                #endregion Delete Account limitation v5

                #region Delete Account limitation v1
                //Check
                //Before Entity Exists = true
                //After Entity Exists = false
                //End Limitation = true
                //Reliabilty = Reliabilty_Low
                //Establish Year none
                //If true
                //Set
                //Before Entity Status
                //Account Limitation Status
                bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                bankAccount.AccountLimitationEndDate = DateTime.Now.AddYears(-7);

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_Low; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;
                company.EstablishYear = 1900;

                //bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;

                beforeBankAccountLimitation.BankAccount = bankAccount;
                beforeBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                beforeBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(-1);
                beforeBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;

                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;
                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(BankAccount), bankAccount);
                //relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, beforeBankAccountLimitation, afterBankAccountLimitation, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                #endregion Delete Account limitation v1
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        [TestMethod, Owner("Adi")]
        public void UpdateAccountLimitationTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "UpdateAccountLimitation";
            string folder = "BankOfIsrael";
            string assembly = "DnB.Shany.BusinessRules.RulesBankOfIsrael";
            #endregion

            #region Init Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";

            BankAccount bankAccount = new BankAccount();
            bankAccount.Name = "בנק לאומי";
            bankAccount.ID = new Guid();

            CompanyBankAccount companyBankAccount = new CompanyBankAccount();
            companyBankAccount.BankAccount = bankAccount;
            companyBankAccount.Company = company;

            BankAccountValidationHistory bankAccountValidationHistory = new BankAccountValidationHistory();
            bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;

            NewsItem tempNewsItem =
                NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty,0, Guid.Empty,false);

            Dictionary<Type, EntityObject> relatedEntities = null;

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;

            BankAccountLimitationHistory beforeBankAccountLimitation = new BankAccountLimitationHistory();

            BankAccountLimitationHistory afterBankAccountLimitation = new BankAccountLimitationHistory();

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            #endregion Init Entities

            try
            {
                #region 1
                //#region Create Account limitation v1
                ////Check
                ////Before Entity Exists = false
                ////After Entity Exists = true
                ////Future End Limitation = true
                ////Reliabilty = Reliabilty_Low
                ////data source one of { 1 , 2 } => 1=DataSource_SuplierMember, 2=DataSource_SuplierNotMember
                ////If true
                ////Set
                ////After Entity Status
                ////Account Limitation Status
                ////Account EndLimitationDate
                ////Company Bank Account Status
                ////Create Queue
                ////No News Item
                //company.EstablishYear = 1980;

                //bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                //bankAccount.AccountLimitationEndDate = DateTime.Now.AddYears(-7);

                //companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_Low; ;
                //companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;

                //bankAccountValidationHistory.DataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_SuplierNotMember;

                //bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;


                //beforeBankAccountLimitation.BankAccount = bankAccount;
                //beforeBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                //beforeBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(7);
                //beforeBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;


                //afterBankAccountLimitation.BankAccount = bankAccount;
                //afterBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                //afterBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(-1);
                //afterBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_UpdateLimitation;

                //newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                //newsItemCreationParameters.Company = company;

                //relatedEntities = new Dictionary<Type, EntityObject>();
                //relatedEntities.Add(typeof(BankAccount), bankAccount);
                //relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);

                //rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeBankAccountLimitation, afterBankAccountLimitation, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                //Assert.AreEqual(tempQueueRecord.Queue.Name, "AccountLimitationQueue");
                //#endregion Create Account limitation v1

                //#region Create Account limitation v2
                ////Check
                ////Before Entity Exists = false
                ////After Entity Exists = true
                ////Future End Limitation = true
                ////Reliabilty = Reliabilty_Low
                ////data source not one of { 1 , 2 } => 1=DataSource_SuplierMember, 2=DataSource_SuplierNotMember
                ////If true
                ////Set
                ////After Entity Status
                ////Account Limitation Status
                ////Account EndLimitationDate
                ////Company Bank Account Status
                ////Create Queue
                ////No News Item
                //company.EstablishYear = 1980;

                //bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                //bankAccount.AccountLimitationEndDate = DateTime.Now.AddYears(-7);

                //companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_Low; ;
                //companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;

                //bankAccountValidationHistory.DataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_User;
                //bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;

                //beforeBankAccountLimitation.BankAccount = bankAccount;
                //beforeBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                //beforeBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(7);
                //beforeBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;


                //afterBankAccountLimitation.BankAccount = bankAccount;
                //afterBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                //afterBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(-1);
                //afterBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_UpdateLimitation;

                //newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                //newsItemCreationParameters.Company = company;

                //relatedEntities = new Dictionary<Type, EntityObject>();
                //relatedEntities.Add(typeof(BankAccount), bankAccount);
                //relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);

                //rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeBankAccountLimitation, afterBankAccountLimitation, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                //Assert.AreEqual(tempQueueRecord.Queue.Name, "AccountLimitationQueue");
                //#endregion Create Account limitation v2

                //#region Create Account limitation v3
                ////Check
                ////Before Entity Exists = false
                ////After Entity Exists = true
                ////Future End Limitation = true
                ////Reliabilty = Reliabilty_High
                ////EstablishYear < = year(afterBankAccountLimitation.AccountLimitationEndDate )
                ////If true
                ////Set
                ////After Entity Status
                ////Account Limitation Status
                ////Account EndLimitationDate
                ////Company Bank Account Status
                ////Create Queue
                ////No News Item
                //company.EstablishYear = 1980;

                //bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                //bankAccount.AccountLimitationEndDate = DateTime.Now.AddYears(-7);

                //companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                //companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;

                //bankAccountValidationHistory.DataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_SuplierNotMember;
                //bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;

                //beforeBankAccountLimitation.BankAccount = bankAccount;
                //beforeBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                //beforeBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(7);
                //beforeBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;


                //afterBankAccountLimitation.BankAccount = bankAccount;
                //afterBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                //afterBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(-1);
                //afterBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_UpdateLimitation;

                //newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                //newsItemCreationParameters.Company = company;

                //relatedEntities = new Dictionary<Type, EntityObject>();
                //relatedEntities.Add(typeof(BankAccount), bankAccount);
                //relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);

                //rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, beforeBankAccountLimitation, afterBankAccountLimitation, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                //Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_AccoutLimitationRenew");
                //#endregion Create Account limitation v3

                //#region Create Account limitation v4
                ////Check
                ////Before Entity Exists = false
                ////After Entity Exists = true
                ////Future End Limitation = true
                ////Reliabilty = Reliabilty_High
                ////EstablishYear  > year(afterBankAccountLimitation.AccountLimitationEndDate )
                ////If true
                ////Set
                ////After Entity Status
                ////Account Limitation Status
                ////Account EndLimitationDate
                ////Company Bank Account Status
                ////Create Queue
                ////No News Item
                //company.EstablishYear = 2011;

                //bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                //bankAccount.AccountLimitationEndDate = DateTime.Now.AddYears(-7);

                //companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                //companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;

                //bankAccountValidationHistory.DataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_SuplierNotMember;
                //bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;


                //beforeBankAccountLimitation.BankAccount = bankAccount;
                //beforeBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                //beforeBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(7);
                //beforeBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;


                //afterBankAccountLimitation.BankAccount = bankAccount;
                //afterBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                //afterBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(-1);
                //afterBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_UpdateLimitation;

                //newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                //newsItemCreationParameters.Company = company;

                //relatedEntities = new Dictionary<Type, EntityObject>();
                //relatedEntities.Add(typeof(BankAccount), bankAccount);
                //relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);

                //rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, beforeBankAccountLimitation, afterBankAccountLimitation, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                //Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_AccoutLimitationCreationHighReliabilty");
                //#endregion Create Account limitation v4

                //#region Create Account limitation v5
                ////Check
                ////Before Entity Exists = false
                ////After Entity Exists = true
                ////Future End Limitation = true
                ////Reliabilty = Reliabilty_Low
                ////If true
                ////Set
                ////After Entity Status
                ////Account Limitation Status
                ////Account EndLimitationDate
                ////Company Bank Account Status
                ////Create Queue
                ////No News Item
                //company.EstablishYear = 1980;

                //bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                //bankAccount.AccountLimitationEndDate = DateTime.Now.AddYears(-7);

                //companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_Low; ;
                //companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;

                //bankAccountValidationHistory.DataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_SuplierNotMember;
                //bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;

                //beforeBankAccountLimitation.BankAccount = bankAccount;
                //beforeBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                //beforeBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(7);
                //beforeBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;


                //afterBankAccountLimitation.BankAccount = bankAccount;
                //afterBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                //afterBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(60);
                //afterBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_UpdateLimitation;

                //newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                //newsItemCreationParameters.Company = company;

                //relatedEntities = new Dictionary<Type, EntityObject>();
                //relatedEntities.Add(typeof(BankAccount), bankAccount);
                //relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);

                //rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, beforeBankAccountLimitation, afterBankAccountLimitation, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                //Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_AccoutLimitationCallDNB");
                //#endregion Create Account limitation v5
                #endregion
                #region Create Account limitation v6
                //Check
                //Before Entity Exists = false
                //After Entity Exists = true
                //Future End Limitation = true
                //Reliabilty = Reliabilty_High
                //If true
                //Set
                //After Entity Status
                //Account Limitation Status
                //Account EndLimitationDate
                //Company Bank Account Status
                //Create Queue
                //No News Item
                company.EstablishYear = 1980;

                bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                bankAccount.AccountLimitationEndDate = DateTime.Now.AddYears(-7);

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High; ;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;

                bankAccountValidationHistory.DataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_SuplierNotMember;
                bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;


                beforeBankAccountLimitation.BankAccount = bankAccount;
                beforeBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                beforeBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(7);
                beforeBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;


                afterBankAccountLimitation.BankAccount = bankAccount;
                afterBankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                afterBankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(60);
                afterBankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_UpdateLimitation;

                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(BankAccount), bankAccount);
                relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);

                 rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, beforeBankAccountLimitation, afterBankAccountLimitation, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_AccoutLimitationUpdate");
                #endregion Create Account limitation v6
                
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        #endregion Account Limitation Tests

        #region Severe Limitation Tests
        [TestMethod, Owner("Adi")]
        public void CreateSevereAccountLimitationTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "CreateSevereLimitation";
            string folder = "BankOfIsrael";
            string assembly = "DnB.Shany.BusinessRules.RulesBankOfIsrael";
            #endregion

            #region Init Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";


            NewsItem tempNewsItem =
                 NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

            Dictionary<Type, EntityObject> relatedEntities = null;

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;


            SevereLimitationHistory beforeStrictLimitationHistory = null;

            SevereLimitationHistory afterStrictLimitationHistory = new SevereLimitationHistory();

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            #endregion Init Entities

            try
            {

                #region Create Severe Limitation v1
                //Check
                //Before Entity Exists = true
                //After Entity Exists = false
                //End Limitation = true
                //Reliabilty = Reliabilty_Low
                //Establish Year none
                //If true
                //Set
                //Before Entity Status
                //Account Limitation Status
                company.EstablishYear = 1900;
                company.LimitationStatus = (int)Company_PickListFiled.LimitationStatus.LimitationStatus_Limited;

                afterStrictLimitationHistory.Company = company;
                afterStrictLimitationHistory.LimitationEndDate = DateTime.Now.AddDays(-9);
                afterStrictLimitationHistory.Status = (int)StrictLimitationHistory_PickListFiled.Status.Status_Received;


                newsItemCreationParameters.NewsItemToSend = tempNewsItem;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, beforeStrictLimitationHistory, afterStrictLimitationHistory, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                #endregion Create Severe Limitation v1

               
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
        [TestMethod, Owner("Adi")]
        public void DeleteSevereAccountLimitationTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "DeleteSevereAccountLimitation";
            string folder = "BankOfIsrael";
            string assembly = "DnB.Shany.BusinessRules.RulesCompany";
            #endregion

            #region Init Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";

            
            NewsItem tempNewsItem =
                 NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty,false);

            Dictionary<Type, EntityObject> relatedEntities = null;

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;

            
            SevereLimitationHistory beforeStrictLimitationHistory = new SevereLimitationHistory();

            SevereLimitationHistory afterStrictLimitationHistory = null;

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            #endregion Init Entities

            try
            {

                #region Delete Severe Limitation v1
                //Check
                //Before Entity Exists = true
                //After Entity Exists = false
                //End Limitation = true
                //Reliabilty = Reliabilty_Low
                //Establish Year none
                //If true
                //Set
                //Before Entity Status
                //Account Limitation Status
                company.EstablishYear = 1900;
                company.LimitationStatus = (int)Company_PickListFiled.LimitationStatus.LimitationStatus_Limited;

                beforeStrictLimitationHistory.Company = company;
                beforeStrictLimitationHistory.LimitationEndDate = DateTime.Now.AddDays(-9);
                beforeStrictLimitationHistory.Status = (int)StrictLimitationHistory_PickListFiled.Status.Status_Received;


                newsItemCreationParameters.NewsItemToSend = tempNewsItem;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, beforeStrictLimitationHistory, afterStrictLimitationHistory, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                #endregion Delete Severe Limitation v1

                #region Delete Severe Limitation v2
                //Check
                //Before Entity Exists = true
                //After Entity Exists = false
                //End Limitation = true
                //Reliabilty = Reliabilty_High
                //Establish Year none
                //If true
                //Set
                //Before Entity Status
                //Account Limitation Status
                company.EstablishYear = 2011;
                company.LimitationStatus = (int)Company_PickListFiled.LimitationStatus.LimitationStatus_Limited;

                beforeStrictLimitationHistory.Company = company;
                beforeStrictLimitationHistory.LimitationEndDate = DateTime.Now.AddDays(60);
                beforeStrictLimitationHistory.Status = (int)StrictLimitationHistory_PickListFiled.Status.Status_Received;

               
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, beforeStrictLimitationHistory, afterStrictLimitationHistory, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_SevereLimitationDeleted");
                #endregion Delete Severe Limitation v2
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        [TestMethod, Owner("Adi")]
        public void UpdateSevereAccountLimitationTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "UpdateSevereAccountLimitation";
            string folder = "BankOfIsrael";
            string assembly  = "DnB.Shany.BusinessRules.RulesCompany";
            #endregion

            #region Init Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";

            NewsItem tempNewsItem =
                  NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty,0, Guid.Empty,false);

            Dictionary<Type, EntityObject> relatedEntities = null;

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;

            SevereLimitationHistory beforeStrictLimitationHistory = new SevereLimitationHistory();

            SevereLimitationHistory afterStrictLimitationHistory = new SevereLimitationHistory();

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            #endregion Init Entities

            try
            {
                #region Update Severe Limitation v1
                //Check
                //Before Entity Exists = false
                //After Entity Exists = true
                //Future End Limitation = false
                //If true
                //Set
                //After Entity Status
                //Account Limitation Status
                //Account EndLimitationDate
                //Company Bank Account Status
                //Create Queue
                //No News Item
                company.EstablishYear = 1980;

                beforeStrictLimitationHistory.Status = (int)StrictLimitationHistory_PickListFiled.Status.Status_Received;
                beforeStrictLimitationHistory.LimitationEndDate = DateTime.Now.AddDays(-8);

                afterStrictLimitationHistory.Status = (int)StrictLimitationHistory_PickListFiled.Status.Status_UpdateLimitation;
                afterStrictLimitationHistory.LimitationEndDate = DateTime.Now.AddDays(-1);

                newsItemCreationParameters.NewsItemToSend = tempNewsItem;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeStrictLimitationHistory, afterStrictLimitationHistory, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_SevereLimitationUpdate");
                #endregion Update Severe Limitation v1

                #region Update Severe Limitation v1
                //Check
                //Before Entity Exists = false
                //After Entity Exists = true
                //Future End Limitation = false
                //If true
                //Set
                //After Entity Status
                //Account Limitation Status
                //Account EndLimitationDate
                //Company Bank Account Status
                //Create Queue
                //No News Item
                company.EstablishYear = 1980;

                beforeStrictLimitationHistory.Status = (int)StrictLimitationHistory_PickListFiled.Status.Status_Received;
                beforeStrictLimitationHistory.LimitationEndDate = DateTime.Now.AddDays(-8);

                afterStrictLimitationHistory.Status = (int)StrictLimitationHistory_PickListFiled.Status.Status_UpdateLimitation;
                afterStrictLimitationHistory.LimitationEndDate = DateTime.Now.AddDays(9);

                newsItemCreationParameters.NewsItemToSend = tempNewsItem;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, beforeStrictLimitationHistory, afterStrictLimitationHistory, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_SevereLimitationRenew");
                #endregion Update Severe Limitation v1


            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }


        #endregion Severe Limitation Tests
    }
}
