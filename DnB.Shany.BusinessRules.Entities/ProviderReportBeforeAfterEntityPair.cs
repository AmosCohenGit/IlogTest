using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class ProviderReportBeforeAfterEntityPair
{
[DataMember]
public ProviderReport Before { get; set; }
[DataMember]
public ProviderReport After { get; set; }
}
}