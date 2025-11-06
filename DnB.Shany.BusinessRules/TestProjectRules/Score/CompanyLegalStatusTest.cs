using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.BusinessRules.Logic;
using System.Data.Objects.DataClasses;
using DnB.Shany.QueueManager.BusinessEntities;
using DnB.Shany.BusinessRules.Entities;

namespace TestProjectRules
{

    [TestClass]
    public class CompanyLegalStatusTest
    {
        public CompanyLegalStatusTest()
        {

        }
        private TestContext testContextInstance;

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
        public void CompanyLegalStatusUnitTest()
        {
            try
            {
                RulesWrapper rulesWrapper = new RulesWrapper();
                string useKaseKey = "CompanyLegalStatus";
                string folder = "CompanyLegalStatus";
                string assembly = "DnB.Shany.BusinessRules.Score.RulesBase";

                Company company = new Company();
                CompanyManagement companyManagement = new CompanyManagement();
                Sic sic = new Sic();
                CompanyScoreStatistics companyScoreStatistics = new CompanyScoreStatistics();

                Dictionary<Type, EntityObject> relatedEntities = new Dictionary<Type, EntityObject>();
                relatedEntities.Add(typeof(Company), company);
                relatedEntities.Add(typeof(CompanyManagement), companyManagement);
                relatedEntities.Add(typeof(Sic), sic);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);
                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();


                company.IsScoreRelevant = null;
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, companyScoreStatistics, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(companyScoreStatistics.CompanyLegalStatus, (int)CompanyScoreStatistics_PickListField.CompanyLegalStatus.StandardReference);

                company.IsScoreRelevant = false;
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, companyScoreStatistics, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(companyScoreStatistics.CompanyLegalStatus, (int)CompanyScoreStatistics_PickListField.CompanyLegalStatus.NotRelevant);

                company.IsScoreRelevant = true;
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, companyScoreStatistics, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(companyScoreStatistics.CompanyLegalStatus, (int)CompanyScoreStatistics_PickListField.CompanyLegalStatus.StandardReference);


                company.IsScoreRelevant = null;
                sic.IsScoreRelevant = null;
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, companyScoreStatistics, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(companyScoreStatistics.CompanyLegalStatus, (int)CompanyScoreStatistics_PickListField.CompanyLegalStatus.StandardReference);

                company.IsScoreRelevant = null;
                sic.IsScoreRelevant = false;
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, companyScoreStatistics, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(companyScoreStatistics.CompanyLegalStatus, (int)CompanyScoreStatistics_PickListField.CompanyLegalStatus.SicNotRelevant);

                company.IsScoreRelevant = null;
                sic.IsScoreRelevant = true;
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, companyScoreStatistics, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(companyScoreStatistics.CompanyLegalStatus, (int)CompanyScoreStatistics_PickListField.CompanyLegalStatus.StandardReference);




                relatedEntities.Remove(typeof(Sic));
                sic.IsScoreRelevant = false;
                relatedEntities.Add(typeof(Sic), sic);

                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, companyScoreStatistics, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(companyScoreStatistics.CompanyLegalStatus, (int)CompanyScoreStatistics_PickListField.CompanyLegalStatus.SicNotRelevant);


                relatedEntities.Remove(typeof(Sic));
                sic.IsScoreRelevant = true;
                relatedEntities.Add(typeof(Sic), sic);

                relatedEntities.Remove(typeof(Company));
                company.IsAstrategic = false;
                relatedEntities.Add(typeof(Company), company);

                relatedEntities.Remove(typeof(CompanyManagement));
                companyManagement.CompanySize = 3;
                relatedEntities.Add(typeof(CompanyManagement), companyManagement);
                
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, companyScoreStatistics, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                
                Assert.AreEqual(companyScoreStatistics.CompanyLegalStatus, (int)CompanyScoreStatistics_PickListField.CompanyLegalStatus.BigCompany);

                relatedEntities.Remove(typeof(Sic));
                sic.IsScoreRelevant = true;
                relatedEntities.Add(typeof(Sic), sic);

                relatedEntities.Remove(typeof(Company));
                company.IsAstrategic = true;
                relatedEntities.Add(typeof(Company), company);

                relatedEntities.Remove(typeof(CompanyManagement));
                companyManagement.CompanySize = 2;
                relatedEntities.Add(typeof(CompanyManagement), companyManagement);
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, companyScoreStatistics, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                
                Assert.AreEqual(companyScoreStatistics.CompanyLegalStatus, (int)CompanyScoreStatistics_PickListField.CompanyLegalStatus.Astrategic);


                company.IsScoreRelevant = false;
                company.IsAstrategic = true;
                companyManagement.CompanySize = 1;
                sic.IsScoreRelevant = true;
                rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, assembly, null, companyScoreStatistics, relatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(companyScoreStatistics.CompanyLegalStatus, (int)CompanyScoreStatistics_PickListField.CompanyLegalStatus.Astrategic);





                
            }
            catch (Exception ex)
            {

                throw;
            }
           
        }
    }
}
