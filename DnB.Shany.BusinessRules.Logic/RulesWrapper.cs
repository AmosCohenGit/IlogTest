using System;
using System.Collections.Generic;
using System.Data.Objects.DataClasses;
using System.Reflection;
using DnB.Shany.QueueManager.BusinessEntities;
using ILOG.Rules;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.Common;
using DnB.Shany.BusinessRules.Entities;
using DnB.Shany.Core.BusinessEntities.Matcher;
using DnB.Shany.Core.BusinessEntities;
using DnB.Shany.Import.BusinessEntities;



namespace DnB.Shany.BusinessRules.Logic
{
    /// <summary>
    /// Rules logic
    /// </summary>
    [Serializable]
    public class RulesWrapper
    {
        #region Static
        /// <summary>
        /// instance of packages : key - assembly name ,value - ruleset object
        /// </summary>
        private static Dictionary<string, RuleSet> instanceDictionary = new Dictionary<string, RuleSet>();

        private static object _locker = new object();
        private static object _loaderLocker = new object();
        #endregion

        #region Private Parameters
        private const String SHANY_PACKAGE = "DnB.Shany.BusinessRules.Rules";
        private const string CLASS_NAME = "ShanyRules";
        private const string COMPANY_ENTITY_TYPE = "Company";
        private const string CONTACT_ENTITY_TYPE = "Contact";
        private const string BANK_ENTITY_TYPE = "Bank";
        private const string BANK_BRANCH_ENTITY_TYPE = "BankBranch";
        private const string CITY_ENTITY_TYPE = "City";
        #endregion Private Parameters

        #region Public Methodes
        /// <summary>
        ///  Process use case rule with news item, queue record, matcherResult and sourceRecord
        /// </summary>
        /// <param name="useCaseKey">the use case key to process (must be defined as ILOG Ruleflow</param>
        /// <param name="useCaseFolder"></param>
        /// <param name="beforeEntity">before entity</param>
        /// <param name="afterEntity">after entity</param>
        /// <param name="relatedEntities">related entities for the rule</param>
        /// <param name="matcherResult">matcherResult for the Identification Percentage</param>
        /// <param name="sourceRecord">sourceRecord for editing sourceRecord status</param>
        /// <param name="newsItemPrms">news item generated to send</param>
        /// <param name="record">queue record generated</param>
        //public void ProcessUseCaseRules(string useCaseKey
        //                               , string useCaseFolder
        //                               , EntityObject beforeEntity
        //                               , EntityObject afterEntity
        //                               , Dictionary<Type, EntityObject> relatedEntities
        //                               , ShanyMatcherResult matcherResult
        //                               , SourceRecord sourceRecord
        //                               , ref NewsItemCreationParameters newsItemPrms
        //                               , ref QueueRecord record)
        //{
        //    try
        //    {
        //        Logger.Log("Enter - DnB.Shany.BusinessRules.Logic.ProcessUseCase", 0, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

        //        //1. Check if the fields (useCaseKey, 
        //        //   beforeEntity, afterEntity) are not null
        //        if (useCaseKey.Trim().Length == 0)
        //        {
        //            Logger.Log(Errors.Error_6001008, 6001008, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
        //            throw new ShanyException(ErrorsFriendly.Error_6001008, ErrorsFriendly.Error_6001008);
        //        }

        //        //2. Create the rule engine, 
        //        //   load the rules and select the ruleflow.
        //        String strBusinessRulesPackage = SHANY_PACKAGE;
        //        if (useCaseFolder.Trim() != String.Empty)
        //            strBusinessRulesPackage = String.Format("{0}.{1}", strBusinessRulesPackage, useCaseFolder);

        //        //3. Set RuleEngine
        //        #region Init RuleEngine
        //        RuleEngine engine = new RuleEngine();
        //        engine.RuleSet = new ShanyRules();
        //        Ruleflow rFlow = engine.RuleSet.Ruleflows[strBusinessRulesPackage, useCaseKey];
        //        if (rFlow == null)
        //            throw new ApplicationException(string.Format("Rule flow {0} was not found", useCaseKey));

        //        engine.Ruleflow = rFlow;

        //        #region RaiseRuleEnginEvents
        //        engine.TaskStarted += new RuleflowEventHandler(engine_TaskStarted);
        //        engine.RuleflowStarted += new RuleflowEventHandler(engine_RuleflowStarted);
        //        engine.NoteWritten += new EventHandler<NoteEventArgs>(engine_NoteWritten);
        //        engine.RuleflowEnded += new RuleflowEventHandler(engine_RuleflowEnded);
        //        engine.TaskEnded += new RuleflowEventHandler(engine_TaskEnded);
        //        #endregion RaiseRuleEnginEvents
        //        #endregion Init RuleEngine

        //        //4. Set Parameter Value
        //        #region SetParameterValue
        //        engine.SetParameterValue("NewsItemCreationParameters", newsItemPrms);
        //        engine.SetParameterValue("QueueRecord", record);
        //        #endregion SetParameterValue

        //        //5. Check if the type of the beforeEntity 
        //        //   is equal to the type of the afterEntity
        //        //   and asset to ilog rule engine
        //        #region BeforeAfterEntity
        //        if (((beforeEntity != null && afterEntity != null) &&
        //             beforeEntity.GetType().Equals(afterEntity.GetType()))
        //            ||
        //            (beforeEntity != null && afterEntity == null)
        //            ||
        //            (beforeEntity == null && afterEntity != null)
        //            )
        //        {
        //            Object obj = GetPairClassType(beforeEntity, afterEntity);
        //            if (obj != null)
        //                engine.Assert(obj);
        //            else
        //            {
        //                Logger.Log(Errors.Error_6001010, 6001010, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
        //                throw new ShanyException(ErrorsFriendly.Error_6001010, ErrorsFriendly.Error_6001009);
        //            }

        //        }
        //        else if (beforeEntity == null && afterEntity == null)
        //        {
        //            //do nothing
        //        }
        //        else
        //        {
        //            Logger.Log(Errors.Error_6001009, 6001009, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
        //            throw new ShanyException(ErrorsFriendly.Error_6001009, ErrorsFriendly.Error_6001009);
        //        }
        //        #endregion BeforeAfterEntity


        //        //6. Check the type of the relatedEntitiy 
        //        //   and assert to ilog rule engine
        //        #region relatedEntitiy
        //        if (relatedEntities != null)
        //        {
        //            foreach (var Pair in relatedEntities)
        //            {
        //                if (Pair.Value != null)
        //                {
        //                    engine.Assert(Pair.Value);
        //                }
        //            }
        //        }
        //        #endregion relatedEntitiy

        //        //7. Check that sourceRecord exists 
        //        //   and assert to ilog rule engine
        //        #region sourceRecord
        //        if (sourceRecord != null)
        //        {
        //            engine.Assert(sourceRecord);
        //        }
        //        #endregion sourceRecord

        //        //8. Check that matcherResult exists 
        //        //   Convert the type of matcherResult to  
        //        //   matcherResult spesific type (for ex. CompanyMatcherResult)
        //        //   and assert to ilog rule engine
        //        //   matcherResult
        //        #region MatcherResult
        //        if (matcherResult != null && matcherResult.Entity != null)
        //        {
        //            engine.Assert(matcherResult);

        //            object matcherResultObj = ConvertMatcherResultType(matcherResult);
        //            if (matcherResultObj != null)
        //            {
        //                engine.Assert(matcherResultObj);
        //            }
        //        }
        //        else
        //        {
        //            matcherResult = new ShanyMatcherResult();
        //            engine.Assert(matcherResult);
        //        }
        //        #endregion MatcherResult

