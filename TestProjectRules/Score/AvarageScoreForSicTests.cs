using System;
using System.Text;
using System.Collections.Generic;
using System.Linq;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using DnB.Shany.BusinessRules.Logic;
using DnB.Shany.Application.BusinessEntities;
using System.Data.Objects.DataClasses;
using DnB.Shany.QueueManager.BusinessEntities;
using DnB.Shany.BusinessRules.Entities;

namespace TestProjectRules.Score
{
    /// <summary>
    /// Summary description for AvarageScoreForSicTests
    /// </summary>
    [TestClass]
    public class AvarageScoreForSicTests
    {
        public AvarageScoreForSicTests()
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
        public void AvarageScoreForSicTest()
        {

            try
            {
                RulesWrapper rulesWrapper = new RulesWrapper();
                string useKaseKey = "AvarageScoreForSic";
                string folder = "AvarageScoreForSic";
                string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";

                //CompanyScoreStatistics companyScoreStatistics = new CompanyScoreStatistics();
                CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" ,
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);
                ScoreModelDefinition scoreModelDefinition = null;

                Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);
                //relatedEntities.Add(typeof(ScoreModelDefinition), scoreModelDefinition);

                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);
                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();

                scoreModelDefinition = null;
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, null, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(companyScoreStatistics.AvarageScoreForSic, 1294);
                Assert.AreEqual(companyScoreStatistics.AvarageGradeForSic, 34);

            }
            catch (Exception ex)
            {

                throw;
            }
        }
    }
}

