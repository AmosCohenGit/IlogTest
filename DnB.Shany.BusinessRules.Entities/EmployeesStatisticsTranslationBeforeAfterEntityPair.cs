using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class EmployeesStatisticsTranslationBeforeAfterEntityPair
{
[DataMember]
public EmployeesStatisticsTranslation Before { get; set; }
[DataMember]
public EmployeesStatisticsTranslation After { get; set; }
}
}