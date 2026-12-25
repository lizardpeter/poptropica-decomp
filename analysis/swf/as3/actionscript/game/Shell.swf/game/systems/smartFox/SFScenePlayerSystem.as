package game.systems.smartFox
{
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import com.smartfoxserver.v2.entities.User;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   import com.smartfoxserver.v2.entities.data.SFSObject;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import game.components.animation.FSMControl;
   import game.components.entity.Dialog;
   import game.components.entity.character.CharacterMovement;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionTarget;
   import game.components.smartFox.SFScenePlayer;
   import game.creators.ui.ButtonCreator;
   import game.data.animation.entity.character.SitSleepLoop;
   import game.data.animation.entity.character.Think;
   import game.nodes.smartFox.SFScenePlayerNode;
   import game.scene.template.GameScene;
   import game.scene.template.SFSceneGroup;
   import game.util.CharUtils;
   import game.util.ClassUtils;
   import game.util.EntityUtils;
   
   public class SFScenePlayerSystem extends ListIteratingSystem
   {
      
      public static var TRANSMIT_RATE:Number = 0.1;
      
      public static var MY_PLAYER_PREDICTION:Boolean = false;
      
      public static var SPATIAL_ERROR_THRESH:Number = 100;
      
      public static var SPATIAL_MINOR_THRESH:Number = 10;
      
      public static var TEST_TIMEOUT:Boolean = false;
      
      public static const KEY_VELOCITY_X:String = "x";
      
      public static const KEY_VELOCITY_Y:String = "y";
      
      public static const KEY_ACCEL_X:String = "a";
      
      public static const KEY_ACCEL_Y:String = "b";
      
      public static const KEY_MOTION:String = "m";
      
      public static const KEY_SPATIAL:String = "s";
      
      public static const KEY_TARGET:String = "g";
      
      private var _currentTimeBlock:Number = 0;
      
      private var _moveTime_SEND:Number = 0;
      
      private var _lastMoveToTarget:Boolean = false;
      
      private var _group:SFSceneGroup;
      
      private var _scene:GameScene;
      
      public function SFScenePlayerSystem(param1:Group)
      {
         super(SFScenePlayerNode,updateNode);
         _group = param1 as SFSceneGroup;
         _scene = _group.parent as GameScene;
         super._defaultPriority = 3;
      }
      
      private function updateNode(param1:SFScenePlayerNode, param2:Number) : void
      {
         var _loc30_:ISFSObject = null;
         var _loc28_:ISFSObject = null;
         var _loc4_:ISFSObject = null;
         var _loc14_:* = null;
         var _loc17_:* = null;
         var _loc26_:MotionTarget = null;
         var _loc21_:Entity = null;
         var _loc5_:Entity = null;
         var _loc9_:SFScenePlayer = null;
         var _loc8_:User = null;
         var _loc31_:User = null;
         var _loc6_:ISFSObject = null;
         var _loc13_:Spatial = null;
         var _loc19_:Spatial = null;
         var _loc23_:Motion = null;
         var _loc7_:Motion = null;
         var _loc24_:FSMControl = null;
         var _loc29_:ISFSObject = null;
         var _loc10_:Boolean = false;
         var _loc25_:Motion = null;
         var _loc11_:Number = NaN;
         var _loc32_:Entity = null;
         var _loc16_:int = 0;
         var _loc18_:Class = null;
         var _loc3_:String = null;
         var _loc15_:String = null;
         var _loc27_:Class = null;
         var _loc22_:Object = null;
         var _loc20_:MotionControl = _scene.player.get(MotionControl);
         var _loc12_:SFScenePlayer = param1.sfScenePlayer;
         if(_loc20_)
         {
            if(_loc20_.moveToTarget)
            {
               _moveTime_SEND += param2;
            }
         }
         if(_loc12_.user.isItMe && !TEST_TIMEOUT)
         {
            _currentTimeBlock += param2;
            if(_currentTimeBlock >= TRANSMIT_RATE)
            {
               _currentTimeBlock = 0;
               if(_loc20_)
               {
                  _lastMoveToTarget = _loc20_.moveToTarget;
               }
               _loc6_ = new SFSObject();
               if(newUpdate(_scene.player))
               {
                  _loc13_ = _scene.player.get(Spatial);
                  _loc30_ = new SFSObject();
                  _loc30_.putFloat("x",_loc13_.x);
                  _loc30_.putFloat("y",_loc13_.y);
                  _loc19_ = new Spatial(_loc13_.x,_loc13_.y);
                  SFScenePlayer(_group.mySFPlayer.get(SFScenePlayer)).last_sent_spatial = _loc19_;
                  _loc23_ = _scene.player.get(Motion);
                  _loc28_ = new SFSObject();
                  _loc28_.putFloat("x",_loc23_.velocity.x);
                  _loc28_.putFloat("y",_loc23_.velocity.y);
                  _loc28_.putFloat("a",_loc23_.acceleration.x);
                  _loc28_.putFloat("b",_loc23_.acceleration.y);
                  _loc7_ = new Motion();
                  _loc7_.velocity.x = _loc23_.velocity.x;
                  _loc7_.velocity.y = _loc23_.velocity.y;
                  _loc7_.acceleration.x = _loc23_.acceleration.x;
                  _loc7_.acceleration.y = _loc23_.acceleration.y;
                  SFScenePlayer(_group.mySFPlayer.get(SFScenePlayer)).last_sent_motion = _loc7_;
                  _loc26_ = _scene.player.get(MotionTarget);
                  _loc4_ = new SFSObject();
                  _loc4_.putFloat("x",_loc26_.targetX);
                  _loc4_.putFloat("y",_loc26_.targetY);
                  _loc4_.putBool("m",_loc20_.moveToTarget);
                  _loc4_.putFloat("t",_moveTime_SEND);
                  _loc6_.putSFSObject("s",_loc30_);
                  _loc6_.putSFSObject("m",_loc28_);
                  if(_loc4_)
                  {
                     _loc6_.putSFSObject("g",_loc4_);
                  }
               }
               if(_group.inSFScene)
               {
                  _group.shellApi.smartFox.send(new ExtensionRequest("U",_group.stampObj(_loc6_),this.group.shellApi.smartFox.lastJoinedRoom,_group.udpEnabled));
               }
               _moveTime_SEND = 0;
               if(_loc12_.icon != null)
               {
                  _loc24_ = _group.shellApi.player.get(FSMControl);
                  if(_loc24_.state.type != "stand")
                  {
                     _loc12_.icon.group.removeEntity(_loc12_.icon);
                     _loc12_.icon = null;
                     _loc29_ = new SFSObject();
                     _loc29_.putUtfString("AT","CA");
                     this.group.shellApi.smartFox.send(new ExtensionRequest("A",_group.stampObj(_loc29_),this.group.shellApi.smartFox.lastJoinedRoom));
                  }
               }
            }
         }
         _loc6_ = _loc12_.state_obj;
         if(_loc6_)
         {
            _loc12_.previousTimeSinceLastPacket = _loc12_.currentTimeSinceLastPacket;
            _loc12_.currentTimeSinceLastPacket = 0;
            if(_loc12_.last_server_spatial == null)
            {
               _loc10_ = true;
            }
            _loc30_ = _loc6_.getSFSObject("s");
            _loc28_ = _loc6_.getSFSObject("m");
            _loc4_ = _loc6_.getSFSObject("g");
            if(_loc30_ && _loc28_)
            {
               _loc12_.last_server_spatial = new Spatial(_loc30_.getFloat("x"),_loc30_.getFloat("y"));
               param1.motionControl.moveToTarget = _loc4_.getBool("m");
               if(param1.motionControl.moveToTarget)
               {
                  param1.motionTarget.targetX = _loc4_.getFloat("x");
                  param1.motionTarget.targetY = _loc4_.getFloat("y");
               }
               if(_loc10_ && !_loc12_.user.isItMe)
               {
                  param1.spatial.x = _loc12_.last_server_spatial.x;
                  param1.spatial.y = _loc12_.last_server_spatial.y;
               }
               param1.motion.velocity.x = _loc28_.getFloat("x");
               param1.motion.velocity.y = _loc28_.getFloat("y");
               param1.motion.acceleration.x = _loc28_.getFloat("a");
               param1.motion.acceleration.y = _loc28_.getFloat("b");
               if(_loc12_.spatial_debug)
               {
                  _loc25_ = _loc12_.spatial_debug.get(Motion);
                  _loc25_.x = _loc12_.last_server_spatial.x;
                  _loc25_.y = _loc12_.last_server_spatial.y;
                  _loc25_.velocity.x = _loc28_.getFloat("x");
                  _loc25_.velocity.y = _loc28_.getFloat("y");
                  _loc25_.acceleration.x = _loc28_.getFloat("a");
                  _loc25_.acceleration.y = _loc28_.getFloat("b");
               }
               if(param1.motionControl.moveToTarget)
               {
                  _loc12_.moveTime_RECIEVE = _loc4_.getFloat("t");
               }
            }
            _loc12_.state_obj = null;
         }
         else
         {
            _loc12_.currentTimeSinceLastPacket += param2;
            if(_loc12_.moveTime_RECIEVE > 0)
            {
               _loc12_.moveTime_RECIEVE -= param2;
            }
            if(_loc12_.moveTime_RECIEVE > 0)
            {
               param1.motionControl.moveToTarget = true;
            }
            else
            {
               param1.motionControl.moveToTarget = false;
            }
         }
         if(_loc12_.last_server_spatial && param1.spatial)
         {
            if(!_loc12_.user.isItMe || SFSceneGroup.DEBUG)
            {
               _loc11_ = spatialDistance(_loc12_.last_server_spatial,param1.spatial);
               if(_loc11_ > SPATIAL_ERROR_THRESH)
               {
                  param1.motion.x = _loc12_.last_server_spatial.x;
                  param1.motion.y = _loc12_.last_server_spatial.y;
               }
               else if(_loc11_ > SPATIAL_MINOR_THRESH)
               {
                  if(!param1.motionControl.moveToTarget)
                  {
                     param1.motionControl.moveToTarget = true;
                     param1.motionTarget.targetX = _loc12_.last_server_spatial.x;
                     param1.motionTarget.targetY = _loc12_.last_server_spatial.y;
                  }
               }
            }
         }
         if(_loc12_.action_objs.length > 0)
         {
            if(_group.mySFPlayer == param1.entity)
            {
               _loc32_ = _group.shellApi.player;
            }
            else
            {
               _loc32_ = param1.entity;
            }
            _loc16_ = 0;
            while(_loc16_ < _loc12_.action_objs.length)
            {
               switch(_loc12_.action_objs[_loc16_].getUtfString("AT"))
               {
                  case "S":
                     Dialog(_loc32_.get(Dialog)).allowOverwrite = true;
                     Dialog(_loc32_.get(Dialog)).say(_loc12_.action_objs[_loc16_].getUtfString("M"));
                     break;
                  case "E":
                     try
                     {
                        if(_group.emotes.validEmoteStates.indexOf(CharUtils.getStateType(_loc32_)) != -1)
                        {
                           _loc18_ = ClassUtils.getClassByName("game.data.animation.entity.character." + _loc12_.action_objs[_loc16_].getUtfString("M"));
                           CharUtils.setAnim(_loc32_,_loc18_,false,0,0,true);
                           if(_loc18_ == SitSleepLoop)
                           {
                              FSMControl(_loc32_.get(FSMControl)).active = true;
                              CharacterMovement(_loc32_.get(CharacterMovement)).active = true;
                           }
                        }
                     }
                     catch(e:Error)
                     {
                        trace("###### SFS Emote Error: no class defined in received animation string.");
                     }
                     break;
                  case "PA":
                     CharUtils.triggerSpecialAbility(param1.entity);
                     break;
                  case "MS":
                     _loc8_ = this.group.shellApi.smartFox.userManager.getUserById(_loc12_.action_objs[_loc16_].getInt("U_ID"));
                     _loc31_ = this.group.shellApi.smartFox.userManager.getUserById(_loc12_.action_objs[_loc16_].getInt("TU_ID"));
                     if(_loc8_.isItMe)
                     {
                        _loc21_ = _group.shellApi.player;
                        _loc9_ = _group.mySFPlayer.get(SFScenePlayer);
                     }
                     else
                     {
                        _loc21_ = _group.getSFPlayerByUsername(_loc8_.name);
                        _loc9_ = _loc21_.get(SFScenePlayer);
                     }
                     if(_loc31_.isItMe)
                     {
                        _loc5_ = _group.shellApi.player;
                     }
                     else
                     {
                        _loc5_ = _group.getSFPlayerByUsername(_loc31_.name);
                     }
                     CharUtils.faceTargetEntity(_loc21_,_loc5_);
                     Dialog(_loc32_.get(Dialog)).allowOverwrite = true;
                     Dialog(_loc32_.get(Dialog)).say(_loc12_.action_objs[_loc16_].getUtfString("M"));
                     break;
                  case "C":
                     _loc8_ = this.group.shellApi.smartFox.userManager.getUserById(_loc12_.action_objs[_loc16_].getInt("U_ID"));
                     _loc31_ = this.group.shellApi.smartFox.userManager.getUserById(_loc12_.action_objs[_loc16_].getInt("TU_ID"));
                     if(_loc8_.isItMe)
                     {
                        _loc21_ = _group.shellApi.player;
                        _loc9_ = _group.mySFPlayer.get(SFScenePlayer);
                     }
                     else
                     {
                        _loc21_ = _group.getSFPlayerByUsername(_loc8_.name);
                        _loc9_ = _loc21_.get(SFScenePlayer);
                     }
                     if(_loc31_.isItMe)
                     {
                        _loc5_ = _group.shellApi.player;
                     }
                     else
                     {
                        _loc5_ = _group.getSFPlayerByUsername(_loc31_.name);
                     }
                     CharUtils.faceTargetEntity(_loc5_,_loc21_);
                     CharUtils.faceTargetEntity(_loc21_,_loc5_);
                     _loc9_.do_not_disturb = false;
                     _loc9_.last_msg_obj = _loc12_.action_objs[_loc16_].getSFSObject("CMM");
                     _loc3_ = _loc9_.last_msg_obj.getUtfString("chat_message");
                     _loc15_ = _loc9_.last_msg_obj.getUtfString("chat_ani");
                     FSMControl(_loc32_.get(FSMControl)).active = true;
                     CharacterMovement(_loc32_.get(CharacterMovement)).active = true;
                     CharUtils.setState(param1.entity,"stand");
                     if(_loc3_)
                     {
                        Dialog(_loc32_.get(Dialog)).allowOverwrite = true;
                        Dialog(_loc32_.get(Dialog)).say(_loc3_);
                     }
                     if(_loc15_ && _loc15_ != "")
                     {
                        _loc27_ = ClassUtils.getClassByName("game.data.animation.entity.character." + _loc15_);
                        if(_loc27_)
                        {
                           CharUtils.setAnim(_loc32_,_loc18_,false,0,0,true);
                        }
                     }
                     break;
                  case "T":
                     _loc8_ = this.group.shellApi.smartFox.userManager.getUserById(_loc12_.action_objs[_loc16_].getInt("U_ID"));
                     if(_loc8_.isItMe)
                     {
                        _loc21_ = _group.shellApi.player;
                        _loc9_ = _group.mySFPlayer.get(SFScenePlayer);
                     }
                     else
                     {
                        _loc21_ = _group.getSFPlayerByUsername(_loc8_.name);
                        _loc9_ = _loc21_.get(SFScenePlayer);
                     }
                     _loc9_.do_not_disturb = true;
                     param1.motion.x = _loc12_.last_server_spatial.x;
                     param1.motion.y = _loc12_.last_server_spatial.y;
                     param1.spatial.x = _loc12_.last_server_spatial.x;
                     param1.spatial.y = _loc12_.last_server_spatial.y;
                     param1.motion.zeroAcceleration();
                     param1.motion.zeroMotion();
                     CharUtils.setAnim(_loc32_,Think);
                     break;
                  case "CA":
                     _loc8_ = this.group.shellApi.smartFox.userManager.getUserById(_loc12_.action_objs[_loc16_].getInt("U_ID"));
                     if(_loc8_.isItMe)
                     {
                        _loc21_ = _group.shellApi.player;
                        _loc9_ = _group.mySFPlayer.get(SFScenePlayer);
                     }
                     else
                     {
                        _loc21_ = _group.getSFPlayerByUsername(_loc8_.name);
                        _loc9_ = _loc21_.get(SFScenePlayer);
                     }
                     _loc9_.do_not_disturb = false;
                     FSMControl(_loc32_.get(FSMControl)).active = true;
                     CharacterMovement(_loc32_.get(CharacterMovement)).active = true;
                     CharUtils.setState(param1.entity,"stand");
                     break;
                  case "PSO":
                     _loc8_ = this.group.shellApi.smartFox.userManager.getUserById(_loc12_.action_objs[_loc16_].getInt("U_ID"));
                     if(_loc8_.isItMe)
                     {
                        if(SFSceneGroup.DEBUG)
                        {
                           _loc21_ = _group.mySFPlayer;
                        }
                     }
                     else
                     {
                        _loc21_ = _group.getSFPlayerByUsername(_loc8_.name);
                     }
                     if(_loc21_)
                     {
                        _loc22_ = param1.sfScenePlayer.action_objs[_loc16_].getSFSObject("G_Obj").toObject();
                        _group.objectRecieved.dispatch(_loc22_,_loc21_);
                     }
               }
               _loc12_.action_objs.splice(_loc16_,1);
               _loc16_--;
               _loc16_++;
            }
         }
      }
      
      private function cubicSplineMovement(param1:SFScenePlayerNode, param2:Number) : Boolean
      {
         return false;
      }
      
      private function newUpdate(param1:Entity) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Spatial = param1.get(Spatial);
         var _loc5_:Motion = param1.get(Motion);
         var _loc6_:Spatial = SFScenePlayer(_group.mySFPlayer.get(SFScenePlayer)).last_sent_spatial;
         var _loc4_:Motion = SFScenePlayer(_group.mySFPlayer.get(SFScenePlayer)).last_sent_motion;
         if(_loc6_ && _loc4_)
         {
            if(_loc3_.x != _loc6_.x || _loc3_.y != _loc6_.y)
            {
               _loc2_ = true;
            }
            if(_loc5_.velocity.x != _loc4_.velocity.x || _loc5_.velocity.y != _loc4_.velocity.y)
            {
               _loc2_ = true;
            }
            if(_loc5_.acceleration.x != _loc4_.acceleration.x || _loc5_.acceleration.y != _loc4_.acceleration.y)
            {
               _loc2_ = true;
            }
         }
         else
         {
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      private function showIconOverEntity(param1:SFScenePlayerNode, param2:Entity, param3:BitmapData, param4:Boolean = false, param5:Function = null) : Entity
      {
         var _loc9_:Entity = null;
         var _loc7_:SFScenePlayer = param1.sfScenePlayer;
         if(_loc7_.icon != null)
         {
            _loc7_.icon.group.removeEntity(_loc7_.icon);
         }
         if(_loc7_.icon == null)
         {
            CharUtils.setAnim(param2,Think);
         }
         FSMControl(param2.get(FSMControl)).active = true;
         CharacterMovement(param2.get(CharacterMovement)).active = true;
         var _loc10_:BitmapData = param3.clone();
         var _loc8_:Bitmap = new Bitmap(_loc10_);
         var _loc11_:MovieClip = new MovieClip();
         _loc11_.addChild(_loc8_);
         if(!param4)
         {
            _loc9_ = EntityUtils.createSpatialEntity(_group.scene,_loc11_,_group.scene.hitContainer);
         }
         else
         {
            _loc9_ = ButtonCreator.createButtonEntity(_loc11_,_group.scene,param5,_group.scene.hitContainer,null,null,false);
         }
         var _loc6_:Spatial = param2.get(Spatial);
         var _loc12_:Spatial = _loc9_.get(Spatial);
         _loc12_.x = _loc6_.x - 24;
         _loc12_.y = _loc6_.y - _loc12_.height / 2 - 80;
         _loc7_.icon = _loc9_;
         return _loc9_;
      }
      
      private function spatialDistance(param1:Spatial, param2:Spatial) : Number
      {
         return Math.sqrt((param2.x - param1.x) * (param2.x - param1.x) + (param2.y - param1.y) * (param2.y - param1.y));
      }
   }
}

