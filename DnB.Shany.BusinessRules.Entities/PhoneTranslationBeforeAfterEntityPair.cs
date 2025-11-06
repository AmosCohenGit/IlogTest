using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class PhoneTranslationBeforeAfterEntityPair
{
[DataMember]
public PhoneTranslation Before { get; set; }
[DataMember]
public PhoneTranslation After { get; set; }
}
}