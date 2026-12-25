package game.components.entity
{
   import ash.core.Component;
   
   public class FlyingPlatformHealth extends Component
   {
      
      private var _health:uint = 0;
      
      private var _loseHandler:Function;
      
      private var _hitHandler:Function;
      
      public var playerHit:Boolean = false;
      
      public var npcHit:Boolean = false;
      
      public function FlyingPlatformHealth(param1:uint, param2:Function, param3:Function = null)
      {
         super();
         _health = param1;
         _loseHandler = param2;
         _hitHandler = param3;
      }
      
      public function calculateHits(param1:Boolean = false) : Boolean
      {
         var _loc2_:Boolean = false;
         if(!param1 && playerHit || param1 && npcHit && !playerHit)
         {
            if(_health > 0)
            {
               _health -= 1;
            }
            _loc2_ = _health <= 0 ? true : false;
            npcHit = false;
            playerHit = false;
            trace("flying platform hit: health:" + _health);
            if(Boolean(_hitHandler))
            {
               _hitHandler(_health);
            }
            return _loc2_;
         }
         return false;
      }
      
      public function handleLose() : void
      {
         _loseHandler();
      }
   }
}

