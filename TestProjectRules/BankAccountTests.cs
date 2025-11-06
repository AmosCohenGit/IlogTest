using System;
using System.Text;
using System.Collections.Generic;
using System.Linq;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using DnB.Shany.BusinessRules.Logic;
using System.Security.Principal;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.QueueManager.BusinessEntities;
using System.Data.Objects.DataClasses;
using DnB.Shany.BusinessRules.Entities;
using System.Threading;
using DnB.Shany.Core.BusinessEntities.Matcher;
using DnB.Shany.Import.BusinessEntities;
using DnB.Shany.Core.BusinessLogic;
using DnB.Shany.Core.BusinessEntities;

namespace TestProjectRules
{
    /// <summary>
    /// Summary description for BankAccounts
    /// </summary>
    [TestClass]
    public class BankAccountTests
    {
        public BankAccountTests()
        {
        }

        private TestContext testContextInstance;
        string assembly = "DnB.Shany.BusinessRules.RulesAccounts";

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
        //  Use ClassInitialize to run code before running the first test in the class
        [ClassInitialize()]
        public static void MyClassInitialize(TestContext testContext)
        {
            Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());
        }

        private QueueRecord tempQueueRecord;
        private NewsItem tempNewsItem;
        private RulesWrapper rulesWrapper;
        BankAccount bankAccountBefore;
        BankAccount bankAccountAfter;
        string useKaseKey = "BankAccountProcess";
        string folder = "Accounts";
        private CompanyBankAccount companyBankAccount;
        private BankAccountValidationHistory bankAccountValidationHistory;
        private BankAccountLimitationHistory bankAccountLimitation;
        private Company company;
        private BankAccount bankAccount;

        #endregion

        #region Private Methods

        private void InitILOGParams()
        {
            tempNewsItem =
                     NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            tempQueueRecord =
                       QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty
                     , Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

            rulesWrapper = new RulesWrapper();
        }

        private void InitILOGEntitiesParams(ref Dictionary<Type, EntityObject> relatedEntities, int bankAccountLimitationStatus, int reliabilty, int dataSource,
                                            DateTime companyCreationDate, DateTime limitationAccountLimitationEndDate,
                                            DateTime bankAccountAccountLimitationEndDate, out NewsItemCreationParameters newsItemCreationParameters)
        {

            //DnB.Shany.Application.BusinessLogic.ShanyOperations pick = new DnB.Shany.Application.BusinessLogic.ShanyOperations();

            //InitILOGParams();
            //#region Init Entities
            company = new Company();
            //company.ID = Guid.NewGuid();
            //company.Name = "Test";
            //company.CreationDate = companyCreationDate;
            //company.Status = 1;

            //bankAccount = new BankAccount();
            //bankAccount.Name = "בנק לאומי";
            //bankAccount.ID = new Guid();

            //companyBankAccount = new CompanyBankAccount();
            //companyBankAccount.BankAccount = bankAccount;
            //companyBankAccount.Company = company;

            //bankAccountValidationHistory = new BankAccountValidationHistory();
            //bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;

            newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;

            //bankAccountBefore = bankAccount;
            //bankAccountAfter = bankAccount;

            //bankAccountLimitation = new BankAccountLimitationHistory();
            //bankAccountLimitation.AccountLimitationEndDate = new DateTime(2020, 01, 01);
            //newsItemCreationParameters.NewsItemToSend = tempNewsItem;

            //#endregion Init Entities

            //company.EstablishYear = 1980;

            //bankAccount.LimitationStatus = bankAccountLimitationStatus;
            //bankAccount.AccountLimitationEndDate = company.CreationDate;

            //companyBankAccount.Reliabilty = reliabilty;
            //companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;

            //bankAccountValidationHistory.DataSource = dataSource;
            //bankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
            //bankAccountLimitation.AccountLimitationEndDate = bankAccountAccountLimitationEndDate;
            //bankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;

            //newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            //newsItemCreationParameters.Company = company;

            //relatedEntities = new Dictionary<Type, EntityObject>();
            //relatedEntities.Add(typeof(BankAccount), bankAccount);
            //relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);
            //relatedEntities.Add(typeof(Company), company);
            //relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);
            //relatedEntities.Add(typeof(BankAccountLimitationHistory), bankAccountLimitation);
        }

