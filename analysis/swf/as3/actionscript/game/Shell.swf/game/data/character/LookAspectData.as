package game.data.character
{
   public class LookAspectData
   {
      
      public var id:String;
      
      public var value:*;
      
      public function LookAspectData(param1:String = null, param2:* = null)
      {
         super();
         this.id = param1;
         this.value = param2;
      }
      
      public function duplicate() : LookAspectData
      {
         var _loc1_:LookAspectData = new LookAspectData();
         _loc1_.value = this.value;
         _loc1_.id = this.id;
         return _loc1_;
      }
      
      public function isEqual(param1:LookAspectData) : Boolean
      {
         return param1.id == this.id && param1.value == this.value;
      }
   }
}

