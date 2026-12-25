package game.data
{
   import game.util.DataUtils;
   
   public class ParamData
   {
      
      public var id:String;
      
      public var value:*;
      
      public var type:String;
      
      public function ParamData(param1:XML = null)
      {
         super();
         if(param1 != null)
         {
            this.parse(param1);
         }
      }
      
      public function parse(param1:XML) : void
      {
         this.id = DataUtils.getString(param1.attribute("id"));
         this.type = DataUtils.getString(param1.attribute("type"));
         this.value = param1;
      }
      
      public function clone() : ParamData
      {
         var _loc1_:ParamData = new ParamData(null);
         _loc1_.id = this.id;
         _loc1_.type = this.type;
         _loc1_.value = this.value;
         return _loc1_;
      }
   }
}

