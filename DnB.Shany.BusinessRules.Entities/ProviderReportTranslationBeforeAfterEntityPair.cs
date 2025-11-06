using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class ProviderReportTranslationBeforeAfterEntityPair
{
[DataMember]
public ProviderReportTranslation Before { get; set; }
[DataMember]
public ProviderReportTranslation After { get; set; }
}
}