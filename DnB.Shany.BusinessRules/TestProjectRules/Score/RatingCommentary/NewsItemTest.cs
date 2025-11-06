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
using System.Xml.Serialization;
using System.IO;
using DnB.Shany.NewsItems.BusinessEntities;

namespace TestProjectRules.Score.RatingCommentary
{
    /// <summary>
    /// Summary description for CompanySicTest
    /// </summary>
    [TestClass]
    public class NewsItemTest
    {
        #region Ctor
        public NewsItemTest()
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
        #endregion Ctor

        [TestMethod, Owner("Adi")]
        public void RatingCommentaryTest_NewsItem()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "NewsItem";
            string folder = "RatingCommentary.NewsItem";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 1;

            CompanyScore companyScore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScore.Company = company;
            companyScore.DnBRank = 5;

            CompanyScore companyScoreBefore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg0",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScoreBefore.Company = company;

            Random r = new Random();

            CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" + r.Next().ToString(),
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);
            companyScoreStatistics.SupplierReportsContinuousDebtCount = 1;
            companyScoreStatistics.ReturnCheckCount = 1 ;
            companyScoreStatistics.SupplierReportsOweNowRatio = 15;
            companyScoreStatistics.EmployeeStatisticsRatio = 85;
            companyScoreStatistics.BankAccountLimitedCount = 0;
            //companyScoreStatistics.NewsItemEssentialType2YearsRatio = 15;
            //companyScoreStatistics.NewsItemEssentialTypeNeg2YearsCount = 15;
            //companyScoreStatistics.NewsItemLast2YearsCount = 100;
            //companyScoreStatistics.NewsItemEssentialTypePos2YearsCount = 85;
            //companyScoreStatistics.NewsItemClassificationSubCategories = "1.פרוייקט חדש 2. הרחבת פעילות";

            #endregion Entities

            #region Init NewsItem
            ShanyScorePointsResult shanyScorePointsResult = new ShanyScorePointsResult();

            NewsItem tempNewsItem =
               NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);


            QueueResults tempQueueResults = new QueueResults();

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            #endregion Init NewsItem

            ShanyScoreRatingCommentary shanyScoreRatingCommentary = new ShanyScoreRatingCommentary();
            ShanyScoreExtraCalculationsResult extraCalculationsResult = new ShanyScoreExtraCalculationsResult();
            #endregion Init Entities

            try
            {
                Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScore, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);

                Assert.AreEqual(shanyScoreRatingCommentary.RatingCommentaryBySections[0].RatingCommentaryPriority, 10);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        [TestMethod, Owner("Adi")]
        public void RatingCommentaryTest_NewsItem2()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "NewsItem";
            string folder = "RatingCommentary.NewsItem";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 1;

            CompanyScore companyScore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScore.Company = company;
            companyScore.DnBRank = 6;

            CompanyScore companyScoreBefore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg0",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScoreBefore.Company = company;

            Random r = new Random();

            CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" + r.Next().ToString(),
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);
            //companyScoreStatistics.SupplierReportsContinuousDebtCount = 1;
            //companyScoreStatistics.ReturnCheckCount = 1;
            //companyScoreStatistics.SupplierReportsOweNowRatio = 15;
            //companyScoreStatistics.EmployeeStatisticsRatio = 85;
            //companyScoreStatistics.BankAccountLimitedCount = 0;
            //companyScoreStatistics.NewsItemEssentialType2YearsRatio = 15;
            companyScoreStatistics.NewsItemEssentialTypeNeg2YearsCount = 15;
            //companyScoreStatistics.NewsItemLast2YearsCount = 100;
            //companyScoreStatistics.NewsItemEssentialTypePos2YearsCount = 85;
            //companyScoreStatistics.NewsItemRatio = 0;
            //companyScoreStatistics.NewsItemClassificationSubCategories = "1.פרוייקט חדש 2. הרחבת פעילות";

            #endregion Entities

            #region Init NewsItem
            ShanyScorePointsResult shanyScorePointsResult = new ShanyScorePointsResult();

            NewsItem tempNewsItem =
               NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);


            QueueResults tempQueueResults = new QueueResults();

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            #endregion Init NewsItem

            ShanyScoreRatingCommentary shanyScoreRatingCommentary = new ShanyScoreRatingCommentary();
            ShanyScoreExtraCalculationsResult extraCalculationsResult = new ShanyScoreExtraCalculationsResult();
            #endregion Init Entities

            try
            {
                Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScore, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);

                Assert.AreEqual(shanyScoreRatingCommentary.RatingCommentaryBySections[0].RatingCommentaryPriority, 20.1);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        [TestMethod, Owner("Adi")]
        public void RatingCommentaryTest_NewsItem3()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "NewsItem";
            string folder = "RatingCommentary.NewsItem";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 1;

            CompanyScore companyScore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScore.Company = company;
            companyScore.DnBRank = 5;

            CompanyScore companyScoreBefore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg0",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScoreBefore.Company = company;

            Random r = new Random();

            CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" + r.Next().ToString(),
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);
            //companyScoreStatistics.SupplierReportsContinuousDebtCount = 1;
            //companyScoreStatistics.ReturnCheckCount = 1;
            //companyScoreStatistics.SupplierReportsOweNowRatio = 15;
            //companyScoreStatistics.EmployeeStatisticsRatio = 85;
            //companyScoreStatistics.BankAccountLimitedCount = 0;
            //companyScoreStatistics.NewsItemEssentialType2YearsRatio = 15;
            //companyScoreStatistics.NewsItemEssentialTypeNeg2YearsCount = 15;
            //companyScoreStatistics.NewsItemLast2YearsCount = 100;
            companyScoreStatistics.NewsItemEssentialTypePos2YearsCount = 85;
            companyScoreStatistics.NewsItemClassificationSubCategories = "1.פרוייקט חדש 2. הרחבת פעילות";
            company.PrimaryCompanyScoreID = companyScore;
            companyScore.CompanyScoreStatistics = companyScoreStatistics;
            #endregion Entities

            #region Init NewsItem
            ShanyScorePointsResult shanyScorePointsResult = new ShanyScorePointsResult();

            NewsItem tempNewsItem =
               NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);


            QueueResults tempQueueResults = new QueueResults();

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            #endregion Init NewsItem

            ShanyScoreRatingCommentary shanyScoreRatingCommentary = new ShanyScoreRatingCommentary();
            ShanyScoreExtraCalculationsResult extraCalculationsResult = new ShanyScoreExtraCalculationsResult();
            #endregion Init Entities

            try
            {
                Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScore, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary,ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);

                Assert.AreEqual(shanyScoreRatingCommentary.RatingCommentaryBySections[0].RatingCommentaryPriority, 21.1);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

    }
}


