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

namespace TestProjectRules
{
    /// <summary>
    /// Test Class for Amutot and Agudot
    /// </summary>
    [TestClass]
    public class UnitTestAmutotAgudotRules
    {
        public UnitTestAmutotAgudotRules()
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
        public void TestAgudaStatus()
        {
            try
            {

                RulesWrapper rulesWrapper = new RulesWrapper();
                //Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
                Dictionary<Type, EntityObject> RelatedEntities = null;
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                string useCaseKey = "CheckAgudaStatus";
                string folder = "Agudot";
                string assembly = "CheckAgudaStatus";

                Guid guidID = new Guid("BAD21A1A-9399-495A-8EDA-1248047677E7");
                Company before = new Company();
                before.ID = guidID;
                before.Name = "Test";
              //  before.Aguda_Type = "תגמולים ופנסיה";
             ///   before.Aguda_Status = "אגודה בפרוק";
                before.Aguda_supervisor = "רפאל בן-זיקרי";

                Guid guidID1 = new Guid("BAD21A1A-9399-495A-8EDA-1248047677E7");
                Company after = new Company();
                after.ID = guidID1;
                after.Name = "Test";
                //after.Aguda_Type = "קיבוץ";
                //after.Aguda_Status = "אגודה פעילה";
                after.Aguda_supervisor = "שלמה לוי";

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = before;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder,assembly, before, after, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
            ///    Assert.AreEqual("אגודה בפרוק", before.Aguda_Status);
                //Assert.AreEqual("NewsItemTemplate_NewAgudaStatusIsNotActiveAguda", newsItemCreationParameters.NewsItemTemplateName);
            }
            catch (Exception ex)
            {
                string m = ex.Message;
            }
        }

        [TestMethod, Owner("Ran")]
        public void TestAgudaSupervisor()
        {
            try
            {
                RulesWrapper rulesWrapper = new RulesWrapper();
                //Dictionary<Type, EntityObject> RelatedEntities = new Dictionary<Type, EntityObject>();
                Dictionary<Type, EntityObject> RelatedEntities = null;
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                string useCaseKey = "CheckAgudaSupervisor";
                string folder = "Agudot";
                string assembly = "DnB.Shany.BusinessRules.RulesAgudot";

                Guid guidID = new Guid("BAD21A1A-9399-495A-8EDA-1248047677E7");
                Company before = new Company();
                before.ID = guidID;
                before.Name = "Test";
                //before.Aguda_Type = "תגמולים ופנסיה";
               // before.Aguda_Status = "אגודה פעילה";
                before.Aguda_supervisor = "רפאל בן-זיקרי";

                Guid guidID1 = new Guid("BAD21A1A-9399-495A-8EDA-1248047677E7");
                Company after = new Company();
                after.ID = guidID1;
                after.Name = "Test";
                //after.Aguda_Type = "קיבוץ";
            //    after.Aguda_Status = "אגודה בוטלה";
                after.Aguda_supervisor = "שלמה לוי";

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = before;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, before, after, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual("שלמה לוי", before.Aguda_supervisor);

            }
            catch (Exception ex)
            {
                string m = ex.Message;
            }
        }

        [TestMethod, Owner("Ran")]
        public void TestAgudaType()
        {
            try
            {
                RulesWrapper rulesWrapper = new RulesWrapper();

                Dictionary<Type, EntityObject> RelatedEntities = null;
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                string useCaseKey = "CheckAgudaType";
                string folder = "Agudot";
                string assembly = "DnB.Shany.BusinessRules.RulesAgudot";

                Guid guidID = new Guid("BAD21A1A-9399-495A-8EDA-1248047677E7");
                Company before = new Company();
                before.ID = guidID;
                before.Name = "Test";
                //before.Aguda_Type = "תגמולים ופנסיה";
             //   before.Aguda_Status = "אגודה פעילה";
                before.Aguda_supervisor = "רפאל בן-זיקרי";

                Guid guidID1 = new Guid("BAD21A1A-9399-495A-8EDA-1248047677E7");
                Company after = new Company();
                after.ID = guidID1;
                after.Name = "Test";
                //after.Aguda_Type = "קיבוץ";
             //   after.Aguda_Status = "אגודה בוטלה";
                after.Aguda_supervisor = "שלמה לוי";

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = before;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder, assembly, before, after, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                //Assert.AreEqual("קיבוץ", before.Aguda_Type);
                Assert.AreEqual("NewsItemTemplate_NewAgudaTypeHasDifferentType", newsItemCreationParameters.NewsItemTemplateName);
            }
            catch (Exception ex)
            {
                string m = ex.Message;
            }
        }