        #endregion
        [TestMethod, Owner("Moti")]
        public void LowReliabiltyNotUpToDateLimitationTest()
        {

            #region RoleFlow

            #endregion

            NewsItemCreationParameters newsItemCreationParameters;
            int dataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_SuplierNotMember;
            Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
            try
            {


                InitILOGEntitiesParams(ref relatedEntities, (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited,
                                      (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_Low, dataSource,
                                      DateTime.Now.AddDays(-7), DateTime.Now.AddDays(-1), DateTime.Now.AddDays(-7), out newsItemCreationParameters);
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, bankAccountBefore, bankAccountAfter, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                //rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, bankAccountBefore, bankAccountAfter, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(tempQueueRecord.Queue.Name, "AccountLimitationQueue");
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        [TestMethod, Owner("Moti")]
        public void LowReliabiltyUpToDateLimitationTest1()
        {
            NewsItemCreationParameters newsItemCreationParameters;
            DateTime creationDate = DateTime.Now.AddDays(-7);
            DateTime limitationAccountLimitationEndDate = DateTime.Now.AddDays(1);
            Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
            int reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_Low;
            int limitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
            int dataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_SuplierNotMember;
            try
            {
                InitILOGEntitiesParams(ref relatedEntities, limitationStatus, reliabilty, dataSource,
                                    creationDate, limitationAccountLimitationEndDate,
                                    creationDate, out newsItemCreationParameters);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, bankAccountBefore, bankAccountAfter, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                //  rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, bankAccountBefore, bankAccountAfter, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(tempQueueRecord.Queue.Name, "AccountLimitationQueue");

            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
        [TestMethod, Owner("Moti")]
        public void LowReliabiltyUpToDateLimitationTest2()
        {
            NewsItemCreationParameters newsItemCreationParameters;
            DateTime creationDate = DateTime.Now.AddDays(-7);
            DateTime limitationAccountLimitationEndDate = DateTime.Now.AddDays(1);
            Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
            int reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_Low;
            int limitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
            int dataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_User;

            try
            {
                InitILOGEntitiesParams(ref relatedEntities, limitationStatus, reliabilty, dataSource,
                                creationDate, limitationAccountLimitationEndDate,
                                creationDate, out newsItemCreationParameters);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, bankAccountBefore, bankAccountAfter, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                //    rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, bankAccountBefore, bankAccountAfter, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(tempQueueRecord.Queue.Name, "AccountLimitationQueue");
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        /*
        [TestMethod, Owner("Moti")]
        public void UpdateAccountLimitationTest444444444444444444()
        {
            NewsItemCreationParameters newsItemCreationParameters;
            DateTime creationDate = DateTime.Now.AddDays(-7);
            DateTime limitationAccountLimitationEndDate = DateTime.Now.AddDays(-1);//2
            Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
            int reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High;//1 
            int limitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
            int dataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_SuplierNotMember;

            try
            {
                InitILOGEntitiesParams(ref relatedEntities, limitationStatus, reliabilty, dataSource,
                              creationDate, limitationAccountLimitationEndDate,
                              creationDate, out newsItemCreationParameters);

              //  newsItemCreationParameters.NewsItemToSend = tempNewsItem;

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, bankAccountBefore, bankAccountAfter, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_AccoutLimitationUpdate");
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }
        }

        [TestMethod, Owner("Moti")]
        public void UpdateAccountLimitation11111Test()
        {
            NewsItemCreationParameters newsItemCreationParameters;
            DateTime creationDate = DateTime.Now.AddDays(-7);
            DateTime limitationAccountLimitationEndDate = DateTime.Now.AddDays(-1);//2
            DateTime accountLimitationEndDate = DateTime.Now.AddDays(25);
            Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
            int reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High;//1 
            int limitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
            int dataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_SuplierNotMember;

            try
            {
                InitILOGEntitiesParams(ref relatedEntities, limitationStatus, reliabilty, dataSource,
                              creationDate, limitationAccountLimitationEndDate,
                              accountLimitationEndDate, out newsItemCreationParameters);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, bankAccountBefore, bankAccountAfter, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_AccoutLimitationCreationHighReliabilty");

            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }
        }
        */

        [TestMethod, Owner("Moti")]
        public void HighReliabiltyNotUpToDate()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "BankAccountProcess";
            string folder = "Accounts";
            #endregion

            #region Init Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";
            company.CreationDate = DateTime.Now.AddDays(-7);
            BankAccount bankAccount = new BankAccount();
            bankAccount.Name = "בנק לאומי";
            bankAccount.ID = new Guid();

            CompanyBankAccount companyBankAccount = new CompanyBankAccount();
            companyBankAccount.BankAccount = bankAccount;
            companyBankAccount.Company = company;
            companyBankAccount.AccountStatus = 1;
            BankAccountValidationHistory bankAccountValidationHistory = new BankAccountValidationHistory();
            bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;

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

            BankAccount bankAccountBefore = bankAccount;
            BankAccount bankAccountAfter = bankAccount;

            BankAccountLimitationHistory bankAccountLimitation = new BankAccountLimitationHistory();
            bankAccountLimitation.BankAccount = bankAccount;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;

            #endregion Init Entities

            try
            {
                #region Create Account limitation v1

                company.EstablishYear = 1980;

                bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                bankAccount.AccountLimitationEndDate = company.CreationDate;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;

                bankAccountValidationHistory.DataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_SuplierNotMember;
                bankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                bankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(-1);
                bankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;

                newsItemCreationParameters.NewsItemToSend = tempNewsItem;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(BankAccount), bankAccount);
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);
                relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);
                relatedEntities.Add(typeof(Company), company);
                relatedEntities.Add(typeof(BankAccountLimitationHistory), bankAccountLimitation);
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, bankAccountBefore, bankAccountAfter, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                //                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, bankAccountBefore, bankAccountAfter, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_AccoutLimitationUpdate");
                #endregion Create Account limitation v1

            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }
        }

        [TestMethod, Owner("Moti")]
        public void HighReliabiltyUpToDate()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());
            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "BankAccountProcess";
            string folder = "Accounts";
            #endregion

            #region Init Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";
            company.CreationDate = DateTime.Now.AddDays(-7);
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
                , Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

            Dictionary<Type, EntityObject> relatedEntities = null;

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;

            BankAccount bankAccountBefore = bankAccount;
            BankAccount bankAccountAfter = bankAccount;

            BankAccountLimitationHistory bankAccountLimitation = new BankAccountLimitationHistory();
            bankAccountLimitation.BankAccount = bankAccount;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;

            #endregion Init Entities

            try
            {
                #region Create Account limitation v1

                company.EstablishYear = 1980;

                bankAccount.LimitationStatus = (int)BankAccount_PickListFiled.LimitationStatus.LimitationStatus_NotLimited;
                bankAccount.AccountLimitationEndDate = company.CreationDate;

                companyBankAccount.Reliabilty = (int)CompanyBankAccount_PickListField.Reliabilty.Reliabilty_High;
                companyBankAccount.AccountStatus = (int)CompanyBankAccount_PickListField.AccountStatus.AccountStatus_NotActive;

                bankAccountValidationHistory.DataSource = (int)BankAccountValidationHistory_PickListFiled.DataSource.DataSource_SuplierNotMember;//4
                bankAccountLimitation.AccountLimitationStartDate = DateTime.Now.AddDays(-7);
                bankAccountLimitation.AccountLimitationEndDate = DateTime.Now.AddDays(25);
                bankAccountLimitation.Status = (int)BankAccountLimitationHistory_PickListFiled.Status.Status_Received;

                newsItemCreationParameters.NewsItemToSend = tempNewsItem;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(BankAccount), bankAccount);
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);
                relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);
                relatedEntities.Add(typeof(Company), company);
                relatedEntities.Add(typeof(BankAccountLimitationHistory), bankAccountLimitation);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, bankAccountBefore, bankAccountAfter, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                //  rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, bankAccountBefore, bankAccountAfter, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(newsItemCreationParameters.NewsItemTemplateName, "NewsItemTemplate_AccoutLimitationCreationHighReliabilty");
                #endregion Create Account limitation v1

            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }


