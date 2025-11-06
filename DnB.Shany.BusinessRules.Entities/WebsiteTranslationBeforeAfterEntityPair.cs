using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
 using System.Runtime.Serialization;
namespace DnB.Shany.Application.BusinessEntities{
[DataContract]
public class WebsiteTranslationBeforeAfterEntityPair
{
[DataMember]
public WebsiteTranslation Before { get; set; }
[DataMember]
public WebsiteTranslation After { get; set; }
}
}