using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class FaxTranslationBeforeAfterEntityPair
{
[DataMember]
public FaxTranslation Before { get; set; }
[DataMember]
public FaxTranslation After { get; set; }
}
}