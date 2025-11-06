using System;
using System.Text;
using System.Collections.Generic;
using System.Linq;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using System.Security.Principal;
using DnB.Shany.BusinessRules.Logic;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.BusinessRules.Entities;
using System.Data.Objects.DataClasses;
using System.Threading;

namespace TestProjectRules.Score.ScoreCalculating
{
   
    /// <summary>
    /// Summary description for SpecialGradeConditionsTests
    /// </summary>
    [TestClass]
    public class SpecialGradeConditionsTests
    {     
        #region Ctor
        public SpecialGradeConditionsTests()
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

        public CompanyScore companyScoreAfter { get; set; }

        [TestMethod, Owner("Adi")]
        public void GradeConditions_NoEmp_Test()
        {
            Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            #region RoleFlow
            RulesWrapper rulesWrapper = new RulesWrapper();
            string useKaseKey = "SpecialGradeConditions";
            string folder = "SpecialGradeConditions";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            //==================Company====================//
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 2;
            //==================Company====================//

            //==================CompanyScore====================//
            companyScoreAfter = null;
            companyScoreAfter = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScoreAfter.Company = company;
            //companyScoreAfter.LimitedAccountsCount = 0;
            //companyScoreAfter.SevereLimitationCount = 0;
            //companyScoreAfter.ReturnCheckCount = 0;
            //companyScoreAfter.CompanySeniority = 2;
            //companyScoreAfter.AutoRank = 5;
            //companyScoreAfter.Sic8IsScoreRelevant = true;
            //companyScoreAfter.DynamicGradeApproval = 2;
            //companyScoreAfter.DnBRank = 6;
            companyScoreAfter.Grade = 90;

            CompanyScore companyScoreBefore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg0",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);
            companyScoreBefore.DnBRank = 6;
            companyScoreBefore.Company = company;
            companyScoreBefore.IsInPendingQueue = true;
            //==================CompanyScore====================//


            //==================CompanyScoreStatistics====================//
            Random r = new Random();

            CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" + r.Next().ToString(),
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);

            companyScoreStatistics.CompanyLegalStatus = 6;
            companyScoreStatistics.Sic8IsScoreRelevant = true;
            companyScoreStatistics.CurrentEmployeeAmount = 0;
            companyScoreStatistics.AvarageGradeForSic = 45;
            //==================CompanyScoreStatistics====================//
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
                //relatedEntities.Add(typeof(CompanyScore), companyScore);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);
                //relatedEntities.Add(typeof(EmployeesStatistics), employeesStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScoreAfter, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);

