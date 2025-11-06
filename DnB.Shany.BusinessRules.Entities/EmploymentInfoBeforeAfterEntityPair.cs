using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class EmploymentInfoBeforeAfterEntityPair
{
[DataMember]
public EmploymentInfo Before { get; set; }
[DataMember]
public EmploymentInfo After { get; set; }
}
}