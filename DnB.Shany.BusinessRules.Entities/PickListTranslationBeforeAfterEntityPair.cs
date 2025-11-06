using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class PickListTranslationBeforeAfterEntityPair
{
[DataMember]
public PickListTranslation Before { get; set; }
[DataMember]
public PickListTranslation After { get; set; }
}
}