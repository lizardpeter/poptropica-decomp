class com.poptropica.events.RatingEvent
{
   var type;
   static var USER_RATE_ITEM = "user rate item";
   function RatingEvent(pType)
   {
      this.type = pType;
   }
}
