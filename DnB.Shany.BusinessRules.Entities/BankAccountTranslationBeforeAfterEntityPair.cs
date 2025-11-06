using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class BankAccountTranslationBeforeAfterEntityPair
{
[DataMember]
public BankAccountTranslation Before { get; set; }
[DataMember]
public BankAccountTranslation After { get; set; }
}
}