        //        //9. Execute the business rules.
        //        engine.Execute();

        //        //10. Qut Parameteres 
        //        #region Qut Parameteres
        //        string str = engine.GetParameterValues()["Teststr"] as string;
        //        newsItemPrms = engine.GetParameterValues()["NewsItemCreationParameters"] as NewsItemCreationParameters;
        //        record = engine.GetParameterValues()["QueueRecord"] as QueueRecord;
        //        #endregion Qut Parameteres

        //        Logger.Log("Leave - DnB.Shany.BusinessRules.Logic.ProcessUseCase", 0, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

        //    }
        //    catch (Exception ex)
        //    {
        //        List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
        //        if (beforeEntity != null) list.Add(new KeyValuePair<string, object>("beforeEntity", beforeEntity));
        //        if (afterEntity != null) list.Add(new KeyValuePair<string, object>("afterEntity", afterEntity));
        //        if (relatedEntities != null) list.Add(new KeyValuePair<string, object>("relatedEntities", relatedEntities));
        //        // list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


        //        Logger.Log(string.Format("{0}:{1}-{2}", Errors.Error_6001001, useCaseKey, ex.Message), 6001001, Logger.LogCategories.System, ex, list);
        //        throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6001001, ex.Message), ex.Message, ex);
        //    }
        //}

