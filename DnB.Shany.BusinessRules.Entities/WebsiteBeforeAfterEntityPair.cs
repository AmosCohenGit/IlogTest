using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class WebsiteBeforeAfterEntityPair
{
[DataMember]
public Website Before { get; set; }
[DataMember]
public Website After { get; set; }
}
}