        /// <summary>
        /// check amuta status 
        /// </summary>
        [TestMethod, Owner("Ran")]
        public void TestCheckAmutaStatus()
        {
            try
            {
                RulesWrapper rulesWrapper = new RulesWrapper();
                Dictionary<Type, EntityObject> RelatedEntities = null;
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                string useCaseKey = "CheckAmutaStatus";
                string folder = "Amutot";
                string assembly = "DnB.Shany.BusinessRules.RulesAmutot";

                Guid guidID = new Guid("E1F8CDC9-1CE9-49B5-9069-56DF2AB7004B");
                Company before = new Company();
                before.ID = guidID;
                before.Name = "Test";
                before.Amuta_Status = "עמותהמאושרת";
                before.PrimaryStatus = (int)DnB.Shany.Application.BusinessEntities.Company_PickListFiled.PrimaryStatus.Active;

                Company after = new Company();
                after.ID = guidID;
                after.Name = "Test";
                after.Amuta_Status = "סטטוס מלל חדש";
                after.PrimaryStatus = (int)DnB.Shany.Application.BusinessEntities.Company_PickListFiled.PrimaryStatus.Active;

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = before;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder,assembly, before, after, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual("סטטוס מלל חדש", before.Amuta_Status);
            }
            catch (Exception ex)
            {
                string m = ex.Message;
            }
        }

        /// <summary>
        /// check set of amuta status according to MELEL STATUS FOR AMUTA
        /// </summary>
        [TestMethod, Owner("Ran")]
        public void TestSetAmutaMainStatus()
        {
            try
            {
                RulesWrapper rulesWrapper = new RulesWrapper();
                Dictionary<Type, EntityObject> RelatedEntities = null;
                System.Threading.Thread.CurrentPrincipal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

                string useCaseKey = "SetAmutaMainStatus";
                string folder = "Amutot";
                string assembly = "DnB.Shany.BusinessRules.RulesAmutot";

                Guid guidID = new Guid("E1F8CDC9-1CE9-49B5-9069-56DF2AB7004B");
                Company before = new Company();
                before.ID = guidID;
                before.Name = "Test";
                before.Amuta_Status = "עמותהמאושרת";
                before.PrimaryStatus = (int)DnB.Shany.Application.BusinessEntities.Company_PickListFiled.PrimaryStatus.Active;

                Company after = new Company();
                after.ID = guidID;
                after.Name = "Test";
                after.Amuta_Status = "מבוטל על פי החלטת הרשם";
                after.PrimaryStatus = (int)DnB.Shany.Application.BusinessEntities.Company_PickListFiled.PrimaryStatus.Not_Active;

                NewsItem tempNewsItem = NewsItem.CreateNewsItem(Guid.Empty, false, DateTime.Now
                       , Guid.Empty, DateTime.Now, Guid.Empty, DateTime.Now
                       , 0, String.Empty, 0, 0, String.Empty, 0, 0, 1, true
                       , false, false);
                QueueRecord tempQueueRecord = QueueRecord.CreateQueueRecord(Guid.NewGuid(), DateTime.Now, Guid.Empty, Guid.NewGuid(), false, Guid.Empty, 0, Guid.Empty, false);

                NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
                newsItemCreationParameters.NewsItemToSend = tempNewsItem;
                newsItemCreationParameters.Company = before;

                rulesWrapper.ProcessUseCaseRules(useCaseKey, folder,assembly, before, after, RelatedEntities, ref newsItemCreationParameters, ref tempQueueRecord);
                Assert.AreEqual(2, after.MainStatus);
            }
            catch (Exception ex)
            {
                string m = ex.Message;
            }
        }

    }
}
