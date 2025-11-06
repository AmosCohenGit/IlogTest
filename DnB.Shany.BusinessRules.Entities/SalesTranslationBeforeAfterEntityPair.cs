using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class SalesTranslationBeforeAfterEntityPair
{
[DataMember]
public SalesTranslation Before { get; set; }
[DataMember]
public SalesTranslation After { get; set; }
}
}