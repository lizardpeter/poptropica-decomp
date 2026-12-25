package game.creators.entity
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.components.entity.character.Rig;
   import game.components.entity.character.animation.AnimationControl;
   import game.components.entity.character.animation.AnimationSequencer;
   import game.components.entity.character.animation.AnimationSlot;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineMaster;
   import game.util.EntityUtils;
   
   public class AnimationSlotCreator
   {
      
      public function AnimationSlotCreator()
      {
         super();
      }
      
      public static function create(param1:Entity, param2:RigAnimation = null, param3:int = -1, param4:Group = null) : Entity
      {
         var _loc7_:Entity = null;
         var _loc5_:Timeline = null;
         var _loc9_:AnimationSequencer = null;
         var _loc8_:AnimationSlot = null;
         var _loc6_:AnimationControl = param1.get(AnimationControl);
         if(param3 > -1 && param3 < _loc6_.numSlots)
         {
            trace("AnimationSlotCreator :: create :: Animation slot already exists at " + param3);
            return null;
         }
         _loc7_ = new Entity();
         param3 = _loc6_.numSlots;
         _loc7_.add(_loc6_);
         _loc7_.add(param1.get(Rig));
         EntityUtils.addParentChild(_loc7_,param1);
         _loc5_ = new Timeline();
         _loc7_.add(_loc5_);
         if(!param2)
         {
            param2 = new RigAnimation();
         }
         _loc7_.add(param2);
         _loc7_.add(new TimelineMaster());
         _loc9_ = new AnimationSequencer();
         _loc9_.start = true;
         _loc7_.add(_loc9_);
         _loc8_ = new AnimationSlot();
         _loc8_.priority = param3;
         _loc7_.add(_loc8_);
         if(param3 == 0)
         {
            _loc6_.primary = param2;
            param1.add(param2);
            param1.add(_loc5_);
         }
         _loc6_.addAnimSlot(_loc7_);
         if(param4 == null)
         {
            param4 = EntityUtils.getOwningGroup(param1);
         }
         param4.addEntity(_loc7_);
         return _loc7_;
      }
   }
}

