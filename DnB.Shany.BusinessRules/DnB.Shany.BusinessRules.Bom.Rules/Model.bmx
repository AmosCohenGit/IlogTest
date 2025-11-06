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
    <Class Name="DnB.Shany.Application.BusinessEntities.AddressBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Address" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Address" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.BankAccount" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.BankBranch" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.City">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="Country">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Country" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateCity" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.City" />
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
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.District" />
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
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyContact" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyGeneralState" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyManagement" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyName">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="Category" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="CategoryDefined" IsExtended="true" CanWrite="false">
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
        <Method Name="CreateCompanyName" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName" />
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
            <Parameter TypeRef="System.Boolean" Name="isTranslated" />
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
        <Property Name="DnBSource" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="DnBSourceDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="IsTranslated">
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
        <Property Name="Rank" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="RankDefined" IsExtended="true" CanWrite="false">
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
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Types>
        <Enum Name="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+CompanyNameCategory">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="AKA" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+CompanyNameCategory" />
            </Field>
            <Field Name="Other" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+CompanyNameCategory" />
            </Field>
            <Field Name="Primary" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+CompanyNameCategory" />
            </Field>
          </Members>
        </Enum>
        <Enum Name="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin">
          <BaseType TypeRef="System.Enum" />
          <Members>
            <Field Name="ItemOrigin_AmutotKablanim" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_Apotropus" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_AuthorizedSource" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_Banks" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_ElectronicCommunication" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_EshkolMeyda" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_File" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_Judicial" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_Operator" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_RashamAgudotShitufiot" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_RashamAmutot" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_Rashm" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_RobotRashamKablanim" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_StockMarket" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_Supplier" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_Traid" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
            <Field Name="ItemOrigin_WrittenCommunication" IsStatic="true" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName_PickListField+ItemOrigin" />
            </Field>
          </Members>
        </Enum>
      </Types>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyNameBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyNameTranslation" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyNameTranslationBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyNameTranslation" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyNameTranslation" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyScore" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanySic">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="Comment">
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
        <Method Name="CreateCompanySic" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanySic" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Int32" Name="status" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Boolean" Name="isPrimary" />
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
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="IsPrimary">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Name" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.String" />
        </Property>
        <Property Name="NameDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Sic">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Sic" />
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
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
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
      <Members>
        <Property Name="Comment">
          <DeclaredType TypeRef="System.String" />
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
        <Property Name="CompanyContact">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyContact" />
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
        <Method Name="CreateCompanyTradeRelations" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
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
        <Property Name="CustomersBankAccountCount">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="DelayAndAccuracyReportCount">
          <DeclaredType TypeRef="System.Int32" />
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
        <Property Name="IsCustomerPublish" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="IsCustomerPublishDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="IsProviderPublish" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="IsProviderPublishDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="Status" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="StatusDefined" IsExtended="true" CanWrite="false">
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
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyTradeRelationsBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.ContractorClassification">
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
        <Method Name="CreateContractorClassification" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.ContractorClassification" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Int32" Name="department" />
            <Parameter TypeRef="System.String" Name="group" />
            <Parameter TypeRef="System.Boolean" Name="knownRegistered" />
            <Parameter TypeRef="System.String" Name="type" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
          </Parameters>
        </Method>
        <Property Name="Deleted">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Department">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Group">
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
        <Property Name="KnownRegistered">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="KnownRegisteredClassification">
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
        <Property Name="Type">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.ContractorClassificationBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.ContractorClassification" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.ContractorClassification" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.Country" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.District" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.Email" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.EmployeesStatistics">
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
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateEmployeesStatistics" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.EmployeesStatistics" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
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
        <Property Name="EmployeeAmount" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="EmployeeAmountDefined" IsExtended="true" CanWrite="false">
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
        <Property Name="Remarks">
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
        <Property Name="StatusEmployees" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="StatusEmployeesDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="SubContractorAmount" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="SubContractorAmountDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="TotalEmployeesAmount" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Int32" />
        </Property>
        <Property Name="TotalEmployeesAmountDefined" IsExtended="true" CanWrite="false">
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
    <Class Name="DnB.Shany.Application.BusinessEntities.EmployeesStatisticsBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.EmployeesStatistics" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.EmployeesStatistics" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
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
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemAnalystChapter">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateNewsItemAnalystChapter" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemAnalystChapter" />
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
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemAnalystChapterTranslation">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateNewsItemAnalystChapterTranslation" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemAnalystChapterTranslation" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Int16" Name="lcID" />
            <Parameter TypeRef="System.String" Name="fieldName" />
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
        <Property Name="FieldName">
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
        <Property Name="LcID">
          <DeclaredType TypeRef="System.Int16" />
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
        <Property Name="Value">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemAnalystSectionDescription">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateNewsItemAnalystSectionDescription" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemAnalystSectionDescription" />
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
        <Property Name="NewsItemAnalystChapter">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemAnalystChapter" />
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
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemAnalystSectionDescriptionTranslation">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateNewsItemAnalystSectionDescriptionTranslation" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemAnalystSectionDescriptionTranslation" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Int16" Name="lcID" />
            <Parameter TypeRef="System.String" Name="fieldName" />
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
        <Property Name="FieldName">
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
        <Property Name="LcID">
          <DeclaredType TypeRef="System.Int16" />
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
        <Property Name="NewsItemAnalystSectionDescription">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemAnalystSectionDescription" />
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
        <Property Name="Value">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemClassificationCategory">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Method Name="CreateNewsItemClassificationCategory" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemClassificationCategory" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
          </Parameters>
        </Method>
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
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemClassificationCategoryTranslation">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateNewsItemClassificationCategoryTranslation" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemClassificationCategoryTranslation" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Int16" Name="lcID" />
            <Parameter TypeRef="System.String" Name="fieldName" />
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
        <Property Name="FieldName">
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
        <Property Name="LcID">
          <DeclaredType TypeRef="System.Int16" />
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
        <Property Name="NewsItemClassificationCategory">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemClassificationCategory" />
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
        <Property Name="Value">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemClassificationSubCategory">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Method Name="CreateNewsItemClassificationSubCategory" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemClassificationSubCategory" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
          </Parameters>
        </Method>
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
        <Property Name="NewsItemClassificationCategory">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemClassificationCategory" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemClassificationSubCategoryTranslation">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Method Name="CreateNewsItemClassificationSubCategoryTranslation" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemClassificationSubCategoryTranslation" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.Int16" Name="lcID" />
            <Parameter TypeRef="System.String" Name="fieldName" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
          </Parameters>
        </Method>
        <Property Name="Deleted">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="FieldName">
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
        <Property Name="LcID">
          <DeclaredType TypeRef="System.Int16" />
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
        <Property Name="NewsItemClassificationSubCategory">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemClassificationSubCategory" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Value">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemPartResponse">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="NewsItem">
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
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.DataSet" />
      <Types>
        <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+CompanyNamesDTDataTable">
          <BaseType TypeRef="System.Data.DataTable" />
          <Interfaces>
            <Interface TypeRef="System.Collections.IEnumerable" />
          </Interfaces>
          <Members>
            <Method Name="AddCompanyNamesDTRow">
              <DeclaredType TypeRef="System.Void" />
              <Parameters>
                <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+CompanyNamesDTRow" Name="row" />
              </Parameters>
            </Method>
            <Method Name="AddCompanyNamesDTRow">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+CompanyNamesDTRow" />
              <Parameters>
                <Parameter TypeRef="System.Guid" Name="CompanyID" />
                <Parameter TypeRef="System.String" Name="Name" />
              </Parameters>
            </Method>
            <Method Name="Clone" IsOverride="true">
              <DeclaredType TypeRef="System.Data.DataTable" />
            </Method>
            <Property Name="CompanyIDColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="Count" CanWrite="false">
              <DeclaredType TypeRef="System.Int32" />
            </Property>
            <Method Name="GetTypedTableSchema" IsStatic="true">
              <DeclaredType TypeRef="System.Xml.Schema.XmlSchemaComplexType" />
              <Parameters>
                <Parameter TypeRef="System.Xml.Schema.XmlSchemaSet" Name="xs" />
              </Parameters>
            </Method>
            <Property Name="Item" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+CompanyNamesDTRow" />
              <Parameters>
                <Parameter TypeRef="System.Int32" Name="index" />
              </Parameters>
            </Property>
            <Property Name="NameColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Method Name="NewCompanyNamesDTRow">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+CompanyNamesDTRow" />
            </Method>
            <Method Name="RemoveCompanyNamesDTRow">
              <DeclaredType TypeRef="System.Void" />
              <Parameters>
                <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+CompanyNamesDTRow" Name="row" />
              </Parameters>
            </Method>
          </Members>
        </Class>
        <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+CompanyNamesDTRow">
          <BaseType TypeRef="System.Data.DataRow" />
          <Members>
            <Property Name="CompanyID">
              <DeclaredType TypeRef="System.Guid" />
              <Set>
                <Properties>
                  <Property Name="UpdateObjectState">True</Property>
                </Properties>
              </Set>
            </Property>
            <Method Name="IsCompanyIDNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsNameNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Property Name="Name">
              <DeclaredType TypeRef="System.String" />
              <Set>
                <Properties>
                  <Property Name="UpdateObjectState">True</Property>
                </Properties>
              </Set>
            </Property>
            <Method Name="SetCompanyIDNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetNameNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
          </Members>
        </Class>
        <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+CompanyNamesDTRowChangeEvent">
          <BaseType TypeRef="System.EventArgs" />
          <Members>
            <Property Name="Action" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataRowAction" />
            </Property>
            <Property Name="Row" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+CompanyNamesDTRow" />
            </Property>
          </Members>
        </Class>
        <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+CompanyNamesDTRowChangeEventHandler">
          <BaseType TypeRef="System.MulticastDelegate" />
          <Members>
            <Method Name="BeginInvoke">
              <DeclaredType TypeRef="System.IAsyncResult" />
              <Parameters>
                <Parameter TypeRef="System.Object" Name="sender" />
                <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+CompanyNamesDTRowChangeEvent" Name="e" />
                <Parameter TypeRef="System.AsyncCallback" Name="callback" />
                <Parameter TypeRef="System.Object" Name="object" />
              </Parameters>
            </Method>
            <Method Name="EndInvoke">
              <DeclaredType TypeRef="System.Void" />
              <Parameters>
                <Parameter TypeRef="System.IAsyncResult" Name="result" />
              </Parameters>
            </Method>
            <Method Name="Invoke">
              <DeclaredType TypeRef="System.Void" />
              <Parameters>
                <Parameter TypeRef="System.Object" Name="sender" />
                <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+CompanyNamesDTRowChangeEvent" Name="e" />
              </Parameters>
            </Method>
          </Members>
        </Class>
        <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchDataTable">
          <BaseType TypeRef="System.Data.DataTable" />
          <Interfaces>
            <Interface TypeRef="System.Collections.IEnumerable" />
          </Interfaces>
          <Members>
            <Method Name="AddNewsItemSearchRow">
              <DeclaredType TypeRef="System.Void" />
              <Parameters>
                <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchRow" Name="row" />
              </Parameters>
            </Method>
            <Method Name="AddNewsItemSearchRow">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchRow" />
              <Parameters>
                <Parameter TypeRef="System.DateTime" Name="CreationDate" />
                <Parameter TypeRef="System.Guid" Name="ID" />
                <Parameter TypeRef="System.Guid" Name="PearentNewsItem" />
                <Parameter TypeRef="System.String" Name="Title" />
                <Parameter TypeRef="System.Guid" Name="CreatedBy" />
                <Parameter TypeRef="System.Int32" Name="ItemOrigin" />
                <Parameter TypeRef="System.Int32" Name="SubOrigin" />
                <Parameter TypeRef="System.String" Name="Category" />
                <Parameter TypeRef="System.Boolean" Name="Deleted" />
                <Parameter TypeRef="System.Int32" Name="Status" />
                <Parameter TypeRef="System.Boolean" Name="AddToReport" />
                <Parameter TypeRef="System.Int32" Name="CompanyDeleted" />
                <Parameter TypeRef="System.Int32" Name="NewsItemNumber" />
                <Parameter TypeRef="System.String" Name="KnownAsName" />
                <Parameter TypeRef="System.Int32" Name="Destination" />
                <Parameter TypeRef="System.Guid" Name="CompanyID" />
                <Parameter TypeRef="System.String" Name="ArticleSummary" />
                <Parameter TypeRef="System.Int32" Name="Indexs" />
                <Parameter TypeRef="System.String" Name="SavedNewsItemURL" />
                <Parameter TypeRef="System.String" Name="NewsItemURL" />
                <Parameter TypeRef="System.DateTime" Name="UpdateDate" />
                <Parameter TypeRef="System.Boolean" Name="IsTranslated" />
                <Parameter TypeRef="System.DateTime" Name="TranslationDate" />
                <Parameter TypeRef="System.String" Name="CompanyName" />
                <Parameter TypeRef="System.Int32" Name="CompanyDuns" />
              </Parameters>
            </Method>
            <Property Name="AddToReportColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="ArticleSummaryColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="CategoryColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Method Name="Clone" IsOverride="true">
              <Properties>
                <Property Name="Visible">False</Property>
              </Properties>
              <DeclaredType TypeRef="System.Data.DataTable" />
            </Method>
            <Property Name="CompanyDeletedColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="CompanyDunsColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="CompanyIDColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="CompanyNameColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="Count" CanWrite="false">
              <DeclaredType TypeRef="System.Int32" />
            </Property>
            <Property Name="CreatedByColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="CreationDateColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="DeletedColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="Destinationolumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Method Name="GetTypedTableSchema" IsStatic="true">
              <DeclaredType TypeRef="System.Xml.Schema.XmlSchemaComplexType" />
              <Parameters>
                <Parameter TypeRef="System.Xml.Schema.XmlSchemaSet" Name="xs" />
              </Parameters>
            </Method>
            <Property Name="IDColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="IndexsColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="IsTranslatedColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="Item" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchRow" />
              <Parameters>
                <Parameter TypeRef="System.Int32" Name="index" />
              </Parameters>
            </Property>
            <Property Name="ItemOriginColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="KnownAsNameColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Method Name="NewNewsItemSearchRow">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchRow" />
            </Method>
            <Property Name="NewsItemNumberColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="NewsItemURLColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="PearentNewsItemColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Method Name="RemoveNewsItemSearchRow">
              <DeclaredType TypeRef="System.Void" />
              <Parameters>
                <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchRow" Name="row" />
              </Parameters>
            </Method>
            <Property Name="SavedNewsItemURLColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="StatusColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="SubOriginColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="TitleColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="TranslationDateColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="UpdateDateColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
          </Members>
        </Class>
        <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchRow">
          <BaseType TypeRef="System.Data.DataRow" />
          <Members>
            <Property Name="AddToReport">
              <DeclaredType TypeRef="System.Boolean" />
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
            <Property Name="CompanyDeleted">
              <DeclaredType TypeRef="System.Int32" />
              <Set>
                <Properties>
                  <Property Name="UpdateObjectState">True</Property>
                </Properties>
              </Set>
            </Property>
            <Property Name="CompanyDuns">
              <DeclaredType TypeRef="System.Int32" />
              <Set>
                <Properties>
                  <Property Name="UpdateObjectState">True</Property>
                </Properties>
              </Set>
            </Property>
            <Property Name="CompanyID">
              <DeclaredType TypeRef="System.Guid" />
              <Set>
                <Properties>
                  <Property Name="UpdateObjectState">True</Property>
                </Properties>
              </Set>
            </Property>
            <Property Name="CompanyName">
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
            <Property Name="ID">
              <DeclaredType TypeRef="System.Guid" />
              <Set>
                <Properties>
                  <Property Name="UpdateObjectState">True</Property>
                </Properties>
              </Set>
            </Property>
            <Property Name="Indexs">
              <DeclaredType TypeRef="System.Int32" />
              <Set>
                <Properties>
                  <Property Name="UpdateObjectState">True</Property>
                </Properties>
              </Set>
            </Property>
            <Method Name="IsAddToReportNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsArticleSummaryNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsCategoryNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsCompanyDeletedNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsCompanyDunsNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsCompanyIDNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsCompanyNameNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsDeletedNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsDestinationNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsIndexsNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsIsTranslatedNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsItemOriginNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsKnownAsNameNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsNewsItemNumberNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsNewsItemURLNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsPearentNewsItemNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsSavedNewsItemURLNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsSubOriginNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Property Name="IsTranslated">
              <DeclaredType TypeRef="System.Boolean" />
              <Set>
                <Properties>
                  <Property Name="UpdateObjectState">True</Property>
                </Properties>
              </Set>
            </Property>
            <Method Name="IsTranslationDateNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsUpdateDateNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Property Name="ItemOrigin">
              <DeclaredType TypeRef="System.Int32" />
              <Set>
                <Properties>
                  <Property Name="UpdateObjectState">True</Property>
                </Properties>
              </Set>
            </Property>
            <Property Name="KnownAsName">
              <DeclaredType TypeRef="System.String" />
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
            <Property Name="NewsItemURL">
              <DeclaredType TypeRef="System.String" />
              <Set>
                <Properties>
                  <Property Name="UpdateObjectState">True</Property>
                </Properties>
              </Set>
            </Property>
            <Property Name="PearentNewsItem">
              <DeclaredType TypeRef="System.Guid" />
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
            <Method Name="SetAddToReportNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetArticleSummaryNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetCategoryNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetCompanyDeletedNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetCompanyDunsNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetCompanyIDNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetCompanyNameNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetDeletedNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetDestinationNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetIndexsNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetIsTranslatedNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetItemOriginNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetKnownAsNameNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetNewsItemNumberNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetNewsItemURLNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetPearentNewsItemNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetSavedNewsItemURLNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetSubOriginNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetTranslationDateNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetUpdateDateNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Property Name="Status">
              <DeclaredType TypeRef="System.Int32" />
              <Set>
                <Properties>
                  <Property Name="UpdateObjectState">True</Property>
                </Properties>
              </Set>
            </Property>
            <Property Name="SubOrigin">
              <DeclaredType TypeRef="System.Int32" />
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
            <Property Name="TranslationDate">
              <DeclaredType TypeRef="System.DateTime" />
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
          </Members>
        </Class>
        <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchRowChangeEvent">
          <BaseType TypeRef="System.EventArgs" />
          <Members>
            <Property Name="Action" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataRowAction" />
            </Property>
            <Property Name="Row" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchRow" />
            </Property>
          </Members>
        </Class>
        <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchRowChangeEventHandler">
          <BaseType TypeRef="System.MulticastDelegate" />
          <Members>
            <Method Name="BeginInvoke">
              <DeclaredType TypeRef="System.IAsyncResult" />
              <Parameters>
                <Parameter TypeRef="System.Object" Name="sender" />
                <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchRowChangeEvent" Name="e" />
                <Parameter TypeRef="System.AsyncCallback" Name="callback" />
                <Parameter TypeRef="System.Object" Name="object" />
              </Parameters>
            </Method>
            <Method Name="EndInvoke">
              <DeclaredType TypeRef="System.Void" />
              <Parameters>
                <Parameter TypeRef="System.IAsyncResult" Name="result" />
              </Parameters>
            </Method>
            <Method Name="Invoke">
              <DeclaredType TypeRef="System.Void" />
              <Parameters>
                <Parameter TypeRef="System.Object" Name="sender" />
                <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchRowChangeEvent" Name="e" />
              </Parameters>
            </Method>
          </Members>
        </Class>
      </Types>
      <Members>
        <Method Name="Clone" IsOverride="true">
          <Properties>
            <Property Name="Visible">False</Property>
          </Properties>
          <DeclaredType TypeRef="System.Data.DataSet" />
        </Method>
        <Property Name="CompanyNamesDT" CanWrite="false">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+CompanyNamesDTDataTable" />
        </Property>
        <Method Name="GetTypedDataSetSchema" IsStatic="true">
          <DeclaredType TypeRef="System.Xml.Schema.XmlSchemaComplexType" />
          <Parameters>
            <Parameter TypeRef="System.Xml.Schema.XmlSchemaSet" Name="xs" />
          </Parameters>
        </Method>
        <Property Name="NewsItemSearch" CanWrite="false">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchDataTable" />
        </Property>
        <Property Name="Relations" CanWrite="false">
          <DeclaredType TypeRef="System.Data.DataRelationCollection" />
        </Property>
        <Property Name="SchemaSerializationMode" IsOverride="true">
          <Properties>
            <Property Name="Visible">False</Property>
          </Properties>
          <DeclaredType TypeRef="System.Data.SchemaSerializationMode" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Tables" CanWrite="false">
          <DeclaredType TypeRef="System.Data.DataTableCollection" />
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemTranslation">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateNewsItemTranslation" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemTranslation" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Int16" Name="lcID" />
            <Parameter TypeRef="System.String" Name="fieldName" />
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
        <Property Name="FieldName">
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
        <Property Name="LcID">
          <DeclaredType TypeRef="System.Int16" />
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
        <Property Name="NewsItem">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItem" />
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
        <Property Name="Value">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.NewsItemView">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CreateDate">
          <DeclaredType TypeRef="System.DateTime" />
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
        <Property Name="OldTranslation">
          <DeclaredType TypeRef="System.Boolean" />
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
        <Property Name="TranslatedID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.Phone" IsExternal="true">
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.Sic">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="AdvertisingSic">
          <DeclaredType TypeRef="System.Boolean" />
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
        <Method Name="CreateSic" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Sic" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.String" Name="sicCode" />
            <Parameter TypeRef="System.String" Name="description" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Boolean" Name="isShowOnWeb" />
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
        <Property Name="Description">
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
        <Property Name="IsScoreRelevant" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="IsScoreRelevantDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="IsShowOnWeb">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MarketingText">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MarketingTextEnglish">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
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
        <Property Name="NameEnglish">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Sic4Digits">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Sic4Digits" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SicCode">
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
    <Class Name="DnB.Shany.Application.BusinessEntities.Sic2Digits">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateSic2Digits" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Sic2Digits" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.String" Name="sicCode" />
            <Parameter TypeRef="System.String" Name="description" />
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
        <Property Name="Description">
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
        <Property Name="SicCode">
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
    <Class Name="DnB.Shany.Application.BusinessEntities.Sic4Digits">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="CreatedBy">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateSic4Digits" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Sic4Digits" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.String" Name="sicCode" />
            <Parameter TypeRef="System.String" Name="description" />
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
        <Property Name="Description">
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
        <Property Name="Sic2Digits">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Sic2Digits" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SicCode">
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
    <Class Name="DnB.Shany.Application.BusinessEntities.StandingOrder">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="Amount">
          <DeclaredType TypeRef="System.Double" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AmountToDisplay" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AmountToDisplayDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="AmountToNewsItem">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="BankAccount">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.BankAccount" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="BounceDate">
          <DeclaredType TypeRef="System.DateTime" />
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
        <Method Name="CreateStandingOrder" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.StandingOrder" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Double" Name="amount" />
            <Parameter TypeRef="System.Int32" Name="currency" />
            <Parameter TypeRef="System.DateTime" Name="bounceDate" />
            <Parameter TypeRef="System.Boolean" Name="setDNBRank4" />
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
        <Property Name="Currency">
          <DeclaredType TypeRef="System.Int32" />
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
        <Property Name="InnerNote">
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
        <Property Name="SetDNBRank4">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Supplier">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company" />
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
    <Class Name="DnB.Shany.Application.BusinessEntities.Street">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="City">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.City" />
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
        <Method Name="CreateStreet" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Street" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.String" Name="name" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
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
        <Property Name="StreetCode">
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
    <Class Name="DnB.Shany.BusinessRules.Bom.Rules.IlogEmployeesStatisticsServices">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Method Name="IsTotalEmplyeesStatisticChangeBiggerThenPercentage" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Is The Difference between Before TotalEmplyees {0} and after TotalEmplyees {1} is bigger then the percentage {2}</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="System.Int32" Name="before" />
            <Parameter TypeRef="System.Int32" Name="after" />
            <Parameter TypeRef="System.Double" Name="percentage" />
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
    <Class Name="System.AsyncCallback" IsExternal="true">
      <BaseType TypeRef="System.MulticastDelegate" />
    </Class>
    <Struct Name="System.Boolean" IsExternal="true">
      <BaseType TypeRef="System.ValueType" />
      <Interfaces>
        <Interface TypeRef="System.IComparable" />
        <Interface TypeRef="System.IConvertible" />
      </Interfaces>
    </Struct>
    <Interface Name="System.Collections.ICollection" IsExternal="true">
      <Interfaces>
        <Interface TypeRef="System.Collections.IEnumerable" />
      </Interfaces>
    </Interface>
    <Interface Name="System.Collections.IEnumerable" IsExternal="true" />
    <Interface Name="System.ComponentModel.IComponent" IsExternal="true">
      <Interfaces>
        <Interface TypeRef="System.IDisposable" />
      </Interfaces>
    </Interface>
    <Interface Name="System.ComponentModel.IListSource" IsExternal="true" />
    <Interface Name="System.ComponentModel.INotifyPropertyChanged" IsExternal="true" />
    <Interface Name="System.ComponentModel.INotifyPropertyChanging" IsExternal="true" />
    <Interface Name="System.ComponentModel.ISupportInitialize" IsExternal="true" />
    <Interface Name="System.ComponentModel.ISupportInitializeNotification" IsExternal="true">
      <Interfaces>
        <Interface TypeRef="System.ComponentModel.ISupportInitialize" />
      </Interfaces>
    </Interface>
    <Class Name="System.ComponentModel.MarshalByValueComponent" IsExternal="true">
      <BaseType TypeRef="System.Object" />
      <Interfaces>
        <Interface TypeRef="System.ComponentModel.IComponent" />
        <Interface TypeRef="System.IServiceProvider" />
      </Interfaces>
    </Class>
    <Class Name="System.Data.DataColumn" IsExternal="true">
      <BaseType TypeRef="System.ComponentModel.MarshalByValueComponent" />
    </Class>
    <Class Name="System.Data.DataRelationCollection" IsExternal="true">
      <BaseType TypeRef="System.Data.InternalDataCollectionBase" />
    </Class>
    <Class Name="System.Data.DataRow" IsExternal="true">
      <BaseType TypeRef="System.Object" />
    </Class>
    <Enum Name="System.Data.DataRowAction" IsExternal="true">
      <BaseType TypeRef="System.Enum" />
    </Enum>
    <Class Name="System.Data.DataSet" IsExternal="true">
      <BaseType TypeRef="System.ComponentModel.MarshalByValueComponent" />
      <Interfaces>
        <Interface TypeRef="System.ComponentModel.IListSource" />
        <Interface TypeRef="System.Xml.Serialization.IXmlSerializable" />
        <Interface TypeRef="System.ComponentModel.ISupportInitializeNotification" />
        <Interface TypeRef="System.Runtime.Serialization.ISerializable" />
      </Interfaces>
    </Class>
    <Class Name="System.Data.DataTable" IsExternal="true">
      <BaseType TypeRef="System.ComponentModel.MarshalByValueComponent" />
      <Interfaces>
        <Interface TypeRef="System.ComponentModel.IListSource" />
        <Interface TypeRef="System.ComponentModel.ISupportInitializeNotification" />
        <Interface TypeRef="System.Runtime.Serialization.ISerializable" />
        <Interface TypeRef="System.Xml.Serialization.IXmlSerializable" />
      </Interfaces>
    </Class>
    <Class Name="System.Data.DataTableCollection" IsExternal="true">
      <BaseType TypeRef="System.Data.InternalDataCollectionBase" />
    </Class>
    <Class Name="System.Data.InternalDataCollectionBase" IsExternal="true">
      <BaseType TypeRef="System.Object" />
      <Interfaces>
        <Interface TypeRef="System.Collections.ICollection" />
      </Interfaces>
    </Class>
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
    <Enum Name="System.Data.SchemaSerializationMode" IsExternal="true">
      <BaseType TypeRef="System.Enum" />
    </Enum>
    <Struct Name="System.DateTime" IsExternal="true">
      <BaseType TypeRef="System.ValueType" />
      <Interfaces>
        <Interface TypeRef="System.IComparable" />
        <Interface TypeRef="System.IFormattable" />
        <Interface TypeRef="System.IConvertible" />
      </Interfaces>
    </Struct>
    <Class Name="System.Delegate" IsExternal="true">
      <BaseType TypeRef="System.Object" />
      <Interfaces>
        <Interface TypeRef="System.ICloneable" />
        <Interface TypeRef="System.Runtime.Serialization.ISerializable" />
      </Interfaces>
    </Class>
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
    <Class Name="System.EventArgs" IsExternal="true">
      <BaseType TypeRef="System.Object" />
    </Class>
    <Struct Name="System.Guid" IsExternal="true">
      <BaseType TypeRef="System.ValueType" />
      <Interfaces>
        <Interface TypeRef="System.IFormattable" />
        <Interface TypeRef="System.IComparable" />
      </Interfaces>
    </Struct>
    <Interface Name="System.IAsyncResult" IsExternal="true" />
    <Interface Name="System.ICloneable" IsExternal="true" />
    <Interface Name="System.IComparable" IsExternal="true" />
    <Interface Name="System.IConvertible" IsExternal="true" />
    <Interface Name="System.IDisposable" IsExternal="true" />
    <Interface Name="System.IFormattable" IsExternal="true" />
    <Class Name="System.Int16" IsExternal="true">
      <BaseType TypeRef="System.ValueType" />
      <Interfaces>
        <Interface TypeRef="System.IComparable" />
        <Interface TypeRef="System.IFormattable" />
        <Interface TypeRef="System.IConvertible" />
      </Interfaces>
    </Class>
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
    <Interface Name="System.IServiceProvider" IsExternal="true" />
    <Class Name="System.MulticastDelegate" IsExternal="true">
      <BaseType TypeRef="System.Delegate" />
    </Class>
    <Class Name="System.Object" IsExternal="true" />
    <Interface Name="System.Runtime.Serialization.ISerializable" IsExternal="true" />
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
    <Class Name="System.Xml.Schema.XmlSchemaAnnotated" IsExternal="true">
      <BaseType TypeRef="System.Xml.Schema.XmlSchemaObject" />
    </Class>
    <Class Name="System.Xml.Schema.XmlSchemaComplexType" IsExternal="true">
      <BaseType TypeRef="System.Xml.Schema.XmlSchemaType" />
    </Class>
    <Class Name="System.Xml.Schema.XmlSchemaObject" IsExternal="true">
      <BaseType TypeRef="System.Object" />
    </Class>
    <Class Name="System.Xml.Schema.XmlSchemaSet" IsExternal="true">
      <BaseType TypeRef="System.Object" />
    </Class>
    <Class Name="System.Xml.Schema.XmlSchemaType" IsExternal="true">
      <BaseType TypeRef="System.Xml.Schema.XmlSchemaAnnotated" />
    </Class>
    <Interface Name="System.Xml.Serialization.IXmlSerializable" IsExternal="true" />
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
    <Extender Name="DnB.Shany.Application.BusinessEntities.CompanyNameExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.CompanyName">
      <Members>
        <Method Name="GetCategory" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName" Name="companyName" />
          </Parameters>
        </Method>
        <Method Name="GetCategoryDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName" Name="companyName" />
          </Parameters>
        </Method>
        <Method Name="GetDnBSource" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName" Name="companyName" />
          </Parameters>
        </Method>
        <Method Name="GetDnBSourceDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName" Name="companyName" />
          </Parameters>
        </Method>
        <Method Name="GetRank" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName" Name="companyName" />
          </Parameters>
        </Method>
        <Method Name="GetRankDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName" Name="companyName" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
    <Extender Name="DnB.Shany.Application.BusinessEntities.CompanySicExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.CompanySic">
      <Members>
        <Method Name="GetName" IsStatic="true">
          <DeclaredType TypeRef="System.String" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanySic" Name="companySic" />
          </Parameters>
        </Method>
        <Method Name="GetNameDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanySic" Name="companySic" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
    <Extender Name="DnB.Shany.Application.BusinessEntities.CompanyTradeRelationsExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations">
      <Members>
        <Method Name="GetIsCustomerPublish" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations" Name="companyTradeRelations" />
          </Parameters>
        </Method>
        <Method Name="GetIsCustomerPublishDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations" Name="companyTradeRelations" />
          </Parameters>
        </Method>
        <Method Name="GetIsProviderPublish" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations" Name="companyTradeRelations" />
          </Parameters>
        </Method>
        <Method Name="GetIsProviderPublishDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations" Name="companyTradeRelations" />
          </Parameters>
        </Method>
        <Method Name="GetStatus" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations" Name="companyTradeRelations" />
          </Parameters>
        </Method>
        <Method Name="GetStatusDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyTradeRelations" Name="companyTradeRelations" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
    <Extender Name="DnB.Shany.Application.BusinessEntities.EmployeesStatisticsExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.EmployeesStatistics">
      <Members>
        <Method Name="GetEmployeeAmount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.EmployeesStatistics" Name="employeesStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetEmployeeAmountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.EmployeesStatistics" Name="employeesStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetIsExternal" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.EmployeesStatistics" Name="employeesStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetIsExternalDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.EmployeesStatistics" Name="employeesStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetStatusEmployees" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.EmployeesStatistics" Name="employeesStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetStatusEmployeesDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.EmployeesStatistics" Name="employeesStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetSubContractorAmount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.EmployeesStatistics" Name="employeesStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetSubContractorAmountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.EmployeesStatistics" Name="employeesStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetTotalEmployeesAmount" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.EmployeesStatistics" Name="employeesStatistics" />
          </Parameters>
        </Method>
        <Method Name="GetTotalEmployeesAmountDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.EmployeesStatistics" Name="employeesStatistics" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
    <Extender Name="DnB.Shany.Application.BusinessEntities.SicExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.Sic">
      <Members>
        <Method Name="GetIsScoreRelevant" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Sic" Name="Sic" />
          </Parameters>
        </Method>
        <Method Name="GetIsScoreRelevantDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Sic" Name="Sic" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
    <Extender Name="DnB.Shany.Application.BusinessEntities.StandingOrderExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.StandingOrder">
      <Members>
        <Method Name="GetAmountToDisplay" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.StandingOrder" Name="standingOrder" />
          </Parameters>
        </Method>
        <Method Name="GetAmountToDisplayDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.StandingOrder" Name="standingOrder" />
          </Parameters>
        </Method>
        <Method Name="SetAmountToDisplay" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.StandingOrder" Name="standingOrder" />
            <Parameter TypeRef="System.Int32" Name="amountToDisplay" />
          </Parameters>
        </Method>
      </Members>
    </Extender>
  </Extenders>
</Model>