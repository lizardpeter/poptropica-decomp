package game.systems.entity
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.System;
   import ash.tools.ListIteratingSystem;
   import engine.ShellApi;
   import engine.managers.GroupManager;
   import game.components.entity.Parent;
   import game.components.entity.character.Creature;
   import game.components.entity.character.animation.AnimationSlot;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.entity.character.part.Joint;
   import game.data.animation.Animation;
   import game.data.animation.AnimationLibrary;
   import game.data.animation.entity.PartAnimationData;
   import game.nodes.entity.AnimationLoaderNode;
   import org.as3commons.collections.utils.ArrayUtils;
   
   public class AnimationLoaderSystem extends ListIteratingSystem
   {
      
      private var _animationLibrary:AnimationLibrary;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      [Inject]
      public var _groupManager:GroupManager;
      
      private var _newSystems:Array;
      
      public function AnimationLoaderSystem()
      {
         super(AnimationLoaderNode,updateNode);
         super._defaultPriority = 69;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _animationLibrary = new AnimationLibrary(_shellApi);
         super.addToEngine(param1);
         _newSystems = [];
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         if(_animationLibrary)
         {
            _animationLibrary.destroy();
            _animationLibrary = null;
         }
         super.removeFromEngine(param1);
      }
      
      override public function update(param1:Number) : void
      {
         super.update(param1);
         if(_newSystems.length > 0)
         {
            super.systemManager.updateComplete.addOnce(addNewSystems);
         }
      }
      
      private function updateNode(param1:AnimationLoaderNode, param2:Number) : void
      {
         var _loc5_:* = undefined;
         var _loc3_:RigAnimation = param1.rigAnim;
         var _loc4_:Creature = param1.parent.parent.get(Creature);
         if(_loc3_ != null)
         {
            if(_loc3_.next && !_loc3_.waitForEnd)
            {
               if(_loc4_)
               {
                  _animationLibrary.add(_loc3_.next,_loc4_.variant);
                  _loc5_ = _animationLibrary.getAnimation(_loc3_.next,_loc4_.variant);
               }
               else
               {
                  _animationLibrary.add(_loc3_.next);
                  _loc5_ = _animationLibrary.getAnimation(_loc3_.next);
               }
               if(_loc5_)
               {
                  _loc3_.current = _loc5_;
                  param1.animSlot.active = true;
                  resetTimeline(param1);
                  _loc3_.end = false;
                  if(_loc3_.nextDuration > 0)
                  {
                     _loc3_.duration = _loc3_.nextDuration;
                     _loc3_.nextDuration = 0;
                  }
                  applyAnimationToParts(param1);
                  removeAnimation(_loc3_.previous,param1.parent);
                  updateSystems(param1);
               }
            }
            else if(!param1.animSlot.active && _loc3_.current)
            {
               removeAnimation(_loc3_.current,param1.parent);
               param1.timeline.playing = false;
               _loc3_.current = null;
            }
            else if(param1.animSlot.reload)
            {
               applyAnimationToParts(param1);
               param1.animSlot.reload = false;
            }
         }
      }
      
      private function applyAnimationToParts(param1:AnimationLoaderNode) : void
      {
         var _loc2_:Joint = null;
         var _loc3_:* = null;
         var _loc6_:String = null;
         var _loc4_:int = 0;
         var _loc5_:RigAnimation = param1.rigAnim;
         if(_loc5_.partsApplied.length == 0)
         {
            for each(var _loc7_:Entity in param1.rig.joints)
            {
               _loc2_ = _loc7_.get(Joint);
               if(_loc2_)
               {
                  updateJoint(param1,_loc7_,_loc2_.id);
               }
            }
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < _loc5_.partsApplied.length)
            {
               _loc6_ = _loc5_.partsApplied[_loc4_];
               updateJoint(param1,param1.rig.getJoint(_loc6_),_loc6_);
               _loc4_++;
            }
         }
      }
      
      private function updateJoint(param1:AnimationLoaderNode, param2:Entity, param3:String) : void
      {
         var _loc4_:PartAnimationData = param1.rigAnim.current.data.getPart(param3);
         var _loc5_:AnimationSlot = param2.get(AnimationSlot);
         var _loc6_:Joint = param2.get(Joint);
         if(_loc5_ == null)
         {
            resetJoint(param1,param2,_loc6_,_loc4_);
         }
         else if(!_loc5_.active)
         {
            resetJoint(param1,param2,_loc6_,_loc4_);
         }
         else if(_loc5_.priority == param1.animSlot.priority)
         {
            if(_loc6_.partAnimData != _loc4_)
            {
               _loc6_.partAnimData = _loc4_;
               _loc6_.isSet = false;
            }
         }
         else if(_loc5_.priority < param1.animSlot.priority)
         {
            resetJoint(param1,param2,_loc6_,_loc4_);
         }
      }
      
      private function resetJoint(param1:AnimationLoaderNode, param2:Entity, param3:Joint, param4:PartAnimationData) : void
      {
         param3.partAnimData = param4;
         param2.add(param1.timeline);
         param2.add(param1.animSlot);
         param3.isSet = false;
      }
      
      private function resetTimeline(param1:AnimationLoaderNode) : void
      {
         param1.timeline.data.frames = param1.rigAnim.current.data.frames;
         param1.timeline.data.duration = param1.rigAnim.current.data.duration;
         param1.timeline.reset();
      }
      
      private function removeAnimation(param1:Animation, param2:Parent) : void
      {
         if(param1 != null)
         {
            param1.remove(param2.parent);
         }
      }
      
      private function updateSystems(param1:AnimationLoaderNode) : void
      {
         var _loc2_:Array = null;
         var _loc3_:RigAnimation = param1.rigAnim;
         if(_loc3_.current.systems != null)
         {
            if(_loc3_.previous != null)
            {
               if(_loc3_.previous.systems == null)
               {
                  _loc2_ = _loc3_.current.systems;
               }
               else if(!ArrayUtils.arraysEqual(_loc3_.current.systems,_loc3_.previous.systems))
               {
                  _loc2_ = _loc3_.current.systems;
               }
            }
            else
            {
               _loc2_ = _loc3_.current.systems;
            }
            if(_loc2_ != null)
            {
               _newSystems = _newSystems.concat(_loc2_);
            }
         }
         _loc3_.current.addComponentsTo(param1.parent.parent);
      }
      
      private function addNewSystems() : void
      {
         var _loc2_:Class = null;
         var _loc1_:System = null;
         while(_newSystems.length > 0)
         {
            _loc2_ = _newSystems.pop();
            if(!_groupManager.getSystem(_loc2_))
            {
               _loc1_ = new _loc2_();
               _groupManager.addSystem(_loc1_);
            }
         }
      }
      
      public function get animationLibrary() : AnimationLibrary
      {
         return _animationLibrary;
      }
   }
}

