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
using DnB.Shany.Core.BusinessEntities.QueryService;
using DnB.Shany.Core.BusinessLogic;
using DnB.Shany.Core.BusinessEntities;

namespace TestProjectRules.Score.ScoreCalculating
{
    [TestClass]
    public class ScoreRatingTest
    {    
        #region Ctor + privates
        public ScoreRatingTest()
        {
            //
            // TODO: Add constructor logic here
            //
        }

        public CompanyScore afterCompanyScore { get; set; }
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
       #endregion Ctor + privates

        #region Rate
        [TestMethod, Owner("Adi")]
        public void ScoreRatingTest_NQ_Rate()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "ScoreRating";
            string folder = "Rate";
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
            company.ScoreStatus = 2;

            CompanyScore companyScore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScore.Company = company;
            companyScore.LimitedAccountsCount = 0;
            companyScore.SevereLimitationCount = 0;
            companyScore.ReturnCheckCount = 0;
            //companyScore.CompanySeniority = 2;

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
            companyScoreStatistics.StandingOrderCount = 0;
            companyScoreStatistics.CompanySeniority = 4;
            #endregion Entities

            #region Init NewsItem
            ShanyScorePointsResult shanyScorePointsResult = new ShanyScorePointsResult();

            NewsItem tempNewsItem =
                NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            //QueueRecord tempQueueRecord =
            //      QueueRecord.CreateQueueRecord(new Guid("2E66BFD9-E7D0-4006-840A-02E66A5306D8"), DateTime.Now, Guid.Empty
            //    , Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

            //QueueStatus tempQueueStatus = new QueueStatus();
            //tempQueueStatus.Queue = new Queue();
            //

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
                //relatedEntities.Add(typeof(CompanyScore), companyScore);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);
                //relatedEntities.Add(typeof(EmployeesStatistics), employeesStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScore, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);


                string str = GetDnBXml(shanyScorePointsResult);

                Assert.AreEqual(companyScore.AutoRank, 2);//NQ
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
        
        [TestMethod, Owner("Adi")]
        public void ScoreRatingTest_NB_Rate()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "ScoreRating";
            string folder = "Rate";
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
            companyScore.LimitedAccountsCount = 0;
            companyScore.SevereLimitationCount = 0;
            companyScore.ReturnCheckCount = 0;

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
            companyScoreStatistics.CompanySeniority = 0;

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
            ShanyScoreExtraCalculationsResult extraCalculationsResult = new ShanyScoreExtraCalculationsResult();
            ShanyScoreRatingCommentary shanyScoreRatingCommentary = new ShanyScoreRatingCommentary();
            #endregion Init Entities

            try
            {
                Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScore, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);


                //string str = GetDnBXml(shanyScorePointsResult);

                Assert.AreEqual(companyScore.AutoRank, 4);//NB
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        [TestMethod, Owner("Adi")]
        public void ScoreRatingTest_MD_Rate()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "ScoreRating";
            string folder = "Rate";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            //company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 1;

            CompanyScore companyScore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScore.Company = company;
            companyScore.LimitedAccountsCount = 0;
            companyScore.SevereLimitationCount = 0;
            companyScore.ReturnCheckCount = 0;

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
            companyScoreStatistics.CompanySeniority = 0;
            companyScoreStatistics.Sic8IsScoreRelevant = true;
            companyScoreStatistics.SicCode4Digits = 7699;
            companyScoreStatistics.SicCode8Digits = 76991302;
            companyScoreStatistics.AvarageScoreForSic = 45;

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
            ShanyScoreExtraCalculationsResult extraCalculationsResult = new ShanyScoreExtraCalculationsResult();
            ShanyScoreRatingCommentary shanyScoreRatingCommentary = new ShanyScoreRatingCommentary();
            #endregion Init Entities

            try
            {
                Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScore, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);


                //string str = GetDnBXml(shanyScorePointsResult);

                Assert.AreEqual(companyScore.AutoRank, 3);//MD
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        [TestMethod, Owner("Adi")]
        public void ScoreRatingTest_MD2_Rate()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "ScoreRating";
            string folder = "Rate";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            //company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 2;
            

            CompanyScore companyScore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScore.Company = company;
            companyScore.LimitedAccountsCount = 0;
            companyScore.SevereLimitationCount = 0;
            companyScore.ReturnCheckCount = 0;
            //companyScore.CompanySeniority = 0;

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
            
