using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class EmploymentInfoTranslationBeforeAfterEntityPair
{
[DataMember]
public EmploymentInfoTranslation Before { get; set; }
[DataMember]
public EmploymentInfoTranslation After { get; set; }
}
}