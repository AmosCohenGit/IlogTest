using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class AlertToCaseBeforeAfterEntityPair
{
[DataMember]
public AlertToCase Before { get; set; }
[DataMember]
public AlertToCase After { get; set; }
}
}