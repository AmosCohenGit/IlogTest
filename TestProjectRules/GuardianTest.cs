using System;
using System.Text;
using System.Collections.Generic;
using System.Linq;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.BusinessRules.Logic;
using System.Security.Principal;
using DnB.Shany.QueueManager.BusinessEntities;
using System.Data.Objects.DataClasses;
using DnB.Shany.BusinessRules.Entities;

namespace TestProjectRules
{
    /// <summary>
    /// Summary description for Guardian
    /// </summary>
    [TestClass]
    public class GuardianTest
    {
        public GuardianTest()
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

    
        private void GuardianSetUp(Company before, Company after)
    {
            // to remove atrer Karin will set the default value for CompanyType
            after.CompanyType = 99;

            #region to remove after we will solve the error of "Company 'LiquidationOrderDate' has no value" in ILOG
            if (before == null)
            {
                before = new Company();
            }

            if (before.PasharOrderCancelationDate == null)
            {
                before.PasharOrderCancelationDate = DateTime.MinValue;
            }

            if (before.PasharOrderDate == null)
            {
                before.PasharOrderDate = DateTime.MinValue;
            }

            if (before.ReceivershipOrderDate == null)
            {
                before.ReceivershipOrderDate = DateTime.MinValue;
            }

            if (after.LiquidationOrderDate == null)
            {
                after.LiquidationOrderDate = DateTime.MinValue;
            }


            if (after.PasharOrderCancelationDate == null)
            {
                after.PasharOrderCancelationDate = DateTime.MinValue;
            }

            if (after.PasharOrderDate == null)
            {
                after.PasharOrderDate = DateTime.MinValue;
            }

            if (after.ReceivershipOrderDate == null)
            {
                after.ReceivershipOrderDate = DateTime.MinValue;
            }

            if (after.LiquidationOrderDate == null)
            {
                after.LiquidationOrderDate = DateTime.MinValue;
            }
}

    
        [TestMethod, Owner("yoni")]
        public void GuardianLiquidationOrderTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "GuardianLiquidationOrder";
            string folder = "Guardian";
            string assembly = "DnB.Shany.BusinessRules.RulesGuardian";
            #endregion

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
            Company beforeCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now, PasharOrderDate = DateTime.Now, IsAstrategic = true };
            Company afterCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now.AddDays(1), PasharOrderDate = DateTime.Now.AddDays(1), IsAstrategic = true };

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            newsItemCreationParameters.Company = afterCompany;

            GuardianSetUp(beforeCompany, afterCompany);

            try
            {
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                relatedEntities = new Dictionary<Type, EntityObject>();
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeCompany, afterCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual( "LiquidationOrderDate",newsItemCreationParameters.NewsItemTemplateName);

                
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }


        [TestMethod, Owner("yoni")]
        public void GuardianLiquidationOrderTest2()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "GuardianLiquidationOrder";
            string folder = "Guardian";
            string assembly = "DnB.Shany.BusinessRules.RulesGuardian";
            #endregion

            NewsItem tempNewsItem =
               NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty,0, Guid.Empty, false);

            Dictionary<Type, EntityObject> relatedEntities = null;
            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            Company beforeCompany = null; // new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now, PasharOrderDate = DateTime.Now, IsAstrategic = true };
            Company afterCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now.AddDays(1), PasharOrderDate = DateTime.Now.AddDays(1), IsAstrategic = true };

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            newsItemCreationParameters.Company = afterCompany;

            GuardianSetUp(beforeCompany, afterCompany);
            try
            {
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                relatedEntities = new Dictionary<Type, EntityObject>();
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly,  beforeCompany, afterCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual("LiquidationOrderDate", newsItemCreationParameters.NewsItemTemplateName);


            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }


        [TestMethod, Owner("yoni")]
        public void GuardianLiquidationOrderTest3()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "GuardianLiquidationOrder";
            string folder = "Guardian";
            string assembly = "DnB.Shany.BusinessRules.RulesGuardian";
            #endregion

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
            Company beforeCompany =  new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now, PasharOrderDate = DateTime.Now, IsAstrategic = true };
            Company afterCompany = null;

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            newsItemCreationParameters.Company = afterCompany;

            GuardianSetUp(beforeCompany, afterCompany);

            try
            {
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                relatedEntities = new Dictionary<Type, EntityObject>();
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, beforeCompany, afterCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual("LiquidationOrderDate", newsItemCreationParameters.NewsItemTemplateName);


            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }



        [TestMethod, Owner("yoni")]
        public void GuardianLiquidationOrderTest4()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "GuardianLiquidationOrder";
            string folder = "Guardian";
            string assembly = "DnB.Shany.BusinessRules.RulesGuardian";
            #endregion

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
            Company beforeCompany = null;
            Company afterCompany = new Company() { Name = "חברה 1", IsAstrategic = true };

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            newsItemCreationParameters.Company = afterCompany;

            GuardianSetUp(beforeCompany, afterCompany);

            try
            {
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                relatedEntities = new Dictionary<Type, EntityObject>();
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, beforeCompany, afterCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual("LiquidationOrderDate", newsItemCreationParameters.NewsItemTemplateName);


            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        [TestMethod, Owner("yoni")]
        public void GuardianPasharOrderTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "GuardianPasharOrder";
            string folder = "Guardian";
            string assembly = "DnB.Shany.BusinessRules.RulesGuardian";
            #endregion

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
            Company beforeCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now, PasharOrderDate = DateTime.Now, IsAstrategic = true , Size = 1};
            Company afterCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now.AddDays(1), PasharOrderDate = DateTime.Now.AddDays(1), IsAstrategic = true, Size = 1 };

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            newsItemCreationParameters.Company = afterCompany;

            GuardianSetUp(beforeCompany, afterCompany);

            try
            {
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                relatedEntities = new Dictionary<Type, EntityObject>();
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeCompany, afterCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual("PasharOrderDate",newsItemCreationParameters.NewsItemTemplateName);
                Assert.AreEqual(7, newsItemCreationParameters.Company.GuardianStatus);
                

            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }



        [TestMethod, Owner("yoni")]
        public void GuardianPasharOrderTest2()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "GuardianPasharOrder";
            string folder = "Guardian";
            string assembly = "DnB.Shany.BusinessRules.RulesGuardian";
            #endregion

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
            Company beforeCompany = null;
            Company afterCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now.AddDays(1), PasharOrderDate = DateTime.Now.AddDays(1), IsAstrategic = true };

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            newsItemCreationParameters.Company = afterCompany;

            GuardianSetUp(beforeCompany, afterCompany);

            try
            {
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                relatedEntities = new Dictionary<Type, EntityObject>();
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeCompany, afterCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual("PasharOrderDate", newsItemCreationParameters.NewsItemTemplateName);
                Assert.AreEqual(7, newsItemCreationParameters.Company.GuardianStatus);


            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }


        [TestMethod, Owner("yoni")]
        public void GuardianPasharOrderTest3()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "GuardianPasharOrder";
            string folder = "Guardian";
            string assembly = "DnB.Shany.BusinessRules.RulesGuardian";
            #endregion

            NewsItem tempNewsItem =
                 NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty,0, Guid.Empty, false);

            Dictionary<Type, EntityObject> relatedEntities = null;
            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            Company beforeCompany = new Company();
            Company afterCompany =  new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now.AddDays(1), IsAstrategic = true };

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            newsItemCreationParameters.Company = afterCompany;

            GuardianSetUp(beforeCompany, afterCompany);

            try
            {
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                relatedEntities = new Dictionary<Type, EntityObject>();
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, beforeCompany, afterCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
              


            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        [TestMethod, Owner("yoni")]
        public void GuardianPasharOrderTest4()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "GuardianPasharOrder";
            string folder = "Guardian";
            string assembly  = "DnB.Shany.BusinessRules.RulesGuardian";
            #endregion

            NewsItem tempNewsItem =
                NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty,0, Guid.Empty, false);

            Dictionary<Type, EntityObject> relatedEntities = null;
            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            Company beforeCompany = new Company() {  };
            Company afterCompany = new Company() {   PasharOrderDate = DateTime.Now, Name = "חברה 1", LiquidationOrderDate = DateTime.Now.AddDays(1), IsAstrategic = true };

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            newsItemCreationParameters.Company = afterCompany;

            GuardianSetUp(beforeCompany, afterCompany);

            try
            {
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                relatedEntities = new Dictionary<Type, EntityObject>();
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, beforeCompany, afterCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);



            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }


        [TestMethod, Owner("yoni")]
        public void GuardianPasharOrderTest5()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "GuardianPasharOrder";
            string folder = "Guardian";
            string assembly = "DnB.Shany.BusinessRules.RulesGuardian";
            #endregion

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
            Company beforeCompany = null;
            Company afterCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now.AddDays(1), IsAstrategic = true , PasharOrderDate = DateTime.Now};

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            newsItemCreationParameters.Company = afterCompany;

            GuardianSetUp(beforeCompany, afterCompany);

            try
            {
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                relatedEntities = new Dictionary<Type, EntityObject>();
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeCompany, afterCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);



            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

      

        [TestMethod, Owner("yoni")]
        public void GuardianPasharOrderCancelationNoCancelationTypeTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "GuardianPasharOrderCancelation";
            string folder = "Guardian";
            string assembly = "DnB.Shany.BusinessRules.RulesGuardian";
            #endregion

            NewsItem tempNewsItem =
              NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty,0, Guid.Empty, false);

            Dictionary<Type, EntityObject> relatedEntities = null;
            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            Company beforeCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now, PasharOrderDate = DateTime.Now, IsAstrategic = true, PasharOrderCancelationDate = DateTime.Now, ReceivershipOrderDate = DateTime.Now };
            Company afterCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now.AddDays(1), PasharOrderDate = DateTime.Now.AddDays(1), IsAstrategic = true, PasharOrderCancelationDate = DateTime.Now.AddDays(1), ReceivershipOrderDate = DateTime.Now.AddDays(1) };

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            newsItemCreationParameters.Company = afterCompany;
            GuardianSetUp(beforeCompany, afterCompany);
            try
            {
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                relatedEntities = new Dictionary<Type, EntityObject>();
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeCompany, afterCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual( "" ,newsItemCreationParameters.NewsItemTemplateName);
                

            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        [TestMethod, Owner("yoni")]
        public void GuardianPasharOrderCancelationCancelationTypeInTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "GuardianPasharOrderCancelation";
            string folder = "Guardian";
            string assembly = "DnB.Shany.BusinessRules.RulesGuardian";
            #endregion

            NewsItem tempNewsItem =
                 NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty,0, Guid.Empty, false);

            Dictionary<Type, EntityObject> relatedEntities = null;
            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            Company beforeCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now, PasharOrderDate = DateTime.Now, IsAstrategic = true, PasharOrderCancelationDate = DateTime.Now, ReceivershipOrderDate = DateTime.Now , PasharCancelationType = 3};
            Company afterCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now.AddDays(1), PasharOrderDate = DateTime.Now.AddDays(1), IsAstrategic = true, PasharOrderCancelationDate = DateTime.Now.AddDays(1), ReceivershipOrderDate = DateTime.Now.AddDays(1), PasharCancelationType = 3 };

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            newsItemCreationParameters.Company = afterCompany;

            GuardianSetUp(beforeCompany, afterCompany);
            try
            {
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                relatedEntities = new Dictionary<Type, EntityObject>();
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly,  beforeCompany, afterCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual( "PasharCancelationTypeInList",newsItemCreationParameters.NewsItemTemplateName);
                
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        [TestMethod, Owner("yoni")]
        public void GuardianPasharOrderCancelationTypeNotInTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "GuardianPasharOrderCancelation";
            string folder = "Guardian";
            string assembly = "DnB.Shany.BusinessRules.RulesGuardian";
            #endregion

            NewsItem tempNewsItem =
                NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty,0, Guid.Empty, false);

            Dictionary<Type, EntityObject> relatedEntities = null;
            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            Company beforeCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now, PasharOrderDate = DateTime.Now, IsAstrategic = true, PasharOrderCancelationDate = DateTime.Now, ReceivershipOrderDate = DateTime.Now , PasharCancelationType = 30};
            Company afterCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now.AddDays(1), PasharOrderDate = DateTime.Now.AddDays(1), IsAstrategic = true, PasharOrderCancelationDate = DateTime.Now.AddDays(1), ReceivershipOrderDate = DateTime.Now.AddDays(1) , PasharCancelationType = 30};

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            newsItemCreationParameters.Company = afterCompany;
            GuardianSetUp(beforeCompany, afterCompany);
            try
            {
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                relatedEntities = new Dictionary<Type, EntityObject>();
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeCompany, afterCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual("PasharCancelationTypeNotInList", newsItemCreationParameters.NewsItemTemplateName );
                

            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }




        [TestMethod, Owner("yoni")]
        public void GuardianBigSizeTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "GuardianReceivershipOrder";
            string folder = "Guardian";
            string assembly = "DnB.Shany.BusinessRules.RulesGuardian";
            #endregion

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
            Company beforeCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now, PasharOrderDate = DateTime.Now, ReceivershipOrderDate = DateTime.Now };
            Company afterCompany = new Company();//{ Name = "חברה 1", LiquidationOrderDate = DateTime.Now.AddDays(1), PasharOrderDate = DateTime.Now.AddDays(1),  ReceivershipOrderDate = DateTime.Now.AddDays(1) , Size = 3 };

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            newsItemCreationParameters.Company = afterCompany;

            GuardianSetUp(beforeCompany, afterCompany);
            try
            {
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                relatedEntities = new Dictionary<Type, EntityObject>();
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, beforeCompany, afterCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual("ReceivershipOrderDate", newsItemCreationParameters.NewsItemTemplateName);


            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
        [TestMethod, Owner("yoni")]
        public void GuardianReceivershipOrderTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "GuardianReceivershipOrder";
            string folder = "Guardian";
            string assembly = "DnB.Shany.BusinessRules.RulesGuardian";
            #endregion

            NewsItem tempNewsItem =
                 NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                  QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty
                , Guid.NewGuid(), false, Guid.Empty,0, Guid.Empty, false);

            Dictionary<Type, EntityObject> relatedEntities = null;
            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            Company beforeCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now, PasharOrderDate = DateTime.Now, IsAstrategic = true ,ReceivershipOrderDate = DateTime.Now};
            Company afterCompany = new Company() { Name = "חברה 1", LiquidationOrderDate = DateTime.Now.AddDays(1), PasharOrderDate = DateTime.Now.AddDays(1), IsAstrategic = true, ReceivershipOrderDate = DateTime.Now.AddDays(1) };

            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            newsItemCreationParameters.Company = afterCompany;

            GuardianSetUp(beforeCompany, afterCompany);
            try
            {
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                relatedEntities = new Dictionary<Type, EntityObject>();
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, beforeCompany, afterCompany, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual( "ReceivershipOrderDate" ,newsItemCreationParameters.NewsItemTemplateName);
                

            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
    }
}
            #endregion