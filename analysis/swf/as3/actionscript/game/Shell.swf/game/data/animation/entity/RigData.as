package game.data.animation.entity
{
   import flash.utils.Dictionary;
   
   public class RigData
   {
      
      public var type:String;
      
      public var path:String;
      
      public var partDatas:Dictionary;
      
      public var partNames:Vector.<String>;
      
      public function RigData()
      {
         super();
         partDatas = new Dictionary();
         partNames = new Vector.<String>();
      }
      
      public function addPartData(param1:PartRigData) : void
      {
         partDatas[param1.id] = param1;
         partNames.push(param1.id);
      }
      
      public function getPartData(param1:String) : PartRigData
      {
         return partDatas[param1];
      }
   }
}

