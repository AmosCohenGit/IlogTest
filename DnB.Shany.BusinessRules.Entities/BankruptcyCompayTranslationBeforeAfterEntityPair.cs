using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class BankruptcyCompayTranslationBeforeAfterEntityPair
{
[DataMember]
public BankruptcyCompayTranslation Before { get; set; }
[DataMember]
public BankruptcyCompayTranslation After { get; set; }
}
}