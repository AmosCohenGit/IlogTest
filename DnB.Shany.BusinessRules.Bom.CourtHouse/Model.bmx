<?xml version="1.0" encoding="utf-8" standalone="yes"?>
<Model xmlns="http://schemas.ilog.com/Rules/1.1/BusinessModel">
  <Types>
    <Class Name="DnB.Shany.Application.BusinessEntities.Address">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="AddressStatus" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="AddressStatusDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="AddressType" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="AddressTypeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Appartment">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Area">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="BankBranch">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.BankBranch" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Building">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="City">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.City" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CityPostCell">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.City" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Company">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateAddress" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Address" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
          </Parameters>
        </Method>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreationDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Deleted">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="District">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DnBSource" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="DnBSourceDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Entrance">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Farm">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Floor">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="FreeAddress">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Hall">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Latitude">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Longitude">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MilitaryPost">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MobileMail">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Office">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PastRegulations" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="PastRegulationsDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="PostCell">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="RegionArea">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Room">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Store">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Street">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Street" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="StreetNo">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Subdistrict">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdateDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Wing">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ZipCode">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ZipCodePostCell" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="ZipCodePostCellDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.Alert">
      <Properties>
        <Property Name="Unresolved">True</Property>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="AlertDate">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AlertStatus">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AlertSumShow">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AlertToCase">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.AlertToCase" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateAlert" IsStatic="true">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Alert" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Int32" Name="alertStatus" />
            <Parameter TypeRef="System.DateTime" Name="alertDate" />
            <Parameter TypeRef="System.Int32" Name="alertSumShow" />
          </Parameters>
        </Method>
        <Property Name="CreatedBy">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreationDate">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Deleted">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ID">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPending">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdateDate">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdatedBy">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.AlertBeforeAfterEntityPair">
      <Properties>
        <Property Name="Unresolved">True</Property>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Alert" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Alert" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.AlertToCase">
      <Properties>
        <Property Name="Unresolved">True</Property>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="Alert">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Alert" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CaseID">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CourtID">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateAlertToCase" IsStatic="true">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.AlertToCase" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Guid" Name="caseID" />
            <Parameter TypeRef="System.Guid" Name="courtID" />
          </Parameters>
        </Method>
        <Property Name="CreatedBy">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreationDate">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Deleted">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ID">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPending">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdateDate">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdatedBy">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.AlertToCaseBeforeAfterEntityPair">
      <Properties>
        <Property Name="Unresolved">True</Property>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.AlertToCase" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.AlertToCase" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.BankBranch" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CaseDocuments">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="Box">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CanceledDecision">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CaseNumber">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ConfirmationNumber">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CourtCase">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CourtCase" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateCaseDocuments" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CaseDocuments" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.String" Name="caseNumber" />
            <Parameter TypeRef="System.Int32" Name="confirmationNumber" />
            <Parameter TypeRef="System.DateTime" Name="descisionDate" />
            <Parameter TypeRef="System.DateTime" Name="docCreationDate" />
            <Parameter TypeRef="System.String" Name="partyName" />
            <Parameter TypeRef="System.String" Name="canceledDecision" />
            <Parameter TypeRef="System.String" Name="decisionName" />
          </Parameters>
        </Method>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreationDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DecisionName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Deleted">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DescisionDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Details">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DocCreationDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DocumentURL">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PartyName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdateDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CaseDocumentsBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CaseDocuments" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CaseDocuments" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CaseSide">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CaseNumber">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Company">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyText">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CourtCase">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CourtCase" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateCaseSide" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CaseSide" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.String" Name="standName" />
            <Parameter TypeRef="System.String" Name="representative" />
            <Parameter TypeRef="System.String" Name="partyName" />
            <Parameter TypeRef="System.String" Name="representedBy" />
            <Parameter TypeRef="System.Int32" Name="partyStatus" />
            <Parameter TypeRef="System.Int32" Name="newsPublished" />
            <Parameter TypeRef="System.String" Name="isDeleted" />
          </Parameters>
        </Method>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreationDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Deleted">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsDeleted">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsPublished">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PartyName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PartyStatus">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Representative">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="RepresentedBy">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="StandName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdateDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CaseSideBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CaseSide" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CaseSide" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CaseStatusHistory">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CaseNumber">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CourtCase">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CourtCase" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CourtName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateCaseStatusHistory" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CaseStatusHistory" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.String" Name="caseNumber" />
            <Parameter TypeRef="System.String" Name="status" />
            <Parameter TypeRef="System.DateTime" Name="date" />
            <Parameter TypeRef="System.String" Name="reason" />
            <Parameter TypeRef="System.String" Name="outcome" />
          </Parameters>
        </Method>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreationDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Date">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Deleted">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Outcome">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Reason">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Status">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdateDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CaseStatusHistoryBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CaseStatusHistory" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CaseStatusHistory" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CaseToNews">
      <Properties>
        <Property Name="Unresolved">True</Property>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CaseNumber">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CourtCase">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CourtCase" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateCaseToNews" IsStatic="true">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CaseToNews" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.String" Name="caseNumber" />
            <Parameter TypeRef="System.Guid" Name="newsID" />
          </Parameters>
        </Method>
        <Property Name="CreatedBy">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreationDate">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Deleted">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ID">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPending">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsID">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdateDate">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdatedBy">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.City" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.Company">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="Aguda_address">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Aguda_Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Aguda_Number">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Aguda_supervisor">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Aguda_Type">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Aguda_Yishuv">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Amuta_Address">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Amuta_amutaNumber">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Amuta_EnglishName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Amuta_HebrewName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Amuta_HighestSalariesForYear">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Amuta_NihulTakinStatus">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Amuta_NihulTakinStatusDate" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Amuta_NihulTakinStatusDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Amuta_NihulTakinStatusYear">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Amuta_Salaries">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Amuta_Status">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyClassificationType" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyClassificationTypeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CompanyLegalType" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="CompanyLegalTypeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CompanyManagement">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyManagement" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyType" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyTypeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Contractor_Classifications">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Court">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Court" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CourtCaseNumber">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateCompany" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Int32" Name="status" />
            <Parameter TypeRef="System.Int32" Name="duns" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Boolean" Name="isMale" />
          </Parameters>
        </Method>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreationDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Deleted">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Duns">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EstablishDate" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.DateTime" />
        </Property>
        <Property Name="EstablishDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="EstablishYear" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="EstablishYearDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="EstimatedTurnover" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int64" />
        </Property>
        <Property Name="EstimatedTurnoverDate" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.DateTime" />
        </Property>
        <Property Name="EstimatedTurnoverDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="EstimatedTurnoverDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ILCompanyId">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ILCompanyIdOld">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IncomeTaxCaseNumber">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="InquiryStatus" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="InquiryStatusDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="InquiryStatusUpdateDate" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="InquiryStatusUpdateDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="IsAstrategic" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="IsAstrategicDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="IsBranch">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsContinueActivity" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="IsContinueActivityDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="IsMale">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPalestinian" IsExtended="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPalestinianDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="JoinedILClientsNum">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="JoinedILClientsNum2">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="JoinedILClientsNum3">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="LimitationEndDate" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="LimitationEndDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="LimitationStatus" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="LimitationStatusDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="LiquidationOrderDate" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.DateTime" />
        </Property>
        <Property Name="LiquidationOrderDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ManualEmployeesCount" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="ManualEmployeesCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="MatcherResultId">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NameOld">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NumberInYalkot">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PasharCancelationType" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="PasharCancelationTypeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="PasharOrderCancelationDate" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.DateTime" />
        </Property>
        <Property Name="PasharOrderCancelationDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="PasharOrderDate" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.DateTime" />
        </Property>
        <Property Name="PasharOrderDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="PrimaryAddress">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Address" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PrimaryCompanyName">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PrimaryCompanyScoreID">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PrimaryCompanySicDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="PrimaryCompanySicName" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.String" />
        </Property>
        <Property Name="PrimaryEmail">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Email" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PrimaryEmpoyeesStatistic">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.EmployeesStatistics" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PrimaryPhone">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Phone" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PrimarySic">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Sic" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PrimerySicOld">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Sic" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Professional_Classification">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ReceivershipOrderDate" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.DateTime" />
        </Property>
        <Property Name="ReceivershipOrderDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="SalesStartDate" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.DateTime" />
        </Property>
        <Property Name="SalesStartDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Size" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="SizeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="StartActivityDate" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.DateTime" />
        </Property>
        <Property Name="StartActivityDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="StartActivityYear" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="StartActivityYearDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Status">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="StopActivityReason">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TamirAmuta2_LocationTamir">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TamirAmuta2_ManagerTamir">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TamirHotel2_LocationTamir">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdateDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="WebSite">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.Company_PickListFiled">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Types>
        <Enum Name="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyClassificationType">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="CompanyClassificationType_Foreign" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyClassificationType" />
            </Field>
            <Field Name="CompanyClassificationType_Privare" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyClassificationType" />
            </Field>
            <Field Name="CompanyClassificationType_Public" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyClassificationType" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Aguda" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="Amuta" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="Branch" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="Company" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="CooperativeSociety" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="Corporation" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="DealersUnion" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="DealersUnion_Eylat" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="Factory" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="ForeignPartnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="GeneralPartnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="GovernmentCompany" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="GovernmentInstitution" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="Hakdesh" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="Hotel" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="IndividualOwnedBusinesses" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="LimitedPartnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="NonProfitOrganization" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="Partnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="PoliticalParty" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="PublicInstitution" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="RegisteredPartnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+InquiryStatus">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="ERROR" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+InquiryStatus" />
            </Field>
            <Field Name="NO_ANSWER" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+InquiryStatus" />
            </Field>
            <Field Name="NO_SELECTION" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+InquiryStatus" />
            </Field>
            <Field Name="SUSPECT_AS_NOT_ACTIVE" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+InquiryStatus" />
            </Field>
            <Field Name="TO_FIX" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+InquiryStatus" />
            </Field>
            <Field Name="UPDATED" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+InquiryStatus" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+LimitationStatus">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="LimitationStatus_Limited" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+LimitationStatus" />
            </Field>
            <Field Name="LimitationStatus_LimitedInThePast" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+LimitationStatus" />
            </Field>
            <Field Name="LimitationStatus_NotLimited" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+LimitationStatus" />
            </Field>
            <Field Name="LimitationStatus_SevereLimitation" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+LimitationStatus" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Status_Active" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_ActiveInReceivership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_ActiveUnderLiquidator" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AgudaActive" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AgudaCancelled" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AgudaDisassembly" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_Amuta_DeletedNoResponse" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AmutaAmutaDeleted" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AmutaApprovedAmuta" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AmutaCanceledByRashamDecision" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AmutaCancellationByFounderRequest" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AmutaCancellationPrintingCertificate" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AmutaDestroyedByCourt" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AmutaDisassemblyProcedure" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AmutaDisassemblyRequestToCourt" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AmutaInDeleting" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AmutaInRegistrationProcess" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AmutaNotActive" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AmutaRegistrationRefusal" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AmutaRevivalAmuta" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_AmutaWillinglyDisassembly" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_Deleted" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_EndOfActivity" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_Establishment" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_InDelete" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_InDeleteProcess" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_InLiquidatio" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_InReceivership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_LiquidationOrderCancellation" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_NotActive" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_PasharOrderCancellation" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
            <Field Name="Status_Registration" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+Status" />
            </Field>
          </Members>
        </Enum>
      </Types>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyManagement">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="AllowAdvertisingInProducts">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AvoidChangeAddressNewsItem">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AvoidChangeManagerNewsItem">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AvoidChangeNameNewsItem">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AvoidChangeStockOwnerNewsItem">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AvoidPublishCustomerData">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AvoidPublishInDuns100">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AvoidPublishInDunsGlobal">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AvoidPublishInDunsGuide">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="BlockShowReport">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="BlockUpdateReport">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Company">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanySize">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ComplaintOpenDescription">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ConnectionTime">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateCompanyManagement" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyManagement" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.Boolean" Name="sendFaultAccountFile" />
            <Parameter TypeRef="System.Boolean" Name="sendApprovalDeleyFile" />
            <Parameter TypeRef="System.Boolean" Name="sendBankApprovedAccountFile" />
            <Parameter TypeRef="System.Boolean" Name="allowAdvertisingInProducts" />
            <Parameter TypeRef="System.Boolean" Name="marketingPool" />
            <Parameter TypeRef="System.Int32" Name="companySize" />
            <Parameter TypeRef="System.Boolean" Name="isDummy" />
            <Parameter TypeRef="System.Boolean" Name="isSuspectedAsUnActive" />
            <Parameter TypeRef="System.Boolean" Name="isIncorrect" />
            <Parameter TypeRef="System.Boolean" Name="isNoAnswer" />
            <Parameter TypeRef="System.Boolean" Name="isCompanyProblematic" />
            <Parameter TypeRef="System.Boolean" Name="isNewsItemAvoided" />
            <Parameter TypeRef="System.Boolean" Name="avoidChangeNameNewsItem" />
            <Parameter TypeRef="System.Boolean" Name="avoidChangeAddressNewsItem" />
            <Parameter TypeRef="System.Boolean" Name="avoidChangeManagerNewsItem" />
            <Parameter TypeRef="System.Boolean" Name="avoidChangeStockOwnerNewsItem" />
            <Parameter TypeRef="System.Boolean" Name="isFaxBlocked" />
            <Parameter TypeRef="System.Boolean" Name="isDistributionBlocked" />
            <Parameter TypeRef="System.Boolean" Name="isRemovedViewing" />
            <Parameter TypeRef="System.Boolean" Name="sendBankFaultAccountFile" />
            <Parameter TypeRef="System.Boolean" Name="avoidPublishInDunsGuide" />
            <Parameter TypeRef="System.Boolean" Name="avoidPublishInDuns100" />
            <Parameter TypeRef="System.Boolean" Name="isComplaintOpen" />
            <Parameter TypeRef="System.Boolean" Name="informativeInformation" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Boolean" Name="avoidPublishInDunsGlobal" />
            <Parameter TypeRef="System.Boolean" Name="isStrategic" />
            <Parameter TypeRef="System.Boolean" Name="isDnBCustomer" />
            <Parameter TypeRef="System.Boolean" Name="isCustomerReliable" />
            <Parameter TypeRef="System.Int32" Name="connectionTime" />
            <Parameter TypeRef="System.Boolean" Name="avoidPublishCustomerData" />
            <Parameter TypeRef="System.Boolean" Name="blockUpdateReport" />
            <Parameter TypeRef="System.Boolean" Name="blockShowReport" />
            <Parameter TypeRef="System.Boolean" Name="sendSummaryApprovedFile" />
            <Parameter TypeRef="System.Int32" Name="inquiryInterval" />
            <Parameter TypeRef="System.Boolean" Name="isInquiryBlocked" />
          </Parameters>
        </Method>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreationDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Deleted">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DistributionBlockedNote">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DistributionBlockedReason">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EntityImportance">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="InformativeInformation">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="InquiryInterval">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsCompanyProblematic">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsComplaintOpen">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsCustomerReliable">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsDistributionBlocked">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsDnBCustomer">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsDummy">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsFaxBlocked">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsIncorrect">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsInquiryBlocked">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsNewsItemAvoided">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsNoAnswer">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsRemovedViewing">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsStrategic">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsSuspectedAsUnActive">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MarketingPool">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PolicyType">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SendApprovalDeleyFile">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SendBankApprovedAccountFile">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SendBankFaultAccountFile">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SendFaultAccountFile">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SendSummaryApprovedFile">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyName" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyScore">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="AutoRank" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AutoRankDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Company">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyScoreRatingCommentary">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreRatingCommentary" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyScoreStatistics">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanySeniority" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanySeniorityDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Method Name="CreateCompanyScore" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
          </Parameters>
        </Method>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreationDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Deleted">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DnbRank" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DnbRankDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="EconomistName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="LimitedAccountsCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="LimitedAccountsCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="MdReason" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MdReasonDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="MinimumData">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PENDINGDR" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="PENDINGDRDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="PrimeryMaxCredit">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.MaxCredit" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ReturnCheckCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ReturnCheckCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Score" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ScoreDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="SevereLimitationCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SevereLimitationCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="UpdateDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyScoreRatingCommentary" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Types>
        <Enum Name="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations+CompanyTradeRelationStatus">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Active" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations+CompanyTradeRelationStatus" />
            </Field>
            <Field Name="BackToActive" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations+CompanyTradeRelationStatus" />
            </Field>
            <Field Name="Delete" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations+CompanyTradeRelationStatus" />
            </Field>
            <Field Name="RelationStoped" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations+CompanyTradeRelationStatus" />
            </Field>
            <Field Name="SuspectReturned" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations+CompanyTradeRelationStatus" />
            </Field>
            <Field Name="ToTracing" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations+CompanyTradeRelationStatus" />
            </Field>
          </Members>
        </Enum>
      </Types>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.Court">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CourtCode">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CourtNumber">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateCourt" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Court" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Int32" Name="courtCode" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.String" Name="courtNumber" />
          </Parameters>
        </Method>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreationDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Deleted">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="OldName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdateDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CourtBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Court" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Court" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CourtCase">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="AcceptDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CaseName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CaseNumber">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CaseSubject">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CaseSummary">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CaseType">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CaseTypeText">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyResponse">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Court">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Court" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CourtNumber">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateCourtCase" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CourtCase" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.String" Name="caseNumber" />
            <Parameter TypeRef="System.Int32" Name="status" />
            <Parameter TypeRef="System.String" Name="caseName" />
            <Parameter TypeRef="System.String" Name="privilegeLevel" />
            <Parameter TypeRef="System.String" Name="currency" />
            <Parameter TypeRef="System.DateTime" Name="openingDate" />
            <Parameter TypeRef="System.DateTime" Name="acceptDate" />
            <Parameter TypeRef="System.String" Name="proceeding" />
            <Parameter TypeRef="System.String" Name="caseType" />
            <Parameter TypeRef="System.String" Name="caseTypeText" />
            <Parameter TypeRef="System.String" Name="caseSubject" />
            <Parameter TypeRef="System.String" Name="prosecutionType" />
            <Parameter TypeRef="System.Int32" Name="recordStatus" />
            <Parameter TypeRef="System.String" Name="courtNumber" />
          </Parameters>
        </Method>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreationDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Currency">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Deleted">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ExtraDetails">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="InterestType">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Notes">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="OpeningDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PrivilegeLevel">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Proceeding">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ProsecutionTotal" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Double" />
        </Property>
        <Property Name="ProsecutionTotalDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ProsecutionType">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="RecordStatus">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Status">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdateDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="VerdictResult">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CourtCaseBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CourtCase" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CourtCase" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CompanyClient">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyProvider">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyTradeRelations">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateDelayAndAccuracyReport" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Int32" Name="paymentExecution" />
            <Parameter TypeRef="System.DateTime" Name="relationPeriod" />
          </Parameters>
        </Method>
        <Property Name="CreationDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Deleted">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DisplayAmount" IsExtended="true" CanRead="false">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DisplayMaximumDelayMonths" IsExtended="true" CanRead="false">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DisplayMinimumDelayMonths" IsExtended="true" CanRead="false">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MaximumDelayDays" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="MaximumDelayDaysDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="MinimumDelayDays" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="MinimumDelayDaysDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Notes">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NotesList">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NotPublishedNotes">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="OweNow" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Double" />
        </Property>
        <Property Name="OweNowDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="PaymentExecution">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="RelationPeriod">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ReportSource" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="ReportSourceDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="UpdateDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.Email" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.EmployeesStatistics" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.MaxCredit" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItem">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="AddToReport">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ArticleDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ArticleSummary">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Category">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Comment">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateNewsItem" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.DateTime" Name="articleDate" />
            <Parameter TypeRef="System.Int32" Name="status" />
            <Parameter TypeRef="System.String" Name="title" />
            <Parameter TypeRef="System.Int32" Name="itemOrigin" />
            <Parameter TypeRef="System.Int32" Name="destination" />
            <Parameter TypeRef="System.String" Name="articleSummary" />
            <Parameter TypeRef="System.Int32" Name="essential" />
            <Parameter TypeRef="System.Int32" Name="essentialType" />
            <Parameter TypeRef="System.Boolean" Name="addToReport" />
            <Parameter TypeRef="System.Int32" Name="newsItemNumber" />
            <Parameter TypeRef="System.Boolean" Name="effectsScore" />
            <Parameter TypeRef="System.Boolean" Name="isTranslated" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
          </Parameters>
        </Method>
        <Property Name="CreationDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Deleted">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Destination">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EffectsScore">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Essential">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EssentialType">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="InternalNote">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsTranslated">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ItemOrigin">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Link">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemAnalystChapter">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemAnalystChapter" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemAnalystChapter1">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemAnalystChapter" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemAnalystChapter2">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemAnalystChapter" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemAnalystSectionDescription">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemAnalystSectionDescription" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemAnalystSectionDescription1">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemAnalystSectionDescription" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemAnalystSectionDescription2">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemAnalystSectionDescription" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemClassificationCategory">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemClassificationCategory" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemNumber">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemType">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemURL">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ParentNewsItem">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SavedNewsItemURL">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Status">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Summary">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SummaryA">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemClassificationSubCategory" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Title">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdateDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Types>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Destination_External" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" />
            </Field>
            <Field Name="Destination_Internal" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Destination" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Essential_Essential" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" />
            </Field>
            <Field Name="Essential_LessEssential" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" />
            </Field>
            <Field Name="Essential_VeryEssential" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Essential" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="EssentialType_Negative" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" />
            </Field>
            <Field Name="EssentialType_Positive" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+EssentialType" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="ItemOrigin_Apotropus" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_AuthorizedSource" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_Banks" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_BusinessInformation" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_ElectronicCommunication" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_EshkolMeyda" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_Judicial" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_Operator" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_RashamAgudotShitufiot" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_RashamAmutot" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_RobotBankIsrael" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_RobotRashamKablanim" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_StockMarket" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_Supplier" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_Traid" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_WrittenCommunication" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_YellowPages" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="NewsItemSubType_CaseSideRemovedFromCase" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_CaseStatusUpdate" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_DecisionInCase" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_DelayAndAccuracy" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_OpenCourtCase" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_ProviderInquary" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="NewsItemType_AddressChanging" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_Courts" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_Customers" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_DirectorsChanging" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_EmployeesChanging" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_FinancialStatements" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_ManagersChanging" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_NameChanging" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_Providers" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_ShareholderChanging" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_Turnovers" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Status_Auto" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" />
            </Field>
            <Field Name="Status_Deleted" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" />
            </Field>
            <Field Name="Status_OnTreatment" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" />
            </Field>
            <Field Name="Status_Related" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+Status" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="SubOrigin_Calcalist" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_CountrySupplierReport" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_KANAR" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_Nrg" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_TheMarker" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_Web" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_Ynet" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="SummaryB_Business" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_CarryingOutOfProject" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_Compny" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_InBusiness" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_InCompany" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_InPartnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_InRelaredCompany" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_InRelatedBusiness" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_InRelatedPartnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_OfRelatedCompany" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_OfTheBusiness" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_OfTheCompany" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_OfThePartnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_OfTheRelatedBusiness" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_OfTheRelatedPartnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_Partnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_RelatedBusiness" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_RelatedCompany" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
            <Field Name="SummaryB_RelatedPartnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SummaryB" />
            </Field>
          </Members>
        </Enum>
      </Types>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemAnalystChapter" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemAnalystSectionDescription" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemClassificationCategory" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemClassificationSubCategory" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.Phone" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.RelatedCases">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CaseName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CaseNumber">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CaseType">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CourtCase">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CourtCase" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CourtName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateRelatedCases" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.RelatedCases" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.String" Name="caseNumber" />
            <Parameter TypeRef="System.String" Name="caseName" />
            <Parameter TypeRef="System.Int32" Name="relation" />
            <Parameter TypeRef="System.String" Name="caseType" />
          </Parameters>
        </Method>
        <Property Name="CreationDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Deleted">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Relation">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdateDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.RelatedCasesBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.RelatedCases" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.RelatedCases" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.Sic" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.Street" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.BusinessRules.Bom.CourtHouse.ILogCaseServices">
      <Properties>
        <Property Name="Unresolved">True</Property>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Method Name="CheckAProviderReportForCompany" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">CheckAProviderReportForCompany  {0}</Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="CreatNewAlert" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">CreatNewAlert  Alert {0} Prosecution Total {1} Court Case {2}</Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Alert" Name="alertToCreate" />
            <Parameter TypeRef="System.Int32" Name="Sum" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CourtCase" Name="CourtCase" />
          </Parameters>
        </Method>
        <Method Name="DoesCaseHave2CaseSideOrLess" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">DoesCaseHave2CaseSideOrLess {0}</Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CourtCase" Name="CourtCase" />
          </Parameters>
        </Method>
      </Members>
    </Class>
    <Class Name="DnB.Shany.BusinessRules.Entities.NewsItemCreationParameters">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="Company">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemTemplateName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemToSend">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ShowNewsItem">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.QueueManager.BusinessEntities.CompanyPartQuestion" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.QueueManager.BusinessEntities.Queue" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.QueueManager.BusinessEntities.QueueRecord">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="BoxedEntityID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Category">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CheckedOut">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CheckedOutBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Comment">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyPartQuestion">
          <DeclaredType TypeRef="DnB.Shany.QueueManager.BusinessEntities.CompanyPartQuestion" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateQueueRecord" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.QueueManager.BusinessEntities.QueueRecord" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.Guid" Name="checkedOutBy" />
            <Parameter TypeRef="System.Boolean" Name="checkedOut" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Int32" Name="priority" />
            <Parameter TypeRef="System.Guid" Name="boxedEntityID" />
            <Parameter TypeRef="System.Boolean" Name="toCall" />
          </Parameters>
        </Method>
        <Property Name="CreationDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Error">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ParentQueueRecord">
          <DeclaredType TypeRef="DnB.Shany.QueueManager.BusinessEntities.QueueRecord" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Priority">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Queue">
          <DeclaredType TypeRef="DnB.Shany.QueueManager.BusinessEntities.Queue" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="QueueStatus">
          <DeclaredType TypeRef="DnB.Shany.QueueManager.BusinessEntities.QueueStatus" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ToCall">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="UpdatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.QueueManager.BusinessEntities.QueueStatus">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Method Name="CreateQueueStatus" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.QueueManager.BusinessEntities.QueueStatus" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.Boolean" Name="toLoad" />
          </Parameters>
        </Method>
        <Property Name="ID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Queue">
          <DeclaredType TypeRef="DnB.Shany.QueueManager.BusinessEntities.Queue" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="StatusNameEN">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ToLoad">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Struct Name="System.Boolean" IsExternal="true">
      <BaseType TypeRef="System.ValueType" />
      <Interfaces>
        <Interface TypeRef="System.IComparable" />
        <Interface TypeRef="System.IConvertible" />
      </Interfaces>
    </Struct>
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
    <Struct Name="System.Guid" IsExternal="true">
      <BaseType TypeRef="System.ValueType" />
      <Interfaces>
        <Interface TypeRef="System.IFormattable" />
        <Interface TypeRef="System.IComparable" />
      </Interfaces>
    </Struct>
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
    <Class Name="System.Int64" IsExternal="true">
      <BaseType TypeRef="System.ValueType" />
      <Interfaces>
        <Interface TypeRef="System.IComparable" />
        <Interface TypeRef="System.IFormattable" />
        <Interface TypeRef="System.IConvertible" />
      </Interfaces>
    </Class>
    <Class Name="System.Object" IsExternal="true" />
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
  <Extenders>
    <Extender Name="DnB.Shany.Application.BusinessEntities.AddressExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.Address">
      <Members>
        <Method Name="GetAddressStatus" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Address" Name="address" />
          </Parameters>
        </Method>
        <Method Name="GetAddressStatusDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Address" Name="address" />
          </Parameters>
        </Method>
        <Method Name="GetAddressType" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Address" Name="address" />
          </Parameters>
        </Method>
        <Method Name="GetAddressTypeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Address" Name="address" />
          </Parameters>
        </Method>
        <Method Name="GetDnBSource" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Address" Name="address" />
          </Parameters>
        </Method>
        <Method Name="GetDnBSourceDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Address" Name="address" />
          </Parameters>
        </Method>
        <Method Name="GetPastRegulations" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Address" Name="address" />
          </Parameters>
        </Method>
        <Method Name="GetPastRegulationsDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Address" Name="address" />
          </Parameters>
        </Method>
        <Method Name="GetZipCodePostCell" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Address" Name="address" />
          </Parameters>
        </Method>
        <Method Name="GetZipCodePostCellDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Address" Name="address" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
    <Extender Name="DnB.Shany.Application.BusinessEntities.CompanyExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.Company">
      <Members>
        <Method Name="GetAmuta_NihulTakinStatusDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetAmuta_NihulTakinStatusDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetCompanyClassificationType" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetCompanyClassificationTypeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetCompanyLegalType" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="GetCompanyLegalTypeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="GetCompanyType" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetCompanyTypeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetEstablishDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetEstablishDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetEstablishYear" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetEstablishYearDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetEstimatedTurnover" IsStatic="true">
          <DeclaredType TypeRef="System.Int64" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="GetEstimatedTurnoverDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="GetEstimatedTurnoverDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="GetEstimatedTurnoverDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="GetInquiryStatus" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetInquiryStatusDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetInquiryStatusUpdateDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetInquiryStatusUpdateDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetIsAstrategic" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetIsAstrategicDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetIsContinueActivity" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="GetIsContinueActivityDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="GetIsPalestinian" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetIsPalestinianDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetLimitationEndDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetLimitationEndDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetLimitationStatus" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetLimitationStatusDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetLiquidationOrderDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetLiquidationOrderDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetManualEmployeesCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetManualEmployeesCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetPasharCancelationType" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetPasharCancelationTypeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetPasharOrderCancelationDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetPasharOrderCancelationDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetPasharOrderDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetPasharOrderDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetPrimaryCompanySicDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="GetPrimaryCompanySicName" IsStatic="true">
          <DeclaredType TypeRef="System.String" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="GetReceivershipOrderDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetReceivershipOrderDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetSalesStartDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetSalesStartDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetSize" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetSizeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetStartActivityDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetStartActivityDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetStartActivityYear" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetStartActivityYearDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="SetAmuta_NihulTakinStatusDate" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
            <Parameter TypeRef="System.DateTime" Name="Amuta_NihulTakinStatusDate" />
          </Parameters>
        </Method>
        <Method Name="SetCompanyClassificationType" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
            <Parameter TypeRef="System.Int32" Name="CompanyClassificationType" />
          </Parameters>
        </Method>
        <Method Name="SetCompanyType" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
            <Parameter TypeRef="System.Int32" Name="CompanyType" />
          </Parameters>
        </Method>
        <Method Name="SetInquiryStatusUpdateDate" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
            <Parameter TypeRef="System.DateTime" Name="InquiryStatusUpdateDate" />
          </Parameters>
        </Method>
        <Method Name="SetIsPalestinian" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
            <Parameter TypeRef="System.Boolean" Name="IsPalestinian" />
          </Parameters>
        </Method>
        <Method Name="SetLimitationEndDate" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
            <Parameter TypeRef="System.DateTime" Name="LimitationEndDate" />
          </Parameters>
        </Method>
        <Method Name="SetLimitationStatus" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
            <Parameter TypeRef="System.Int32" Name="LimitationStatus" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
    <Extender Name="DnB.Shany.Application.BusinessEntities.CompanyScoreExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.CompanyScore">
      <Members>
        <Method Name="GetAutoRank" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetAutoRankDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetCompanySeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetCompanySeniorityDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetDnbRank" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetDnbRankDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetLimitedAccountsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetLimitedAccountsCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetMdReason" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetMdReasonDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetPENDINGDR" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetPENDINGDRDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetReturnCheckCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetReturnCheckCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetScore" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetScoreDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetSevereLimitationCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetSevereLimitationCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="SetAutoRank" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="AutoRank" />
          </Parameters>
        </Method>
        <Method Name="SetCompanySeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="CompanySeniority" />
          </Parameters>
        </Method>
        <Method Name="SetDnbRank" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="DnBRank" />
          </Parameters>
        </Method>
        <Method Name="SetLimitedAccountsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="LimitedAccountsCount" />
          </Parameters>
        </Method>
        <Method Name="SetMdReason" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="MDReason" />
          </Parameters>
        </Method>
        <Method Name="SetReturnCheckCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="ReturnCheckCount" />
          </Parameters>
        </Method>
        <Method Name="SetScore" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="Score" />
          </Parameters>
        </Method>
        <Method Name="SetSevereLimitationCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="SevereLimitationCount" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
    <Extender Name="DnB.Shany.Application.BusinessEntities.CourtCaseExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.CourtCase">
      <Members>
        <Method Name="GetProsecutionTotal" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CourtCase" Name="courtCase" />
          </Parameters>
        </Method>
        <Method Name="GetProsecutionTotalDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CourtCase" Name="courtCase" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
    <Extender Name="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReportExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport">
      <Members>
        <Method Name="GetMaximumDelayDays" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" Name="delayAndAccuracyReport" />
          </Parameters>
        </Method>
        <Method Name="GetMaximumDelayDaysDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" Name="delayAndAccuracyReport" />
          </Parameters>
        </Method>
        <Method Name="GetMinimumDelayDays" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" Name="delayAndAccuracyReport" />
          </Parameters>
        </Method>
        <Method Name="GetMinimumDelayDaysDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" Name="delayAndAccuracyReport" />
          </Parameters>
        </Method>
        <Method Name="GetOweNow" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" Name="delayAndAccuracyReport" />
          </Parameters>
        </Method>
        <Method Name="GetOweNowDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" Name="delayAndAccuracyReport" />
          </Parameters>
        </Method>
        <Method Name="GetReportSource" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" Name="delayAndAccuracyReport" />
          </Parameters>
        </Method>
        <Method Name="GetReportSourceDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" Name="delayAndAccuracyReport" />
          </Parameters>
        </Method>
        <Method Name="SetDisplayAmount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" Name="delayAndAccuracyReport" />
            <Parameter TypeRef="System.String" Name="displayAmount" />
          </Parameters>
        </Method>
        <Method Name="SetDisplayMaximumDelayMonths" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" Name="delayAndAccuracyReport" />
            <Parameter TypeRef="System.String" Name="displayMaximumDelayMonths" />
          </Parameters>
        </Method>
        <Method Name="SetDisplayMinimumDelayMonths" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" Name="delayAndAccuracyReport" />
            <Parameter TypeRef="System.String" Name="displayMinimumDelayMonths" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
  </Extenders>
</Model>