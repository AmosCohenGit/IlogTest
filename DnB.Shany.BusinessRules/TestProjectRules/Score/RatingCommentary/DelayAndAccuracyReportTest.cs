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
    public class DelayAndAccuracyReportTest
    {
        #region Ctor
        public DelayAndAccuracyReportTest()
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

        //1
        [TestMethod, Owner("Adi")]
        public void RatingCommentaryTest_DelayAndAccuracyReport()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "DelayAndAccuracyReport";
            string folder = "RatingCommentary.DelayAndAccuracyReport";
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

            companyScoreStatistics.CompanyLegalStatus = 1;
            companyScoreStatistics.SupplierReportsAccuracyCount = 1;
            companyScoreStatistics.SupplierReportsBadsCount = 0;
            companyScoreStatistics.SupplierReportsContinuousDebtCount = 0;
            companyScoreStatistics.SupplierReportsDelayCount = 0;
            companyScoreStatistics.CompanyTradeRelationsActiveStatusCount = 0;
            companyScoreStatistics.CompanyTradeRelationsReActiveStatusCount = 0;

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

                Assert.AreEqual(shanyScoreRatingCommentary.RatingCommentaryBySections[0].RatingCommentaryPriority, 5.1);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
        [TestMethod, Owner("Adi")]
        public void RatingCommentaryTest_DelayAndAccuracyReport2()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "DelayAndAccuracyReport";
            string folder = "RatingCommentary.DelayAndAccuracyReport";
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

            companyScoreStatistics.CompanyLegalStatus = 1;
            companyScoreStatistics.SupplierReportsAccuracyCount = 1;
            companyScoreStatistics.SupplierReportsBadsCount = 0;
            companyScoreStatistics.SupplierReportsContinuousDebtCount = 0;
            companyScoreStatistics.SupplierReportsDelayCount = 0;
            companyScoreStatistics.CompanyTradeRelationsActiveStatusCount = 3;
            companyScoreStatistics.CompanyTradeRelationsReActiveStatusCount = 0;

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

                Assert.AreEqual(shanyScoreRatingCommentary.RatingCommentaryBySections[0].RatingCommentaryPriority, 5.1);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
         //2
        [TestMethod, Owner("Adi")]
        public void RatingCommentaryTest_DelayAndAccuracyReport3()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "DelayAndAccuracyReport";
            string folder = "RatingCommentary.DelayAndAccuracyReport";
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

            companyScoreStatistics.SupplierReportsAccuracyCount = 1;
            companyScoreStatistics.SupplierReportsBadsCount = 0;
            companyScoreStatistics.SupplierReportsContinuousDebtCount = 1;
            companyScoreStatistics.SupplierReportsDelayCount = 0;
            companyScoreStatistics.CompanyTradeRelationsActiveStatusCount = 0;
            companyScoreStatistics.CompanyTradeRelationsReActiveStatusCount = 0;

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

                Assert.AreEqual(shanyScoreRatingCommentary.RatingCommentaryBySections[0].RatingCommentaryPriority, 5.2);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
        [TestMethod, Owner("Adi")]
        public void RatingCommentaryTest_DelayAndAccuracyReport4()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "DelayAndAccuracyReport";
            string folder = "RatingCommentary.DelayAndAccuracyReport";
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

            companyScoreStatistics.SupplierReportsAccuracyCount = 0;
            companyScoreStatistics.SupplierReportsBadsCount = 0;
            companyScoreStatistics.SupplierReportsContinuousDebtCount = 1;
            companyScoreStatistics.SupplierReportsDelayCount = 0;
            companyScoreStatistics.CompanyTradeRelationsActiveStatusCount = 3;
            companyScoreStatistics.CompanyTradeRelationsReActiveStatusCount = 0;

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

                Assert.AreEqual(shanyScoreRatingCommentary.RatingCommentaryBySections[0].RatingCommentaryPriority, 5.2);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
        //3
        [TestMethod, Owner("Adi")]
        public void RatingCommentaryTest_DelayAndAccuracyReport5()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "DelayAndAccuracyReport";
            string folder = "RatingCommentary.DelayAndAccuracyReport";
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
            companyScoreStatistics.ReturnCheckCount = 3;
            companyScoreStatistics.SupplierReportsAccuracyCount = 0;
            companyScoreStatistics.SupplierReportsBadsCount = 0;
            companyScoreStatistics.SupplierReportsContinuousDebtCount = 1;
            companyScoreStatistics.SupplierReportsDelayCount = 9;
            companyScoreStatistics.SupplierReportsTotalDelayedOweNow = 7;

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

                Assert.AreEqual(shanyScoreRatingCommentary.RatingCommentaryBySections[0].RatingCommentaryPriority, 5.2);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
        [TestMethod, Owner("Adi")]
        public void RatingCommentaryTest_DelayAndAccuracyReport6()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "DelayAndAccuracyReport";
            string folder = "RatingCommentary.DelayAndAccuracyReport";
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
            companyScoreStatistics.ReturnCheckCount = 3;
            companyScoreStatistics.SupplierReportsAccuracyCount = 0;
            companyScoreStatistics.SupplierReportsBadsCount = 0;
            companyScoreStatistics.SupplierReportsContinuousDebtCount = 1;
            companyScoreStatistics.SupplierReportsDelayCount = 9;
            companyScoreStatistics.SupplierReportsTotalDelayedOweNow = 7;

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

                Assert.AreEqual(shanyScoreRatingCommentary.RatingCommentaryBySections[0].RatingCommentaryPriority, 5.3);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
        //4
        [TestMethod, Owner("Adi")]
        public void RatingCommentaryTest_DelayAndAccuracyReport7()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "DelayAndAccuracyReport";
            string folder = "RatingCommentary.DelayAndAccuracyReport";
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
            companyScoreStatistics.ReturnCheckCount = 3;
            companyScoreStatistics.SupplierReportsAccuracyCount = 0;
            companyScoreStatistics.SupplierReportsBadsCount = 0;
            companyScoreStatistics.SupplierReportsContinuousDebtCount = 1;
            companyScoreStatistics.SupplierReportsDelayCount = 9;
            companyScoreStatistics.SupplierReportsOweNowRatio = 12;
            companyScoreStatistics.CompanyTradeRelationsReActiveStatusCount = 5;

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

                Assert.AreEqual(shanyScoreRatingCommentary.RatingCommentaryBySections[0].RatingCommentaryPriority, 5.4);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
        [TestMethod, Owner("Adi")]
        public void RatingCommentaryTest_DelayAndAccuracyReport8()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "DelayAndAccuracyReport";
            string folder = "RatingCommentary.DelayAndAccuracyReport";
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
            companyScoreStatistics.ReturnCheckCount = 3;
            companyScoreStatistics.SupplierReportsAccuracyCount = 0;
            companyScoreStatistics.SupplierReportsBadsCount = 0;
            companyScoreStatistics.SupplierReportsContinuousDebtCount = 1;
            companyScoreStatistics.SupplierReportsDelayCount = 9;
            companyScoreStatistics.SupplierReportsOweNowRatio = 12;
            companyScoreStatistics.CompanyTradeRelationsReActiveStatusCount = 2;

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

                Assert.AreEqual(shanyScoreRatingCommentary.RatingCommentaryBySections[0].RatingCommentaryPriority, 5.5);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
        [TestMethod, Owner("Adi")]
        public void RatingCommentaryTest_DelayAndAccuracyReport9()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "DelayAndAccuracyReport";
            string folder = "RatingCommentary.DelayAndAccuracyReport";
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
            companyScoreStatistics.ReturnCheckCount = 3;
            companyScoreStatistics.SupplierReportsAccuracyCount = 0;
            companyScoreStatistics.SupplierReportsBadsCount = 0;
            companyScoreStatistics.SupplierReportsContinuousDebtCount = 1;
            companyScoreStatistics.SupplierReportsDelayCount = 9;
            companyScoreStatistics.SupplierReportsOweNowRatio = 12;
            companyScoreStatistics.CompanyTradeRelationsReActiveStatusCount = 1;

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

                Assert.AreEqual(shanyScoreRatingCommentary.RatingCommentaryBySections[0].RatingCommentaryPriority, 5.6);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
        //5
        [TestMethod, Owner("Adi")]
        public void RatingCommentaryTest_DelayAndAccuracyReport10()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "DelayAndAccuracyReport";
            string folder = "RatingCommentary.DelayAndAccuracyReport";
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
            companyScore.DnBRank = 9;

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

            companyScoreStatistics.SupplierReportsAccuracyCount = 0;
            companyScoreStatistics.SupplierReportsBadsCount = 0;
            companyScoreStatistics.SupplierReportsContinuousDebtCount =0;
            companyScoreStatistics.SupplierReportsDelayCount = 11;
            companyScoreStatistics.CompanyTradeRelationsActiveStatusCount = 3;
            companyScoreStatistics.CompanyTradeRelationsReActiveStatusCount = 0;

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

                Assert.AreEqual(shanyScoreRatingCommentary.RatingCommentaryBySections[0].RatingCommentaryPriority, 5.3);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

    }
}

