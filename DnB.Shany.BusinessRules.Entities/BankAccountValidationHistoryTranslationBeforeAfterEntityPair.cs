using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class BankAccountValidationHistoryTranslationBeforeAfterEntityPair
{
[DataMember]
public BankAccountValidationHistoryTranslation Before { get; set; }
[DataMember]
public BankAccountValidationHistoryTranslation After { get; set; }
}
}