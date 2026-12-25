package game.data.character.part
{
   import ash.core.Entity;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.util.DataUtils;
   
   public class InstanceData
   {
      
      private var _instancePath:Vector.<String>;
      
      public var partId:String;
      
      public function InstanceData(param1:String = "", param2:String = "")
      {
         super();
         _instancePath = new Vector.<String>();
         this.instanceName = param1;
         this.partId = DataUtils.getString(param2);
      }
      
      public function set instanceName(param1:String) : void
      {
         _instancePath.length = 0;
         parseInstanceName(param1,_instancePath,0);
      }
      
      private function parseInstanceName(param1:String, param2:Vector.<String>, param3:int = 0) : void
      {
         var _loc4_:String = null;
         var _loc5_:int = param1.indexOf(".",param3);
         if(_loc5_ > 0)
         {
            _loc4_ = param1.substring(param3,_loc5_);
            param2.push(_loc4_);
            parseInstanceName(param1,param2,_loc5_ + 1);
         }
         else
         {
            _loc4_ = param1.substring(param3);
            param2.push(_loc4_);
         }
      }
      
      public function getInstanceFrom(param1:DisplayObjectContainer) : DisplayObject
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc2_:DisplayObject = DisplayObject(param1);
         _loc4_ = 0;
         while(_loc4_ < _instancePath.length)
         {
            _loc3_ = _instancePath[_loc4_];
            if(!(_loc2_ is MovieClip))
            {
               trace("Error :: InstanceData :: getInstanceFrom :: invalid instanceName : " + _loc3_);
               return null;
            }
            _loc2_ = MovieClip(_loc2_).getChildByName(_loc3_);
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function getChildEntity(param1:Entity) : Entity
      {
         return null;
      }
   }
}

