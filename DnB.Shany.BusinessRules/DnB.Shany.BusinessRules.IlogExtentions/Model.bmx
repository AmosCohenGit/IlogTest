<?xml version="1.0" encoding="utf-8" standalone="yes"?>
<Model xmlns="http://schemas.ilog.com/Rules/1.1/BusinessModel">
  <Types>
    <Class Name="DnB.Shany.Application.BusinessEntities.Company" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField" IsExternal="true">
      <BaseType TypeRef="System.Object" />
      <Types>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" IsExternal="true">
          <BaseType TypeRef="System.Enum" />
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" IsExternal="true">
          <BaseType TypeRef="System.Enum" />
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" IsExternal="true">
          <BaseType TypeRef="System.Enum" />
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" IsExternal="true">
          <BaseType TypeRef="System.Enum" />
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" IsExternal="true">
          <BaseType TypeRef="System.Enum" />
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" IsExternal="true">
          <BaseType TypeRef="System.Enum" />
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" IsExternal="true">
          <BaseType TypeRef="System.Enum" />
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" IsExternal="true">
          <BaseType TypeRef="System.Enum" />
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" IsExternal="true">
          <BaseType TypeRef="System.Enum" />
        </Enum>
      </Types>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.SourceRecord_PickListField" IsExternal="true">
      <BaseType TypeRef="System.Object" />
      <Types>
        <Enum Name="DnB.Shany.Application.BusinessEntities.SourceRecord_PickListField+SourceRecordStatus" IsExternal="true">
          <BaseType TypeRef="System.Enum" />
        </Enum>
      </Types>
    </Class>
    <Class Name="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" IsExternal="true">
      <BaseType TypeRef="System.Object" />
    </Class>
    <Class Name="DnB.Shany.BusinessRules.IlogExtentions.IlogShanyOperations">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Method Name="AddDays" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Add Days {0} , {1}</Property>
          </Properties>
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="System.DateTime" Name="date" />
            <Parameter TypeRef="System.Double" Name="numOfDays" />
          </Parameters>
        </Method>
        <Method Name="AddDays" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Add Days {0}</Property>
          </Properties>
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="System.Double" Name="numOfDays" />
          </Parameters>
        </Method>
        <Method Name="AddMonths" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">AddMonths( {0} , {1} )</Property>
          </Properties>
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="System.DateTime" Name="date" />
            <Parameter TypeRef="System.Int32" Name="numOfMonths" />
          </Parameters>
        </Method>
        <Method Name="AddYears" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">AddYears ( {0} , {1} )</Property>
          </Properties>
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="System.DateTime" Name="date" />
            <Parameter TypeRef="System.Int32" Name="numOfYears" />
          </Parameters>
        </Method>
        <Method Name="ChangeCompanySubType" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">ChangeCompanySubType Entity {0} Description {1} Company {2}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="System.Object" Name="entity" />
            <Parameter TypeRef="System.String" Name="strValue" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="ChangeQueueStatus" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">ChangeQueueStatus QueueRecord {0} StatusName {1}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.QueueManager.BusinessEntities.QueueRecord" Name="record" />
            <Parameter TypeRef="System.String" Name="statusName" />
          </Parameters>
        </Method>
        <Method Name="GetDifferenceBetweenAmounts" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Get the difference between the after amount {0} and the before amount {1}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="System.Int32" Name="before" />
            <Parameter TypeRef="System.Int32" Name="after" />
          </Parameters>
        </Method>
        <Method Name="GetPercantage" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">GetPercantage  Number: {0} Percentage: {1}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="System.Double" Name="number" />
            <Parameter TypeRef="System.Double" Name="percentage" />
          </Parameters>
        </Method>
        <Method Name="GetPercantageChange" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Get The Percentage Change between before amount {0} and after amount {1}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="System.Double" Name="before" />
            <Parameter TypeRef="System.Double" Name="after" />
          </Parameters>
        </Method>
        <Method Name="GetPickListKeyFromValue" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">the PickList Key for entityType {0} and  field {1} when the Value of the field is {2}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="System.String" Name="entityType" />
            <Parameter TypeRef="System.String" Name="fieldName" />
            <Parameter TypeRef="System.String" Name="strValue" />
          </Parameters>
        </Method>
        <Method Name="GetPickListValueFromKey" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">the PickList Value for {0}  and field {1}  </Property>
          </Properties>
          <DeclaredType TypeRef="System.String" />
          <Parameters>
            <Parameter TypeRef="System.Object" Name="entity" />
            <Parameter TypeRef="System.String" Name="fieldName" />
          </Parameters>
        </Method>
        <Method Name="HasValue" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">the {0} has value</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="System.String" Name="value" />
          </Parameters>
        </Method>
        <Method Name="IsAuthorized" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">IsAuthorized {0}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="System.String" Name="operation" />
          </Parameters>
        </Method>
        <Method Name="MaxDate" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">MaxDate</Property>
          </Properties>
          <DeclaredType TypeRef="System.DateTime" />
        </Method>
        <Method Name="MinDate" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">MinDate</Property>
          </Properties>
          <DeclaredType TypeRef="System.DateTime" />
        </Method>
        <Method Name="Month" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Month {0}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="System.DateTime" Name="date" />
          </Parameters>
        </Method>
        <Method Name="SendNewsItem" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send the news item received in {0} with the  Template Name {1}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
          </Parameters>
        </Method>
        <Method Name="SendNewsItem" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send the news item received in {0}, with the  Template Name {1} ,Title  {2} , Status  {3}  ,To Destination {4}, Summary  {5} , Essential {6} ,Essential Type {7},Article summary {8}    ,News Item Type {9} ,News Item Sub Type {10} , Relate it to {11}</Property>
            <Property Name="UpdateObjectState">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
            <Parameter TypeRef="System.String" Name="title" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" Name="status" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" Name="destination" />
            <Parameter TypeRef="System.String" Name="summary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" Name="essential" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" Name="essentialType" />
            <Parameter TypeRef="System.String" Name="articleSummary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" Name="newsItemType" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" Name="newsItemSubType" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="SendNewsItem" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send the news item received in {0} with the  Template Name {1} ,Title : {2} , Status : {3} , Item Origin : {4} , Summary : {6} , Essential : {7} ,Essential Type {8} , Article summary :{9}  To Destination {5} , Relate it to {10}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
            <Parameter TypeRef="System.String" Name="title" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" Name="status" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" Name="origin" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" Name="destination" />
            <Parameter TypeRef="System.String" Name="summary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" Name="essential" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" Name="essentialType" />
            <Parameter TypeRef="System.String" Name="articleSummary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="SendNewsItem" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send the news item received in {0} with the  Template Name {1} ,Title : {2} , Status : {3} , Item Origin : {4} , Summary : {6} , Essential : {7} ,Essential Type {8} , Article summary :{9}  To Destination {5} , Relate it to {10}, SummaryA {11}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
            <Parameter TypeRef="System.String" Name="title" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" Name="status" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" Name="origin" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" Name="destination" />
            <Parameter TypeRef="System.String" Name="summary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" Name="essential" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" Name="essentialType" />
            <Parameter TypeRef="System.String" Name="articleSummary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
            <Parameter TypeRef="System.String" Name="SummaryA" />
          </Parameters>
        </Method>
        <Method Name="SendNewsItem" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send the news item received in {0} with the  Template Name {1} ,Title : {2} , Status : {3} , Item Origin : {4} , Summary : {6} , Essential : {7} ,Essential Type {8} , Article summary :{9}   Destination {5} , SubOrigin: {10}, Main chanpter name: {11} , Main chapter section: {12} , Is pending: {13} ,Relate it to {14}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
            <Parameter TypeRef="System.String" Name="title" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" Name="status" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" Name="origin" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" Name="destination" />
            <Parameter TypeRef="System.String" Name="summary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" Name="essential" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" Name="essentialType" />
            <Parameter TypeRef="System.String" Name="articleSummary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" Name="subOrigin" />
            <Parameter TypeRef="System.String" Name="mainChapterName" />
            <Parameter TypeRef="System.String" Name="mainChapterSection" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="SendNewsItem" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send the news item received in {0} with the  Template Name {1} ,Title  {2} , Status  {3} , Item Origin  {4} , Summary  {6} , Essential  {7} ,Essential Type {8} , Article summary {9}   Destination {5} , SubOrigin {10}, Main chapter name {11} , Main chapter section {12} , NewsItem analyst chapter A {13} , Section description A {14} , Is pending {15} ,Relate it to {16}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
            <Parameter TypeRef="System.String" Name="title" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" Name="status" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" Name="origin" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" Name="destination" />
            <Parameter TypeRef="System.String" Name="summary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" Name="essential" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" Name="essentialType" />
            <Parameter TypeRef="System.String" Name="articleSummary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" Name="subOrigin" />
            <Parameter TypeRef="System.String" Name="mainChapterName" />
            <Parameter TypeRef="System.String" Name="mainChapterSection" />
            <Parameter TypeRef="System.String" Name="newsItemAnalystChapter1" />
            <Parameter TypeRef="System.String" Name="sectionDescription1" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="SendNewsItem" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send the news item received in {0} with the  Template Name: {1} ,Title: {2} , Status: {3} , Item Origin: {4} , Summary: {6} , Essential: {7} ,Essential Type: {8} , Article summary: {9} To Destination {5} , SubOrigin: {10}, Main chapter name: {11} , Main chapter section: {12} , NewsItem analyst chapter A: {13} , Section description A: {14}, SummaryA: {15}, SummaryB: {16} , Is pending: {17} ,Relate it to {18}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
            <Parameter TypeRef="System.String" Name="title" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" Name="status" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" Name="origin" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" Name="destination" />
            <Parameter TypeRef="System.String" Name="summary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" Name="essential" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" Name="essentialType" />
            <Parameter TypeRef="System.String" Name="articleSummary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" Name="subOrigin" />
            <Parameter TypeRef="System.String" Name="mainChapterName" />
            <Parameter TypeRef="System.String" Name="mainChapterSection" />
            <Parameter TypeRef="System.String" Name="newsItemAnalystChapter1" />
            <Parameter TypeRef="System.String" Name="sectionDescription1" />
            <Parameter TypeRef="System.String" Name="summaryA" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" Name="summaryB" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="SendNewsItem" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send the news item received in {0} with the  Template Name {1} ,Title  {2} , Status  {3} , Item Origin  {4} , Summary  {6} , Essential  {7} ,Essential Type {8} , Article summary {9}   Destination {5} , SubOrigin {10}, StatusSummary {11} ,Main chapter name {12} , Main chapter section {13} , NewsItem analyst chapter A {14} , Section description A {15} , Is pending {16} ,Relate it to {17}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
            <Parameter TypeRef="System.String" Name="title" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" Name="status" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" Name="origin" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" Name="destination" />
            <Parameter TypeRef="System.String" Name="summary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" Name="essential" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" Name="essentialType" />
            <Parameter TypeRef="System.String" Name="articleSummary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" Name="subOrigin" />
            <Parameter TypeRef="System.String" Name="StatusSummary" />
            <Parameter TypeRef="System.String" Name="mainChapterName" />
            <Parameter TypeRef="System.String" Name="mainChapterSection" />
            <Parameter TypeRef="System.String" Name="newsItemAnalystChapter1" />
            <Parameter TypeRef="System.String" Name="sectionDescription1" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="SendNewsItem" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send the news item received in {0} with the  Template Name {1} ,Title  {2} , Status  {3} , Item Origin  {4} ,Destination {5} ,  Summary  {6} , Essential  {7} ,Essential Type {8} , Article summary {9} ,Main chapter name {10} , Main chapter section {11} , Relate it to {12}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
            <Parameter TypeRef="System.String" Name="title" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" Name="status" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" Name="origin" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" Name="destination" />
            <Parameter TypeRef="System.String" Name="summary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" Name="essential" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" Name="essentialType" />
            <Parameter TypeRef="System.String" Name="articleSummary" />
            <Parameter TypeRef="System.String" Name="mainChapterName" />
            <Parameter TypeRef="System.String" Name="mainChapterSection" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="SendNewsItem" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send the news item received in {0} with the  Template Name {1} ,Title  {2} , Status  {3} , Item Origin  {4} ,Destination {5} ,  Summary  {6} , Essential  {7} ,Essential Type {8} , Article summary {9} ,Main chapter name {10} , Main chapter section {11} ,NewsItemType {12}, NewsItemSubType {13},  Relate it to {14}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
            <Parameter TypeRef="System.String" Name="title" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" Name="status" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" Name="origin" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" Name="destination" />
            <Parameter TypeRef="System.String" Name="summary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" Name="essential" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" Name="essentialType" />
            <Parameter TypeRef="System.String" Name="articleSummary" />
            <Parameter TypeRef="System.String" Name="mainChapterName" />
            <Parameter TypeRef="System.String" Name="mainChapterSection" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" Name="newsItemType" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" Name="newsItemSubType" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="SendNewsItem" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send the news item received in {0} with the  Template Name {1} ,Title  {2} , Status  {3} , Item Origin  {4} ,Destination {5} ,  Summary  {6} , Essential  {7} ,Essential Type {8} , Article summary {9} ,Status Summary {10} , summaryA {11} , SummaryB {12}, newsItemType{13},newsItemSubType {14}, Sum {15} , InternalNote {16} , Relate it to {17}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
            <Parameter TypeRef="System.String" Name="title" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" Name="status" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" Name="origin" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" Name="destination" />
            <Parameter TypeRef="System.String" Name="summary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" Name="essential" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" Name="essentialType" />
            <Parameter TypeRef="System.String" Name="articleSummary" />
            <Parameter TypeRef="System.String" Name="StatusSummary" />
            <Parameter TypeRef="System.String" Name="summaryA" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" Name="summaryB" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" Name="newsItemType" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" Name="newsItemSubType" />
            <Parameter TypeRef="System.Single" Name="Sum" />
            <Parameter TypeRef="System.String" Name="InternalNote" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="SendNewsItem" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send the news item received in {0} with the  Template Name {1} ,Title  {2} , Status  {3} , Item Origin  {4} ,Destination {5} ,  Summary  {6} , Essential  {7} ,Essential Type {8} , Article summary {9} ,Main chapter name {10} , Main chapter section {11}, Publish Date {12} , Relate it to {13}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
            <Parameter TypeRef="System.String" Name="title" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" Name="status" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" Name="origin" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" Name="destination" />
            <Parameter TypeRef="System.String" Name="summary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" Name="essential" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" Name="essentialType" />
            <Parameter TypeRef="System.String" Name="articleSummary" />
            <Parameter TypeRef="System.String" Name="mainChapterName" />
            <Parameter TypeRef="System.String" Name="mainChapterSection" />
            <Parameter TypeRef="System.DateTime" Name="publishDate" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="SendNewsItem" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send the news item received in {0} with the  Template Name {1} ,Title  {2} , Status  {3} , Item Origin  {4} ,Destination {5} ,  Summary  {6} , Essential  {7} ,Essential Type {8} , Article summary {9} ,Main chapter name {10} , Main chapter section {11}, NewsItemType {14} , Publish Date {12} , Relate it to {13}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
            <Parameter TypeRef="System.String" Name="title" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" Name="status" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" Name="origin" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" Name="destination" />
            <Parameter TypeRef="System.String" Name="summary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" Name="essential" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" Name="essentialType" />
            <Parameter TypeRef="System.String" Name="articleSummary" />
            <Parameter TypeRef="System.String" Name="mainChapterName" />
            <Parameter TypeRef="System.String" Name="mainChapterSection" />
            <Parameter TypeRef="System.DateTime" Name="publishDate" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" Name="newsItemType" />
          </Parameters>
        </Method>
        <Method Name="SendNewsItem" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send the news item received in {0} with the  Template Name {1} ,Title  {2} , Status  {3} , Item Origin  {4} ,Destination {5} ,  Summary  {6} , Essential  {7} ,Essential Type {8} , Article summary {9} ,Main chapter name {10} , Main chapter section {11} , SummaryA {12}, SummaryB{13}, Relate it to {14}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
            <Parameter TypeRef="System.String" Name="title" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" Name="status" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" Name="origin" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" Name="destination" />
            <Parameter TypeRef="System.String" Name="summary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" Name="essential" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" Name="essentialType" />
            <Parameter TypeRef="System.String" Name="articleSummary" />
            <Parameter TypeRef="System.String" Name="mainChapterName" />
            <Parameter TypeRef="System.String" Name="mainChapterSection" />
            <Parameter TypeRef="System.String" Name="summaryA" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" Name="summaryB" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="SendNewsItem" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send the news item received in {0} with the  Template Name {1} ,Title  {2} , Status  {3} , Item Origin  {4} ,Destination {5} ,  Summary  {6} , Essential  {7} ,Essential Type {8} , Article summary {9} ,Main chapter name {10} , Main chapter section {11} , StatusSummary {12} , SummaryA {13}, SummaryB{14},NewsItemType {15}, NewsItemSubType {16},  Relate it to {17}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
            <Parameter TypeRef="System.String" Name="title" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" Name="status" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" Name="origin" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" Name="destination" />
            <Parameter TypeRef="System.String" Name="summary" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" Name="essential" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" Name="essentialType" />
            <Parameter TypeRef="System.String" Name="articleSummary" />
            <Parameter TypeRef="System.String" Name="mainChapterName" />
            <Parameter TypeRef="System.String" Name="mainChapterSection" />
            <Parameter TypeRef="System.String" Name="StatusSummary" />
            <Parameter TypeRef="System.String" Name="summaryA" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" Name="summaryB" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" Name="newsItemType" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" Name="newsItemSubType" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="SendToQueue" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Send  {4} to queue {1} with userName : {2},  priority : {3} , status Name {5}  with {0} received</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.QueueManager.BusinessEntities.QueueRecord" Name="record" />
            <Parameter TypeRef="System.String" Name="queueName" />
            <Parameter TypeRef="System.String" Name="userName" />
            <Parameter TypeRef="System.Byte" Name="priority" />
            <Parameter TypeRef="System.Object" Name="entity" />
            <Parameter TypeRef="System.String" Name="statusName" />
          </Parameters>
        </Method>
        <Method Name="SetNewTemplate" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">SetNewTemplate ({0},{1})</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
          </Parameters>
        </Method>
        <Method Name="SetSourcerRecordStatus" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Change Source Record Status: Source Record {0}, Status {1}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Import.BusinessEntities.SourceRecord" Name="sourceRecord" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.SourceRecord_PickListField+SourceRecordStatus" Name="status" />
          </Parameters>
        </Method>
        <Method Name="SetTemplate" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">SetTemplate ({0},{1})</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters" Name="newsItemprms" />
            <Parameter TypeRef="System.String" Name="newsItemTemplateName" />
          </Parameters>
        </Method>
        <Method Name="Today" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Today</Property>
          </Properties>
          <DeclaredType TypeRef="System.DateTime" />
        </Method>
        <Method Name="Year" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Year {0}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="System.DateTime" Name="date" />
          </Parameters>
        </Method>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Import.BusinessEntities.SourceRecord" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.QueueManager.BusinessEntities.QueueRecord" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Struct Name="System.Boolean" IsExternal="true">
      <BaseType TypeRef="System.ValueType" />
      <Interfaces>
        <Interface TypeRef="System.IComparable" />
        <Interface TypeRef="System.IConvertible" />
      </Interfaces>
    </Struct>
    <Class Name="System.Byte" IsExternal="true">
      <BaseType TypeRef="System.ValueType" />
      <Interfaces>
        <Interface TypeRef="System.IComparable" />
        <Interface TypeRef="System.IFormattable" />
        <Interface TypeRef="System.IConvertible" />
      </Interfaces>
    </Class>
    <Interface Name="System.Collections.IEnumerable" IsExternal="true" />
    <Interface Name="System.ComponentModel.INotifyPropertyChanged" IsExternal="true" />
    <Interface Name="System.ComponentModel.INotifyPropertyChanging" IsExternal="true" />
    <Class Name="System.Data.Objects.DataClasses.EntityObject" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.StructuralObject" />
      <Interfaces>
        <Interface TypeRef="System.Data.Objects.DataClasses.IEntityWithKey" />
        <Interface TypeRef="System.Data.Objects.DataClasses.IEntityWithChangeTracker" />
        <Interface TypeRef="System.Data.Objects.DataClasses.IEntityWithRelationships" />
      </Interfaces>
    </Class>
    <Interface Name="System.Data.Objects.DataClasses.IEntityWithChangeTracker" IsExternal="true" />
    <Interface Name="System.Data.Objects.DataClasses.IEntityWithKey" IsExternal="true" />
    <Interface Name="System.Data.Objects.DataClasses.IEntityWithRelationships" IsExternal="true" />
    <Class Name="System.Data.Objects.DataClasses.StructuralObject" IsExternal="true">
      <BaseType TypeRef="System.Object" />
      <Interfaces>
        <Interface TypeRef="System.ComponentModel.INotifyPropertyChanging" />
        <Interface TypeRef="System.ComponentModel.INotifyPropertyChanged" />
      </Interfaces>
    </Class>
    <Struct Name="System.DateTime" IsExternal="true">
      <BaseType TypeRef="System.ValueType" />
      <Interfaces>
        <Interface TypeRef="System.IComparable" />
        <Interface TypeRef="System.IFormattable" />
        <Interface TypeRef="System.IConvertible" />
      </Interfaces>
    </Struct>
    <Struct Name="System.Double" IsExternal="true">
      <BaseType TypeRef="System.ValueType" />
      <Interfaces>
        <Interface TypeRef="System.IComparable" />
        <Interface TypeRef="System.IFormattable" />
        <Interface TypeRef="System.IConvertible" />
      </Interfaces>
    </Struct>
    <Class Name="System.Enum" IsExternal="true">
      <BaseType TypeRef="System.ValueType" />
      <Interfaces>
        <Interface TypeRef="System.IComparable" />
        <Interface TypeRef="System.IFormattable" />
        <Interface TypeRef="System.IConvertible" />
      </Interfaces>
    </Class>
    <Interface Name="System.ICloneable" IsExternal="true" />
    <Interface Name="System.IComparable" IsExternal="true" />
    <Interface Name="System.IConvertible" IsExternal="true" />
    <Interface Name="System.IFormattable" IsExternal="true" />
    <Struct Name="System.Int32" IsExternal="true">
      <BaseType TypeRef="System.ValueType" />
      <Interfaces>
        <Interface TypeRef="System.IComparable" />
        <Interface TypeRef="System.IFormattable" />
        <Interface TypeRef="System.IConvertible" />
      </Interfaces>
    </Struct>
    <Class Name="System.Object" IsExternal="true" />
    <Class Name="System.Single" IsExternal="true">
      <BaseType TypeRef="System.ValueType" />
      <Interfaces>
        <Interface TypeRef="System.IComparable" />
        <Interface TypeRef="System.IFormattable" />
        <Interface TypeRef="System.IConvertible" />
      </Interfaces>
    </Class>
    <Class Name="System.String" IsExternal="true">
      <BaseType TypeRef="System.Object" />
      <Interfaces>
        <Interface TypeRef="System.IComparable" />
        <Interface TypeRef="System.ICloneable" />
        <Interface TypeRef="System.IConvertible" />
        <Interface TypeRef="System.Collections.IEnumerable" />
      </Interfaces>
    </Class>
    <Class Name="System.ValueType" IsExternal="true">
      <BaseType TypeRef="System.Object" />
    </Class>
    <Struct Name="System.Void" IsExternal="true">
      <BaseType TypeRef="System.ValueType" />
    </Struct>
  </Types>
</Model>