        /// <summary>
        ///  Process use case rule with news item, queue record, matcherResult and sourceRecord
        /// </summary>
        /// <param name="useCaseKey">the use case key to process (must be defined as ILOG Ruleflow</param>
        /// <param name="useCaseFolder"></param>
        /// <param name="beforeEntity">before entity</param>
        /// <param name="afterEntity">after entity</param>
        /// <param name="relatedEntities">related entities for the rule</param>
        /// <param name="matcherResult">matcherResult for the Identification Percentage</param>
        /// <param name="sourceRecord">sourceRecord for editing sourceRecord status</param>
        /// <param name="newsItemPrms">news item generated to send</param>
        /// <param name="record">queue record generated</param>
        public void ProcessUseCaseRules(string useCaseKey
                                       , string useCaseFolder
                                       , string useBusinessRuleAssembly
                                       , EntityObject beforeEntity
                                       , EntityObject afterEntity
                                       , Dictionary<Type, EntityObject> relatedEntities
                                       , ShanyMatcherResult matcherResult
                                       , SourceRecord sourceRecord
                                       , ref NewsItemCreationParameters newsItemPrms
                                       , ref QueueRecord record
                                       , ref ShanyValidationResult shanyValidationResult)
        {
            try
            {
                Logger.Log("Enter - DnB.Shany.BusinessRules.Logic.ProcessUseCase", 0, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

                //1. Check if the fields (useCaseKey, 
                //   beforeEntity, afterEntity) are not null
                if (useCaseKey.Trim().Length == 0)
                {
                    Logger.Log(Errors.Error_6001008, 6001008, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
                    throw new ShanyException(ErrorsFriendly.Error_6001008, ErrorsFriendly.Error_6001008);
                }

                if (string.IsNullOrEmpty(useBusinessRuleAssembly))
                {
                    Logger.Log(Errors.Error_6001014, 6001014, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
                    throw new ShanyException(ErrorsFriendly.Error_6001014, ErrorsFriendly.Error_6001014);
                }


                //2. Set RuleEngine
                #region Init RuleEngine
                RuleEngine engine = new RuleEngine();


                try
                {
                    // create ruleset instance
                    RuleSet ruleSet = null;

                    #region Old
                    //lock (_locker)
                    //{
                    //    try
                    //    {
                    //        if (instanceDictionary.ContainsKey(useBusinessRuleAssembly) && instanceDictionary[useBusinessRuleAssembly] != null)
                    //        {
                    //            ruleSet = instanceDictionary[useBusinessRuleAssembly];
                    //        }
                    //        else
                    //        {
                    //            ruleSet = GetRule(useBusinessRuleAssembly);
                    //            instanceDictionary.Add(useBusinessRuleAssembly, ruleSet);
                    //        }
                    //    }
                    //    catch (Exception ex)
                    //    {
                    //        List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                    //        if (beforeEntity != null) list.Add(new KeyValuePair<string, object>("beforeEntity", beforeEntity));
                    //        if (afterEntity != null) list.Add(new KeyValuePair<string, object>("afterEntity", afterEntity));
                    //        if (relatedEntities != null) list.Add(new KeyValuePair<string, object>("relatedEntities", relatedEntities));
                    //        if (ruleSet != null) list.Add(new KeyValuePair<string, object>("ruleSet", ruleSet));
                    //        if (string.IsNullOrEmpty(useBusinessRuleAssembly)) list.Add(new KeyValuePair<string, object>("assemblyName", useBusinessRuleAssembly));
                    //        if (CLASS_NAME != null) list.Add(new KeyValuePair<string, object>("CLASS_NAME", CLASS_NAME));
                    //        if (useBusinessRuleAssembly != null) list.Add(new KeyValuePair<string, object>("useBusinessRuleAssembly", useBusinessRuleAssembly));
                    //        Logger.Log(string.Format("{0}:{1}-{2}", Errors.Error_60010020, useCaseKey, ex.Message), 60010020, Logger.LogCategories.System, ex, list);
                    //    }
                    //}
                    #endregion Old

                    ruleSet = GetRule(useBusinessRuleAssembly);
                    engine.RuleSet = ruleSet;
                }
                catch (Exception ex)
                {
                    List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                    if (beforeEntity != null) list.Add(new KeyValuePair<string, object>("beforeEntity", beforeEntity));
                    if (afterEntity != null) list.Add(new KeyValuePair<string, object>("afterEntity", afterEntity));
                    if (relatedEntities != null) list.Add(new KeyValuePair<string, object>("relatedEntities", relatedEntities));
                    if (string.IsNullOrEmpty(useBusinessRuleAssembly)) list.Add(new KeyValuePair<string, object>("assemblyName", useBusinessRuleAssembly));
                    if (CLASS_NAME != null) list.Add(new KeyValuePair<string, object>("CLASS_NAME", CLASS_NAME));
                    if (useBusinessRuleAssembly != null) list.Add(new KeyValuePair<string, object>("useBusinessRuleAssembly", useBusinessRuleAssembly));
                    Logger.Log(string.Format("{0}:{1}-{2} ===> Error on setting engine.RuleSet 3", Errors.Error_60010020, useCaseKey, ex.Message), 21000, Logger.LogCategories.System, ex, list);
                }

                //3. Create the rule engine, 
                //   load the rules and select the ruleflow.
                String strBusinessRulesPackage = SHANY_PACKAGE;
                if (useCaseFolder.Trim() != String.Empty)
                    strBusinessRulesPackage = String.Format("{0}.{1}", useBusinessRuleAssembly, useCaseFolder);
                Ruleflow rFlow = engine.RuleSet.Ruleflows[strBusinessRulesPackage, useCaseKey];
                if (rFlow == null)
                    throw new ApplicationException(string.Format("Rule flow {0} was not found", useCaseKey));
                engine.Ruleflow = rFlow;

                #region RaiseRuleEnginEvents
                //engine.TaskStarted += new RuleflowEventHandler(engine_TaskStarted);
                //engine.RuleflowStarted += new RuleflowEventHandler(engine_RuleflowStarted);
                //engine.NoteWritten += new EventHandler<NoteEventArgs>(engine_NoteWritten);
                //engine.RuleflowEnded += new RuleflowEventHandler(engine_RuleflowEnded);
                //engine.TaskEnded += new RuleflowEventHandler(engine_TaskEnded);
                #endregion RaiseRuleEnginEvents
                #endregion Init RuleEngine

                //4. Set Parameter Value
                #region SetParameterValue
                engine.SetParameterValue("NewsItemCreationParameters", newsItemPrms);
                engine.SetParameterValue("QueueRecord", record);
                engine.SetParameterValue("ShanyValidationResult", shanyValidationResult);
                #endregion SetParameterValue

                //5. Check if the type of the beforeEntity 
                //   is equal to the type of the afterEntity
                //   and asset to ilog rule engine
                #region BeforeAfterEntity
                if (((beforeEntity != null && afterEntity != null) &&
                     beforeEntity.GetType().Equals(afterEntity.GetType()))
                    ||
                    (beforeEntity != null && afterEntity == null)
                    ||
                    (beforeEntity == null && afterEntity != null)
                    )
                {
                    Object obj = GetPairClassType(beforeEntity, afterEntity);
                    if (obj != null)
                        engine.Assert(obj);
                    else
                    {
                        Logger.Log(Errors.Error_6001010, 6001010, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
                        throw new ShanyException(ErrorsFriendly.Error_6001010, ErrorsFriendly.Error_6001009);
                    }

                }
                else if (beforeEntity == null && afterEntity == null)
                {
                    //do nothing
                }
                else
                {
                    Logger.Log(Errors.Error_6001009, 6001009, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
                    throw new ShanyException(ErrorsFriendly.Error_6001009, ErrorsFriendly.Error_6001009);
                }
                #endregion BeforeAfterEntity


                //6. Check the type of the relatedEntitiy 
                //   and assert to ilog rule engine
                #region relatedEntitiy
                if (relatedEntities != null)
                {
                    foreach (var Pair in relatedEntities)
                    {
                        if (Pair.Value != null)
                        {
                            engine.Assert(Pair.Value);
                        }
                    }
                }
                #endregion relatedEntitiy

                //7. Check that sourceRecord exists 
                //   and assert to ilog rule engine
                #region sourceRecord
                if (sourceRecord != null)
                {
                    engine.Assert(sourceRecord);
                }
                #endregion sourceRecord

                //8. Check that matcherResult exists 
                //   Convert the type of matcherResult to  
                //   matcherResult spesific type (for ex. CompanyMatcherResult)
                //   and assert to ilog rule engine
                //   matcherResult
                #region MatcherResult
                if (matcherResult != null && matcherResult.Entity != null)
                {
                    engine.Assert(matcherResult);

                    object matcherResultObj = ConvertMatcherResultType(matcherResult);
                    if (matcherResultObj != null)
                    {
                        engine.Assert(matcherResultObj);
                    }
                }
                else
                {
                    matcherResult = new ShanyMatcherResult();
                    engine.Assert(matcherResult);
                }
                #endregion MatcherResult

                //9. Execute the business rules.
                engine.Execute();

                //10. Qut Parameteres 
                #region Qut Parameteres
                string str = engine.GetParameterValues()["Teststr"] as string;
                Logger.Log(string.Format("Ron Ilog:{0}, result ={1}", useCaseKey, str), 222, Logger.LogCategories.General, Logger.LogPriority.High, Logger.LogSeverity.Warning);
                newsItemPrms = engine.GetParameterValues()["NewsItemCreationParameters"] as NewsItemCreationParameters;
                record = engine.GetParameterValues()["QueueRecord"] as QueueRecord;
                shanyValidationResult = engine.GetParameterValues()["ShanyValidationResult"] as ShanyValidationResult;
                #endregion Qut Parameteres

                Logger.Log("Leave - DnB.Shany.BusinessRules.Logic.ProcessUseCase", 0, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                if (beforeEntity != null) list.Add(new KeyValuePair<string, object>("beforeEntity", beforeEntity));
                if (afterEntity != null) list.Add(new KeyValuePair<string, object>("afterEntity", afterEntity));
                if (relatedEntities != null) list.Add(new KeyValuePair<string, object>("relatedEntities", relatedEntities));
                // list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


                Logger.Log(string.Format("{0}:{1}-{2}", Errors.Error_6001001, useCaseKey, ex.Message), 6001001, Logger.LogCategories.System, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6001001, ex.Message), ex.Message, ex);
            }
        }

        public void LoadAllIlogsRules()
        {
            Logger.Log("Enter - DnB.Shany.BusinessRules.Logic.LoadAllIlogsRules", 5358, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

            try
            {
                lock (_loaderLocker)
                {
                    string rules = "DnB.Shany.BusinessRules.Rules";
                    LoadRuleToMemory(rules);
                    rules = "DnB.Shany.BusinessRules.RulesAccounts";
                    LoadRuleToMemory(rules);
                    rules = "DnB.Shany.BusinessRules.RulesAgudot";
                    LoadRuleToMemory(rules);
                    rules = "DnB.Shany.BusinessRules.RulesAmutot";
                    LoadRuleToMemory(rules);
                    rules = "DnB.Shany.BusinessRules.RulesBankOfIsrael";
                    LoadRuleToMemory(rules);
                    rules = "DnB.Shany.BusinessRules.RulesCompany";
                    LoadRuleToMemory(rules);
                    rules = "DnB.Shany.BusinessRules.RulesCourtHouse";
                    LoadRuleToMemory(rules);
                    rules = "DnB.Shany.BusinessRules.RulesEshkol";
                    LoadRuleToMemory(rules);
                    rules = "DnB.Shany.BusinessRules.RulesGuardian";
                    LoadRuleToMemory(rules);
                    rules = "DnB.Shany.BusinessRules.RulesTurnovers";
                    LoadRuleToMemory(rules);
                    rules = "DnB.Shany.BusinessRules.Score.RulesBase";
                    LoadRuleToMemory(rules);
                    rules = "DnB.Shany.BusinessRules.RulesMaxCredit";
                    LoadRuleToMemory(rules);
                }
            }

            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                Logger.Log(string.Format("Error Loading SHANY_VALIDATION_PACKAGE - {0}", ex.Message), 60010070, Logger.LogCategories.System, ex, list);
            }
            Logger.Log("Leave - DnB.Shany.BusinessRules.Logic.LoadAllIlogsRules", 5359, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="useBusinessRuleAssembly"></param>
        private void LoadRuleToMemory(string useBusinessRuleAssembly)
        {
            RuleSet ruleSet = null;
            lock (_locker)
            {
                try
                {

                    ruleSet = GetRule(useBusinessRuleAssembly);
                    if (!instanceDictionary.ContainsKey(useBusinessRuleAssembly))
                    {
                        instanceDictionary.Add(useBusinessRuleAssembly, ruleSet);
                    }
                }
                catch (Exception ex)
                {
                    List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                    if (ruleSet != null) list.Add(new KeyValuePair<string, object>("ruleSet", ruleSet));
                    if (useBusinessRuleAssembly != null) list.Add(new KeyValuePair<string, object>("useBusinessRuleAssembly", useBusinessRuleAssembly));
                    Logger.Log(string.Format("Error loading {0}:{1}", useBusinessRuleAssembly, ex.Message), 60010070, Logger.LogCategories.System, ex, list);
                }
            }
        }

        private RuleSet GetRule(string AssemblyName)
        {
            RuleSet ruleSet = null;
            switch (AssemblyName)
            {
                case "DnB.Shany.BusinessRules.Rules":
                    ruleSet = new ShanyRules();
                    break;
                case "DnB.Shany.BusinessRules.RulesAccounts":
                    ruleSet = new ShanyRulesAccounts();
                    break;
                case "DnB.Shany.BusinessRules.RulesAgudot":
                    ruleSet = new ShanyRulesAgudot();
                    break;
                case "DnB.Shany.BusinessRules.RulesAmutot":
                    ruleSet = new ShanyRulesAmutot();
                    break;
                case "DnB.Shany.BusinessRules.RulesBankOfIsrael":
                    ruleSet = new ShanyRulesBankOfIsrael();
                    break;
                case "DnB.Shany.BusinessRules.RulesCompany":
                    ruleSet = new ShanyRulesCompany();
                    break;
                case "DnB.Shany.BusinessRules.RulesCourtHouse":
                    ruleSet = new ShanyRulesCourtHouse();
                    break;
                case "DnB.Shany.BusinessRules.RulesEshkol":
                    ruleSet = new ShanyRulesEshkol();
                    break;
                case "DnB.Shany.BusinessRules.RulesGuardian":
                    ruleSet = new ShanyRulesGuardian();
                    break;
                case "DnB.Shany.BusinessRules.RulesTurnovers":
                    ruleSet = new ShanyRulesTurnovers();
                    break;
                case "DnB.Shany.BusinessRules.Score.RulesBase":
                    ruleSet = new ShanyRulesScore();
                    break;
                case "DnB.Shany.BusinessRules.RulesMaxCredit":
                    ruleSet = new ShanyRulesMaxCredit();
                    break;

            }


            if (ruleSet == null)
                throw new Exception("Error on Create the ruleSet Object, the ruleSet is null");

            return ruleSet;
        }

        /// <summary>
        ///  Process use case rule with news item, queue record, matcherResult and sourceRecord
        /// </summary>
        /// <param name="useCaseKey">the use case key to process (must be defined as ILOG Ruleflow</param>
        /// <param name="useCaseFolder"></param>
        /// <param name="beforeEntity">before entity</param>
        /// <param name="afterEntity">after entity</param>
        /// <param name="relatedEntities">related entities for the rule</param>
        /// <param name="matcherResult">matcherResult for the Identification Percentage</param>
        /// <param name="sourceRecord">sourceRecord for editing sourceRecord status</param>
        /// <param name="newsItemPrms">news item generated to send</param>
        /// <param name="record">queue record generated</param>
        public void ProcessUseCaseRules(string useCaseKey
                                       , string useCaseFolder
                                       , string useBusinessRuleAssembly
                                       , EntityObject beforeEntity
                                       , EntityObject afterEntity
                                       , Dictionary<Type, EntityObject> relatedEntities
                                       , ShanyMatcherResult matcherResult
                                       , SourceRecord sourceRecord
                                       , ref NewsItemCreationParameters newsItemPrms
                                       , ref QueueRecord record)
        {
            try
            {
                Logger.Log("Enter - DnB.Shany.BusinessRules.Logic.ProcessUseCase", 0, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

                //1. Check if the fields (useCaseKey, 
                //   beforeEntity, afterEntity) are not null
                if (useCaseKey.Trim().Length == 0)
                {
                    Logger.Log(Errors.Error_6001008, 6001008, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
                    throw new ShanyException(ErrorsFriendly.Error_6001008, ErrorsFriendly.Error_6001008);
                }

                if (string.IsNullOrEmpty(useBusinessRuleAssembly))
                {
                    Logger.Log(Errors.Error_6001014, 6001014, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
                    throw new ShanyException(ErrorsFriendly.Error_6001014, ErrorsFriendly.Error_6001014);
                }


                //2. Set RuleEngine
                #region Init RuleEngine
                RuleEngine engine = new RuleEngine();

                // create ruleset instance

                try
                {
                    RuleSet ruleSet = null;

                    #region old
                    //lock (_locker)
                    //{
                    //    try
                    //    {
                    //        if (instanceDictionary.ContainsKey(useBusinessRuleAssembly) && instanceDictionary[useBusinessRuleAssembly] != null)
                    //        {
                    //            ruleSet = instanceDictionary[useBusinessRuleAssembly];
                    //        }
                    //        else
                    //        {
                    //            ruleSet = GetRule(useBusinessRuleAssembly);
                    //            instanceDictionary.Add(useBusinessRuleAssembly, ruleSet);
                    //        }
                    //    }
                    //    catch (Exception ex)
                    //    {
                    //        List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                    //        if (beforeEntity != null) list.Add(new KeyValuePair<string, object>("beforeEntity", beforeEntity));
                    //        if (afterEntity != null) list.Add(new KeyValuePair<string, object>("afterEntity", afterEntity));
                    //        if (relatedEntities != null) list.Add(new KeyValuePair<string, object>("relatedEntities", relatedEntities));
                    //        if (ruleSet != null) list.Add(new KeyValuePair<string, object>("ruleSet", ruleSet));
                    //        if (string.IsNullOrEmpty(useBusinessRuleAssembly)) list.Add(new KeyValuePair<string, object>("assemblyName", useBusinessRuleAssembly));
                    //        if (CLASS_NAME != null) list.Add(new KeyValuePair<string, object>("CLASS_NAME", CLASS_NAME));
                    //        if (useBusinessRuleAssembly != null) list.Add(new KeyValuePair<string, object>("useBusinessRuleAssembly", useBusinessRuleAssembly));
                    //        Logger.Log(string.Format("{0}:{1}-{2}", Errors.Error_60010020, useCaseKey, ex.Message), 60010020, Logger.LogCategories.System, ex, list);
                    //    }
                    //}
                    #endregion old

                    ruleSet = GetRule(useBusinessRuleAssembly);

                    



                    engine.RuleSet = ruleSet;
                    

                }
                catch (Exception ex)
                {
                    List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                    if (beforeEntity != null) list.Add(new KeyValuePair<string, object>("beforeEntity", beforeEntity));
                    if (afterEntity != null) list.Add(new KeyValuePair<string, object>("afterEntity", afterEntity));
                    if (relatedEntities != null) list.Add(new KeyValuePair<string, object>("relatedEntities", relatedEntities));
                    if (string.IsNullOrEmpty(useBusinessRuleAssembly)) list.Add(new KeyValuePair<string, object>("assemblyName", useBusinessRuleAssembly));
                    if (CLASS_NAME != null) list.Add(new KeyValuePair<string, object>("CLASS_NAME", CLASS_NAME));
                    if (useBusinessRuleAssembly != null) list.Add(new KeyValuePair<string, object>("useBusinessRuleAssembly", useBusinessRuleAssembly));
                    Logger.Log(string.Format("{0}:{1}-{2} ===> Error on setting engine.RuleSet 1", Errors.Error_60010020, useCaseKey, ex.Message), 21000, Logger.LogCategories.System, ex, list);
                }


                //3. Create the rule engine, 
                //   load the rules and select the ruleflow.
                String strBusinessRulesPackage = SHANY_PACKAGE;
                if (useCaseFolder.Trim() != String.Empty)
                    strBusinessRulesPackage = String.Format("{0}.{1}", useBusinessRuleAssembly, useCaseFolder);
                Ruleflow rFlow = engine.RuleSet.Ruleflows[strBusinessRulesPackage, useCaseKey];
                if (rFlow == null)
                    throw new ApplicationException(string.Format("Rule flow {0} was not found", useCaseKey));
                engine.Ruleflow = rFlow;

                #region RaiseRuleEnginEvents
                //engine.TaskStarted += new RuleflowEventHandler(engine_TaskStarted);
                //engine.RuleflowStarted += new RuleflowEventHandler(engine_RuleflowStarted);
                //engine.NoteWritten += new EventHandler<NoteEventArgs>(engine_NoteWritten);
                //engine.RuleflowEnded += new RuleflowEventHandler(engine_RuleflowEnded);
                //engine.TaskEnded += new RuleflowEventHandler(engine_TaskEnded);
                #endregion RaiseRuleEnginEvents
                #endregion Init RuleEngine

                //4. Set Parameter Value
                #region SetParameterValue
                engine.SetParameterValue("NewsItemCreationParameters", newsItemPrms);
                engine.SetParameterValue("QueueRecord", record);
                #endregion SetParameterValue

                //5. Check if the type of the beforeEntity 
                //   is equal to the type of the afterEntity
                //   and asset to ilog rule engine
                #region BeforeAfterEntity
                if (((beforeEntity != null && afterEntity != null) &&
                     beforeEntity.GetType().Equals(afterEntity.GetType()))
                    ||
                    (beforeEntity != null && afterEntity == null)
                    ||
                    (beforeEntity == null && afterEntity != null)
                    )
                {
                    Object obj = GetPairClassType(beforeEntity, afterEntity);
                    if (obj != null)
                        engine.Assert(obj);
                    else
                    {
                        Logger.Log(Errors.Error_6001010, 6001010, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
                        throw new ShanyException(ErrorsFriendly.Error_6001010, ErrorsFriendly.Error_6001009);
                    }

                }
                else if (beforeEntity == null && afterEntity == null)
                {
                    //do nothing
                }
                else
                {
                    Logger.Log(Errors.Error_6001009, 6001009, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
                    throw new ShanyException(ErrorsFriendly.Error_6001009, ErrorsFriendly.Error_6001009);
                }
                #endregion BeforeAfterEntity


                //6. Check the type of the relatedEntitiy 
                //   and assert to ilog rule engine
                #region relatedEntitiy
                if (relatedEntities != null)
                {
                    foreach (var Pair in relatedEntities)
                    {
                        if (Pair.Value != null)
                        {
                            engine.Assert(Pair.Value);
                        }
                    }
                }
                #endregion relatedEntitiy

                //7. Check that sourceRecord exists 
                //   and assert to ilog rule engine
                #region sourceRecord
                if (sourceRecord != null)
                {
                    engine.Assert(sourceRecord);
                }
                #endregion sourceRecord

                //8. Check that matcherResult exists 
                //   Convert the type of matcherResult to  
                //   matcherResult spesific type (for ex. CompanyMatcherResult)
                //   and assert to ilog rule engine
                //   matcherResult
                #region MatcherResult
                if (matcherResult != null && matcherResult.Entity != null)
                {
                    engine.Assert(matcherResult);

                    object matcherResultObj = ConvertMatcherResultType(matcherResult);
                    if (matcherResultObj != null)
                    {
                        engine.Assert(matcherResultObj);
                    }
                }
                else
                {
                    matcherResult = new ShanyMatcherResult();
                    engine.Assert(matcherResult);
                }
                #endregion MatcherResult

                //9. Execute the business rules.
                engine.Execute();

                //10. Qut Parameteres 
                #region Qut Parameteres
                string str = engine.GetParameterValues()["Teststr"] as string;

                Logger.Log(string.Format("Ron Ilog:{0}, result ={1}", useCaseKey, str), 222, Logger.LogCategories.General, Logger.LogPriority.High, Logger.LogSeverity.Warning);
                newsItemPrms = engine.GetParameterValues()["NewsItemCreationParameters"] as NewsItemCreationParameters;
                record = engine.GetParameterValues()["QueueRecord"] as QueueRecord;
                #endregion Qut Parameteres

                Logger.Log("Leave - DnB.Shany.BusinessRules.Logic.ProcessUseCase", 0, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                if (beforeEntity != null) list.Add(new KeyValuePair<string, object>("beforeEntity", beforeEntity));
                if (afterEntity != null) list.Add(new KeyValuePair<string, object>("afterEntity", afterEntity));
                if (relatedEntities != null) list.Add(new KeyValuePair<string, object>("relatedEntities", relatedEntities));
                // list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


                Logger.Log(string.Format("{0}:{1}-{2}", Errors.Error_6001001, useCaseKey, ex.Message), 6001001, Logger.LogCategories.System, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6001001, ex.Message), ex.Message, ex);
            }
        }


        /// <summary>
        /// shany Score Points Result
        /// </summary>
        /// <param name="useCaseKey"></param>
        /// <param name="useCaseFolder"></param>
        /// <param name="useBusinessRuleAssembly"></param>
        /// <param name="beforeEntity"></param>
        /// <param name="afterEntity"></param>
        /// <param name="relatedEntities"></param>
        /// <param name="shanyScorePointsResult"></param>
        public void ProcessScoreRules(string useCaseKey
                                      , string useCaseFolder
                                      , string useBusinessRuleAssembly
                                      , EntityObject beforeEntity
                                      , EntityObject afterEntity
                                      , Dictionary<Type, EntityObject> relatedEntities
                                      , ref ShanyScorePointsResult shanyScorePointsResult
                                      , ref ShanyScoreRatingCommentary shanyScoreRatingCommentary
                                      , ref ShanyScoreExtraCalculationsResult shanyScoreExtraCalculationsResult
                                      , ref NewsItemCreationParameters newsItemPrms
                                      , ref QueueResults record)
        {
            try
            {
                Logger.Log("Enter - DnB.Shany.BusinessRules.Logic.ProcessScoreRules", 0, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

                //1. Check if the fields (useCaseKey, 
                //   beforeEntity, afterEntity) are not null
                if (useCaseKey.Trim().Length == 0)
                {
                    Logger.Log(Errors.Error_6001008, 6001008, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
                    throw new ShanyException(ErrorsFriendly.Error_6001008, ErrorsFriendly.Error_6001008);
                }

                if (string.IsNullOrEmpty(useBusinessRuleAssembly))
                {
                    Logger.Log(Errors.Error_6001014, 6001014, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
                    throw new ShanyException(ErrorsFriendly.Error_6001014, ErrorsFriendly.Error_6001014);
                }


                //2. Set RuleEngine
                #region Init RuleEngine
                RuleEngine engine = new RuleEngine();


                try
                {
                    // create ruleset instance
                    RuleSet ruleSet = null;

                    #region Old
                    //lock (_locker)
                    //{
                    //    try
                    //    {
                    //        if (instanceDictionary.ContainsKey(useBusinessRuleAssembly) && instanceDictionary[useBusinessRuleAssembly] != null)
                    //        {
                    //            ruleSet = instanceDictionary[useBusinessRuleAssembly];
                    //        }
                    //        else
                    //        {
                    //            ruleSet = GetRule(useBusinessRuleAssembly);
                    //            instanceDictionary.Add(useBusinessRuleAssembly, ruleSet);
                    //        }
                    //    }
                    //    catch (Exception ex)
                    //    {
                    //        List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                    //        if (beforeEntity != null) list.Add(new KeyValuePair<string, object>("beforeEntity", beforeEntity));
                    //        if (afterEntity != null) list.Add(new KeyValuePair<string, object>("afterEntity", afterEntity));
                    //        if (relatedEntities != null) list.Add(new KeyValuePair<string, object>("relatedEntities", relatedEntities));
                    //        if (ruleSet != null) list.Add(new KeyValuePair<string, object>("ruleSet", ruleSet));
                    //        if (string.IsNullOrEmpty(useBusinessRuleAssembly)) list.Add(new KeyValuePair<string, object>("assemblyName", useBusinessRuleAssembly));
                    //        if (CLASS_NAME != null) list.Add(new KeyValuePair<string, object>("CLASS_NAME", CLASS_NAME));
                    //        if (useBusinessRuleAssembly != null) list.Add(new KeyValuePair<string, object>("useBusinessRuleAssembly", useBusinessRuleAssembly));
                    //        Logger.Log(string.Format("{0}:{1}-{2}", Errors.Error_60010020, useCaseKey, ex.Message), 60010020, Logger.LogCategories.System, ex, list);
                    //    }
                    //}
                    #endregion Old

                    ruleSet = GetRule(useBusinessRuleAssembly);

                    engine.RuleSet = ruleSet;

                }
                catch (Exception ex)
                {
                    List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                    if (beforeEntity != null) list.Add(new KeyValuePair<string, object>("beforeEntity", beforeEntity));
                    if (afterEntity != null) list.Add(new KeyValuePair<string, object>("afterEntity", afterEntity));
                    if (relatedEntities != null) list.Add(new KeyValuePair<string, object>("relatedEntities", relatedEntities));
                    if (string.IsNullOrEmpty(useBusinessRuleAssembly)) list.Add(new KeyValuePair<string, object>("assemblyName", useBusinessRuleAssembly));
                    if (CLASS_NAME != null) list.Add(new KeyValuePair<string, object>("CLASS_NAME", CLASS_NAME));
                    if (useBusinessRuleAssembly != null) list.Add(new KeyValuePair<string, object>("useBusinessRuleAssembly", useBusinessRuleAssembly));
                    Logger.Log(string.Format("{0}:{1}-{2}  ===> Error on setting engine.RuleSet for Score", Errors.Error_60010020, useCaseKey, ex.Message), 21000, Logger.LogCategories.System, ex, list);
                }

                //3. Create the rule engine, 
                //   load the rules and select the ruleflow.
                String strBusinessRulesPackage = useBusinessRuleAssembly;
                if (useCaseFolder.Trim() != String.Empty)
                    strBusinessRulesPackage = String.Format("{0}.{1}", useBusinessRuleAssembly, useCaseFolder);
                Ruleflow rFlow = engine.RuleSet.Ruleflows[strBusinessRulesPackage, useCaseKey];
                if (rFlow == null)
                    throw new ApplicationException(string.Format("Rule flow {0} was not found", useCaseKey));
                engine.Ruleflow = rFlow;

                #region RaiseRuleEnginEvents
                //engine.TaskStarted += new RuleflowEventHandler(engine_TaskStarted);
                //engine.RuleflowStarted += new RuleflowEventHandler(engine_RuleflowStarted);
                //engine.NoteWritten += new EventHandler<NoteEventArgs>(engine_NoteWritten);
                engine.RuleflowEnded += new RuleflowEventHandler(engine_RuleflowEnded);
                engine.TaskEnded += new RuleflowEventHandler(engine_TaskEnded);
                #endregion RaiseRuleEnginEvents
                #endregion Init RuleEngine

                //4. Set Parameter Value
                #region SetParameterValue
                engine.SetParameterValue("ShanyScorePointsResult", shanyScorePointsResult);
                engine.SetParameterValue("ShanyScoreRatingCommentary", shanyScoreRatingCommentary);
                engine.SetParameterValue("NewsItemCreationParameters", newsItemPrms);
                engine.SetParameterValue("ShanyScoreExtraCalculationsResult", shanyScoreExtraCalculationsResult);
                engine.SetParameterValue("QueueResults", record);
                #endregion SetParameterValue

                //5. Check if the type of the beforeEntity 
                //   is equal to the type of the afterEntity
                //   and asset to ilog rule engine
                #region BeforeAfterEntity
                if (((beforeEntity != null && afterEntity != null) &&
                     beforeEntity.GetType().Equals(afterEntity.GetType()))
                    ||
                    (beforeEntity != null && afterEntity == null)
                    ||
                    (beforeEntity == null && afterEntity != null)
                    )
                {
                    Object obj = GetPairClassType(beforeEntity, afterEntity);
                    if (obj != null)
                        engine.Assert(obj);
                    else
                    {
                        Logger.Log(Errors.Error_6001010, 6001010, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
                        throw new ShanyException(ErrorsFriendly.Error_6001010, ErrorsFriendly.Error_6001009);
                    }

                }
                else if (beforeEntity == null && afterEntity == null)
                {
                    //do nothing
                }
                else
                {
                    Logger.Log(Errors.Error_6001009, 6001009, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
                    throw new ShanyException(ErrorsFriendly.Error_6001009, ErrorsFriendly.Error_6001009);
                }
                #endregion BeforeAfterEntity

                //6. Check the type of the relatedEntitiy 
                //   and assert to ilog rule engine
                #region relatedEntitiy
                if (relatedEntities != null)
                {
                    foreach (var Pair in relatedEntities)
                    {
                        if (Pair.Value != null)
                        {
                            engine.Assert(Pair.Value);
                        }
                    }
                }
                #endregion relatedEntitiy

                //7. Execute the business rules.
                engine.Execute();

                //8. Qut Parameteres 
                #region Qut Parameteres
                string str = engine.GetParameterValues()["Teststr"] as string;
                Logger.Log(string.Format("Ron Ilog:{0}, result ={1}", useCaseKey, str), 222, Logger.LogCategories.General, Logger.LogPriority.High, Logger.LogSeverity.Warning);

                //shanyScorePointsResult = engine.GetParameterValues()["ShanyScorePointsResult"] as ShanyScorePointsResult;
                #endregion Qut Parameteres

                Logger.Log("Leave - DnB.Shany.BusinessRules.Logic.ProcessScoreRules", 0, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                if (beforeEntity != null) list.Add(new KeyValuePair<string, object>("beforeEntity", beforeEntity));
                if (afterEntity != null) list.Add(new KeyValuePair<string, object>("afterEntity", afterEntity));
                if (relatedEntities != null) list.Add(new KeyValuePair<string, object>("relatedEntities", relatedEntities));
                if (relatedEntities != null) list.Add(new KeyValuePair<string, object>("shanyScorePointsResult", shanyScorePointsResult));
                if (relatedEntities != null) list.Add(new KeyValuePair<string, object>("ShanyScoreRatingCommentary", shanyScoreRatingCommentary));
                // list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


                Logger.Log(string.Format("{0}:{1}-{2}", Errors.Error_60010015, useCaseKey, ex.Message), 60010015, Logger.LogCategories.System, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6001015, ex.Message), ex.Message, ex);
            }
        }



        /// <summary>
        /// Convert from MatcherResult Type to (SelectedEntity)MatcherResult Type
        /// </summary>
        /// <param name="matcherResult">matcherResult to convert</param>
        /// <returns>(SelectedEntity)MatcherResult</returns>
        private object ConvertMatcherResultType(ShanyMatcherResult matcherResult)
        {
            object obj = null;


            switch (matcherResult.Entity.GetType().Name)
            {
                case COMPANY_ENTITY_TYPE:
                    obj = new CompanyMatcherResult()
                    {
                        Entity = (Company)matcherResult.Entity,
                        IdentificationPercentage = matcherResult.IdentificationPercentage
                    };
                    break;
                case CONTACT_ENTITY_TYPE:
                    obj = new ContactMatcherResult()
                    {
                        Entity = (Contact)matcherResult.Entity,
                        IdentificationPercentage = matcherResult.IdentificationPercentage
                    };
                    break;
                case BANK_ENTITY_TYPE:
                    obj = new BankMatcherResult()
                    {
                        Entity = (Bank)matcherResult.Entity,
                        IdentificationPercentage = matcherResult.IdentificationPercentage
                    };
                    break;
                case BANK_BRANCH_ENTITY_TYPE:
                    obj = new BankBranchMatcherResult()
                    {
                        Entity = (BankBranch)matcherResult.Entity,
                        IdentificationPercentage = matcherResult.IdentificationPercentage
                    };
                    break;
                case CITY_ENTITY_TYPE:
                    obj = new CityMatcherResult()
                    {
                        Entity = (City)matcherResult.Entity,
                        IdentificationPercentage = matcherResult.IdentificationPercentage
                    };
                    break;
                default:
                    break;
            }
            return obj;
        }

        /// <summary>
        /// Process use case rule with news item and queue record
        /// </summary>
        /// <param name="useCaseKey">the use case key to process (must be defined as ILOG Ruleflow</param>
        /// <param name="beforeEntity">before entity</param>
        /// <param name="afterEntity">after entity</param>
        /// <param name="relatedEntities">related entities for the rule</param>
        /// <param name="newsItem">news item generated to send</param>
        /// <param name="record">queue record generated </param>
        public void ProcessUseCaseRules(string useCaseKey
                                        , string useCaseFolder
                                        , string useBusinessRuleAssembly
                                        , EntityObject beforeEntity
                                        , EntityObject afterEntity
                                        , Dictionary<Type, EntityObject> relatedEntities
                                        , ref NewsItemCreationParameters newsItemPrms
                                        , ref QueueRecord record)
        {
            try
            {
                Logger.Log("Enter - DnB.Shany.BusinessRules.Logic.ProcessUseCase", 0, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

                ProcessUseCaseRules(useCaseKey
                    , useCaseFolder, useBusinessRuleAssembly, beforeEntity
                    , afterEntity, relatedEntities
                    , null, null, ref newsItemPrms, ref record);

                Logger.Log("Leave - DnB.Shany.BusinessRules.Logic.ProcessUseCase", 0, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                if (beforeEntity != null) list.Add(new KeyValuePair<string, object>("beforeEntity", beforeEntity));
                if (afterEntity != null) list.Add(new KeyValuePair<string, object>("afterEntity", afterEntity));
                if (relatedEntities != null) list.Add(new KeyValuePair<string, object>("relatedEntities", relatedEntities));
                // list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


                Logger.Log(string.Format("{0}:{1}-{2}", Errors.Error_6001001, useCaseKey, ex.Message), 6001001, Logger.LogCategories.System, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6001001, ex.Message), ex.Message, ex);
            }
        }


        ///// <summary>
        ///// Process use case rule sets mainEntity properties by the rule engine 
        ///// </summary>
        ///// <param name="mainEntity">mainEntity to process</param>
        ///// <param name="useCaseKey">the use case key to process (must be defined as ILOG Ruleflow</param>       
        ///// <param name="relatedEntities">related entities for the rule</param>        
        //public void ProcessUseCaseRules(string useCaseKey
        //                                , string useCaseFolder
        //                                , EntityObject mainEntity
        //                                , Dictionary<Type, EntityObject> relatedEntities)
        //{
        //    try
        //    {
        //        Logger.Log("Enter - DnB.Shany.BusinessRules.Logic.ProcessUseCaseRules", 0, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

        //        //1. Check if the fields (useCaseKey, 
        //        //   beforeEntity, afterEntity) are not null
        //        if (useCaseKey.Trim().Length == 0 ||
        //            mainEntity == null)
        //            throw
        //                new Exception("one of the fields [UseCaseKey, EntityObject]  is null.");

        //        //2. Create the rule engine, 
        //        //   load the rules and select the ruleflow.
        //        String strBusinessRulesPackage = SHANY_PACKAGE;
        //        if (useCaseFolder.Trim() != String.Empty)
        //            strBusinessRulesPackage = String.Format("{0}.{1}", strBusinessRulesPackage, useCaseFolder);

        //        #region Init RuleEngine
        //        RuleEngine engine = new RuleEngine();
        //        engine.RuleSet = new ShanyRules();
        //        Ruleflow rFlow = engine.RuleSet.Ruleflows[strBusinessRulesPackage, useCaseKey];
        //        engine.Ruleflow = rFlow;

        //        #region RaiseRuleEnginEvents
        //        engine.TaskStarted += new RuleflowEventHandler(engine_TaskStarted);
        //        engine.RuleflowStarted += new RuleflowEventHandler(engine_RuleflowStarted);
        //        engine.NoteWritten += new EventHandler<NoteEventArgs>(engine_NoteWritten);
        //        engine.RuleflowEnded += new RuleflowEventHandler(engine_RuleflowEnded);
        //        engine.TaskEnded += new RuleflowEventHandler(engine_TaskEnded);
        //        #endregion RaiseRuleEnginEvents
        //        #endregion Init RuleEngine


        //        //3. assert to mainEntity ilog rule engine
        //        if (mainEntity != null)
        //            engine.Assert(mainEntity);

        //        //4. Check the type of the relatedEntitiy 
        //        //   and assert to ilog rule engine
        //        if (relatedEntities != null)
        //        {
        //            foreach (var Pair in relatedEntities)
        //            {
        //                if (Pair.Value != null)
        //                    engine.Assert(Pair.Value);
        //            }
        //        }


        //        //5. Execute the business rules.
        //        engine.Execute();

        //        Logger.Log("Leave - DnB.Shany.BusinessRules.Logic.ProcessUseCaseRules", 0, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

        //    }
        //    catch (Exception ex)
        //    {

        //        List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
        //        list.Add(new KeyValuePair<string, object>("useCaseKey", useCaseKey));
        //        list.Add(new KeyValuePair<string, object>("useCaseFolder", useCaseFolder));
        //        list.Add(new KeyValuePair<string, object>("mainEntity", mainEntity));
        //        list.Add(new KeyValuePair<string, object>("relatedEntities", relatedEntities));
        //        //list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


        //        Logger.Log(string.Format("{0}-{1}", Errors.Error_6001007, ex.Message), 6001007, Logger.LogCategories.Business, ex, list);
        //        throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6001007, ex.Message), ex.Message, ex);

        //    }

        //}


        #endregion Public Methodes

        #region Rule Engine Events
        /// <summary>
        /// Rule Engine Task Started Event
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="args"></param>
        void engine_TaskStarted(object sender, RuleflowEventArgs args)
        {
            try
            {
                Logger.Log("DnB.Shany.BusinessRules.Logic.engine_TaskEnded"
                    , 0
                    , Logger.LogCategories.Business
                    , Logger.LogPriority.InformationVerbose
                    , Logger.LogSeverity.Information, String.Format("Task Name: {0}, RuleFlow Name:{1}"
                    , args.Task.Name.ToString(), args.Ruleflow.Name.ToString()));

            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("args", args));
                list.Add(new KeyValuePair<string, object>("sender", sender));
                //list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));



                Logger.Log(string.Format("{0}-{1}", Errors.Error_6001002, ex.Message), 6001002, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6001002, ex.Message), ex.Message, ex);

            }

        }

        /// <summary>
        /// Rule Engine Task Ended Event
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="args"></param>
        void engine_TaskEnded(object sender, RuleflowEventArgs args)
        {
            try
            {
                string str = ((ILOG.Rules.RuleEngine)sender).GetParameterValues()["Teststr"] as string;
                string scoreResult = string.Empty;// ((ILOG.Rules.RuleEngine)sender).GetParameterValues()["FinalRank"] as string;
                string gradeResult = string.Empty;
                var e = ((ILOG.Rules.RuleEngine)sender).WorkingMemory.GetEnumerator();
                int countVar = 0;
                while (e.MoveNext())
                {
                    if (e.Current.GetType() == typeof(DnB.Shany.Application.BusinessEntities.CompanyScoreBeforeAfterEntityPair))
                    {
                        var value = (DnB.Shany.Application.BusinessEntities.CompanyScoreBeforeAfterEntityPair)e.Current;
                        string beforeFinalGrade = value.Before != null  ?  (value.Before.FinalGrade.HasValue ? value.Before.FinalGrade.ToString() :string.Empty  ) : string.Empty ;
                        string afterFinalGrade = value.After.FinalGrade.HasValue ? value.After.FinalGrade.ToString() : string.Empty;
                        string beforeFinalRank = value.Before != null ? (value.Before.FinalRank.HasValue ? value.Before.FinalRank.ToString(): string.Empty ): string.Empty ;
                        string afterFinalRank = value.After.FinalRank.HasValue ?   value.After.FinalRank.ToString() : string.Empty;
                        string afterAutoRank = value.After.AutoRank.HasValue ? value.After.AutoRank.ToString() : string.Empty;
                        scoreResult = " Score Before: " + beforeFinalRank + ", Score After: " + afterFinalRank + ", afterAutoRank: " + afterAutoRank;
                        gradeResult = " Grade Before: " + beforeFinalGrade + " Grade After: " + afterFinalGrade;
                    }
                    countVar++;
                }
                Logger.Log("DnB.Shany.BusinessRules.Logic.engine_TaskEnded"
                    , 103
                    , Logger.LogCategories.Business
                    , Logger.LogPriority.InformationVerbose
                    , Logger.LogSeverity.Information, String.Format("Task Name: {0}, RuleFlow Name:{1},Test Str Parameter: {2},Score: {3},Grade: {4}"
                    , args.Task.Name.ToString(), args.Ruleflow.Name.ToString(), str, scoreResult, gradeResult));


            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("args", args));
                list.Add(new KeyValuePair<string, object>("sender", sender));
                //list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));



                Logger.Log(string.Format("{0}-{1}", Errors.Error_6001003, ex.Message), 6001003, Logger.LogCategories.Business, ex, list);
                //throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6001003, ex.Message), ex.Message, ex);

            }
        }

        /// <summary>
        /// Rule Engine Ruleflow Started Event
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="args"></param>
        void engine_RuleflowStarted(object sender, RuleflowEventArgs args)
        {
            try
            {
                Logger.Log("DnB.Shany.BusinessRules.Logic.engine_RuleflowStarted"
                    , 0
                    , Logger.LogCategories.Business
                    , Logger.LogPriority.InformationVerbose
                    , Logger.LogSeverity.Information, String.Format("RuleFlow Name:{0}"
                    , args.Ruleflow.Name.ToString()));

            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("args", args));
                list.Add(new KeyValuePair<string, object>("sender", sender));
                //  list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));



                Logger.Log(string.Format("{0}-{1}", Errors.Error_6001004, ex.Message), 6001004, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6001004, ex.Message), ex.Message, ex);

            }
        }

        /// <summary>
        /// Rule Engine Ruleflow Ended Event
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="args"></param>
        void engine_RuleflowEnded(object sender, RuleflowEventArgs args)
        {
            try
            {
                Logger.Log("DnB.Shany.BusinessRules.Logic.engine_RuleflowEnded"
                    , 0
                    , Logger.LogCategories.Business
                    , Logger.LogPriority.InformationVerbose
                    , Logger.LogSeverity.Information, String.Format("RuleFlow Name:{0}"
                    , args.Ruleflow.Name.ToString()));

            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("args", args));
                list.Add(new KeyValuePair<string, object>("sender", sender));
                //    list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));



                Logger.Log(string.Format("{0}-{1}", Errors.Error_6001005, ex.Message), 6001005, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6001005, ex.Message), ex.Message, ex);

            }
        }

        /// <summary>
        /// Rule Engine Note Written Event
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        void engine_NoteWritten(object sender, NoteEventArgs e)
        {
            try
            {
                Logger.Log("DnB.Shany.BusinessRules.Logic.engine_NoteWritten"
                    , 0
                    , Logger.LogCategories.Business
                    , Logger.LogPriority.InformationVerbose
                    , Logger.LogSeverity.Information, String.Format("Note: {0}"
                    , e.Note.ToString()));

            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("args", e));
                list.Add(new KeyValuePair<string, object>("sender", sender));
                //list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));



                Logger.Log(string.Format("{0}-{1}", Errors.Error_6001006, ex.Message), 6001006, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6001006, ex.Message), ex.Message, ex);
            }
        }
        #endregion Rule Engine Events

        #region Private Methodes
        /// <summary>
        /// Get the BeforeAfterPair object
        /// </summary>
        /// <param name="beforeEntity"></param>
        /// <param name="afterEntity"></param>
        /// <returns></returns>
        private Object GetPairClassType(EntityObject beforeEntity, EntityObject afterEntity)
        {
            try
            {
                //1. Check if both of the entities are null
                if (beforeEntity == null && afterEntity == null) return null;

                //2. create an Assembly
                Assembly asm = Assembly.GetAssembly(typeof(CompanyBeforeAfterEntityPair));

                //3. Create an object who's propertyType
                //   is the same type as beforeEntity

                string mTypeStr = (beforeEntity != null) ? string.Format("{0}BeforeAfterEntityPair", beforeEntity.GetType().FullName) : ((afterEntity != null) ? string.Format("{0}BeforeAfterEntityPair", afterEntity.GetType().FullName) : string.Empty);

                var mPairType = asm.GetType(mTypeStr);

                if (mPairType == null) return null;

                Object obj = Activator.CreateInstance(mPairType, null);

                if (mPairType.GetProperty("Before") != null && beforeEntity != null)
                {
                    if (mPairType.GetProperty("Before").PropertyType.Equals(beforeEntity.GetType()))
                    {
                        obj.GetType().GetProperty("Before").SetValue(obj, beforeEntity, null);
                    }
                }
                if (mPairType.GetProperty("After") != null && afterEntity != null)
                {
                    if (mPairType.GetProperty("After").PropertyType.Equals(afterEntity.GetType()))
                    {
                        obj.GetType().GetProperty("After").SetValue(obj, afterEntity, null);
                    }
                }




                return obj;
            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("beforeEntity", beforeEntity));
                list.Add(new KeyValuePair<string, object>("afterEntity", afterEntity));
                //list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


                Logger.Log(string.Format("{0}-{1}", Errors.Error_6001001, ex.Message), 6001001, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6001001, ex.Message), ex.Message, ex);

            }
        }


        #endregion Private Methodes
    }
}

