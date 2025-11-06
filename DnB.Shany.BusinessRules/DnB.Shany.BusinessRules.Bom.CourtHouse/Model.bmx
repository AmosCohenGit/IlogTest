<?xml version="1.0" encoding="utf-8" standalone="yes"?>
<Model xmlns="http://schemas.ilog.com/Rules/1.1/BusinessModel">
  <Types>
    <Class Name="DnB.Shany.Application.BusinessEntities.Address">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="Appartment">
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
            <Parameter TypeRef="System.Boolean" Name="isBlockPublishAll" />
            <Parameter TypeRef="System.Boolean" Name="hasDocument" />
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
        <Property Name="Etzel">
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
        <Property Name="FreeCity">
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
        <Property Name="HasDocument">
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
        <Property Name="IsBlockPublishAll">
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
        <Property Name="ParentId">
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
        <Property Name="StreetNoLetter">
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
    <Class Name="DnB.Shany.Application.BusinessEntities.City" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.Company">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="Aguda_supervisor">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Amuta_Founders">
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
        <Property Name="Amuta_NihulTakinStatusYear">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Amuta_Purpose">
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
        <Property Name="BranchType" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="BranchTypeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CompanyGeneralState">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyGeneralState" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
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
        <Property Name="CompanySubType" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanySubTypeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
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
        <Method Name="CreateCompany" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Int32" Name="duns" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Boolean" Name="isMale" />
            <Parameter TypeRef="System.Int32" Name="primaryStatus" />
            <Parameter TypeRef="System.Int32" Name="mainStatus" />
            <Parameter TypeRef="System.Int32" Name="scoreStatus" />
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
        <Property Name="GuardianStatus" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="GuardianStatusDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="IsScoreRelevant" IsExtended="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsScoreRelevantDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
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
        <Property Name="LastTotalUpdateRashamHachavarot" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.DateTime" />
        </Property>
        <Property Name="LastTotalUpdateRashamHachavarotDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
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
        <Property Name="MainStatus">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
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
        <Property Name="PrimaryStatus">
          <DeclaredType TypeRef="System.Int32" />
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
        <Property Name="RunDailyScore">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SalesStartDate" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.DateTime" />
        </Property>
        <Property Name="SalesStartDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ScoreStatus">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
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
        <Property Name="StockMarketNumber">
          <DeclaredType TypeRef="System.String" />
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
        <Property Name="TradeInStockMarket" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="TradeInStockMarketDefined" IsExtended="true" CanWrite="false">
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
        <Enum Name="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySize">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Large" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySize" />
            </Field>
            <Field Name="Medium" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySize" />
            </Field>
            <Field Name="Small" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySize" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Aguda_Otmanit" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Aguda_Plsteanait" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Aguda_Shtufit" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Amuta" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Amuta_Plsteanait" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Association_Of_Cities" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Body_According_To_Law" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Branch" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Company_Abroad" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Company_Plsteanait" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Company_Private" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Company_Private_With_Balance" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Company_Public" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Department" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Department_Division" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Drainage_Authority" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Education_Service" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Entity" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Factory" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Factory_Store" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Foreign_Company" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Foreign_Limited_Partnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Foreign_Partnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Foreign_Representatives" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="General_Foreign_Partnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="General_Partnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Government_Company" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Government_Institute" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Government_Office" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Health_Services" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Hekdesh" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Hekdesh_Religious_Court" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Hotel" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="House_committee" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Individual_Owned_Businesses" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Limited_Partnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Local_Authority" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Local_Authority_List" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Local_Committee" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Local_Planning_Committee" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Loyalty" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Mutual_Fund" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Non_Register_Partnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Party" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Plsteanait_Partnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Provident_Fund" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Public_Institute" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Religious_Services" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Sector" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Service_Station" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Sports_Association" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Union" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
            </Field>
            <Field Name="Urban_District" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanySubType" />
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
            <Field Name="Business" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="Company" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="Entity" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
            <Field Name="Partnership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+CompanyType" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+GuardianStatus">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Bankruptcy" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+GuardianStatus" />
            </Field>
            <Field Name="CancelInsolvencyProceedings" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+GuardianStatus" />
            </Field>
            <Field Name="Dismantling" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+GuardianStatus" />
            </Field>
            <Field Name="Dismantling_Canceled" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+GuardianStatus" />
            </Field>
            <Field Name="Dismantling_NotRelevant" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+GuardianStatus" />
            </Field>
            <Field Name="InInsolvencyProceedings" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+GuardianStatus" />
            </Field>
            <Field Name="Pashar_Canceled" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+GuardianStatus" />
            </Field>
            <Field Name="Receivership" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+GuardianStatus" />
            </Field>
            <Field Name="Receivership_Canceled" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+GuardianStatus" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+InquiryStatus">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="BecomingNonActive" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+InquiryStatus" />
            </Field>
            <Field Name="ERROR" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+InquiryStatus" />
            </Field>
            <Field Name="NO_ANSWER" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+InquiryStatus" />
            </Field>
            <Field Name="NO_SELECTION" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+InquiryStatus" />
            </Field>
            <Field Name="NOT_ACTIVE" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+InquiryStatus" />
            </Field>
            <Field Name="SUSPECT_AS_NOT_ACTIVE" IsStatic="true" CanWrite="false">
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
        <Enum Name="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Status_ActiveF" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_ActiveM" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_AgudaActive" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_AgudaCancelled" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_AgudaDisassembly" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_AmutaApprovedAmuta" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_AmutaDestroyedByCourt" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_AmutaDisassemblyProcedure" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_AmutaDisassemblyRequestToCourt" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_AmutaInDeleting" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_AmutaRevivalAmuta" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_AmutaWillinglyDisassembly" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_Deleted" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_DeletedPartnershipByCourt" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_DeletedPartnershipWilling" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_DisassemblyCancellation" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_EliminatedDueToMerger" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_EntranceDeletion" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_FinishedWillingly" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_InDeleteProcess" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_InLiquidatioByCourt" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_InRegistrationProcedures" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_InWillinglyLiquidatio" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_LiquidationByCourt" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_NotActive" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_NumberOfUnused" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_PossibleLiquidationOrderByCourt" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_PreviouslyCompnayNumberCanceled" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_RegistrationNotAuthorized" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_RegistrationProcess" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_ReturnToBookCompanies" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_SubtractedFromRasham" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_TemporaryActive" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_TowardsWillinglyDisassembly" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_WasDeleted" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
            <Field Name="Status_WithoutLegalStatus" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+MainStatus" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+PrimaryStatus">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Active" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+PrimaryStatus" />
            </Field>
            <Field Name="Non_Legal_Status" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+PrimaryStatus" />
            </Field>
            <Field Name="Not_Active" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+PrimaryStatus" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+ScoreStatus">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Active" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+ScoreStatus" />
            </Field>
            <Field Name="NotActive" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+ScoreStatus" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+TradeInStockMarket">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="No" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+TradeInStockMarket" />
            </Field>
            <Field Name="TradeInThePast" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+TradeInStockMarket" />
            </Field>
            <Field Name="Yes" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company_PickListFiled+TradeInStockMarket" />
            </Field>
          </Members>
        </Enum>
      </Types>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyGeneralState" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyManagement">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="Company">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanySize" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="CompanySizeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ComplaintOpenDescription">
          <DeclaredType TypeRef="System.String" />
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
            <Parameter TypeRef="System.Boolean" Name="isCompanyProblematic" />
            <Parameter TypeRef="System.Boolean" Name="isNewsItemAvoided" />
            <Parameter TypeRef="System.Int32" Name="isComplaintOpen" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Int32" Name="isDnBCustomer" />
            <Parameter TypeRef="System.Boolean" Name="isCustomerReliable" />
            <Parameter TypeRef="System.Int32" Name="inquiryInterval" />
            <Parameter TypeRef="System.Boolean" Name="isInquiryBlocked" />
            <Parameter TypeRef="System.Boolean" Name="tradistSendFaultAccountFile" />
            <Parameter TypeRef="System.Boolean" Name="tradistSendApprovalDelayAndAccuracyFile" />
            <Parameter TypeRef="System.Boolean" Name="tradistSendFaultDelayAndAccuracyFile" />
            <Parameter TypeRef="System.Boolean" Name="tradistSendFaultCustomerFile" />
            <Parameter TypeRef="System.Boolean" Name="tradistSendFaultRiskAssesmentFile" />
            <Parameter TypeRef="System.Boolean" Name="isDummy" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowParentCompanyHEBName" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowRegistrationYear" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowEstablisheYear" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowEmployeesNumber" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowSalesCycle" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowExportVolume" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowLegalEntity" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowCompanyActivity" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowRegistrationNumber" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowStreet" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowCity" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowPOB" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowFAX" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowManagers" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowPhones" />
            <Parameter TypeRef="System.Boolean" Name="dunsGuideShowZipCode" />
            <Parameter TypeRef="System.Boolean" Name="tradistAllowReportsDelays" />
            <Parameter TypeRef="System.Boolean" Name="isConfidencialStandingOrder" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowParentCompanyHEBName" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowParentCompanyENGName" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowRegistrationYear" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowEstablisheYear" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowEmployeesNumber" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowSalesCycle" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowExportVolume" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowLegalEntity" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowCompanyActivity" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowRegistrationNumber" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowStreet" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowCity" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowPOB" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowFAX" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowManagers" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowPhones" />
            <Parameter TypeRef="System.Boolean" Name="dunsTradeShowZipCode" />
            <Parameter TypeRef="System.Boolean" Name="isBlockedForMarketing" />
            <Parameter TypeRef="System.DateTime" Name="economistFactorUpdateDate" />
            <Parameter TypeRef="System.DateTime" Name="maxCreditFactorUpdateDate" />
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
        <Property Name="DunsGuideShowCity">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsGuideShowCompanyActivity">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsGuideShowEmployeesNumber">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsGuideShowEstablisheYear">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsGuideShowExportVolume">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsGuideShowFAX">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsGuideShowLegalEntity">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsGuideShowManagers">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsGuideShowParentCompanyHEBName">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsGuideShowPhones">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsGuideShowPOB">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsGuideShowRegistrationNumber">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsGuideShowRegistrationYear">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsGuideShowSalesCycle">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsGuideShowStreet">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsGuideShowZipCode">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowCity">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowCompanyActivity">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowEmployeesNumber">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowEstablisheYear">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowExportVolume">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowFAX">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowLegalEntity">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowManagers">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowParentCompanyENGName">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowParentCompanyHEBName">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowPhones">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowPOB">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowRegistrationNumber">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowRegistrationYear">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowSalesCycle">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowStreet">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DunsTradeShowZipCode">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EconomistFactorReason">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EconomistFactorUpdateDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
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
        <Property Name="InquiryInterval">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="isBlockedForMarketing">
          <DeclaredType TypeRef="System.Boolean" />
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
        <Property Name="IsCompanyProblematicComment">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsComplaintOpen">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsConfidencialStandingOrder">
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
        <Property Name="IsDnBCustomer">
          <DeclaredType TypeRef="System.Int32" />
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
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MaxCreditFactorEconomistName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MaxCreditFactorReason">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MaxCreditFactorUpdateDate">
          <DeclaredType TypeRef="System.DateTime" />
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
        <Property Name="TradistAllowReportsDelays">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TradistSendApprovalDelayAndAccuracyFile">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TradistSendFaultAccountFile">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TradistSendFaultCustomerFile">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TradistSendFaultDelayAndAccuracyFile">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TradistSendFaultRiskAssesmentFile">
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
        <Property Name="AbroadAcquisitionPercent" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AbroadAcquisitionPercentDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="AccurateReportPaymentPercent" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AccurateReportPaymentPercentDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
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
        <Property Name="BankingLoansTotalAssetsRatio" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="BankingLoansTotalAssetsRatioDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CashDepositsTotalAssetsRatio" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CashDepositsTotalAssetsRatioDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="CompanyAttachmentsCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyAttachmentsCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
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
        <Property Name="ConnectedCompaniesSeniority" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ConnectedCompaniesSeniorityDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="CurrentAsseteCurrentLiabilitiesRatio" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CurrentAsseteCurrentLiabilitiesRatioDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="DelayedReportPaymentPercent" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DelayedReportPaymentPercentDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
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
        <Property Name="DynamicGradeApproval" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DynamicGradeApprovalDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="EconomistFactorReason">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EconomistGrade" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EconomistGradeDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="EconomistRank" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EconomistRankDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="EmployeesCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EmployeesCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="EmployeeStatisticsRatio" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EmployeeStatisticsRatioDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="FinalGrade" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="FinalGradeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="FinalRank" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="FinalRankDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="FinalScore" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="FinalScoreDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="FinancialVolume" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="FinancialVolumeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Grade" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="GradeDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="IsInPendingQueue">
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
        <Property Name="LastYearCompanyAttachmentsCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="LastYearCompanyAttachmentsCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="LegalEntityType" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="LegalEntityTypeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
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
        <Property Name="ManagersSeniority" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ManagersSeniorityDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="MaxCreditFactor" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MaxCreditFactorDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="MaxCreditFactorEconimistName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MaxCreditFactorReason">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MaxCreditText">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MCSicCode">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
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
        <Property Name="NegativeSupplierReportsCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NegativeSupplierReportsCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="NetProfit" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NetProfitDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="NewGradeDate" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewGradeDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="NewsItemExpendingActivitiesCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemExpendingActivitiesCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="NewsItemNegativeCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemNegativeCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="NewsItemPositiveCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemPositiveCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="OperativeProfitability" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="OperativeProfitabilityDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Origin" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="OriginDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ParentCompanyEmployeesCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ParentCompanyEmployeesCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="PENDINGDR" IsExtended="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PENDINGDRDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="PositiveSupplierReportsCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PositiveSupplierReportsCountDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="RecommendedCreditTextEng">
          <DeclaredType TypeRef="System.String" />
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
        <Property Name="ReturnCheckWithoutRefernceCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ReturnCheckWithoutRefernceCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="RunStatus">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="RunStatusDate" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="RunStatusDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="SalesForecast" IsExtended="true" CanRead="false">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SalesForecastCount" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Double" />
        </Property>
        <Property Name="SalesForecastDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="SectionPointsXML">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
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
        <Property Name="Sic4ActivityType" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Sic4ActivityTypeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Sic8IsScoreRelevant" IsExtended="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Sic8IsScoreRelevantDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="SpecialConditions">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SupplierReportsCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SupplierReportsCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="TotalBalanceYearsCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TotalBalanceYearsCountDefined" IsExtended="true" CanWrite="false">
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
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Types>
        <Enum Name="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+AutoRank">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Auto4" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+AutoRank" />
            </Field>
            <Field Name="MD" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+AutoRank" />
            </Field>
            <Field Name="NA" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+AutoRank" />
            </Field>
            <Field Name="NB" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+AutoRank" />
            </Field>
            <Field Name="NQ" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+AutoRank" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+DynamicGradeApproval">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="No" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+DynamicGradeApproval" />
            </Field>
            <Field Name="Recommendation" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+DynamicGradeApproval" />
            </Field>
            <Field Name="Yes" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+DynamicGradeApproval" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+FinalRank">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="MD" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+FinalRank" />
            </Field>
            <Field Name="NA" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+FinalRank" />
            </Field>
            <Field Name="NB" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+FinalRank" />
            </Field>
            <Field Name="NQ" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+FinalRank" />
            </Field>
            <Field Name="Rank1" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+FinalRank" />
            </Field>
            <Field Name="Rank2" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+FinalRank" />
            </Field>
            <Field Name="Rank3" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+FinalRank" />
            </Field>
            <Field Name="Rank4" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+FinalRank" />
            </Field>
            <Field Name="U" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+FinalRank" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+MDReason">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="AbsentOfCompanyAge" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+MDReason" />
            </Field>
            <Field Name="AbsentOfEntityType" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+MDReason" />
            </Field>
            <Field Name="AccountLimitation" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+MDReason" />
            </Field>
            <Field Name="GuardianStatus" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+MDReason" />
            </Field>
            <Field Name="KanarPashar" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+MDReason" />
            </Field>
            <Field Name="LackOfInformation" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+MDReason" />
            </Field>
            <Field Name="OldInfo" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+MDReason" />
            </Field>
            <Field Name="ParentRank4" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+MDReason" />
            </Field>
            <Field Name="ReturnCheckWithoutRefernce" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+MDReason" />
            </Field>
            <Field Name="ReturnedCheck" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+MDReason" />
            </Field>
            <Field Name="ScoreStatusNotActive" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+MDReason" />
            </Field>
            <Field Name="SevereLimitation" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+MDReason" />
            </Field>
            <Field Name="StandingOrder" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+MDReason" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+RunStatus">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Mismus" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+RunStatus" />
            </Field>
            <Field Name="Mismus_LessThan6Month" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+RunStatus" />
            </Field>
            <Field Name="Regular" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+RunStatus" />
            </Field>
            <Field Name="SpecialGradeConditions" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore_PickListField+RunStatus" />
            </Field>
          </Members>
        </Enum>
      </Types>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="AcountlimitationExists">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AcountlimitationNotValidCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AcountlimitationNotValidDate" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AcountlimitationNotValidDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="AcountlimitationValidCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AcountlimitationValidDate" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AcountlimitationValidDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="AvarageGradeForSic" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AvarageGradeForSicDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="AvarageScoreForSic" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AvarageScoreForSicDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="BalanceSheetSeniority" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="BalanceSheetSeniorityDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="BankAccountLimitedCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="BankAccountLimitedCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CashFlow" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CashFlowDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CashFlowRatio" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CashFlowRatioDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ChildCompaniesCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ChildCompaniesCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ChildSeniority" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ChildSeniorityDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CollateralAttachments1YearsCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CollateralAttachments1YearsCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CollateralAttachments1YearsOLDCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CollateralAttachments2YearsCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CollateralAttachments2YearsOLDCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CollateralAttachmentsCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CollateralAttachmentsLimitaedCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CollateralAttachmentsLimitaedCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CollateralAttachmentsNoLimitationCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CollateralAttachmentsNotLimitaedCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CollateralAttachmentsNotLimitaedCountDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="CompanyBalanceCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyBalanceCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CompanyBankAccountExistsCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyContactPositionAvgSeniority">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyContactPositionCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyContactPositionSeniority">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyLastUpdateDate">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyLegalStatus" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyLegalStatusDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CompanyPurchasePercentDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CompanySeniority" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanySeniorityDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CompanyTradeRelationsActiveStatusCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyTradeRelationsReActiveStatusCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ConnectedRelatedCompaniesAutoRank4" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ConnectedRelatedCompaniesAutoRank4Defined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ConnectedRelatedCompaniesAvgSeniority" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ConnectedRelatedCompaniesAvgSeniorityDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ConnectedRelatedCompaniesCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ConnectedRelatedCompaniesCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Method Name="CreateCompanyScoreStatistics" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Boolean" Name="acountlimitationExists" />
            <Parameter TypeRef="System.Int32" Name="newsItemLast2YearsCount" />
            <Parameter TypeRef="System.Int32" Name="newsItemEssentialTypeNeg2YearsCount" />
            <Parameter TypeRef="System.Int32" Name="turnoverCount" />
            <Parameter TypeRef="System.Int32" Name="foreCastCount" />
            <Parameter TypeRef="System.Int32" Name="purchaseBehaviorPercentCount" />
            <Parameter TypeRef="System.Int32" Name="supplierReportsAccuracyCount" />
            <Parameter TypeRef="System.Int32" Name="supplierReportsDelayCount" />
            <Parameter TypeRef="System.Int32" Name="supplierReportsGoodTradeRelationCount" />
            <Parameter TypeRef="System.Int32" Name="supplierReportsContinuousDebtCount" />
            <Parameter TypeRef="System.Int32" Name="supplierReportsBadsCount" />
            <Parameter TypeRef="System.Int32" Name="collateralAttachmentsNoLimitationCount" />
            <Parameter TypeRef="System.Int32" Name="collateralAttachmentsCount" />
            <Parameter TypeRef="System.Int32" Name="companyContactPositionCount" />
            <Parameter TypeRef="System.Double" Name="companyContactPositionSeniority" />
            <Parameter TypeRef="System.Double" Name="companyContactPositionAvgSeniority" />
            <Parameter TypeRef="System.Double" Name="revahTifuli" />
            <Parameter TypeRef="System.Double" Name="revahNaki" />
            <Parameter TypeRef="System.Int32" Name="companyBankAccountExistsCount" />
            <Parameter TypeRef="System.Int32" Name="mismus" />
            <Parameter TypeRef="System.Int32" Name="standingOrderCount" />
            <Parameter TypeRef="System.Int32" Name="sicCode2Digits" />
            <Parameter TypeRef="System.Int32" Name="ownerHoldingTypeCount" />
            <Parameter TypeRef="System.Int32" Name="rentHoldingTypeCount" />
            <Parameter TypeRef="System.Int32" Name="financialReportsSequentially3Years" />
            <Parameter TypeRef="System.Int32" Name="financialReportsSequentially2Years" />
            <Parameter TypeRef="System.Int32" Name="companyTradeRelationsActiveStatusCount" />
            <Parameter TypeRef="System.Int32" Name="companyTradeRelationsReActiveStatusCount" />
            <Parameter TypeRef="System.DateTime" Name="companyLastUpdateDate" />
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
        <Property Name="CurrentEmployeeAmount" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CurrentEmployeeAmountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CurrentRatio" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CurrentRatioDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Deleted">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EmployeeStatisticCurrentUpdateDate" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EmployeeStatisticCurrentUpdateDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="EmployeeStatisticLastUpdateDate" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EmployeeStatisticLastUpdateDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="EmployeeStatisticsRatio" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EmployeeStatisticsRatioDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="EmployeeStatisticsRatioForRating" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EmployeeStatisticsRatioForRatingDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="EmployeeStatisticUpdatedLast3Years" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="EmployeeStatisticUpdatedLast3YearsDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="EquityTotal" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EquityTotalDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="FinancialReportsCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="FinancialReportsCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="FinancialReportsNotSequentially1Years">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="FinancialReportsSequentially2Years">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="FinancialReportsSequentially3Years">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="FinancialReportsSingleCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="FinancialReportsSingleCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="FinancialReportsTaxYear" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="FinancialReportsTaxYearDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ForecastCalculatedSum" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ForecastCalculatedSumDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ForeCastCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ForecastTurnoverType" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ForecastTurnoverTypeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ForeCastYear" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ForeCastYearDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Hon_Hozer" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Hon_HozerDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="IsBankAccountLimitOrLimited" IsExtended="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsBankAccountLimitOrLimitedDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="IsRunningFullCalculations">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="LastCalculationDateReturnCheck" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="LastCalculationDateReturnCheckDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="LastTurnoverTaxYear" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="LastTurnoverTaxYearDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Leverage" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="LeverageDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Liquidity" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="LiquidityDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Mismus">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MismusGrade" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MismusGradeDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="NegativeNewsItemForRC" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NegativeNewsItemForRCDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="NegativeOldNewsItems" IsExtended="true" CanRead="false">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NegativeOldNewsItemsCount" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="NegativeOldNewsItemsDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="NetProfit" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NetProfitAvg" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NetProfitAvgDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="NetProfitDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="NewsItemClassificationSubCategories">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemEssentialType2YearsRatio" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemEssentialType2YearsRatioDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="NewsItemEssentialTypeNeg1YearCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemEssentialTypeNeg1YearCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="NewsItemEssentialTypeNeg2YearsCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemEssentialTypePos2YearsCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemEssentialTypePos2YearsCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="NewsItemLast2YearsCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemSummaryB1YearCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemSummaryB1YearCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="OwnerHoldingTypeCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ParentCompanyAutoRank" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ParentCompanyAutoRankDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ParentCompanyCreationDate" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ParentCompanyCreationDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ParentCompanyDnBRank" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ParentCompanyDnBRankDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ParentCompanyEmployeeAmount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ParentCompanyEmployeeAmountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ParentCompanyEmployeeUpdatedDate" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ParentCompanyEmployeeUpdatedDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ParentCompanyScoreCreationDate" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ParentCompanyScoreCreationDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ParentID" IsExtended="true">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ParentIDDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ParentSeniority" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ParentSeniorityDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="PasharOrderCancelationDate" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PasharOrderCancelationDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="PurchaseBehaviorPercentCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="RentHoldingTypeCount">
          <DeclaredType TypeRef="System.Int32" />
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
        <Property Name="ReturnCheckWithoutRefernceCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ReturnCheckWithoutRefernceCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="RevahNaki">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="RevahTifuli">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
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
        <Property Name="Sic8IsScoreRelevant" IsExtended="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Sic8IsScoreRelevantDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="SicCode2Digits">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SicCode4Digits" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SicCode4DigitsDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="SicCode8Digits" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SicCode8DigitsDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="StandingOrderCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="StartCalculationDateReturnCheck" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="StartCalculationDateReturnCheckDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="StartCalculationDateStandingOrder" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="StartCalculationDateStandingOrderDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="StartCalculationsYesNo">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="StateCreationDate" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="StateCreationDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="StateFinalGrade" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="StateFinalGradeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="SupplierCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SupplierReportsAccuracyCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SupplierReportsBadsCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SupplierReportsBadsRemarks">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SupplierReportsContinuousDebtCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SupplierReportsCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SupplierReportsCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="SupplierReportsDelayCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SupplierReportsDelayedOweNowRatio">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SupplierReportsGoodTradeRelationCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SupplierReportsOweNowRatio">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SupplierReportsTotalClaimSum">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SupplierReportsTotalDelayedOweNow">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SupplierReportsTotalOweNow">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SupplierReportsUsuallyAccuracyCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SuppliersAccuracyCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SuppliersAccuracyCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="SuppliersDelayCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SuppliersDelayCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="SuppliersUsuallyAccuracyCount" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SuppliersUsuallyAccuracyCountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="TurnoverCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TurnoverForeCastTaxYear" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TurnoverForeCastTaxYearDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="TurnoverRatio" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TurnoverRatioDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="TurnoversCalculatedSum" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TurnoversCalculatedSumDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="TurnoversExistsOnLast3Years" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="TurnoversExistsOnLast3YearsDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="TurnoversSumLast3Years" IsExtended="true">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TurnoversSumLast3YearsDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="TurnoversTurnoverType" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TurnoversTurnoverTypeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="TurnoversUpdatedLast3Years" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="TurnoversUpdatedLast3YearsDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="TurnoverTaxYear" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TurnoverTaxYearsDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="LastStatusDate" IsExtended="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="LastStatusDateDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="VerdictReason">
          <DeclaredType TypeRef="System.String" />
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
        <Property Name="AverageDelayDays">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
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
        <Property Name="DnBSource" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="DnBSourceDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsToReport" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="IsToReportDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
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
            <Parameter TypeRef="System.Int64" Name="newsItemNumber" />
            <Parameter TypeRef="System.Boolean" Name="isTranslated" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Boolean" Name="hasDocument" />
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
        <Property Name="HasDocument">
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
        <Property Name="NewsItemAnalystChapterName">
          <DeclaredType TypeRef="System.String" />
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
        <Property Name="NewsItemAnalystSectionDescriptionName">
          <DeclaredType TypeRef="System.String" />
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
          <DeclaredType TypeRef="System.Int64" />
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
            <Field Name="Essential_Neutral" IsStatic="true" CanWrite="false">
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
            <Field Name="EssentialType_Neutral" IsStatic="true" CanWrite="false">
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
            <Field Name="ItemOrigin_Another" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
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
            <Field Name="ItemOrigin_Projects_In_The_Construction_Industry" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_RashamAgudotShitufiot" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_RashamAmutot" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_RashmCompany" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_RobotBankIsrael" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_RobotRashamKablanim" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_Score" IsStatic="true" CanWrite="false">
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
            <Field Name="NewsItemSubType_CheckReturned" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_CompanyStatusDownGrade" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_CompanyStatusUpGrade" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_CourtCase_ARR10" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_CourtCase_ATM" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_CourtCase_AVODA" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_CourtCase_CLOSED" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_CourtCase_HP" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_CourtCase_PRK" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_CourtCase_TK" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_CourtCase_TP" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_CourtCase_TT" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_CourtCase_TT_SH" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_CourtCase_TT_TV" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_CourtCase_Tvia_By" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_DecisionInCase" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_DelayAndAccuracy" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_DelayedPayment" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_Employee_Total_Down" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_Employee_Total_Up" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_OpenCourtCase" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_ProviderInquary" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_StandingOrderReturned" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_TurnoverSum_Down" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_TurnoverSum_Other" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemSubType_TurnoverSum_Up" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemSubType" />
            </Field>
            <Field Name="NewsItemType_CompanyMainStatusChanged" IsStatic="true" CanWrite="false">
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
            <Field Name="NewsItemType_CheckReturned" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_CompanyMainStatusChanged" IsStatic="true" CanWrite="false">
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
            <Field Name="NewsItemType_ManagersChanging" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_NameChanging" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_Payments" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_Project" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_Providers" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_RashamCompany" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_ShareholderChanging" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+NewsItemType" />
            </Field>
            <Field Name="NewsItemType_StandingOrderReturned" IsStatic="true" CanWrite="false">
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
            <Field Name="SubOrigin_Calcalist1" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_Chadlap" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_CountrySupplier" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_CountrySupplierReport" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_Davar" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_DeMarker" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_Globes" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_GoogleBusiness" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_Haarez" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_Hadashot" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_Itonut" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_KANAR" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_Mabat" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_MeydaBinuy" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_Michrazim" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_Nrg" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_Other1" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_Shaar" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem_PickListField+SubOrigin" />
            </Field>
            <Field Name="SubOrigin_Telegraph" IsStatic="true" CanWrite="false">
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
            <Field Name="SubOrigin_YomYom" IsStatic="true" CanWrite="false">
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
    <Class Name="DnB.Shany.Application.BusinessEntities.Turnovers">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CalculatedExportSum" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Double" />
        </Property>
        <Property Name="CalculatedExportSumDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CalculatedSum">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ChangeNature" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="ChangeNatureCause" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="ChangeNatureCauseDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ChangeNatureDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="CheckDeviation">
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
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateTurnovers" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Int32" Name="recordType" />
            <Parameter TypeRef="System.Int32" Name="period" />
            <Parameter TypeRef="System.Int32" Name="turnoverYear" />
            <Parameter TypeRef="System.Int32" Name="turnoverType" />
            <Parameter TypeRef="System.Double" Name="turnoverSum" />
            <Parameter TypeRef="System.Int32" Name="turnoverCurrency" />
            <Parameter TypeRef="System.Double" Name="calculatedSum" />
            <Parameter TypeRef="System.Int32" Name="reportMethod" />
            <Parameter TypeRef="System.Int32" Name="reportSource" />
            <Parameter TypeRef="System.Boolean" Name="hasDocument" />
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
        <Property Name="Details">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ExportSum" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Double" />
        </Property>
        <Property Name="ExportSumDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="HasDocument">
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
        <Property Name="IsExternal" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="IsExternalDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemSent" IsExtended="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="NewsItemSentDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Period">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PeriodTypeDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="PeriodTypee" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="RecordType">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ReportMethod">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ReportSource">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SaveWithDeviation">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ShowOnWeb" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="ShowOnWebDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="TurnoverCurrency">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TurnoverSum">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TurnoverType">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="TurnoverYear">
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
    <Class Name="DnB.Shany.Application.BusinessEntities.Turnovers_PickListField">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Types>
        <Enum Name="DnB.Shany.Application.BusinessEntities.Turnovers_PickListField+RecordType">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Forecast" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers_PickListField+RecordType" />
            </Field>
            <Field Name="Turnover" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers_PickListField+RecordType" />
            </Field>
          </Members>
        </Enum>
      </Types>
    </Class>
    <Class Name="DnB.Shany.BusinessRules.Bom.CourtHouse.ILogCaseServices">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Method Name="GetCaseType" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">GetCaseType (CaseSubject=&gt; {0})</Property>
          </Properties>
          <DeclaredType TypeRef="System.String" />
          <Parameters>
            <Parameter TypeRef="System.String" Name="CaseSubject" />
          </Parameters>
        </Method>
        <Method Name="GetCourtCaseType" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">GetCourtCaseType ({0})</Property>
          </Properties>
          <DeclaredType TypeRef="System.String" />
          <Parameters>
            <Parameter TypeRef="System.String" Name="CaseName" />
          </Parameters>
        </Method>
        <Method Name="Prosecutors" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Prosecutors ({0})</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="System.String" Name="standName" />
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
        <Property Name="ExtendedData">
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
      <Types>
        <Enum Name="DnB.Shany.QueueManager.BusinessEntities.QueueStatus+StatusPermissions">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="Change" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.QueueManager.BusinessEntities.QueueStatus+StatusPermissions" />
            </Field>
            <Field Name="View" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.QueueManager.BusinessEntities.QueueStatus+StatusPermissions" />
            </Field>
            <Field Name="ViewChange" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.QueueManager.BusinessEntities.QueueStatus+StatusPermissions" />
            </Field>
          </Members>
        </Enum>
      </Types>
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
        <Property Name="Permission">
          <DeclaredType TypeRef="DnB.Shany.QueueManager.BusinessEntities.QueueStatus+StatusPermissions" />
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
        <Method Name="GetBranchType" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="GetBranchTypeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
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
        <Method Name="GetCompanySubType" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetCompanySubTypeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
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
        <Method Name="GetGuardianStatus" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetGuardianStatusDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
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
        <Method Name="GetIsScoreRelevant" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetIsScoreRelevantDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetLastTotalUpdateRashamHachavarot" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
          </Parameters>
        </Method>
        <Method Name="GetLastTotalUpdateRashamHachavarotDefined" IsStatic="true">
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
        <Method Name="GetTradeInStockMarket" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="GetTradeInStockMarketDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="SetBranchType" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
            <Parameter TypeRef="System.Int32" Name="BranchType" />
          </Parameters>
        </Method>
        <Method Name="SetCompanySubType" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
            <Parameter TypeRef="System.Int32" Name="CompanySubType" />
          </Parameters>
        </Method>
        <Method Name="SetCompanyType" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
            <Parameter TypeRef="System.Int32" Name="CompanyType" />
          </Parameters>
        </Method>
        <Method Name="SetGuardianStatus" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
            <Parameter TypeRef="System.Int32" Name="GuardianStatus" />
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
        <Method Name="SetIsScoreRelevant" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="Company" />
            <Parameter TypeRef="System.Boolean" Name="IsScoreRelevant" />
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
    <Extender Name="DnB.Shany.Application.BusinessEntities.CompanyManagementExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.CompanyManagement">
      <Members>
        <Method Name="GetCompanySize" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyManagement" Name="CompanyManagement" />
          </Parameters>
        </Method>
        <Method Name="GetCompanySizeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyManagement" Name="CompanyManagement" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
    <Extender Name="DnB.Shany.Application.BusinessEntities.CompanyScoreExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.CompanyScore">
      <Members>
        <Method Name="GetAbroadAcquisitionPercent" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetAbroadAcquisitionPercentDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetAccurateReportPaymentPercent" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetAccurateReportPaymentPercentDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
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
        <Method Name="GetBankingLoansTotalAssetsRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetBankingLoansTotalAssetsRatioDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetCashDepositsTotalAssetsRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetCashDepositsTotalAssetsRatioDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetCompanyAttachmentsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetCompanyAttachmentsCountDefined" IsStatic="true">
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
        <Method Name="GetConnectedCompaniesSeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetConnectedCompaniesSeniorityDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetCurrentAsseteCurrentLiabilitiesRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetCurrentAsseteCurrentLiabilitiesRatioDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetDelayedReportPaymentPercent" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetDelayedReportPaymentPercentDefined" IsStatic="true">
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
        <Method Name="GetDynamicGradeApproval" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetDynamicGradeApprovalDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetEconomistGrade" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetEconomistGradeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetEconomistRank" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetEconomistRankDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetEmployeesCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetEmployeesCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetEmployeeStatisticsRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetEmployeeStatisticsRatioDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetFinalGrade" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetFinalGradeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetFinalRank" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetFinalRankDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetFinalScore" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetFinalScoreDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetFinancialVolume" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetFinancialVolumeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetGrade" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetGradeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetLastYearCompanyAttachmentsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetLastYearCompanyAttachmentsCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetLegalEntityType" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetLegalEntityTypeDefined" IsStatic="true">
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
        <Method Name="GetManagersSeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetManagersSeniorityDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetMaxCreditFactor" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetMaxCreditFactorDefined" IsStatic="true">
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
        <Method Name="GetNegativeSupplierReportsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetNegativeSupplierReportsCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetNetProfit" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetNetProfitDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetNewGradeDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetNewGradeDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemExpendingActivitiesCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemExpendingActivitiesCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemNegativeCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemNegativeCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemPositiveCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemPositiveCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetOperativeProfitability" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetOperativeProfitabilityDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetOrigin" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetOriginDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetParentCompanyEmployeesCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetParentCompanyEmployeesCountDefined" IsStatic="true">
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
        <Method Name="GetPositiveSupplierReportsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetPositiveSupplierReportsCountDefined" IsStatic="true">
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
        <Method Name="GetReturnCheckWithoutRefernceCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetReturnCheckWithoutRefernceCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetRunStatusDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
          </Parameters>
        </Method>
        <Method Name="GetRunStatusDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
          </Parameters>
        </Method>
        <Method Name="GetSalesForecastCount" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetSalesForecastDefined" IsStatic="true">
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
        <Method Name="GetSic4ActivityType" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetSic4ActivityTypeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetSic8IsScoreRelevant" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetSic8IsScoreRelevantDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetSupplierReportsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetSupplierReportsCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetTotalBalanceYearsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="GetTotalBalanceYearsCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="companyScore" />
          </Parameters>
        </Method>
        <Method Name="SetAbroadAcquisitionPercent" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Double" Name="AbroadAcquisitionPercent" />
          </Parameters>
        </Method>
        <Method Name="SetAccurateReportPaymentPercent" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Double" Name="AccurateReportPaymentPercent" />
          </Parameters>
        </Method>
        <Method Name="SetAutoRank" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="AutoRank" />
          </Parameters>
        </Method>
        <Method Name="SetBankingLoansTotalAssetsRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Double" Name="BankingLoansTotalAssetsRatio" />
          </Parameters>
        </Method>
        <Method Name="SetCashDepositsTotalAssetsRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Double" Name="CashDepositsTotalAssetsRatio" />
          </Parameters>
        </Method>
        <Method Name="SetCompanyAttachmentsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="CompanyAttachmentsCount" />
          </Parameters>
        </Method>
        <Method Name="SetCompanySeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="CompanySeniority" />
          </Parameters>
        </Method>
        <Method Name="SetConnectedCompaniesSeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="ConnectedCompaniesSeniority" />
          </Parameters>
        </Method>
        <Method Name="SetCurrentAsseteCurrentLiabilitiesRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Double" Name="CurrentAsseteCurrentLiabilitiesRatio" />
          </Parameters>
        </Method>
        <Method Name="SetDelayedReportPaymentPercent" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Double" Name="DelayedReportPaymentPercent" />
          </Parameters>
        </Method>
        <Method Name="SetDnbRank" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="DnBRank" />
          </Parameters>
        </Method>
        <Method Name="SetDynamicGradeApproval" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="DynamicGradeApproval" />
          </Parameters>
        </Method>
        <Method Name="SetEconomistGrade" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="EconomistGrade" />
          </Parameters>
        </Method>
        <Method Name="SetEconomistRank" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="EconomistRank" />
          </Parameters>
        </Method>
        <Method Name="SetEmployeesCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="EmployeesCount" />
          </Parameters>
        </Method>
        <Method Name="SetEmployeeStatisticsRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Double" Name="EmployeeStatisticsRatio" />
          </Parameters>
        </Method>
        <Method Name="SetFinalGrade" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="FinalGrade" />
          </Parameters>
        </Method>
        <Method Name="SetFinalRank" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="FinalRank" />
          </Parameters>
        </Method>
        <Method Name="SetFinalScore" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="FinalScore" />
          </Parameters>
        </Method>
        <Method Name="SetFinancialVolume" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="FinancialVolume" />
          </Parameters>
        </Method>
        <Method Name="SetGrade" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="Grade" />
          </Parameters>
        </Method>
        <Method Name="SetLastYearCompanyAttachmentsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="LastYearCompanyAttachmentsCount" />
          </Parameters>
        </Method>
        <Method Name="SetLegalEntityType" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="LegalEntityType" />
          </Parameters>
        </Method>
        <Method Name="SetLimitedAccountsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="LimitedAccountsCount" />
          </Parameters>
        </Method>
        <Method Name="SetManagersSeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="ManagersSeniority" />
          </Parameters>
        </Method>
        <Method Name="SetMaxCreditFactor" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="MaxCreditFactor" />
          </Parameters>
        </Method>
        <Method Name="SetMdReason" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="MDReason" />
          </Parameters>
        </Method>
        <Method Name="SetNegativeSupplierReportsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="NegativeSupplierReportsCount" />
          </Parameters>
        </Method>
        <Method Name="SetNetProfit" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="NetProfit" />
          </Parameters>
        </Method>
        <Method Name="SetNewGradeDate" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.DateTime" Name="NewGradeDate" />
          </Parameters>
        </Method>
        <Method Name="SetNewsItemExpendingActivitiesCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="NewsItemExpendingActivitiesCount" />
          </Parameters>
        </Method>
        <Method Name="SetNewsItemNegativeCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="NewsItemNegativeCount" />
          </Parameters>
        </Method>
        <Method Name="SetNewsItemPositiveCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="NewsItemPositiveCount" />
          </Parameters>
        </Method>
        <Method Name="SetOperativeProfitability" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="OperativeProfitability" />
          </Parameters>
        </Method>
        <Method Name="SetOrigin" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="Origin" />
          </Parameters>
        </Method>
        <Method Name="SetParentCompanyEmployeesCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="ParentCompanyEmployeesCount" />
          </Parameters>
        </Method>
        <Method Name="SetPENDINGDR" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Boolean" Name="PENDINGDR" />
          </Parameters>
        </Method>
        <Method Name="SetPositiveSupplierReportsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="PositiveSupplierReportsCount" />
          </Parameters>
        </Method>
        <Method Name="SetReturnCheckCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="ReturnCheckCount" />
          </Parameters>
        </Method>
        <Method Name="SetReturnCheckWithoutRefernceCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="ReturnCheckWithoutRefernceCount" />
          </Parameters>
        </Method>
        <Method Name="SetRunStatusDate" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.DateTime" Name="RunStatusDate" />
          </Parameters>
        </Method>
        <Method Name="SetSalesForecast" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Double" Name="SalesForecast" />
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
        <Method Name="SetSic4ActivityType" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="Sic4ActivityType" />
          </Parameters>
        </Method>
        <Method Name="SetSic8IsScoreRelevant" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Boolean" Name="Sic8IsScoreRelevant" />
          </Parameters>
        </Method>
        <Method Name="SetSupplierReportsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="SupplierReportsCount" />
          </Parameters>
        </Method>
        <Method Name="SetTotalBalanceYearsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScore" Name="CompanyScore" />
            <Parameter TypeRef="System.Int32" Name="TotalBalanceYearsCount" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
    <Extender Name="DnB.Shany.Application.BusinessEntities.CompanyScoreStatisticsExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics">
      <Members>
        <Method Name="GetAcountlimitationNotValidDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetAcountlimitationNotValidDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetAcountlimitationValidDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetAcountlimitationValidDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetAvarageGradeForSic" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetAvarageGradeForSicDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetAvarageScoreForSic" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetAvarageScoreForSicDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetBalanceSheetSeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetBalanceSheetSeniorityDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetBankAccountLimitedCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetBankAccountLimitedCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCashFlow" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetCashFlowDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetCashFlowRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCashFlowRatioDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetChildCompaniesCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetChildCompaniesCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetChildSeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetChildSeniorityDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCollateralAttachments1YearsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCollateralAttachments1YearsCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCollateralAttachmentsLimitaedCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCollateralAttachmentsLimitaedCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCollateralAttachmentsNotLimitaedCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCollateralAttachmentsNotLimitaedCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCompanyBalanceCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCompanyBalanceCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCompanyLegalStatus" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCompanyLegalStatusDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCompanyPurchasePercent" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCompanyPurchasePercentDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCompanySeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCompanySeniorityDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetConnectedRelatedCompaniesAutoRank4" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetConnectedRelatedCompaniesAutoRank4Defined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetConnectedRelatedCompaniesAvgSeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetConnectedRelatedCompaniesAvgSeniorityDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetConnectedRelatedCompaniesCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetConnectedRelatedCompaniesCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCurrentEmployeeAmount" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCurrentEmployeeAmountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCurrentRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetCurrentRatioDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetEmployeeStatisticCurrentUpdateDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetEmployeeStatisticCurrentUpdateDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetEmployeeStatisticLastUpdateDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetEmployeeStatisticLastUpdateDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetEmployeeStatisticsRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetEmployeeStatisticsRatioDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetEmployeeStatisticsRatioForRating" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetEmployeeStatisticsRatioForRatingDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetEmployeeStatisticUpdatedLast3Years" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetEmployeeStatisticUpdatedLast3YearsDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetEquityTotal" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetEquityTotalDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetFinancialReportsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetFinancialReportsCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetFinancialReportsSingleCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetFinancialReportsSingleCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetFinancialReportsTaxYear" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetFinancialReportsTaxYearDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetForecastCalculatedSum" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetForecastCalculatedSumDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetForecastTurnoverType" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetForecastTurnoverTypeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetForeCastYear" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetForeCastYearDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetHon_Hozer" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetHon_HozerDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetIsBankAccountLimitOrLimited" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetIsBankAccountLimitOrLimitedDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetLastCalculationDateReturnCheck" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetLastCalculationDateReturnCheckDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetLastTurnoverTaxYear" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetLastTurnoverTaxYearDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetLeverage" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetLeverageDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetLiquidity" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetLiquidityDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetMismusGrade" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetMismusGradeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetNegativeNewsItemForRC" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetNegativeNewsItemForRCDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetNegativeOldNewsItemsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetNegativeOldNewsItemsDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetNetProfit" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetNetProfitAvg" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetNetProfitAvgDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetNetProfitDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemEssentialType2YearsRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemEssentialType2YearsRatioDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemEssentialTypeNeg1YearCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemEssentialTypeNeg1YearCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemEssentialTypePos2YearsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemEssentialTypePos2YearsCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemSummaryB1YearCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemSummaryB1YearCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetParentCompanyAutoRank" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetParentCompanyAutoRankDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetParentCompanyCreationDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetParentCompanyCreationDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetParentCompanyDnBRank" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetParentCompanyDnBRankDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetParentCompanyEmployeeAmount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetParentCompanyEmployeeAmountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetParentCompanyEmployeeUpdatedDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetParentCompanyEmployeeUpdatedDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetParentCompanyScoreCreationDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetParentCompanyScoreCreationDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetParentID" IsStatic="true">
          <DeclaredType TypeRef="System.Guid" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetParentIDDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetParentSeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetParentSeniorityDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetPasharOrderCancelationDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetPasharOrderCancelationDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetReturnCheckCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetReturnCheckCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetReturnCheckWithoutRefernceCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetReturnCheckWithoutRefernceCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetSevereLimitationCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetSevereLimitationCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetSic8IsScoreRelevant" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetSic8IsScoreRelevantDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetSicCode4Digits" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetSicCode4DigitsDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetSicCode8Digits" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetSicCode8DigitsDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetStartCalculationDateReturnCheck" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetStartCalculationDateReturnCheckDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetStartCalculationDateStandingOrder" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetStartCalculationDateStandingOrderDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetStateCreationDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetStateCreationDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetStateFinalGrade" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetStateFinalGradeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetSupplierReportsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetSupplierReportsCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetSuppliersAccuracyCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetSuppliersAccuracyCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetSuppliersDelayCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetSuppliersDelayCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetSuppliersUsuallyAccuracyCount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetSuppliersUsuallyAccuracyCountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoverForeCastTaxYear" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoverForeCastTaxYearDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoverRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoverRatioDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoversCalculatedSum" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoversCalculatedSumDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoversExistsOnLast3Years" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoversExistsOnLast3YearsDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoversSumLast3Years" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoversSumLast3YearsDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoversTurnoverType" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoversTurnoverTypeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoversUpdatedLast3Years" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoversUpdatedLast3YearsDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoverTaxYear" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="GetTurnoverTaxYearsDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
          </Parameters>
        </Method>
        <Method Name="SetAcountlimitationNotValidDate" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
            <Parameter TypeRef="System.DateTime" Name="AcountlimitationNotValidDate" />
          </Parameters>
        </Method>
        <Method Name="SetAcountlimitationValidDate" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
            <Parameter TypeRef="System.DateTime" Name="AcountlimitationValidDate" />
          </Parameters>
        </Method>
        <Method Name="SetAvarageGradeForSic" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="AvarageGradeForSic" />
          </Parameters>
        </Method>
        <Method Name="SetAvarageScoreForSic" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="AvarageScoreForSic" />
          </Parameters>
        </Method>
        <Method Name="SetBalanceSheetSeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="BalanceSheetSeniority" />
          </Parameters>
        </Method>
        <Method Name="SetBankAccountLimitedCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="BankAccountLimitedCount" />
          </Parameters>
        </Method>
        <Method Name="SetCashFlow" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="CashFlow" />
          </Parameters>
        </Method>
        <Method Name="SetCashFlowRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="CashFlowRatio" />
          </Parameters>
        </Method>
        <Method Name="SetChildCompaniesCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="ChildCompaniesCount" />
          </Parameters>
        </Method>
        <Method Name="SetChildSeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="ChildSeniority" />
          </Parameters>
        </Method>
        <Method Name="SetCollateralAttachments1YearsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="CollateralAttachments1YearsCount" />
          </Parameters>
        </Method>
        <Method Name="SetCollateralAttachmentsLimitaedCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="CollateralAttachmentsLimitaedCount" />
          </Parameters>
        </Method>
        <Method Name="SetCollateralAttachmentsNotLimitaedCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="CollateralAttachmentsNotLimitaedCount" />
          </Parameters>
        </Method>
        <Method Name="SetCompanyBalanceCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="CompanyBalanceCount" />
          </Parameters>
        </Method>
        <Method Name="SetCompanyLegalStatus" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="CompanyLegalStatus" />
          </Parameters>
        </Method>
        <Method Name="SetCompanyPurchasePercent" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="CompanyPurchasePercent" />
          </Parameters>
        </Method>
        <Method Name="SetCompanySeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="companySeniority" />
          </Parameters>
        </Method>
        <Method Name="SetConnectedRelatedCompaniesAutoRank4" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="ConnectedRelatedCompaniesAutoRank4" />
          </Parameters>
        </Method>
        <Method Name="SetConnectedRelatedCompaniesAvgSeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="ConnectedRelatedCompaniesAvgSeniority" />
          </Parameters>
        </Method>
        <Method Name="SetConnectedRelatedCompaniesCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="ConnectedRelatedCompaniesCount" />
          </Parameters>
        </Method>
        <Method Name="SetCurrentEmployeeAmount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="currentEmployeeAmount" />
          </Parameters>
        </Method>
        <Method Name="SetCurrentRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="CurrentRatio" />
          </Parameters>
        </Method>
        <Method Name="SetEmployeeStatisticCurrentUpdateDate" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
            <Parameter TypeRef="System.DateTime" Name="EmployeeStatisticCurrentUpdateDate" />
          </Parameters>
        </Method>
        <Method Name="SetEmployeeStatisticLastUpdateDate" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
            <Parameter TypeRef="System.DateTime" Name="EmployeeStatisticLastUpdateDate" />
          </Parameters>
        </Method>
        <Method Name="SetEmployeeStatisticsRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="EmployeeStatisticsRatio" />
          </Parameters>
        </Method>
        <Method Name="SetEmployeeStatisticsRatioForRating" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="EmployeeStatisticsRatioForRating" />
          </Parameters>
        </Method>
        <Method Name="SetEquityTotal" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="EquityTotal" />
          </Parameters>
        </Method>
        <Method Name="SetFinancialReportsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="FinancialReportsCount" />
          </Parameters>
        </Method>
        <Method Name="SetFinancialReportsSingleCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="FinancialReportsSingleCount" />
          </Parameters>
        </Method>
        <Method Name="SetFinancialReportsTaxYear" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="FinancialReportsTaxYear" />
          </Parameters>
        </Method>
        <Method Name="SetForecastCalculatedSum" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="ForecastCalculatedSum" />
          </Parameters>
        </Method>
        <Method Name="SetForecastTurnoverType" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="ForecastTurnoverType" />
          </Parameters>
        </Method>
        <Method Name="SetForeCastYear" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="ForeCastYear" />
          </Parameters>
        </Method>
        <Method Name="SetHon_Hozer" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="Hon_Hozer" />
          </Parameters>
        </Method>
        <Method Name="SetIsBankAccountLimitOrLimited" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
            <Parameter TypeRef="System.Boolean" Name="IsBankAccountLimitOrLimited" />
          </Parameters>
        </Method>
        <Method Name="SetLastCalculationDateReturnCheck" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
            <Parameter TypeRef="System.DateTime" Name="LastCalculationDateReturnCheck" />
          </Parameters>
        </Method>
        <Method Name="SetLastTurnoverTaxYear" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="LastTurnoverTaxYear" />
          </Parameters>
        </Method>
        <Method Name="SetLeverage" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="Leverage" />
          </Parameters>
        </Method>
        <Method Name="SetLiquidity" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="Liquidity" />
          </Parameters>
        </Method>
        <Method Name="SetMismusGrade" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="MismusGrade" />
          </Parameters>
        </Method>
        <Method Name="SetNegativeNewsItemForRC" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="NegativeNewsItemForRC" />
          </Parameters>
        </Method>
        <Method Name="SetNegativeOldNewsItems" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="NegativeOldNewsItems" />
          </Parameters>
        </Method>
        <Method Name="SetNetProfit" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="NetProfit" />
          </Parameters>
        </Method>
        <Method Name="SetNetProfitAvg" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="NetProfitAvg" />
          </Parameters>
        </Method>
        <Method Name="SetNewsItemEssentialType2YearsRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="NewsItemEssentialType2YearsRatio" />
          </Parameters>
        </Method>
        <Method Name="SetNewsItemEssentialTypeNeg1YearCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="NewsItemEssentialTypeNeg1YearCount" />
          </Parameters>
        </Method>
        <Method Name="SetNewsItemEssentialTypePos2YearsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="NewsItemEssentialTypePos2YearsCount" />
          </Parameters>
        </Method>
        <Method Name="SetNewsItemSummaryB1YearCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="NewsItemSummaryB1YearCount" />
          </Parameters>
        </Method>
        <Method Name="SetParentCompanyAutoRank" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="ParentCompanyAutoRank" />
          </Parameters>
        </Method>
        <Method Name="SetParentCompanyCreationDate" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.DateTime" Name="ParentCompanyCreationDate" />
          </Parameters>
        </Method>
        <Method Name="SetParentCompanyDnBRank" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="ParentCompanyDnBRank" />
          </Parameters>
        </Method>
        <Method Name="SetParentCompanyEmployeeAmount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="ParentCompanyEmployeeAmount" />
          </Parameters>
        </Method>
        <Method Name="SetParentCompanyEmployeeUpdatedDate" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
            <Parameter TypeRef="System.DateTime" Name="ParentCompanyEmployeeUpdatedDate" />
          </Parameters>
        </Method>
        <Method Name="SetParentCompanyScoreCreationDate" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.DateTime" Name="ParentCompanyScoreCreationDate" />
          </Parameters>
        </Method>
        <Method Name="SetParentID" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Guid" Name="ParentID" />
          </Parameters>
        </Method>
        <Method Name="SetParentSeniority" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="ParentSeniority" />
          </Parameters>
        </Method>
        <Method Name="SetPasharOrderCancelationDate" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
            <Parameter TypeRef="System.DateTime" Name="PasharOrderCancelationDate" />
          </Parameters>
        </Method>
        <Method Name="SetReturnCheckCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="ReturnCheckCount" />
          </Parameters>
        </Method>
        <Method Name="SetReturnCheckWithoutRefernceCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStat" />
            <Parameter TypeRef="System.Int32" Name="ReturnCheckWithoutRefernceCount" />
          </Parameters>
        </Method>
        <Method Name="SetSevereLimitationCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="SevereLimitationCount" />
          </Parameters>
        </Method>
        <Method Name="SetSic8IsScoreRelevant" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
            <Parameter TypeRef="System.Boolean" Name="Sic8IsScoreRelevant" />
          </Parameters>
        </Method>
        <Method Name="SetSicCode4Digits" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="SicCode4Digits" />
          </Parameters>
        </Method>
        <Method Name="SetSicCode8Digits" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="SicCode8Digits" />
          </Parameters>
        </Method>
        <Method Name="SetStartCalculationDateReturnCheck" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
            <Parameter TypeRef="System.DateTime" Name="StartCalculationDateReturnCheck" />
          </Parameters>
        </Method>
        <Method Name="SetStartCalculationDateStandingOrder" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="CompanyScoreStatistics" />
            <Parameter TypeRef="System.DateTime" Name="StartCalculationDateStandingOrder" />
          </Parameters>
        </Method>
        <Method Name="SetStateCreationDate" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.DateTime" Name="StateCreationDate" />
          </Parameters>
        </Method>
        <Method Name="SetStateFinalGrade" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="StateFinalGrade" />
          </Parameters>
        </Method>
        <Method Name="SetSupplierReportsCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="SupplierReportsCount" />
          </Parameters>
        </Method>
        <Method Name="SetSuppliersAccuracyCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="SuppliersAccuracyCount" />
          </Parameters>
        </Method>
        <Method Name="SetSuppliersDelayCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="SuppliersDelayCount" />
          </Parameters>
        </Method>
        <Method Name="SetSuppliersUsuallyAccuracyCount" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="SuppliersUsuallyAccuracyCount" />
          </Parameters>
        </Method>
        <Method Name="SetTurnoverForeCastTaxYear" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="TurnoverForeCastTaxYear" />
          </Parameters>
        </Method>
        <Method Name="SetTurnoverRatio" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="TurnoverRatio" />
          </Parameters>
        </Method>
        <Method Name="SetTurnoversCalculatedSum" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="TurnoversCalculatedSum" />
          </Parameters>
        </Method>
        <Method Name="SetTurnoversSumLast3Years" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Double" Name="TurnoversSumLast3Years" />
          </Parameters>
        </Method>
        <Method Name="SetTurnoversTurnoverType" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="TurnoversTurnoverType" />
          </Parameters>
        </Method>
        <Method Name="SetTurnoverTaxYear" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyScoreStatistics" Name="companyScoreStatistics" />
            <Parameter TypeRef="System.Int32" Name="TurnoverTaxYear" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
    <Extender Name="DnB.Shany.Application.BusinessEntities.CourtCaseExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.CourtCase">
      <Members>
        <Method Name="GetLastStatusDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CourtCase" Name="CourtCase" />
          </Parameters>
        </Method>
        <Method Name="GetLastStatusDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CourtCase" Name="CourtCase" />
          </Parameters>
        </Method>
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
        <Method Name="SetLastStatusDate" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CourtCase" Name="CourtCase" />
            <Parameter TypeRef="System.DateTime" Name="lastStatusDate" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
    <Extender Name="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReportExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport">
      <Members>
        <Method Name="GetDnBSource" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" Name="delayAndAccuracyReport" />
          </Parameters>
        </Method>
        <Method Name="GetDnBSourceDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" Name="delayAndAccuracyReport" />
          </Parameters>
        </Method>
        <Method Name="GetIsToReport" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" Name="delayAndAccuracyReport" />
          </Parameters>
        </Method>
        <Method Name="GetIsToReportDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.DelayAndAccuracyReport" Name="delayAndAccuracyReport" />
          </Parameters>
        </Method>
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
    <Extender Name="DnB.Shany.Application.BusinessEntities.TurnoversExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.Turnovers">
      <Members>
        <Method Name="GetCalculatedExportSum" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="GetCalculatedExportSumDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="GetChangeNature" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="GetChangeNatureCause" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="GetChangeNatureCauseDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="GetChangeNatureDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="GetExportSum" IsStatic="true">
          <DeclaredType TypeRef="System.Double" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="GetExportSumDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="GetIsExternal" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="GetIsExternalDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemSent" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="GetNewsItemSentDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="GetPeriodTypeDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="GetPeriodTypee" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="GetShowOnWeb" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="GetShowOnWebDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
          </Parameters>
        </Method>
        <Method Name="SetNewsItemSent" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="Turnovers" />
            <Parameter TypeRef="System.Boolean" Name="NewsItemSent" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
  </Extenders>
</Model>