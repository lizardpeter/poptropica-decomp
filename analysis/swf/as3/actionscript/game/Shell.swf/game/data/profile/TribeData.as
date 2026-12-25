package game.data.profile
{
   public class TribeData
   {
      
      public var index:int;
      
      public var id:String;
      
      public var name:String;
      
      public var jersey:String;
      
      private const JERSEY_PREFIX:String = "pg_jersey_";
      
      public function TribeData(param1:int, param2:String, param3:String, param4:String = "")
      {
         super();
         this.index = param1;
         this.id = param2;
         this.name = param3;
         this.jersey = param4 == "" ? "pg_jersey_" + param2 : "pg_jersey_" + param4;
      }
      
      public function toString() : String
      {
         var _loc1_:String = "[TribeData index=" + String(index);
         _loc1_ += " id=" + id;
         _loc1_ += " name=" + name;
         _loc1_ += " jersey=" + jersey;
         return _loc1_ + "]";
      }
   }
}

