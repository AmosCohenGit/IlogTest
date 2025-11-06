using System;
using System.Text;
using System.Collections.Generic;
using System.Linq;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.Core.Security;
using DnB.Shany.Core.BusinessEntities;
using DnB.Shany.Core.BusinessEntities.QueryService;
using System.Security.Principal;
using System.Threading;
using DnB.Shany.QueueManager.BusinessEntities;
using System.Data.Objects.DataClasses;
using DnB.Shany.BusinessRules.Logic;
using DnB.Shany.BusinessRules.Entities;
using DnB.Shany.Data.Extentions;
using DnB.Shany.Core.BusinessLogic;
using DnB.Shany.Import.BusinessEntities;
using DnB.Shany.Core.BusinessEntities.Matcher;
using DnB.Shany.Core.Metadata;

namespace TestProjectRules
{
    /// <summary>
    /// Test Class for Eshkol
    /// </summary>
    [TestClass]
    public class UnitTestEshkol
    {
        public UnitTestEshkol()
        {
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

        [TestMethod, Owner("Ran")]
        public void testPolicy()
        {
            try
            {
                RulesWrapper rulesWrapper = new RulesWrapper();
                //Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
                Dictionary<Type, EntityObject> RelatedEntities = null;
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                string useCaseKey = "Policy";
                string folder = "Eshkol";
                string assembly = "DnB.Shany.BusinessRules.RulesEshkol";

                //Guid guidID = new Guid("BAD21A1A-9399-495A-8EDA-1248047677E7");
                //Company before = new Company();
                //before.ID = guidID;
                //before.Name = "Test";

                City newCity = new City();
                newCity.ID = new Guid("E293CEE0-1A2C-4EBF-A068-C422E3351ADD");

                City NewCity2 = new City();
                NewCity2.ID = new Guid("C33803EE-A23C-4DE3-BF0E-0074E83B659B");

                Project before = new Project();

                before.ProjectPhase = "1";
                before.ProjectName = "2";
                before.City = newCity;
                before.ProjectLocation = "gaza";
                before.StructureType = "1";
                before.Buildings = 2;
                before.SquareMeter = 2;
                before.Stories = 1;
                before.ResidentialUnits = 1;
                
                Project after = new Project();
                after.ProjectPhase = "1";
                after.ProjectName = "2";
                after.City = null;
                
                after.ProjectLocation = "gaza";
                after.StructureType = "1";
                after.Buildings = 2;
                after.SquareMeter = 2;
                after.Stories = 1;
                after.ResidentialUnits = null;

                SourceRecord mySourceRec = new SourceRecord();

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, before, after, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(Boolean.Parse("True"), before.ValueChanged);                
            }                        
            catch(Exception ex)
            {
                string msg = ex.Message;
            }
        }

        [TestMethod, Owner("Ran")]
        public void testCompanyProject()
        {
            try
            {
                RulesWrapper rulesWrapper = new RulesWrapper();
                //Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
                Dictionary<Type, EntityObject> RelatedEntities = null;
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                string useCaseKey = "CompanyProject";
                string folder = "Eshkol";
                string assembly = "DnB.Shany.BusinessRules.RulesEshkol";

                Guid guidID = new Guid("BAD21A1A-9399-495A-8EDA-1248047677E7");
                Company company = new Company();
                company.ID = guidID;
                company.Name = "Test";

                CompanyProjectRelationship before = new CompanyProjectRelationship();
                
                CompanyProjectRelationship after = new CompanyProjectRelationship();
                after.Company = company;
                after.ClassificationsCount = 1;

                ShanyMatcherResult myMatcher = new ShanyMatcherResult();
                myMatcher.Entity = company;
                myMatcher.IdentificationPercentage = 100;
                //myMatcher.IdentificationPercentage = 0;

                //ShanyMatcherResult myMatcher = null;
                //CompanyMatcherResult myMatcher = null;

                SourceRecord myrecord = new SourceRecord();
                myrecord.Status = 1;

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;

                //rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, before, after, RelatedEntities,myMatcher,myrecord, ref newsItemCreationParameters, ref tempQueueRecord);
                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder,assembly, null, after, RelatedEntities, myMatcher, myrecord, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual("InfoNewProjectSingle", newsItemCreationParameters.NewsItemTemplateName); 
                //Assert.AreEqual("InfoNewProjectMulti", newsItemCreationParameters.NewsItemTemplateName);
                //Assert.AreEqual("BusinessInformation", tempQueueRecord.Queue.Name);
                Assert.AreEqual("EshkolQueue", tempQueueRecord.Queue.Name);
            }
            catch (Exception ex)
            {
                string msg = ex.Message;
            }
        }

        [TestMethod, Owner("Ran")]
        public void testCheckClassification()
        {
            try
            {
                RulesWrapper rulesWrapper = new RulesWrapper();
                //Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
                Dictionary<Type, EntityObject> RelatedEntities = null;
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                string useCaseKey = "CheckClassification";
                string folder = "Eshkol";
                string assembly = "DnB.Shany.BusinessRules.RulesEshkol";

                Guid guidID = new Guid("BAD21A1A-9399-495A-8EDA-1248047677E7");
                Company company = new Company();
                company.ID = guidID;
                company.Name = "Test";

                CompanyProjectRelationship before = new CompanyProjectRelationship();
                before.ClassificationsCount = 2;
                CompanyProjectRelationship after = new CompanyProjectRelationship();

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = company;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder,assembly, before, after, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                //Assert.AreEqual("אגודה בפרוק", before.Aguda_Status);
                Assert.AreEqual("InfoSubtractMulti", newsItemCreationParameters.NewsItemTemplateName);
            }
            catch (Exception ex)
            {
                string msg = ex.Message;
            }
        }
    }
}
