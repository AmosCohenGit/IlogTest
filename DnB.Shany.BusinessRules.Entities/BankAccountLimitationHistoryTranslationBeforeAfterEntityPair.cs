using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class BankAccountLimitationHistoryTranslationBeforeAfterEntityPair
{
[DataMember]
public BankAccountLimitationHistoryTranslation Before { get; set; }
[DataMember]
public BankAccountLimitationHistoryTranslation After { get; set; }
}
}