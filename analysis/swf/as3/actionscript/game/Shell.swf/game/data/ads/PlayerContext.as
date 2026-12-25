package game.data.ads
{
   import game.util.ProxyUtils;
   
   public class PlayerContext
   {
      
      public static const DEFAULT_AGE:int = 6;
      
      public static const DEFAULT_GENDER:String = "M";
      
      public var platform:String;
      
      private var _age:int = 6;
      
      private var _gender:String = "M";
      
      private var _island:String = "";
      
      private var _types:Array;
      
      private var _exclude:Array;
      
      public function PlayerContext(param1:int, param2:String, param3:String, param4:Array, param5:Array)
      {
         super();
         _age = param1;
         if(param2 == "0" || param2 == "1")
         {
            _gender = ProxyUtils.convertGenderFromAS2ToServerFormat(Number(param2));
         }
         else
         {
            _gender = ProxyUtils.convertGenderToServerFormat(param2);
         }
         _island = param3;
         _types = param4;
         _exclude = param5;
      }
      
      public function get age() : int
      {
         return _age;
      }
      
      public function get gender() : String
      {
         return _gender;
      }
      
      public function get island() : String
      {
         return _island;
      }
      
      public function get types() : Array
      {
         return _types ? _types : [];
      }
      
      public function get exclude() : Array
      {
         return _exclude ? _exclude : [];
      }
      
      public function toString() : String
      {
         var _loc1_:String = "[PlayerContext";
         _loc1_ += " age: " + _age;
         _loc1_ += " gender: " + _gender;
         _loc1_ += " island: " + _island;
         _loc1_ += " types: " + _types.toString();
         _loc1_ += " exclude: " + _exclude.toString();
         return _loc1_ + "]";
      }
   }
}

