package game.data.character
{
   import game.util.DataUtils;
   
   public class EdgeData
   {
      
      public static const DEFAULT:String = "default";
      
      public var top:Number;
      
      public var bottom:Number;
      
      public var right:Number;
      
      public var left:Number;
      
      public var width:Number;
      
      public var height:Number;
      
      private var _id:String;
      
      public function EdgeData(param1:String = "", param2:Number = 0, param3:Number = 0, param4:Number = 0, param5:Number = 0)
      {
         super();
         this.id = param1;
         this.top = param2;
         this.bottom = param3;
         this.right = param4;
         this.left = param5;
         this.width = param5 + param4;
         this.height = param3 + param2;
      }
      
      public function get id() : String
      {
         return _id;
      }
      
      public function set id(param1:String) : void
      {
         if(!DataUtils.validString(param1))
         {
            _id = "default";
         }
         else
         {
            _id = param1;
         }
      }
      
      public function isValid() : Boolean
      {
         if(isNaN(top))
         {
            return false;
         }
         if(isNaN(bottom))
         {
            return false;
         }
         if(isNaN(right))
         {
            return false;
         }
         if(isNaN(left))
         {
            return false;
         }
         return true;
      }
   }
}