            companyScoreStatistics.Sic8IsScoreRelevant = true;
            companyScoreStatistics.SicCode4Digits = 7699;
            companyScoreStatistics.SicCode8Digits = 76991302;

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
            ShanyScoreExtraCalculationsResult extraCalculationsResult = new ShanyScoreExtraCalculationsResult();
            ShanyScoreRatingCommentary shanyScoreRatingCommentary = new ShanyScoreRatingCommentary();
            #endregion Init Entities

            try
            {
                Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScore, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);


                //string str = GetDnBXml(shanyScorePointsResult);

                Assert.AreEqual(companyScore.AutoRank, 3);//MD
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }

        [TestMethod, Owner("Adi")]
        public void ScoreRatingTest_MD3_Rate()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "ScoreRating";
            string folder = "Rate";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            //company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 1;

            CompanyScore companyScore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScore.Company = company;
            companyScore.LimitedAccountsCount = 0;
            companyScore.SevereLimitationCount = 0;
            companyScore.ReturnCheckCount = 0;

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
            companyScoreStatistics.CompanySeniority = 0;
            companyScoreStatistics.Sic8IsScoreRelevant = true;
            companyScoreStatistics.SicCode4Digits = 7699;
            companyScoreStatistics.SicCode8Digits = 76991302;
            companyScoreStatistics.AvarageScoreForSic = 45;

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
            ShanyScoreExtraCalculationsResult extraCalculationsResult = new ShanyScoreExtraCalculationsResult();
            ShanyScoreRatingCommentary shanyScoreRatingCommentary = new ShanyScoreRatingCommentary();
            #endregion Init Entities

            try
            {
                Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScore, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);


                //string str = GetDnBXml(shanyScorePointsResult);

                Assert.AreEqual(companyScore.AutoRank, 3);//MD
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
        #endregion Rate

        #region Points
        [TestMethod, Owner("Adi")]
        public void PointsSettingTest1()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "Ruleflow1";// "RunScore";
            string folder = "SpecialGradeConditions";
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
            company.InquiryStatus = 1;

            CompanyScore companyScore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScore.Company = company;
            companyScore.Fixed = 763;
            companyScore.DnBRank = 5;
            companyScore.AutoRank = 5;
            companyScore.DynamicGradeApproval = 1;

            //companyScore.DnBRank = 5; //2


            CompanyScore companyScoreBefore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg0",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScoreBefore.Company = company;
            companyScoreBefore.Fixed = 763;
            companyScoreBefore.EconomistGrade = 3;
            companyScoreBefore.EconomistRank = 4;
            companyScoreBefore.NewGradeDate = DateTime.Now.AddDays(-180);
            companyScoreBefore.DnBRank = 2;
            companyScoreBefore.AutoRank = 2;

            Random r = new Random();

            CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" + r.Next().ToString(),
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);

            companyScoreStatistics.CompanyLegalStatus = 1;

            #endregion Entities

            #region Company
            company.CompanySubType = (int)Company_PickListFiled.CompanySubType.Company_Public;
            company.TradeInStockMarket = 1;
            companyScoreStatistics.Company = company;
            #endregion Company

            #region CompanySeniority
            companyScoreStatistics.CompanySeniority = 35;
            companyScoreStatistics.CompanyContactPositionAvgSeniority = 8;
            companyScoreStatistics.ParentSeniority = 75;
            #endregion CompanySeniority

            #region SicCode4
            companyScoreStatistics.SicCode4Digits = 1020;
            #endregion SicCode4

            #region BankAccountLimited
            companyScoreStatistics.BankAccountLimitedCount = 0;
            #endregion BankAccountLimited

            #region EmployeeAmount
            companyScoreStatistics.CurrentEmployeeAmount = 350;
            companyScoreStatistics.EmployeeStatisticsRatio = 55;
            companyScoreStatistics.ParentCompanyEmployeeAmount = 575;
            #endregion EmployeeAmount

            #region FinancialReports
            companyScoreStatistics.FinancialReportsCount = 2;
            #endregion FinancialReports

            #region PurchaseBehaviorPercent
            companyScoreStatistics.PurchaseBehaviorPercentCount = 51;
            #endregion PurchaseBehaviorPercent

            #region EquityTotal
            companyScoreStatistics.EquityTotal = 249993;
            #endregion EquityTotal

            #region SupplierReports
            companyScoreStatistics.SupplierReportsAccuracyCount = 5;
            companyScoreStatistics.SupplierReportsBadsCount = 3;
            companyScoreStatistics.SupplierReportsContinuousDebtCount = 2;
            companyScoreStatistics.SupplierReportsCount = 9;
            companyScoreStatistics.SupplierReportsDelayCount = 4;
            companyScoreStatistics.SupplierReportsGoodTradeRelationCount = 1;
            #endregion SupplierReports

            #region CollateralAttachments
            companyScoreStatistics.CollateralAttachments1YearsCount = 2;
            companyScoreStatistics.CollateralAttachmentsCount = 2;
            companyScoreStatistics.CollateralAttachmentsLimitaedCount = 2;
            companyScoreStatistics.CollateralAttachmentsNoLimitationCount = 2;
            companyScoreStatistics.CollateralAttachmentsNotLimitaedCount = 2;
            #endregion CollateralAttachments

            #region Init NewsItem
            ShanyScorePointsResult shanyScorePointsResult = new ShanyScorePointsResult();

            NewsItem tempNewsItem =
                NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);

            //QueueRecord tempQueueRecord =
            //      QueueRecord.CreateQueueRecord(new Guid("2E66BFD9-E7D0-4006-840A-02E66A5306D8"), DateTime.Now, Guid.Empty
            //    , Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

            //QueueStatus tempQueueStatus = new QueueStatus();
            //tempQueueStatus.Queue = new Queue();
            //

            QueueResults tempQueueResults = new QueueResults();

            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            #endregion Init NewsItem
            ShanyScoreExtraCalculationsResult extraCalculationsResult = new ShanyScoreExtraCalculationsResult();
            ShanyScoreRatingCommentary shanyScoreRatingCommentary = new ShanyScoreRatingCommentary();
            #endregion Init Entities

            try
            {
                Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);
                //relatedEntities.Add(typeof(CompanyScore), companyScore);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);
                //relatedEntities.Add(typeof(EmployeesStatistics), employeesStatistics);
                companyScoreStatistics.EquityTotal = -1;
                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScore, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);


                string str = GetDnBXml(shanyScorePointsResult);

                Assert.AreEqual(extraCalculationsResult.ExtraCalculationsResult.Count, 1);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
        [TestMethod, Owner("Adi")]
        public void PointsSettingTestForDun900196135()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "RunScore";
            string folder = string.Empty;
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            Company company = null;
            CompanyScoreStatistics companyScoreStatistics = null;
            CompanyScore currentCompanyScore = null;
            CompanyGeneralState companyGeneralState = null;
            afterCompanyScore = null;

            ShanyScorePointsResult shanyScorePointsResult = null;
            NewsItem tempNewsItem = null;
            QueueResults tempQueueResults = null;
            NewsItemCreationParameters newsItemCreationParameters = null;
            ShanyScoreExtraCalculationsResult extraCalculationsResult = null;
            ShanyScoreRatingCommentary shanyScoreRatingCommentary = null;
            Dictionary<Type, EntityObject> relatedEntities = null;

            //900196135
            EntitySource source = new EntitySource(EntitySource.SourceTypes.Robot);

            EntityService<ShanyEntities> entityService = new EntityService<ShanyEntities>(source);
            Query query = new Query
            {
                EntityType = typeof(Company).Name,
                Skip = 0,
                Take = 1,
                //EntitiesToInclude = new List<string>() { "PrimaryCompanyScoreID", typeof(CompanyScoreStatistics).Name , typeof(CompanyGeneralState).Name },
                OrderBy = "ID",
                Filter = new Condition
                {
                    Field = "Duns",
                    ConditionType = ConditionType.And,
                    Operator = QueryOperator.Equal,
                    Value = "800000010"
                }
            };

            company = entityService.Query(query, true).First() as Company;

            company.ScoreReCalculate = true;

            //2 Get CompanyScoreStatistics
            #region Get CompanyScoreStatistics
            query = new Query
            {
                EntityType = typeof(CompanyScoreStatistics).Name,
                OrderBy = "CreationDate desc",
                Skip = 0,
                Take = 1,
                Filter = new Condition
                {
                    ConditionType = ConditionType.And,
                    Field = "Company",
                    Operator = QueryOperator.Equal,
                    Value = company.ID.ToString()
                }
            };


            companyScoreStatistics = entityService.Query(query, true).OfType<CompanyScoreStatistics>().FirstOrDefault();

            if (companyScoreStatistics == null)
            {
                throw new Exception("Cennot run the score for the company, the companyScoreStatistics was not found. companyID: " + company.ID.ToString());
            }

            #endregion

            //4 Get Company Score
            #region  Get Exist Company Score

            query = new Query
            {
                EntityType = typeof(CompanyScore).Name,
                OrderBy = "CreationDate desc",
                Skip = 0,
                Take = 1,
                Filter = new Condition
                {
                    ConditionType = ConditionType.And,
                    Field = "Company",
                    Operator = QueryOperator.Equal,
                    Value = company.ID.ToString()
                }
            };


            currentCompanyScore = entityService.Query(query, true).OfType<CompanyScore>().FirstOrDefault();

            #endregion

            //5 Get CompanyGeneralState Entity
            #region Get CompanyGeneralState Entity

            query = new Query
            {
                EntityType = typeof(CompanyGeneralState).Name,
                Skip = 0,
                Take = 1,
                Filter = new Condition
                {
                    ConditionType = ConditionType.And,
                    Field = "Company",
                    Operator = QueryOperator.Equal,
                    Value = company.ID.ToString()
                }
            };


            companyGeneralState = entityService.Query(query, true).OfType<CompanyGeneralState>().FirstOrDefault();

            if (companyGeneralState == null)
            {
                throw new Exception("Cennot run the score for the company, the CompanyGeneralState was not found. companyID: " + company.ID.ToString());

            }

            #endregion


            afterCompanyScore = new CompanyScore();
            afterCompanyScore.ID = Guid.NewGuid();
            afterCompanyScore.DynamicGradeApproval = 1; // האם מאשר דירוג דינאמי = המלצה
            afterCompanyScore.CreationDate = DateTime.Now;
            afterCompanyScore.CreatedBy = Guid.NewGuid();
            afterCompanyScore.UpdateDate = DateTime.Now;
            afterCompanyScore.UpdatedBy = afterCompanyScore.CreatedBy;
            afterCompanyScore.Fixed = 763; // to do given value from config
            afterCompanyScore.Name = "";

            #endregion Entities

            #region Init NewsItem

            shanyScorePointsResult = new ShanyScorePointsResult();

            tempNewsItem =
                NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);


            tempQueueResults = new QueueResults();

            newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;
            newsItemCreationParameters.NewsItemToSend = tempNewsItem;
            #endregion Init NewsItem
            extraCalculationsResult = new ShanyScoreExtraCalculationsResult();
            shanyScoreRatingCommentary = new ShanyScoreRatingCommentary();
            #endregion Init Entities

            try
            {
                relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);
                relatedEntities.Add(typeof(CompanyGeneralState), companyGeneralState);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);
                //relatedEntities.Add(typeof(EmployeesStatistics), employeesStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, currentCompanyScore
                    , afterCompanyScore, relatedEntities, ref shanyScorePointsResult
                    , ref shanyScoreRatingCommentary, ref extraCalculationsResult
                    , ref newsItemCreationParameters, ref tempQueueResults);


                string str = GetDnBXml(shanyScorePointsResult);


                Assert.AreEqual(afterCompanyScore.Grade, 16);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
        
        public string GetDnBXml(ShanyScorePointsResult obj)
        {
            XmlSerializer s = new XmlSerializer(obj.GetType());
            StringWriter sw = new StringWriter();
            s.Serialize(sw, obj);
            return sw.ToString();
        }
        #endregion Points

        #region Rate
        [TestMethod, Owner("Adi")]
        public void ScoreRatingTest_MD_Full()
        {
            System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            RulesWrapper rulesWrapper = new RulesWrapper();

            #region RoleFlow
            string useKaseKey = "RunScore";
            string folder = string.Empty;
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            //company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 1;

            afterCompanyScore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            afterCompanyScore.Company = company;
            afterCompanyScore.LimitedAccountsCount = 0;
            afterCompanyScore.SevereLimitationCount = 0;
            afterCompanyScore.ReturnCheckCount = 0;


            CompanyScore companyScoreBefore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg0",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScoreBefore.Company = company;
            companyScoreBefore.DnBRank = 6;

            Random r = new Random();

            CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" + r.Next().ToString(),
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);

            companyScoreStatistics.CompanyLegalStatus = 1;
            companyScoreStatistics.CompanySeniority = 0;
            companyScoreStatistics.Sic8IsScoreRelevant = true;
            companyScoreStatistics.SicCode4Digits = 7699;
            companyScoreStatistics.SicCode8Digits = 76991302;
            companyScoreStatistics.AvarageScoreForSic = 1330;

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
            ShanyScoreExtraCalculationsResult extraCalculationsResult = new ShanyScoreExtraCalculationsResult();
            ShanyScoreRatingCommentary shanyScoreRatingCommentary = new ShanyScoreRatingCommentary();
            #endregion Init Entities
                                                        
            try
            {
                Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, afterCompanyScore, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);


                Assert.AreEqual(afterCompanyScore.AutoRank, 3);//MD
                //string str = GetDnBXml(shanyScorePointsResult);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }

        }
     
        

        #endregion SetGradeAndPoints
    }
}
