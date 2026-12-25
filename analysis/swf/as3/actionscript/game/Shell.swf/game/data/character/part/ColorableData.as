package game.data.character.part
{
   import game.util.DataUtils;
   
   public class ColorableData
   {
      
      public var colorId:String;
      
      public var darken:Number;
      
      public var instances:Vector.<InstanceData>;
      
      public function ColorableData(param1:String = "", param2:String = "")
      {
         super();
         this.colorId = DataUtils.getString(param1);
         instances = new Vector.<InstanceData>();
         if(DataUtils.validString(param2))
         {
            instances.push(new InstanceData(param2));
         }
      }
   }
}

