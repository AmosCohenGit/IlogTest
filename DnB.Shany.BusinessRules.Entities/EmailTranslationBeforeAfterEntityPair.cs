using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class EmailTranslationBeforeAfterEntityPair
{
[DataMember]
public EmailTranslation Before { get; set; }
[DataMember]
public EmailTranslation After { get; set; }
}
}