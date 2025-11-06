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
        <Property Name="NameEnglish">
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
            <Parameter TypeRef="System.Int32" Name="priority" />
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
        <Property Name="Name" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.String" />
        </Property>
        <Property Name="NameDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="Priority">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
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
        <Property Name="CompanyClientIDGUID">
          <DeclaredType TypeRef="System.Guid" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="CompanyClientNumber">
          <DeclaredType TypeRef="System.String" />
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
        <Property Name="CompanyProviderIDGUID">
          <DeclaredType TypeRef="System.Guid" />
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
            <Parameter TypeRef="System.Boolean" Name="publicRelation" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.String" Name="companyClientNumber" />
            <Parameter TypeRef="System.Guid" Name="companyProviderIDGUID" />
            <Parameter TypeRef="System.String" Name="subscriberNumber" />
            <Parameter TypeRef="System.String" Name="representativeNumber" />
            <Parameter TypeRef="System.Guid" Name="companyClientIDGUID" />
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
        <Property Name="Name">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="PublicRelation">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="RepresentativeNumber">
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
        <Property Name="SubscriberNumber">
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
            <Parameter TypeRef="System.Int32" Name="type" />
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
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.ContractorClassificationAmountLimit">
      <Properties>
        <Property Name="Unresolved">True</Property>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="Amount">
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
        <Property Name="AmountType">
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
        <Method Name="CreateContractorClassificationAmountLimit" IsStatic="true">
          <Properties>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.ContractorClassificationAmountLimit" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.Int32" Name="type" />
            <Parameter TypeRef="System.String" Name="group" />
            <Parameter TypeRef="System.Int32" Name="amount" />
            <Parameter TypeRef="System.Int32" Name="amountType" />
          </Parameters>
        </Method>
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
        <Property Name="Group">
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
        <Property Name="Type">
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
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.ContractorClassificationAmountLimitBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.ContractorClassificationAmountLimit" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.ContractorClassificationAmountLimit" />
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
    <Class Name="DnB.Shany.Application.BusinessEntities.Court" IsExternal="true">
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
                <Parameter TypeRef="System.String" Name="ItemOrigin" />
                <Parameter TypeRef="System.String" Name="SubOrigin" />
                <Parameter TypeRef="System.String" Name="Category" />
                <Parameter TypeRef="System.Boolean" Name="Deleted" />
                <Parameter TypeRef="System.Guid" Name="Feeder" />
                <Parameter TypeRef="System.Int32" Name="Status" />
                <Parameter TypeRef="System.Boolean" Name="AddToReport" />
                <Parameter TypeRef="System.Int32" Name="CompanyDeleted" />
              </Parameters>
            </Method>
            <Property Name="AddToReportColumn" CanWrite="false">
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
            <Property Name="FeederColumn" CanWrite="false">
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
            <Property Name="Item" CanWrite="false">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchRow" />
              <Parameters>
                <Parameter TypeRef="System.Int32" Name="index" />
              </Parameters>
            </Property>
            <Property Name="ItemOriginColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Method Name="NewNewsItemSearchRow">
              <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchRow" />
            </Method>
            <Property Name="PearentNewsItemColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Method Name="RemoveNewsItemSearchRow">
              <DeclaredType TypeRef="System.Void" />
              <Parameters>
                <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.NewsItemResultsDS+NewsItemSearchRow" Name="row" />
              </Parameters>
            </Method>
            <Property Name="StatusColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="SubOriginColumn" CanWrite="false">
              <DeclaredType TypeRef="System.Data.DataColumn" />
            </Property>
            <Property Name="TitleColumn" CanWrite="false">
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
            <Property Name="Feeder">
              <DeclaredType TypeRef="System.Guid" />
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
            <Method Name="IsAddToReportNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsCategoryNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsCompanyDeletedNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsDeletedNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsFeederNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsItemOriginNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsPearentNewsItemNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Method Name="IsSubOriginNull">
              <DeclaredType TypeRef="System.Boolean" />
            </Method>
            <Property Name="ItemOrigin">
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
            <Method Name="SetAddToReportNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetCategoryNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetCompanyDeletedNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetDeletedNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetFeederNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetItemOriginNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetPearentNewsItemNull">
              <DeclaredType TypeRef="System.Void" />
            </Method>
            <Method Name="SetSubOriginNull">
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
              <DeclaredType TypeRef="System.String" />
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
  </Extenders>
</Model>