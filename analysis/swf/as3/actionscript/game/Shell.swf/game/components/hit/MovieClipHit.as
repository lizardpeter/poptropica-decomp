package game.components.hit
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   
   public class MovieClipHit extends Component
   {
      
      public var pointHit:Boolean = false;
      
      public var isHit:Boolean = false;
      
      public var type:String;
      
      public var validHitTypes:Dictionary;
      
      public var hitDisplay:DisplayObjectContainer;
      
      public var collider:Entity;
      
      public var _colliderId:String;
      
      private var _shapeHit:Boolean = false;
      
      public function MovieClipHit(param1:String = "default", ... rest)
      {
         super();
         this.type = param1;
         this.validHitTypes = new Dictionary();
         if(rest.length > 0)
         {
            for(var _loc3_:String in rest)
            {
               this.validHitTypes[rest[_loc3_]] = true;
            }
         }
         else
         {
            this.validHitTypes["default"] = true;
         }
      }
      
      public function get shapeHit() : Boolean
      {
         return _shapeHit;
      }
      
      public function set shapeHit(param1:Boolean) : void
      {
         pointHit = param1;
         _shapeHit = param1;
      }
   }
}

