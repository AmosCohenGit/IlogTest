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

namespace TestProjectRules
{
    /// <summary>
    /// Summary description for NewsItemPendding
    /// </summary>
    [TestClass]
    public class NewsItemPendding
    {
        public NewsItemPendding()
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

        [TestMethod, Owner("maya")]
        public void GNewsItemPendingChangedTest()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "NewsItemPendingChanged";
            string folder = "NewsItem";
            string assembly = "DnB.Shany.BusinessRules.Rules";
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
            NewsItem beforeCompany = null;
            NewsItem afterCompany = new NewsItem() { Name = "ידיעה 1", IsPending = true };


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
    }
}
