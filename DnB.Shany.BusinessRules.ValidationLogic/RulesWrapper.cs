using System;
using System.Collections.Generic;
using System.Data.Objects.DataClasses;
using System.Reflection;
using DnB.Shany.Application.BusinessEntities;
using DnB.Shany.BusinessRules.Entities;
using DnB.Shany.QueueManager.BusinessEntities;
using ILOG.Rules;
using System.IO;
using DnB.Shany.Common;
using DnB.Shany.Core.BusinessEntities;



namespace DnB.Shany.BusinessRules.ValidationLogic
{
    /// <summary>
    /// Rules logic
    /// </summary>
    public class RulesWrapper
    {
        #region Private Parameters
        //enum RulesPackageType { _shanyvalidatePackage = 1, _shanyPackage };
        private const String SHANY_VALIDATION_PACKAGE = "DnB.Shany.BusinessRules.Validation";
        private const string CLASS_NAME = "ShanyRulesValidation";
        
        
        private static object _locker = new object();
        private static object _lockerLoader = new object();
        private static Dictionary<string, RuleSet> instanceDictionary = new Dictionary<string, RuleSet>();

        #endregion Private Parameters

        #region Public Methodes
        /// <summary>
        /// return if entity is valid by ILOG Rules
        /// </summary>
        /// <param name="useCaseKey">the use case key to process (must be defined as ILOG Ruleflow</param>  
        /// <param name="entity">entity to valited</param>
        /// <param name="relatedEntities">related entities to the validation</param>        
        /// <returns>true if entity is valid</returns>
        public bool IsValid(string useCaseKey
                            , string useCaseFolder
                            ,string useBusinessRuleAssembly
                            , EntityObject beforeEntity
                            , EntityObject afterEntity
                            , Dictionary<Type, EntityObject> relatedEntities
                            , ref ShanyValidationResult valResults
            )
        {
            try
            {
                Logger.Log("Enter - DnB.Shany.BusinessRules.ValidationLogic.IsValid", 0, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

                //1. Check if the fields (useCaseKey, 
                //   beforeEntity, afterEntity) are not null
                if (useCaseKey.Trim().Length == 0 ||
                    (beforeEntity == null && afterEntity == null))
                {
                    Logger.Log(Errors.Error_6002007, 6002007, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
                    throw new ShanyException(ErrorsFriendly.Error_6002007, ErrorsFriendly.Error_6002007);
                }  
                    
                    

                //2. Create the rule engine, 
                //   load the rules and select the ruleflow.
                String strBusinessRulesPackage = SHANY_VALIDATION_PACKAGE;
                if (useCaseFolder.Trim() != String.Empty)
                    strBusinessRulesPackage = String.Format("{0}.{1}", strBusinessRulesPackage, useCaseFolder);

                #region Init RuleEngine
                RuleEngine engine = new RuleEngine();

                // create ruleset instance
                RuleSet ruleSet = null;
               

                    try
                    {
                            #region Old
                //        lock (_locker)
                //{
                //    ShanyRulesValidation o;

                //    try
                //    {
                //        if (instanceDictionary.ContainsKey(useBusinessRuleAssembly) && instanceDictionary[useBusinessRuleAssembly] != null)
                //        {
                //            ruleSet = instanceDictionary[useBusinessRuleAssembly];
                //        }
                //        else
                //        {
                //             o = new ShanyRulesValidation();
                //            ruleSet = o as RuleSet;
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
                //        return false;
                //    }
                //}
#endregion Old
                           
                            ruleSet = new ShanyRulesValidation();
                                   
                            engine.RuleSet = ruleSet;

                   }
                    catch (Exception ex)
                    {

                        List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                        if (beforeEntity != null) list.Add(new KeyValuePair<string, object>("beforeEntity", beforeEntity));
                        if (afterEntity != null) list.Add(new KeyValuePair<string, object>("afterEntity", afterEntity));
                        if (relatedEntities != null) list.Add(new KeyValuePair<string, object>("relatedEntities", relatedEntities));
                        if (ruleSet != null) list.Add(new KeyValuePair<string, object>("ruleSet", ruleSet));
                        if (string.IsNullOrEmpty(useBusinessRuleAssembly)) list.Add(new KeyValuePair<string, object>("assemblyName", useBusinessRuleAssembly));
                        if (CLASS_NAME != null) list.Add(new KeyValuePair<string, object>("CLASS_NAME", CLASS_NAME));
                        if (useBusinessRuleAssembly != null) list.Add(new KeyValuePair<string, object>("useBusinessRuleAssembly", useBusinessRuleAssembly));


                        Logger.Log(string.Format("{0}:{1}-{2}  ===> Error on setting engine.RuleSet IsValid", Errors.Error_60010020, useCaseKey, ex.Message), 21000, Logger.LogCategories.System, ex, list);
                        return false;
                    }
                


                Ruleflow rFlow = engine.RuleSet.Ruleflows[strBusinessRulesPackage, useCaseKey];


                //check if rule exists
                if ((rFlow == null) || (!engine.RuleSet.Ruleflows.Contains(rFlow)))
                {
                    valResults.Isvalid = true;
                    return true;
                }

                engine.Ruleflow = rFlow;


                #region RaiseRuleEnginEvents
                engine.TaskStarted += new RuleflowEventHandler(engine_TaskStarted);
                engine.RuleflowStarted += new RuleflowEventHandler(engine_RuleflowStarted);
                engine.NoteWritten += new EventHandler<NoteEventArgs>(engine_NoteWritten);
                engine.RuleflowEnded += new RuleflowEventHandler(engine_RuleflowEnded);
                engine.TaskEnded += new RuleflowEventHandler(engine_TaskEnded);
                #endregion RaiseRuleEnginEvents


                #endregion Init RuleEngine

                //3. Check the type of the relatedEntitiy 
                //   and assert to ilog rule engine
                if (relatedEntities != null)
                {
                    foreach (var Pair in relatedEntities)
                    {
                        engine.Assert(Pair.Value);
                    }
                }

                //4. Set value to pShanyValidationResult Parameter
                engine.SetParameterValue("pShanyValidationResult", valResults);

                //5. Check if the type of the beforeEntity 
                //   is equal to the type of the afterEntity
                //   and asset to ilog rule engine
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
                        Logger.Log(Errors.Error_6002008, 6002008, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
                        throw new ShanyException(ErrorsFriendly.Error_6002008, ErrorsFriendly.Error_6002008);
                    }

                }
                else if (beforeEntity == null && afterEntity == null)
                {
                    //do nothing
                }
                else
                {
                    Logger.Log(Errors.Error_6002009, 6002009, Logger.LogCategories.Business, Logger.LogPriority.High, Logger.LogSeverity.Error, "DnB.Shany.BusinessRules.Logic.ProcessUseCase");
                    throw new ShanyException(ErrorsFriendly.Error_6002009, ErrorsFriendly.Error_6002009);
                }

                //4. Execute the business rules.
                engine.Execute();

                Logger.Log("Leave - DnB.Shany.BusinessRules.ValidationLogic.IsValid", 0, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

                return (Boolean)engine.GetParameterValues()["pIsValid"];
            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("useCaseKey", useCaseKey));
                list.Add(new KeyValuePair<string, object>("useCaseFolder", useCaseFolder));
                list.Add(new KeyValuePair<string, object>("beforeEntity", beforeEntity));
                list.Add(new KeyValuePair<string, object>("afterEntity", afterEntity));
                list.Add(new KeyValuePair<string, object>("relatedEntities", relatedEntities));
                //list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));
                Logger.Log(string.Format("{0}:{1}-{2}", Errors.Error_6002001, useCaseKey, ex.Message), 6002001, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6002001, ex.Message), ex.Message, ex);

            }
        }


