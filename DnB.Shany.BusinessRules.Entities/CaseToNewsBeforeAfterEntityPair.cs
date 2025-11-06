using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class CaseToNewsBeforeAfterEntityPair
{
[DataMember]
public CaseToNews Before { get; set; }
[DataMember]
public CaseToNews After { get; set; }
}
}