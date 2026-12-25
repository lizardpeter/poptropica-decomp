package game.components.entity.character.animation
{
   import ash.core.Component;
   import ash.core.Entity;
   import game.components.entity.Sleep;
   import game.components.timeline.Timeline;
   
   public class AnimationControl extends Component
   {
      
      public var primary:RigAnimation;
      
      private var _animSlots:Vector.<Entity>;
      
      public function AnimationControl()
      {
         super();
         _animSlots = new Vector.<Entity>();
      }
      
      public function get numSlots() : int
      {
         return _animSlots.length;
      }
      
      public function pause(param1:Boolean = true) : void
      {
         for each(var _loc2_:Entity in _animSlots)
         {
            Timeline(_loc2_.get(Timeline)).paused = param1;
         }
      }
      
      public function playing(param1:Boolean = true) : void
      {
         for each(var _loc2_:Entity in _animSlots)
         {
            Timeline(_loc2_.get(Timeline)).playing = param1;
         }
      }
      
      public function stop() : void
      {
         for each(var _loc1_:Entity in _animSlots)
         {
            Timeline(_loc1_.get(Timeline)).stop();
         }
      }
      
      public function lock(param1:Boolean = true) : void
      {
         for each(var _loc2_:Entity in _animSlots)
         {
            Timeline(_loc2_.get(Timeline)).lock = param1;
         }
      }
      
      public function sleeping(param1:Boolean = true) : void
      {
         var _loc2_:Sleep = null;
         for each(var _loc3_:Entity in _animSlots)
         {
            _loc2_ = _loc3_.get(Sleep);
            if(_loc2_)
            {
               _loc2_.sleeping = param1;
               _loc2_.ignoreOffscreenSleep = param1;
            }
         }
      }
      
      public function removeSleep() : void
      {
         for each(var _loc1_:Entity in _animSlots)
         {
            _loc1_.remove(Sleep);
         }
      }
      
      public function addAnimSlot(param1:Entity) : void
      {
         _animSlots.push(param1);
      }
      
      public function getEntityAt(param1:int = 0) : Entity
      {
         if(param1 > -1 && param1 < _animSlots.length)
         {
            return _animSlots[param1];
         }
         trace(" Error :: AnimationControl :: getAnimSlotAt :: No entity at priority " + param1);
         return null;
      }
      
      public function getAnimAt(param1:int = 0) : RigAnimation
      {
         var _loc2_:Entity = getEntityAt(param1);
         if(_loc2_)
         {
            return _loc2_.get(RigAnimation);
         }
         return null;
      }
      
      public function getSlotAt(param1:int = 0) : AnimationSlot
      {
         var _loc2_:Entity = getEntityAt(param1);
         if(_loc2_)
         {
            return _loc2_.get(AnimationSlot);
         }
         return null;
      }
   }
}

