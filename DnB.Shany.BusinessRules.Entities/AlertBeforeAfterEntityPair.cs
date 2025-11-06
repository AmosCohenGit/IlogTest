using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class AlertBeforeAfterEntityPair
{
[DataMember]
public Alert Before { get; set; }
[DataMember]
public Alert After { get; set; }
}
}