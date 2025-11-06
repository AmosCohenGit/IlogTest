using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class CompanyRevenueBeforeAfterEntityPair
{
[DataMember]
public CompanyRevenue Before { get; set; }
[DataMember]
public CompanyRevenue After { get; set; }
}
}