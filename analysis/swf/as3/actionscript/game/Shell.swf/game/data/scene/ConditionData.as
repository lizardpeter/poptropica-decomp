package game.data.scene
{
   public class ConditionData
   {
      
      public var id:String;
      
      public var type:String;
      
      public var event:String;
      
      public var conditions:Vector.<ConditionData>;
      
      public var parent:ConditionData;
      
      public var not:Boolean;
      
      public function ConditionData()
      {
         super();
      }
   }
}

