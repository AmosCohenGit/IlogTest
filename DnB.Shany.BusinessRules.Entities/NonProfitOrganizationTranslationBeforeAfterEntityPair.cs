using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class NonProfitOrganizationTranslationBeforeAfterEntityPair
{
[DataMember]
public NonProfitOrganizationTranslation Before { get; set; }
[DataMember]
public NonProfitOrganizationTranslation After { get; set; }
}
}