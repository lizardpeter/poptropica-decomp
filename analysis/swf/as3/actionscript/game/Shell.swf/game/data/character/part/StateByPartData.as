package game.data.character.part
{
   public class StateByPartData
   {
      
      public var partId:String;
      
      public var partStateId:String;
      
      public var stateId:String;
      
      public function StateByPartData(param1:String = "", param2:String = "", param3:String = "")
      {
         super();
         if(param1 != "")
         {
            this.partId = param1;
         }
         if(param2 != "")
         {
            this.partStateId = param2;
         }
         if(param3 != "")
         {
            this.stateId = param3;
         }
      }
   }
}

