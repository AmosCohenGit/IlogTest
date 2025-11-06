using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class CreditLineBeforeAfterEntityPair
{
[DataMember]
public CreditLine Before { get; set; }
[DataMember]
public CreditLine After { get; set; }
}
}