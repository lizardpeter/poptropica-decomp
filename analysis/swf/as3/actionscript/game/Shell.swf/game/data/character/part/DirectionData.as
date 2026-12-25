package game.data.character.part
{
   public class DirectionData
   {
      
      public var instanceData:InstanceData;
      
      public var rightLabel:String;
      
      public var leftLabel:String;
      
      public function DirectionData(param1:String = "", param2:String = "", param3:String = "")
      {
         super();
         this.instanceData = new InstanceData(param1);
         if(param2 != "")
         {
            this.rightLabel = param2;
         }
         if(param3 != "")
         {
            this.leftLabel = param3;
         }
      }
   }
}