        [TestMethod, Owner("Moti")]
        public void BankAndBranchMatcherTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "BankBranchMatcher";
            string folder = "Accounts";
            #endregion

            #region Init Entities

            ShanyMatcherResult myMatcher = new ShanyMatcherResult();
            myMatcher.IdentificationPercentage = 80;
            myMatcher.Entity = new BankBranch();
            Dictionary<Type, EntityObject> relatedEntities = null;


            SourceRecord myrecord = new SourceRecord();

            #endregion Init Entities

            try
            {
                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(BankAccount), bankAccount);
                relatedEntities.Add(typeof(CompanyBankAccount), companyBankAccount);
                relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);
                relatedEntities.Add(typeof(Company), company);
                relatedEntities.Add(typeof(BankAccountLimitationHistory), bankAccountLimitation);

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, bankAccountBefore, bankAccountAfter, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                //    rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, null, null, relatedEntities, myMatcher, myrecord, ref newsItemCreationParameters, ref tempQueueRecord);

                // rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, "DnB.Shany.BusinessRules.Rules", null, null, relatedEntities, myMatcher, myrecord, ref newsItemCreationParameters, ref tempQueueRecord);

                //  rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, null, null, relatedEntities);
                Assert.IsTrue(myMatcher.IsValidForSave);

            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }
        }


        [TestMethod, Owner("Moti")]
        public void CompanyBankAccountProcessIlogTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "CompanyBankAccountProcess";
            string folder = "Accounts";
            #endregion

            #region Init Entities

            ShanyMatcherResult myMatcher = new ShanyMatcherResult();
            myMatcher.IdentificationPercentage = 80;
            myMatcher.Entity = new BankBranch();
            Dictionary<Type, EntityObject> relatedEntities = null;

            EntityObject beforeEntity = new CompanyBankAccount();
            EntityObject afterEntity = new CompanyBankAccount();


            SourceRecord myrecord = new SourceRecord();

            #endregion Init Entities

            try
            {
                bankAccount = new BankAccount();
                bankAccount.Name = "בנק לאומי";
                bankAccount.ID = new Guid();
                bankAccount.AccountLimitationEndDate = new DateTime(2020, 1, 1);

                company = new Company();
                company.PrimaryStatus = (int)DnB.Shany.Application.BusinessEntities.Company_PickListFiled.PrimaryStatus.Active;
                company.EstablishYear = 1980;

                companyBankAccount = new CompanyBankAccount();
                companyBankAccount.BankAccount = bankAccount;
                companyBankAccount.Company = company;
                companyBankAccount.Reliabilty = 2;
                companyBankAccount.AccountStatus = 1;
                bankAccountValidationHistory = new BankAccountValidationHistory();
                bankAccountValidationHistory.CompanyBankAccount = companyBankAccount;
                bankAccountValidationHistory.DataSource = 4; //ספק מידע1;
                bankAccountLimitation = new BankAccountLimitationHistory();
                bankAccountLimitation.AccountLimitationEndDate = new DateTime(2020, 01, 01);
                afterEntity = companyBankAccount;

                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(BankAccount), bankAccount);
                relatedEntities.Add(typeof(BankAccountValidationHistory), bankAccountValidationHistory);
                relatedEntities.Add(typeof(Company), company);
                relatedEntities.Add(typeof(BankAccountLimitationHistory), bankAccountLimitation);

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.Company = company;
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, bankAccountBefore, bankAccountAfter, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

                //  rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, beforeEntity, afterEntity, relatedEntities, myMatcher, myrecord, ref newsItemCreationParameters, ref tempQueueRecord);

            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }
        }

        [TestMethod, Owner("Moti")]
        public void ValidateCompanyBankAccount()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            EntityValidation rules = new EntityValidation();


            SourceRecord myrecord = new SourceRecord();
            companyBankAccount = new CompanyBankAccount();
            bankAccountLimitation = new BankAccountLimitationHistory();
            bankAccountLimitation.AccountLimitationEndDate = new DateTime(2020, 01, 01);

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
            company.PrimaryStatus = (int)DnB.Shany.Application.BusinessEntities.Company_PickListFiled.PrimaryStatus.Active;

            bankAccount = new BankAccount();
            bankAccount.Name = "בנק לאומי";
            bankAccount.ID = new Guid();
            bankAccount.AccountLimitationEndDate = new DateTime(2020, 1, 1);
            bankAccount.BankAccountLimitationHistory.Add(bankAccountLimitation);

            companyBankAccount.Company = company;
            companyBankAccount.Reliabilty = 1;
            companyBankAccount.BankAccount = bankAccount;
            companyBankAccount.AccountStatus = 1;
            ShanyValidationResult res = new ShanyValidationResult();
            bool isSuccess;

            EntityObject beforeEntity = new CompanyBankAccount();
            ((CompanyBankAccount)beforeEntity).Reliabilty = 2;

            EntityObject afterEntity = companyBankAccount;
            //check rule CompanyOneOwner
            isSuccess = rules.ValidateWithIlog(beforeEntity, afterEntity, null, ref res);

            Assert.AreEqual(res.ChildValidations.Any(
               a => a.DebugMessage == "יש למחוק ידיעה לחברה, נדרש אישור מנהל"), true);


            //check rule ManualEmployeesCount
            res.ChildValidations.Clear();


        }
    }
}
