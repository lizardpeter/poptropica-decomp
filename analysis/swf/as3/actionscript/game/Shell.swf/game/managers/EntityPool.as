package game.managers
{
   import ash.core.Entity;
   import engine.group.Group;
   import flash.utils.Dictionary;
   import game.util.EntityUtils;
   
   public class EntityPool
   {
      
      public static const DEFAULT_TYPE:String = "any";
      
      private var _pool:Dictionary;
      
      private var _poolSize:Dictionary;
      
      private const DEFAULT_MAX_POOL_SIZE:int = 50;
      
      public function EntityPool()
      {
         super();
         _pool = new Dictionary();
         _poolSize = new Dictionary();
      }
      
      public function destroy() : void
      {
         _pool = new Dictionary();
         _poolSize = new Dictionary();
      }
      
      public function release(param1:Entity, param2:String = "any") : Boolean
      {
         var _loc3_:Entity = null;
         if(_pool[param2] == null)
         {
            _pool[param2] = new Vector.<Entity>();
            if(_poolSize[param2] == null)
            {
               _poolSize[param2] = 50;
            }
         }
         if(Vector.<Entity>(_pool[param2]).indexOf(param1) == -1)
         {
            if(_pool[param2].length >= _poolSize[param2])
            {
               _loc3_ = _pool[param2].shift();
               if(EntityUtils.sleeping(_loc3_))
               {
                  param1.group.removeEntity(param1);
               }
            }
            _pool[param2].push(param1);
            return true;
         }
         return false;
      }
      
      public function transfer(param1:String, param2:String, param3:Entity = null) : Entity
      {
         if(param3 == null)
         {
            param3 = this.request(param1);
         }
         else
         {
            param3 = this.requestSpecific(param3,param1);
         }
         if(param3)
         {
            release(param3,param2);
         }
         return param3;
      }
      
      public function request(param1:String = "any") : Entity
      {
         if(_pool[param1] != null)
         {
            if(_pool[param1].length > 0)
            {
               return _pool[param1].pop();
            }
         }
         return null;
      }
      
      private function requestSpecific(param1:Entity, param2:String = "any") : Entity
      {
         var _loc3_:int = 0;
         if(_pool[param2] != null)
         {
            if(_pool[param2].length > 0)
            {
               _loc3_ = int(Vector.<Entity>(_pool[param2]).indexOf(param1));
               if(_loc3_ != -1)
               {
                  Vector.<Entity>(_pool[param2]).splice(_loc3_,1);
                  return param1;
               }
            }
         }
         return null;
      }
      
      public function empty(param1:Group) : void
      {
         var _loc3_:uint = 0;
         for each(var _loc2_:Vector.<Entity> in _pool)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               param1.removeEntity(_loc2_[_loc3_],true);
               _loc3_++;
            }
            _loc2_ = null;
         }
         _pool = new Dictionary();
      }
      
      public function setSize(param1:String = "any", param2:int = 50) : void
      {
         _poolSize[param1] = param2;
      }
      
      public function getPool(param1:String) : Vector.<Entity>
      {
         return _pool[param1];
      }
   }
}

