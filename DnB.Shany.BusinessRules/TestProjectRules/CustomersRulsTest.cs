using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.BusinessRules.Logic;
using DnB.Shany.BusinessRules.Entities;
using System.Data.Objects.DataClasses;
using DnB.Shany.QueueManager.BusinessEntities;
using System.Security.Principal;

namespace TestProjectRules
{
    [TestClass]
   public class CustomersRulsTest
    {

        public CustomersRulsTest()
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

        [TestMethod, Owner("meir")]
        public void CustomersNewsItemsToCustomerTest1()
        {

            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "CustomersNewsItemsToCustomer";
            string folder = "Customers";
            string assembly = "DnB.Shany.BusinessRules.Rules";
            #endregion

            CompanyTradeRelations companyTradeRelations = CompanyTradeRelations.CreateCompanyTradeRelations(Guid.NewGuid(),
                                                                                                            false,
                                                                                                            "מאיר",
                                                                                                            DateTime.Now, 
                                                                                                            Guid.NewGuid(),
                                                                                                            DateTime.Now,
                                                                                                            Guid.NewGuid(),
                                                                                                            true, false);

            companyTradeRelations.Status = 1;

            Company clientCompany = new Company();
            clientCompany.Name = "מאיר 1";

            Company providerCompany = new Company();
            providerCompany.Name = "יוסי";
        

            Sic sic = new Sic();
            sic.Name = "מזון";
            sic.ID = Guid.NewGuid();
            clientCompany.PrimarySic = sic;

            companyTradeRelations.CompanyClient = clientCompany;
            companyTradeRelations.CompanyProvider = providerCompany;

            NewsItem tempNewsItem =
                NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                 QueueRecord.CreateQueueRecord(new Guid("2E66BFD9-E7D0-4006-840A-02E66A5306D8"), DateTime.Now, Guid.Empty
               , Guid.NewGuid(), false, Guid.Empty,  0, Guid.Empty, false);


            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = clientCompany;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;

            Dictionary<Type, EntityObject> relatedEntities = null;

            relatedEntities = new Dictionary<Type, EntityObject>();


            rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, companyTradeRelations, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

            Assert.AreEqual("מאיר 1 מתחום מזון, מהווה לקוח של יוסי", newsItemCreationParameters.NewsItemToSend.ArticleSummary);
        }

        [TestMethod, Owner("meir")]
        public void CustomersNewsItemsToCustomerTest2()
        {

            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "CustomersNewsItemsToCustomer";
            string folder = "Customers";
            string assembly = "DnB.Shany.BusinessRules.Rules";
            #endregion

            CompanyTradeRelations companyTradeRelations = CompanyTradeRelations.CreateCompanyTradeRelations(Guid.NewGuid(),
                                                                                                            false,
                                                                                                            "מאיר",
                                                                                                            DateTime.Now,
                                                                                                            Guid.NewGuid(),
                                                                                                            DateTime.Now,
                                                                                                            Guid.NewGuid(),
                                                                                                            false, false);
                                                                                                            

            companyTradeRelations.Status = 1;

            Company clientCompany = new Company();
            clientCompany.Name = "מאיר 1";

            Company providerCompany = new Company();
            providerCompany.Name = "יוסי";
  
            companyTradeRelations.CompanyClient = clientCompany;
            companyTradeRelations.CompanyProvider = providerCompany;

            NewsItem tempNewsItem =
                NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                 QueueRecord.CreateQueueRecord(new Guid("2E66BFD9-E7D0-4006-840A-02E66A5306D8"), DateTime.Now, Guid.Empty
               , Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);


            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = clientCompany;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;

            Dictionary<Type, EntityObject> relatedEntities = null;

            relatedEntities = new Dictionary<Type, EntityObject>();

            rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, null, companyTradeRelations, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

            Assert.AreEqual("מאיר 1, מהווה לקוח  של יוסי", newsItemCreationParameters.NewsItemToSend.ArticleSummary);
        }


        [TestMethod, Owner("meir")]
        public void CustomersNewsItemsToProviderTest1()
        {

            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "CustomersNewsItemsToProvider";
            string folder = "Customers";
            string assembly = "DnB.Shany.BusinessRules.Rules";
            #endregion

            CompanyTradeRelations companyTradeRelations = CompanyTradeRelations.CreateCompanyTradeRelations(Guid.NewGuid(),
                                                                                                            false,
                                                                                                            "מאיר",
                                                                                                            DateTime.Now,
                                                                                                            Guid.NewGuid(),
                                                                                                            DateTime.Now,
                                                                                                            Guid.NewGuid(),
                                                                                                            false, false);

            companyTradeRelations.Status = 1;

            Company clientCompany = new Company();
            clientCompany.Name = "סיטונאי דוד";

            Company providerCompany = new Company();
            providerCompany.Name = "יוסי תעשיות";
   

            Sic sic = new Sic();
            sic.Name = "חומרי ניקוי";
            sic.ID = Guid.NewGuid();
            providerCompany.PrimarySic = sic;

      

            companyTradeRelations.CompanyClient = clientCompany;
            companyTradeRelations.CompanyProvider = providerCompany;

            NewsItem tempNewsItem =
                 NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                 QueueRecord.CreateQueueRecord(new Guid("2E66BFD9-E7D0-4006-840A-02E66A5306D8"), DateTime.Now, Guid.Empty
               , Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);


            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = clientCompany;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;

            Dictionary<Type, EntityObject> relatedEntities = null;

            relatedEntities = new Dictionary<Type, EntityObject>();


            rulesWrapper.ProcessUseCaseRules(useKaseKey, folder,assembly, null, companyTradeRelations, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

            Assert.AreEqual("יוסי תעשיות מתחום חומרי ניקוי, מהווה ספק של סיטונאי דוד", newsItemCreationParameters.NewsItemToSend.ArticleSummary);
        }


        [TestMethod, Owner("meir")]
        public void CustomersNewsItemsToProviderTest2()
        {

            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "CustomersNewsItemsToProvider";
            string folder = "Customers";
            string assembly = "DnB.Shany.BusinessRules.Rules";
            #endregion

            CompanyTradeRelations companyTradeRelations = CompanyTradeRelations.CreateCompanyTradeRelations(Guid.NewGuid(),
                                                                                                            false,
                                                                                                            "מאיר",
                                                                                                            DateTime.Now, Guid.NewGuid(),
                                                                                                            DateTime.Now,
                                                                                                            Guid.NewGuid(),
                                                                                                            true, false);

            companyTradeRelations.Status = 1;

            Company clientCompany = new Company();
            clientCompany.Name = "סיטונאי דוד";
   
            Company providerCompany = new Company();
            providerCompany.Name = "יוסי תעשיות";


            companyTradeRelations.CompanyClient = clientCompany;
            companyTradeRelations.CompanyProvider = providerCompany;

            NewsItem tempNewsItem =
                  NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            QueueRecord tempQueueRecord =
                 QueueRecord.CreateQueueRecord(new Guid("2E66BFD9-E7D0-4006-840A-02E66A5306D8"), DateTime.Now, Guid.Empty
               , Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);


            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = clientCompany;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;

            Dictionary<Type, EntityObject> relatedEntities = null;

            relatedEntities = new Dictionary<Type, EntityObject>();

            rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, companyTradeRelations, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);

            Assert.AreEqual("יוסי תעשיות, מהווה לקוח  של סיטונאי דוד", newsItemCreationParameters.NewsItemToSend.ArticleSummary);
        }
    }
}
