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
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyActivity">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="ActivityType">
          <DeclaredType TypeRef="System.Int32" />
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
        <Method Name="CreateCompanyActivity" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyActivity" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Int32" Name="isMain" />
            <Parameter TypeRef="System.Int32" Name="profession" />
            <Parameter TypeRef="System.Int32" Name="activityType" />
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
        <Property Name="IsMain">
          <DeclaredType TypeRef="System.Int32" />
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
        <Property Name="Profession">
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
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanyActivityBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyActivity" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanyActivity" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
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
    <Class Name="DnB.Shany.Application.BusinessEntities.CompanySicBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanySic" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.CompanySic" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.Contact">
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
        <Method Name="CreateContact" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Contact" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.String" Name="firstName" />
            <Parameter TypeRef="System.String" Name="lastName" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.Int32" Name="dnBSource" />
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
        <Property Name="CvDescription">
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
        <Property Name="DnBSource">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EnglishFirstName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EnglishLastName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="FirstName">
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
        <Property Name="Identification">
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
        <Property Name="LastName">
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
        <Property Name="NickName">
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
    <Class Name="DnB.Shany.Application.BusinessEntities.ContactEducation">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="AcademicInstitutionDetails">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="AcademicInstitutionId">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Contact">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Contact" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Method Name="CreateContactEducation" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.ContactEducation" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Int32" Name="academicInstitutionId" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Int32" Name="educationType" />
            <Parameter TypeRef="System.String" Name="mainField" />
            <Parameter TypeRef="System.Int32" Name="dnBSource" />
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
        <Property Name="DnBSource">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EducationType">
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
        <Property Name="IsPending">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="MainField">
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
        <Property Name="SecondaryField">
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
    <Class Name="DnB.Shany.Application.BusinessEntities.ContactEducationBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.ContactEducation" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.ContactEducation" />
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
    <Class Name="DnB.Shany.Application.BusinessEntities.Project">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Data.Objects.DataClasses.EntityObject" />
      <Members>
        <Property Name="Buildings" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="BuildingsDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="City">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.City" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ClientName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Comments">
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
        <Method Name="CreateProject" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Project" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.String" Name="projectName" />
            <Parameter TypeRef="System.String" Name="structureType" />
            <Parameter TypeRef="System.String" Name="projectPhase" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.String" Name="projectNum" />
            <Parameter TypeRef="System.Int32" Name="dnBSource" />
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
        <Property Name="DnBSource">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EndProjectDate" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.DateTime" />
        </Property>
        <Property Name="EndProjectDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="EndProjectMonth">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="EndProjectYear">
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
        <Property Name="ProjectLocation">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ProjectName">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ProjectNum">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ProjectPhase">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ProjectType">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ResidentialUnits" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="ResidentialUnitsDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="SquareMeter" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SquareMeterDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="StartProjectDate" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.DateTime" />
        </Property>
        <Property Name="StartProjectDateDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="StartProjectMonth">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="StartProjectYear">
          <DeclaredType TypeRef="System.String" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Stories" IsExtended="true">
          <DeclaredType TypeRef="System.Int32" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="StoriesDefined" IsExtended="true" CanWrite="false">
          <DeclaredType TypeRef="System.Boolean" />
        </Property>
        <Property Name="StructureType">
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
        <Property Name="ValueChanged">
          <DeclaredType TypeRef="System.Boolean" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.ProjectBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Project" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Project" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.Application.BusinessEntities.RepresentedCompany">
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
        <Method Name="CreateRepresentedCompany" IsStatic="true">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.RepresentedCompany" />
          <Parameters>
            <Parameter TypeRef="System.Guid" Name="id" />
            <Parameter TypeRef="System.Boolean" Name="deleted" />
            <Parameter TypeRef="System.DateTime" Name="creationDate" />
            <Parameter TypeRef="System.Guid" Name="createdBy" />
            <Parameter TypeRef="System.DateTime" Name="updateDate" />
            <Parameter TypeRef="System.Guid" Name="updatedBy" />
            <Parameter TypeRef="System.Boolean" Name="isPending" />
            <Parameter TypeRef="System.Int32" Name="dnBSource" />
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
        <Property Name="DnBSource">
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
        <Property Name="RepCompany">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Company" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="SpecificProduct">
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
    <Class Name="DnB.Shany.Application.BusinessEntities.RepresentedCompanyBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.RepresentedCompany" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.RepresentedCompany" />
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
    <Class Name="DnB.Shany.Application.BusinessEntities.TurnoversBeforeAfterEntityPair">
      <Properties>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Property Name="After">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
        <Property Name="Before">
          <DeclaredType TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" />
          <Set>
            <Properties>
              <Property Name="UpdateObjectState">True</Property>
            </Properties>
          </Set>
        </Property>
      </Members>
    </Class>
    <Class Name="DnB.Shany.BusinessRules.Bom.Validation.IlogCompanySicServices">
      <Properties>
        <Property Name="Unresolved">True</Property>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Method Name="AreThereTwoCompanyActivitiesWithTheSameActivityType" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">AreThereTwoCompanyActivitiesWithTheSameActivityType({0})</Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyActivity" Name="companyActivity" />
          </Parameters>
        </Method>
        <Method Name="AreThereTwoCompanySicsWithTheSamePriority" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">AreThereTwoCompanySicsWithTheSamePriority{0}</Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanySic" Name="companySic" />
          </Parameters>
        </Method>
        <Method Name="AreThereTwoRepresentedCompaniesWithTheSameDuns" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">AreThereTwoRepresentedCompaniesWithTheSameDuns{0}</Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.RepresentedCompany" Name="repCompany" />
          </Parameters>
        </Method>
        <Method Name="IsCompanyNameContainsCategory" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">is company name {0} contains category {1}</Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="System.Int32" Name="categoryId" />
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanyName" Name="companyNames" />
          </Parameters>
        </Method>
        <Method Name="IsCompanyNameDnBSourceAndCategoryExists" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">is company {0} contains company name of dnbsource {1} and category {2} then prioritize as {3}</Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
            <Parameter TypeRef="System.Int32" Name="dnbSourceId" />
            <Parameter TypeRef="System.Int32" Name="categoryId" />
            <Parameter TypeRef="System.Int32" Name="rank" />
          </Parameters>
        </Method>
        <Method Name="IsCompanyNameUpdatedHighPriorityExists" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">is company {0} contains company name high priority up to date</Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="IsCompanyNameUpdatedLowPriorityExists" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">is company {0} contains company name low priority up to date</Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
          </Parameters>
        </Method>
        <Method Name="IsSicCodeEqualsTo" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">Is The Sic Code of {0} EqualsTo {1}</Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanySic" Name="companySic" />
            <Parameter TypeRef="System.String" Name="sicCode" />
          </Parameters>
        </Method>
        <Method Name="PriorityValuesAreNotConsecutiveNumbers" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">PriorityAreNotValuesConsecutiveNumbers{0}</Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanySic" Name="companySic" />
          </Parameters>
        </Method>
        <Method Name="SetCompanyClassificationTypeToNull" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">SetCompanyClassificationTypeToNull ({0},{1})</Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Company" Name="company" />
            <Parameter TypeRef="System.Boolean" Name="setNull" />
          </Parameters>
        </Method>
        <Method Name="SumOfCompanySicsActivityPercentagesIsMoreThan100" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">SumOfCompanySicsActivityPercentagesIsMoreThan100{0}</Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.CompanySic" Name="companySic" />
          </Parameters>
        </Method>
      </Members>
    </Class>
    <Class Name="DnB.Shany.BusinessRules.Bom.Validation.IlogValidationServices">
      <Properties>
        <Property Name="Unresolved">True</Property>
        <Property Name="Visible">True</Property>
      </Properties>
      <BaseType TypeRef="System.Object" />
      <Members>
        <Method Name="Before" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">{0} Before {1} </Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="System.String" Name="startYear" />
            <Parameter TypeRef="System.String" Name="endYear" />
          </Parameters>
        </Method>
        <Method Name="IsThereDeviationMoreThen20InTurnover" IsStatic="true">
          <Properties>
            <Property Name="DisplayText" xml:space="preserve">IsThereDeviationMoreThen20InTurnover ({0})</Property>
            <Property Name="Unresolved">True</Property>
          </Properties>
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Turnovers" Name="CurrentTurnover" />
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
    <Extender Name="DnB.Shany.Application.BusinessEntities.ProjectExtender" ExtendedType="DnB.Shany.Application.BusinessEntities.Project">
      <Members>
        <Method Name="GetBuildings" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
          </Parameters>
        </Method>
        <Method Name="GetBuildingsDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
          </Parameters>
        </Method>
        <Method Name="GetEndProjectDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
          </Parameters>
        </Method>
        <Method Name="GetEndProjectDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
          </Parameters>
        </Method>
        <Method Name="GetResidentialUnits" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
          </Parameters>
        </Method>
        <Method Name="GetResidentialUnitsDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
          </Parameters>
        </Method>
        <Method Name="GetSquareMeter" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
          </Parameters>
        </Method>
        <Method Name="GetSquareMeterDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
          </Parameters>
        </Method>
        <Method Name="GetStartProjectDate" IsStatic="true">
          <DeclaredType TypeRef="System.DateTime" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
          </Parameters>
        </Method>
        <Method Name="GetStartProjectDateDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
          </Parameters>
        </Method>
        <Method Name="GetStories" IsStatic="true">
          <DeclaredType TypeRef="System.Int32" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
          </Parameters>
        </Method>
        <Method Name="GetStoriesDefined" IsStatic="true">
          <DeclaredType TypeRef="System.Boolean" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
          </Parameters>
        </Method>
        <Method Name="SetBuildings" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
            <Parameter TypeRef="System.Int32" Name="Buildings" />
          </Parameters>
        </Method>
        <Method Name="SetResidentialUnits" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
            <Parameter TypeRef="System.Int32" Name="ResidentialUnits" />
          </Parameters>
        </Method>
        <Method Name="SetSquareMeter" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
            <Parameter TypeRef="System.Int32" Name="SquareMeter" />
          </Parameters>
        </Method>
        <Method Name="SetStories" IsStatic="true">
          <DeclaredType TypeRef="System.Void" />
          <Parameters>
            <Parameter TypeRef="DnB.Shany.Application.BusinessEntities.Project" Name="Project" />
            <Parameter TypeRef="System.Int32" Name="Stories" />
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
      </Members>
    </Extender>
  </Extenders>
</Model>