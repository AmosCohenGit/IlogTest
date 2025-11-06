using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class BankBranchTypeTranslationBeforeAfterEntityPair
{
[DataMember]
public BankBranchTypeTranslation Before { get; set; }
[DataMember]
public BankBranchTypeTranslation After { get; set; }
}
}