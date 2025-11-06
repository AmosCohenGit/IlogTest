using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Windows.Forms;
using ILOG.Rules;
using DnB.Shany.BusinessRules.Entities;
using System.Data.Objects.DataClasses;
using DnB.Shany.BusinessRules.Logic;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.QueueManager.BusinessEntities;

namespace DnB.Shany.BusinessRules.Tester
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            ContractorAmountLimitTest();
        }


        private void ContractorAmountLimitTest()
        {
            RulesWrapper rulesWrapper = new RulesWrapper();
            Company company = new Company();
            company.ID = Guid.NewGuid();
            company.Name = "Test";


            string useKaseKey = "ContractorAmountLimitRuleflow";
            string folder = "Contractor";
            

            ContractorClassificationAmountLimit beforAmountLimit = new ContractorClassificationAmountLimit();
            beforAmountLimit.ID = Guid.NewGuid();
            beforAmountLimit.Type =1;
            beforAmountLimit.Group = "א";
            beforAmountLimit.Amount = 5000;

             ContractorClassificationAmountLimit afterAmountLimit = new ContractorClassificationAmountLimit();
               afterAmountLimit.ID = Guid.NewGuid();
            afterAmountLimit.Type =3;
            afterAmountLimit.Group = "ב";
            afterAmountLimit.Amount = 8000;

            Dictionary<Type,EntityObject> relatedEntities = new Dictionary<Type,EntityObject>();
            NewsItemCreationParameters newsItemCreationParameters = new NewsItemCreationParameters();
            newsItemCreationParameters.Company = company;
            QueueRecord queueRecord = new QueueRecord();

            //rulesWrapper.ProcessUseCaseRules(useKaseKey, folder, beforAmountLimit, afterAmountLimit, relatedEntities, ref newsItemCreationParameters, ref queueRecord);

        }

        private void Check()
        {
            //label1.Text = string.Empty;
            ////Company c = new Company() { Amuta_Status = "a", Aguda_Name = "b", Name = "My Company a" };
            ////Company c1 = new Company() { Amuta_Status = "a", Aguda_Name = "b", Name = "My Company b" };

            //Customer c = new Customer() { Name = "xxx", Age = 5 };
            //Customer c1 = new Customer() { Name = "a1", Age = 59 };

            //RulesWrapper r = new RulesWrapper();
            //Dictionary<Type, EntityObject> rd = new Dictionary<Type, EntityObject>();
            //rd.Add(c.GetType(), c);
            
            //NewsItem newsItem = null;
            //QueueRecord record = null;

            //r.ProcessUseCaseRules("Ruleflow_Test"
            //    , "Test"
            //    , c, c1
            //    , rd
            //    , out newsItem, out record);

            //r.ProcessUseCaseRules("Ruleflow_Test2"
            //    , "Test"
            //    , c1
            //    , rd
            //   );


            //DnB.Shany.BusinessRules.ValidationLogic.RulesWrapper v = new DnB.Shany.BusinessRules.ValidationLogic.RulesWrapper();
           // bool b = v.IsValid("Ruleflow_Test", "Test", c1, rd);
           
        }
    }
}