        /// <summary>
        /// 
        /// </summary>
        public void LoadAllIlogsRules()
        {
            Logger.Log("Enter - DnB.Shany.BusinessRules.ValidationLogic.LoadAllIlogsRules", 5358, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

            try
            {
                lock (_lockerLoader)
                {
                    RuleSet ruleSet = new ShanyRulesValidation();
                    if (!instanceDictionary.ContainsKey(SHANY_VALIDATION_PACKAGE))
                    {
                        instanceDictionary.Add(SHANY_VALIDATION_PACKAGE, ruleSet);
                    }
                }

            }
            catch (Exception ex)
            {
                List<KeyValuePair<string, object>> list = new List<KeyValuePair<string, object>>();
                list.Add(new KeyValuePair<string, object>("useBusinessRuleAssembly", SHANY_VALIDATION_PACKAGE));
                Logger.Log(string.Format("Error Loading SHANY_VALIDATION_PACKAGE - {0}", ex.Message), 60010070, Logger.LogCategories.System, ex, list);              
            }

            Logger.Log("Leave - DnB.Shany.BusinessRules.ValidationLogic.LoadAllIlogsRules", 5360, Logger.LogCategories.Business, Logger.LogPriority.InformationVerbose, Logger.LogSeverity.Information);

        }
        #endregion Public Methodes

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


                Logger.Log(string.Format("{0}-{1}", Errors.Error_6002009, ex.Message), 6002009, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6002009, ex.Message), ex.Message, ex);

            }
        }


        #endregion Private Methodes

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
                list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));
               

                Logger.Log(string.Format("{0}-{1}", Errors.Error_6002002, ex.Message), 6002002, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6002002 ,ex.Message), ex.Message, ex);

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
                list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));
               

                Logger.Log(string.Format("{0}-{1}", Errors.Error_6002003 , ex.Message), 6002003, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6002003 , ex.Message), ex.Message, ex);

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
                list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));
               

                Logger.Log(string.Format("{0}-{1}", Errors.Error_6002004, ex.Message), 6002004, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6002004 , ex.Message), ex.Message, ex);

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
                list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));
                

                Logger.Log(string.Format("{0}-{1}", Errors.Error_6002005,ex.Message), 6002005, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6002005, ex.Message), ex.Message, ex);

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
                list.Add(new KeyValuePair<string, object>("StackTrace", System.Environment.StackTrace));


                Logger.Log(string.Format("{0}-{1}", Errors.Error_6002006, ex.Message), 6002006, Logger.LogCategories.Business, ex, list);
                throw new ShanyException(string.Format("{0}-{1}", ErrorsFriendly.Error_6002006 , ex.Message), ex.Message, ex);
            }
        }
        #endregion Rule Engine Events

    }
}
