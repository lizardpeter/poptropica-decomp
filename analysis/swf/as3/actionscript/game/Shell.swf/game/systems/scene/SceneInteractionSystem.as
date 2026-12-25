package game.systems.scene
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import engine.util.Command;
   import game.components.entity.Dialog;
   import game.components.entity.character.Character;
   import game.components.entity.character.CharacterWander;
   import game.components.motion.Destination;
   import game.components.motion.MotionControlBase;
   import game.components.scene.SceneInteraction;
   import game.nodes.scene.SceneInteractionNode;
   import game.util.CharUtils;
   import game.util.MotionUtils;
   import org.osflash.signals.Signal;
   
   public class SceneInteractionSystem extends System
   {
      
      private var _nodes:NodeList;
      
      public function SceneInteractionSystem()
      {
         super();
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         var _loc2_:SceneInteractionNode = null;
         _nodes = param1.getNodeList(SceneInteractionNode);
         _nodes.nodeAdded.add(nodeAdded);
         _nodes.nodeRemoved.add(nodeRemoved);
         _loc2_ = _nodes.head;
         while(_loc2_)
         {
            nodeAdded(_loc2_);
            _loc2_ = _loc2_.next;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(SceneInteractionNode);
         _nodes = null;
      }
      
      private function nodeAdded(param1:SceneInteractionNode) : void
      {
         if(param1.interaction.up != null)
         {
            param1.interaction.up.add(interactionTriggered);
         }
         else if(param1.interaction.down != null)
         {
            param1.interaction.down.add(interactionTriggered);
         }
         else if(param1.interaction.click != null)
         {
            param1.interaction.click.add(interactionTriggered);
         }
         if(param1.sceneInteraction.reached == null)
         {
            param1.sceneInteraction.reached = new Signal(Entity,Entity);
         }
         if(param1.sceneInteraction.triggered == null)
         {
            param1.sceneInteraction.triggered = new Signal(Entity,Entity);
         }
      }
      
      private function interactionTriggered(param1:Entity) : void
      {
         var _loc2_:SceneInteraction = param1.get(SceneInteraction);
         if(_loc2_ != null)
         {
            _loc2_.activated = true;
         }
      }
      
      private function nodeRemoved(param1:SceneInteractionNode) : void
      {
         param1.sceneInteraction.reached.removeAll();
         param1.sceneInteraction.triggered.removeAll();
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:SceneInteractionNode = null;
         var _loc11_:SceneInteraction = null;
         var _loc8_:Entity = null;
         var _loc10_:Spatial = null;
         var _loc3_:Dialog = null;
         var _loc4_:Spatial = null;
         var _loc5_:CharacterWander = null;
         var _loc9_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc6_:Destination = null;
         _loc2_ = _nodes.head;
         while(_loc2_)
         {
            _loc11_ = _loc2_.sceneInteraction;
            if(_loc11_.activated && !_loc11_.disabled)
            {
               _loc11_.activated = false;
               _loc8_ = super.group.getEntityById(_loc11_.interactorID);
               _loc11_.triggered.dispatch(_loc8_,_loc2_.entity);
               if(_loc8_ != null && _loc11_.approach)
               {
                  _loc10_ = _loc2_.entity.get(Spatial);
                  _loc3_ = _loc2_.entity.get(Dialog);
                  _loc4_ = _loc8_.get(Spatial);
                  _loc11_.targetX = _loc10_.x + _loc11_.offsetX;
                  _loc11_.targetY = _loc10_.y + _loc11_.offsetY;
                  if(_loc3_)
                  {
                     if(_loc4_.x < _loc10_.x || !_loc3_.faceSpeaker)
                     {
                        if(!_loc3_.faceSpeaker && _loc10_.scaleX > 0 || _loc3_.faceSpeaker)
                        {
                           _loc11_.targetX = _loc10_.x - _loc11_.offsetX;
                        }
                     }
                     _loc3_.initiated = true;
                     _loc5_ = _loc2_.entity.get(CharacterWander);
                     if(_loc5_)
                     {
                        _loc3_.stoppedToListen = true;
                        _loc5_.pause = true;
                     }
                  }
                  else if(_loc4_.x < _loc10_.x && _loc11_.autoSwitchOffsets)
                  {
                     _loc11_.targetX = _loc10_.x - _loc11_.offsetX;
                  }
                  _loc9_ = _loc10_.x;
                  _loc7_ = _loc10_.y;
                  if(_loc11_.offsetDirection)
                  {
                     _loc9_ = _loc10_.x + _loc11_.offsetX;
                     _loc7_ = _loc10_.y + _loc11_.offsetX;
                  }
                  if(_loc8_.has(Character) && !_loc8_.has(MotionControlBase))
                  {
                     _loc6_ = CharUtils.moveToTarget(_loc8_,_loc11_.targetX,_loc11_.targetY,_loc11_.lockInput,null,_loc11_.minTargetDelta);
                     _loc6_.ignorePlatformTarget = _loc11_.ignorePlatformTarget;
                     if(_loc11_.validCharStates != null)
                     {
                        _loc6_.validCharStates = _loc11_.validCharStates;
                     }
                  }
                  else
                  {
                     _loc6_ = MotionUtils.moveToTarget(_loc8_,_loc11_.targetX,_loc11_.targetY,_loc11_.lockInput,null,_loc11_.minTargetDelta);
                     _loc6_.motionToZero.push("x");
                     _loc6_.motionToZero.push("y");
                  }
                  _loc6_.setDirectionOnReached(_loc11_.faceDirection,_loc9_,_loc7_);
                  _loc6_.onFinalReached.addOnce(Command.create(_loc11_.reached.dispatch,_loc2_.entity));
               }
            }
            _loc2_ = _loc2_.next;
         }
      }
   }
}