                Assert.AreEqual(companyScoreAfter.Grade, 50);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }
        }

        [TestMethod, Owner("Adi")]
        public void GradeConditions_NoCompanyBankAccount_Test()
        {
            Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            #region RoleFlow
            RulesWrapper rulesWrapper = new RulesWrapper();
            string useKaseKey = "SpecialGradeConditions";
            string folder = "SpecialGradeConditions";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            //==================Company====================//
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 2;
            //==================Company====================//

            //==================CompanyScore====================//
            companyScoreAfter = null;
            companyScoreAfter = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScoreAfter.Company = company;
            //companyScoreAfter.LimitedAccountsCount = 0;
            //companyScoreAfter.SevereLimitationCount = 0;
            //companyScoreAfter.ReturnCheckCount = 0;
            //companyScoreAfter.CompanySeniority = 2;
            //companyScoreAfter.AutoRank = 5;
            //companyScoreAfter.Sic8IsScoreRelevant = true;
            //companyScoreAfter.DynamicGradeApproval = 2;
            //companyScoreAfter.DnBRank = 6;
            companyScoreAfter.Grade = 90;

            CompanyScore companyScoreBefore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg0",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);
            companyScoreBefore.DnBRank = 6;
            companyScoreBefore.Company = company;
            companyScoreBefore.IsInPendingQueue = true;
            //==================CompanyScore====================//


            //==================CompanyScoreStatistics====================//
            Random r = new Random();

            CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" + r.Next().ToString(),
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);

            companyScoreStatistics.CompanyLegalStatus = 6;
            companyScoreStatistics.Sic8IsScoreRelevant = true;
            companyScoreStatistics.CurrentEmployeeAmount = 0;
            companyScoreStatistics.AvarageGradeForSic = 45;
            companyScoreStatistics.CompanyBankAccountExistsCount = 0;
            //==================CompanyScoreStatistics====================//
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
                //relatedEntities.Add(typeof(CompanyScore), companyScore);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);
                //relatedEntities.Add(typeof(EmployeesStatistics), employeesStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScoreAfter, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);

                Assert.AreEqual(companyScoreAfter.Grade, 49);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }
        }

        [TestMethod, Owner("Adi")]
        public void GradeConditions_NoSupplierReports_Test()
        {
            Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            #region RoleFlow
            RulesWrapper rulesWrapper = new RulesWrapper();
            string useKaseKey = "SpecialGradeConditions";
            string folder = "SpecialGradeConditions";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            //==================Company====================//
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 2;
            //==================Company====================//

            //==================CompanyScore====================//
            companyScoreAfter = null;
            companyScoreAfter = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScoreAfter.Company = company;
            //companyScoreAfter.LimitedAccountsCount = 0;
            //companyScoreAfter.SevereLimitationCount = 0;
            //companyScoreAfter.ReturnCheckCount = 0;
            //companyScoreAfter.CompanySeniority = 2;
            //companyScoreAfter.AutoRank = 5;
            //companyScoreAfter.Sic8IsScoreRelevant = true;
            //companyScoreAfter.DynamicGradeApproval = 2;
            //companyScoreAfter.DnBRank = 6;
            companyScoreAfter.Grade = 90;

            CompanyScore companyScoreBefore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg0",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);
            companyScoreBefore.DnBRank = 6;
            companyScoreBefore.Company = company;
            companyScoreBefore.IsInPendingQueue = true;
            //==================CompanyScore====================//


            //==================CompanyScoreStatistics====================//
            Random r = new Random();

            CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" + r.Next().ToString(),
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);

            companyScoreStatistics.CompanyLegalStatus = 6;
            companyScoreStatistics.Sic8IsScoreRelevant = true;
            //companyScoreStatistics.CurrentEmployeeAmount = 0;
            companyScoreStatistics.AvarageGradeForSic = 45;
            //companyScoreStatistics.CompanyBankAccountExistsCount = 0;
            companyScoreStatistics.SupplierReportsCount = 0;
            companyScoreStatistics.NewsItemEssentialTypeNeg2YearsCount = 9;
            //==================CompanyScoreStatistics====================//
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
                //relatedEntities.Add(typeof(CompanyScore), companyScore);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);
                //relatedEntities.Add(typeof(EmployeesStatistics), employeesStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScoreAfter, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);

                Assert.AreEqual(companyScoreAfter.Grade, 50);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }
        }

        [TestMethod, Owner("Adi")]
        public void GradeConditions_NoTurnover_Test()
        {
            Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            #region RoleFlow
            RulesWrapper rulesWrapper = new RulesWrapper();
            string useKaseKey = "SpecialGradeConditions";
            string folder = "SpecialGradeConditions";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            //==================Company====================//
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 2;
            //==================Company====================//

            //==================CompanyScore====================//
            companyScoreAfter = null;
            companyScoreAfter = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScoreAfter.Company = company;
            //companyScoreAfter.LimitedAccountsCount = 0;
            //companyScoreAfter.SevereLimitationCount = 0;
            //companyScoreAfter.ReturnCheckCount = 0;
            //companyScoreAfter.CompanySeniority = 2;
            //companyScoreAfter.AutoRank = 5;
            //companyScoreAfter.Sic8IsScoreRelevant = true;
            //companyScoreAfter.DynamicGradeApproval = 2;
            //companyScoreAfter.DnBRank = 6;
            companyScoreAfter.Grade = 90;

            CompanyScore companyScoreBefore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg0",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);
            companyScoreBefore.DnBRank = 6;
            companyScoreBefore.Company = company;
            companyScoreBefore.IsInPendingQueue = true;
            //==================CompanyScore====================//


            //==================CompanyScoreStatistics====================//
            Random r = new Random();

            CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" + r.Next().ToString(),
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);

            companyScoreStatistics.CompanyLegalStatus = 6;
            companyScoreStatistics.Sic8IsScoreRelevant = true;
            //companyScoreStatistics.CurrentEmployeeAmount = 0;
            //companyScoreStatistics.AvarageGradeForSic = 45;
            //companyScoreStatistics.CompanyBankAccountExistsCount = 0;
            companyScoreStatistics.TurnoverCount = 0;
            //==================CompanyScoreStatistics====================//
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
                //relatedEntities.Add(typeof(CompanyScore), companyScore);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);
                //relatedEntities.Add(typeof(EmployeesStatistics), employeesStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScoreAfter, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);

                Assert.AreEqual(companyScoreAfter.Grade, 62);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }
        }

        [TestMethod, Owner("Adi")]
        public void GradeConditions_NoEquityTotal_Test()
        {
            Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            #region RoleFlow
            RulesWrapper rulesWrapper = new RulesWrapper();
            string useKaseKey = "SpecialGradeConditions";
            string folder = "SpecialGradeConditions";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            //==================Company====================//
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 2;
            //==================Company====================//

            //==================CompanyScore====================//
            companyScoreAfter = null;
            companyScoreAfter = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScoreAfter.Company = company;
            //companyScoreAfter.LimitedAccountsCount = 0;
            //companyScoreAfter.SevereLimitationCount = 0;
            //companyScoreAfter.ReturnCheckCount = 0;
            //companyScoreAfter.CompanySeniority = 2;
            //companyScoreAfter.AutoRank = 5;
            //companyScoreAfter.Sic8IsScoreRelevant = true;
            //companyScoreAfter.DynamicGradeApproval = 2;
            //companyScoreAfter.DnBRank = 6;
            companyScoreAfter.Grade = 90;

            CompanyScore companyScoreBefore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg0",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);
            companyScoreBefore.DnBRank = 6;
            companyScoreBefore.Company = company;
            companyScoreBefore.IsInPendingQueue = true;
            //==================CompanyScore====================//


            //==================CompanyScoreStatistics====================//
            Random r = new Random();

            CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" + r.Next().ToString(),
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);

            companyScoreStatistics.CompanyLegalStatus = 6;
            companyScoreStatistics.Sic8IsScoreRelevant = true;
            //companyScoreStatistics.CurrentEmployeeAmount = 0;
            //companyScoreStatistics.AvarageGradeForSic = 45;
            //companyScoreStatistics.CompanyBankAccountExistsCount = 0;
            companyScoreStatistics.EquityTotal = -1;
            //==================CompanyScoreStatistics====================//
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
                //relatedEntities.Add(typeof(CompanyScore), companyScore);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);
                //relatedEntities.Add(typeof(EmployeesStatistics), employeesStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScoreAfter, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);

                Assert.AreEqual(companyScoreAfter.Grade, 52);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }
        }

        [TestMethod, Owner("Adi")]
        public void GradeConditions_NoHonHozer_Test()
        {
            Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            #region RoleFlow
            RulesWrapper rulesWrapper = new RulesWrapper();
            string useKaseKey = "SpecialGradeConditions";
            string folder = "SpecialGradeConditions";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            //==================Company====================//
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 2;
            //==================Company====================//

            //==================CompanyScore====================//
            companyScoreAfter = null;
            companyScoreAfter = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScoreAfter.Company = company;
            //companyScoreAfter.LimitedAccountsCount = 0;
            //companyScoreAfter.SevereLimitationCount = 0;
            //companyScoreAfter.ReturnCheckCount = 0;
            //companyScoreAfter.CompanySeniority = 2;
            //companyScoreAfter.AutoRank = 5;
            //companyScoreAfter.Sic8IsScoreRelevant = true;
            //companyScoreAfter.DynamicGradeApproval = 2;
            //companyScoreAfter.DnBRank = 6;
            companyScoreAfter.Grade = 90;

            CompanyScore companyScoreBefore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg0",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);
            companyScoreBefore.DnBRank = 6;
            companyScoreBefore.Company = company;
            companyScoreBefore.IsInPendingQueue = true;
            //==================CompanyScore====================//


            //==================CompanyScoreStatistics====================//
            Random r = new Random();

            CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" + r.Next().ToString(),
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);

            companyScoreStatistics.CompanyLegalStatus = 6;
            companyScoreStatistics.Sic8IsScoreRelevant = true;
            //companyScoreStatistics.CurrentEmployeeAmount = 0;
            //companyScoreStatistics.AvarageGradeForSic = 45;
            //companyScoreStatistics.CompanyBankAccountExistsCount = 0;
            companyScoreStatistics.Hon_Hozer = -100;
            //==================CompanyScoreStatistics====================//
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
                //relatedEntities.Add(typeof(CompanyScore), companyScore);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);
                //relatedEntities.Add(typeof(EmployeesStatistics), employeesStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScoreAfter, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);

                Assert.AreEqual(companyScoreAfter.Grade, 60);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }
        }

        [TestMethod, Owner("Adi")]
        public void GradeConditions_NewsItemEssentialTypeNeg_Test()
        {
            Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            #region RoleFlow
            RulesWrapper rulesWrapper = new RulesWrapper();
            string useKaseKey = "SpecialGradeConditions";
            string folder = "SpecialGradeConditions";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            //==================Company====================//
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 2;
            //==================Company====================//

            //==================CompanyScore====================//
            companyScoreAfter = null;
            companyScoreAfter = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScoreAfter.Company = company;
            //companyScoreAfter.LimitedAccountsCount = 0;
            //companyScoreAfter.SevereLimitationCount = 0;
            //companyScoreAfter.ReturnCheckCount = 0;
            //companyScoreAfter.CompanySeniority = 2;
            //companyScoreAfter.AutoRank = 5;
            //companyScoreAfter.Sic8IsScoreRelevant = true;
            //companyScoreAfter.DynamicGradeApproval = 2;
            //companyScoreAfter.DnBRank = 6;
            companyScoreAfter.Grade = 90;

            CompanyScore companyScoreBefore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg0",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);
            companyScoreBefore.DnBRank = 6;
            companyScoreBefore.Company = company;
            companyScoreBefore.IsInPendingQueue = true;
            //==================CompanyScore====================//


            //==================CompanyScoreStatistics====================//
            Random r = new Random();

            CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" + r.Next().ToString(),
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);

            companyScoreStatistics.CompanyLegalStatus = 6;
            companyScoreStatistics.Sic8IsScoreRelevant = true;
            //companyScoreStatistics.CurrentEmployeeAmount = 0;
            //companyScoreStatistics.AvarageGradeForSic = 45;
            //companyScoreStatistics.CompanyBankAccountExistsCount = 0;
            companyScoreStatistics.NewsItemEssentialTypeNeg2YearsCount = 13;
            companyScoreStatistics.NewsItemEssentialTypePos2YearsCount = 0;
            //==================CompanyScoreStatistics====================//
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
                //relatedEntities.Add(typeof(CompanyScore), companyScore);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);
                //relatedEntities.Add(typeof(EmployeesStatistics), employeesStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScoreAfter, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);

                Assert.AreEqual(companyScoreAfter.Grade, 52);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }
        }

        [TestMethod, Owner("Adi")]
        public void GradeConditions_NewsItemEssentialTypePos_Test()
        {
            Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            #region RoleFlow
            RulesWrapper rulesWrapper = new RulesWrapper();
            string useKaseKey = "SpecialGradeConditions";
            string folder = "SpecialGradeConditions";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            //==================Company====================//
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 2;
            //==================Company====================//

            //==================CompanyScore====================//
            companyScoreAfter = null;
            companyScoreAfter = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScoreAfter.Company = company;
            //companyScoreAfter.LimitedAccountsCount = 0;
            //companyScoreAfter.SevereLimitationCount = 0;
            //companyScoreAfter.ReturnCheckCount = 0;
            //companyScoreAfter.CompanySeniority = 2;
            //companyScoreAfter.AutoRank = 5;
            //companyScoreAfter.Sic8IsScoreRelevant = true;
            //companyScoreAfter.DynamicGradeApproval = 2;
            //companyScoreAfter.DnBRank = 6;
            companyScoreAfter.Grade = 20;

            CompanyScore companyScoreBefore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg0",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);
            companyScoreBefore.DnBRank = 6;
            companyScoreBefore.Company = company;
            companyScoreBefore.IsInPendingQueue = true;
            //==================CompanyScore====================//


            //==================CompanyScoreStatistics====================//
            Random r = new Random();

            CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" + r.Next().ToString(),
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);

            companyScoreStatistics.CompanyLegalStatus = 6;
            companyScoreStatistics.Sic8IsScoreRelevant = true;
            //companyScoreStatistics.CurrentEmployeeAmount = 0;
            companyScoreStatistics.AvarageGradeForSic = 45;
            //companyScoreStatistics.CompanyBankAccountExistsCount = 0;
            companyScoreStatistics.NewsItemEssentialTypeNeg2YearsCount = 0;
            companyScoreStatistics.NewsItemEssentialTypePos2YearsCount = 15;
            //==================CompanyScoreStatistics====================//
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
                //relatedEntities.Add(typeof(CompanyScore), companyScore);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);
                //relatedEntities.Add(typeof(EmployeesStatistics), employeesStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScoreAfter, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);

                Assert.AreEqual(companyScoreAfter.Grade, 47);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }
        }

        [TestMethod, Owner("Adi")]
        public void GradeConditions_SpecialGradeConditions_Test()
        {
            Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            #region RoleFlow
            RulesWrapper rulesWrapper = new RulesWrapper();
            string useKaseKey = "SpecialGradeConditions";
            string folder = "SpecialGradeConditions";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            //==================Company====================//
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 2;
            //==================Company====================//

            //==================CompanyScore====================//
            companyScoreAfter = null;
            companyScoreAfter = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScoreAfter.Company = company;
            //companyScoreAfter.LimitedAccountsCount = 0;
            //companyScoreAfter.SevereLimitationCount = 0;
            //companyScoreAfter.ReturnCheckCount = 0;
            //companyScoreAfter.CompanySeniority = 2;
            //companyScoreAfter.AutoRank = 5;
            //companyScoreAfter.Sic8IsScoreRelevant = true;
            //companyScoreAfter.DynamicGradeApproval = 2;
            //companyScoreAfter.DnBRank = 6;
            companyScoreAfter.Grade = 70;

            CompanyScore companyScoreBefore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg0",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);
            companyScoreBefore.DnBRank = 6;
            companyScoreBefore.Company = company;
            companyScoreBefore.IsInPendingQueue = true;
            companyScoreBefore.Grade = 60;
            companyScoreBefore.DynamicGradeApproval = 3;
            companyScoreBefore.NewGradeDate = DateTime.Now.AddMonths(-1).AddDays(15);
            //==================CompanyScore====================//


            //==================CompanyScoreStatistics====================//
            Random r = new Random();

            CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" + r.Next().ToString(),
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);

            companyScoreStatistics.CompanyLegalStatus = 6;
            companyScoreStatistics.Sic8IsScoreRelevant = true;
            //==================CompanyScoreStatistics====================//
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
                //relatedEntities.Add(typeof(CompanyScore), companyScore);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);
                //relatedEntities.Add(typeof(EmployeesStatistics), employeesStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScoreAfter, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);

                Assert.AreEqual(companyScoreAfter.FinalGrade, 60);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }
        }

        [TestMethod, Owner("Adi")]
        public void GradeConditions_Mismus_Test()
        {
            Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            #region RoleFlow
            RulesWrapper rulesWrapper = new RulesWrapper();
            string useKaseKey = "SpecialGradeConditions";
            string folder = "SpecialGradeConditions";
            string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";
            #endregion

            #region Init Entities

            #region Entities
            //==================Company====================//
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Score Test";
            company.PrimaryStatus = (int)Company_PickListFiled.PrimaryStatus.Active;
            company.CompanyType = (int)Company_PickListFiled.CompanyType.Company;
            company.IsScoreRelevant = true;
            company.ScoreStatus = 2;
            //==================Company====================//

            //==================CompanyScore====================//
            companyScoreAfter = null;
            companyScoreAfter = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);

            companyScoreAfter.Company = company;
            //companyScoreAfter.LimitedAccountsCount = 0;
            //companyScoreAfter.SevereLimitationCount = 0;
            //companyScoreAfter.ReturnCheckCount = 0;
            //companyScoreAfter.CompanySeniority = 2;
            //companyScoreAfter.AutoRank = 5;
            //companyScoreAfter.Sic8IsScoreRelevant = true;
            //companyScoreAfter.DynamicGradeApproval = 2;
            //companyScoreAfter.DnBRank = 6;
            companyScoreAfter.Grade = 70;

            CompanyScore companyScoreBefore = CompanyScore.CreateCompanyScore(
                Guid.NewGuid(), false, "gg0",
                DateTime.Now, Guid.NewGuid(),
                DateTime.Now, Guid.NewGuid(), false);
            companyScoreBefore.DnBRank = 6;
            companyScoreBefore.Company = company;
            companyScoreBefore.IsInPendingQueue = true;
            companyScoreBefore.Grade = 60;
            companyScoreBefore.DynamicGradeApproval = 3;
            companyScoreBefore.NewGradeDate = DateTime.Now.AddMonths(-8);
            //==================CompanyScore====================//


            //==================CompanyScoreStatistics====================//
            Random r = new Random();

            CompanyScoreStatistics companyScoreStatistics = CompanyScoreStatistics.CreateCompanyScoreStatistics(
                Guid.NewGuid(), false, "css" + r.Next().ToString(),
                DateTime.Now, Guid.NewGuid(), DateTime.Now,
                Guid.NewGuid(), false, false, 0, 0,
                0, 0, 0, 0, 0, 0, 0, 0, 0,
                0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, DateTime.Now);

            companyScoreStatistics.CompanyLegalStatus = 6;
            companyScoreStatistics.Sic8IsScoreRelevant = true;
            //==================CompanyScoreStatistics====================//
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
                //relatedEntities.Add(typeof(CompanyScore), companyScore);
                relatedEntities.Add(typeof(CompanyScoreStatistics), companyScoreStatistics);
                //relatedEntities.Add(typeof(EmployeesStatistics), employeesStatistics);

                rulesWrapper.ProcessScoreRules(useKaseKey, folder, assembly, companyScoreBefore, companyScoreAfter, relatedEntities, ref shanyScorePointsResult, ref shanyScoreRatingCommentary, ref extraCalculationsResult, ref newsItemCreationParameters, ref tempQueueResults);

                Assert.AreEqual(companyScoreAfter.FinalGrade, 61);
            }
            catch (Exception ex)
            {
                Assert.Fail(ex.Message.ToString());
            }
        }
    }
}
