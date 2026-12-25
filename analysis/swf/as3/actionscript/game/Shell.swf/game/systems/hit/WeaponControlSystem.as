package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Audio;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   import game.components.hit.Gun;
   import game.components.input.Input;
   import game.components.timeline.Timeline;
   import game.creators.motion.ProjectileCreator;
   import game.data.motion.time.FixedTimestep;
   import game.data.sound.SoundData;
   import game.nodes.hit.WeaponControlNode;
   import game.nodes.input.InputNode;
   import game.systems.GameSystem;
   
   public class WeaponControlSystem extends GameSystem
   {
      
      private var _projectileCreator:ProjectileCreator;
      
      private var _projectileContainer:DisplayObjectContainer;
      
      private var _inputNodes:NodeList;
      
      public function WeaponControlSystem(param1:ProjectileCreator, param2:DisplayObjectContainer)
      {
         super(WeaponControlNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         _projectileCreator = param1;
         _projectileContainer = param2;
      }
      
      public function updateNode(param1:WeaponControlNode, param2:Number) : void
      {
         var _loc7_:* = null;
         var _loc5_:Input = null;
         var _loc3_:Motion = null;
         var _loc10_:Spatial = null;
         var _loc6_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc11_:uint = 0;
         var _loc9_:Timeline = null;
         var _loc4_:Gun = param1.gun;
         _loc4_.timeSinceLastShot = _loc4_.timeSinceLastShot + param2;
         if(param1.rotateControl != null && param1.weaponControl.lockWhenInputInactive && _inputNodes.head != null)
         {
            _loc5_ = InputNode(_inputNodes.head).input;
            if(!_loc5_.inputActive)
            {
               if(!param1.rotateControl.lock)
               {
                  param1.rotateControl.lock = true;
               }
            }
            else if(param1.rotateControl.lock)
            {
               param1.rotateControl.lock = false;
            }
         }
         if(param1.weaponControl.fire)
         {
            if(param1.gun.state == "active")
            {
               if(_loc4_.timeSinceLastShot > _loc4_.minimumShotInterval)
               {
                  if(_loc4_.projectileLifespan > 0)
                  {
                     _loc10_ = param1.spatial;
                     if(param1.parent != null)
                     {
                        _loc3_ = param1.parent.parent.get(Motion);
                        _loc10_ = param1.parent.parent.get(Spatial);
                     }
                     _loc6_ = 0;
                     _loc8_ = param1.spatial.rotation;
                     _loc11_ = 0;
                     while(_loc11_ < _loc4_.gunBarrels)
                     {
                        _projectileCreator.create(_loc4_,_loc10_,_loc8_,_projectileContainer,_loc3_,_loc6_);
                        _loc6_ += _loc4_.gunBarrelSeparation;
                        _loc8_ += _loc4_.gunBarrelAngleSeparation;
                        _loc11_++;
                     }
                     playAudio(param1.entity);
                  }
                  _loc9_ = param1.entity.get(Timeline);
                  if(_loc9_)
                  {
                     _loc9_.gotoAndPlay("begin");
                  }
                  _loc4_.timeSinceLastShot = 0;
               }
            }
         }
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _inputNodes = param1.getNodeList(InputNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         _inputNodes = null;
         param1.releaseNodeList(WeaponControlNode);
         super.removeFromEngine(param1);
      }
      
      private function playAudio(param1:Entity) : void
      {
         var _loc7_:Dictionary = null;
         var _loc4_:SoundData = null;
         var _loc2_:* = undefined;
         var _loc6_:String = null;
         var _loc3_:Gun = null;
         var _loc5_:Audio = param1.get(Audio);
         if(_loc5_)
         {
            _loc7_ = _loc5_.currentActions;
            _loc4_ = _loc7_["weaponFire"];
            if(_loc4_ != null)
            {
               _loc2_ = _loc4_.asset;
               if(typeof _loc2_ == "object")
               {
                  _loc3_ = param1.get(Gun);
                  _loc6_ = _loc2_[_loc3_.level];
               }
               else
               {
                  _loc6_ = _loc2_;
               }
               if(!_loc4_.allowOverlap)
               {
                  if(_loc5_.isPlaying(_loc6_))
                  {
                     return;
                  }
               }
               _loc5_.play(_loc6_,false,["effects","position","base"]);
            }
         }
      }
   }
}

