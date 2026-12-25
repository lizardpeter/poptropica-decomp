package game.util
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.MotionBounds;
   import engine.components.OwningGroup;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.animation.FSMControl;
   import game.components.audio.HitAudio;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.Character;
   import game.components.entity.character.CharacterMovement;
   import game.components.entity.character.CharacterWander;
   import game.components.entity.character.ColorSet;
   import game.components.entity.character.DrawLimb;
   import game.components.entity.character.Player;
   import game.components.entity.character.Rig;
   import game.components.entity.character.Skin;
   import game.components.entity.character.Talk;
   import game.components.entity.character.animation.AnimationControl;
   import game.components.entity.character.animation.AnimationSequencer;
   import game.components.entity.character.animation.AnimationSlot;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.entity.character.part.MetaPart;
   import game.components.entity.character.part.Part;
   import game.components.entity.character.part.PartLayer;
   import game.components.entity.character.part.SkinPart;
   import game.components.entity.character.part.eye.Eyes;
   import game.components.entity.character.part.item.ItemMotion;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.BounceWireCollider;
   import game.components.entity.collider.ClimbCollider;
   import game.components.entity.collider.HazardCollider;
   import game.components.entity.collider.PlatformCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.entity.collider.WallCollider;
   import game.components.entity.collider.WaterCollider;
   import game.components.entity.collider.ZoneCollider;
   import game.components.hit.CurrentHit;
   import game.components.hit.Platform;
   import game.components.motion.Destination;
   import game.components.motion.Edge;
   import game.components.motion.MotionControl;
   import game.components.motion.TargetEntity;
   import game.components.specialAbility.SpecialAbilityControl;
   import game.components.timeline.Timeline;
   import game.data.animation.AnimationData;
   import game.data.animation.AnimationSequence;
   import game.data.character.part.ColorAspectData;
   import game.data.character.part.SkinPartId;
   import game.data.profile.ProfileData;
   import game.data.specialAbility.SpecialAbilityData;
   import game.scene.template.CharacterDialogGroup;
   import game.scene.template.CharacterGroup;
   import game.ui.photo.CharacterPoseData;
   import game.ui.photo.PartPoseData;
   
   public class CharUtils
   {
      
      public static const DENSITY:Number = 0.8;
      
      public static const SURFACE_RESISTANCE:Number = 0.18;
      
      public static const DIRECTION_RIGHT:String = "right";
      
      public static const DIRECTION_LEFT:String = "left";
      
      public static const PACK:String = "pack";
      
      public static const HAIR:String = "hair";
      
      public static const ARM_BACK:String = "arm2";
      
      public static const HAND_BACK:String = "hand2";
      
      public static const LEG_BACK:String = "leg2";
      
      public static const FOOT_BACK:String = "foot2";
      
      public static const LEG_FRONT:String = "leg1";
      
      public static const FOOT_FRONT:String = "foot1";
      
      public static const ARM_FRONT:String = "arm1";
      
      public static const HAND_FRONT:String = "hand1";
      
      public static const ITEM:String = "item";
      
      public static const BODY_JOINT:String = "body";
      
      public static const NECK_JOINT:String = "neck";
      
      public static const HEAD_JOINT:String = "head";
      
      public static const BODY_PART:String = "bodySkin";
      
      public static const PANTS_PART:String = "pants";
      
      public static const SHIRT_PART:String = "shirt";
      
      public static const OVERPANTS_PART:String = "overpants";
      
      public static const OVERSHIRT_PART:String = "overshirt";
      
      public static const HEAD_PART:String = "headSkin";
      
      public static const MARKS_PART:String = "marks";
      
      public static const EYES_PART:String = "eyes";
      
      public static const MOUTH_PART:String = "mouth";
      
      public static const FACIAL_PART:String = "facial";
      
      public function CharUtils()
      {
         super();
      }
      
      public static function getPart(param1:Entity, param2:String) : Entity
      {
         var _loc3_:Rig = param1.get(Rig);
         if(_loc3_)
         {
            return _loc3_.getPart(param2);
         }
         return null;
      }
      
      public static function getJoint(param1:Entity, param2:String) : Entity
      {
         var _loc3_:Rig = param1.get(Rig);
         if(_loc3_)
         {
            return _loc3_.getJoint(param2);
         }
         return null;
      }
      
      public static function setPartColor(param1:Entity, param2:String, param3:Number, param4:String = "") : void
      {
         var _loc5_:ColorSet = null;
         var _loc7_:ColorAspectData = null;
         var _loc6_:Entity = param1.get(Rig).getPart(param2);
         if(_loc6_)
         {
            _loc5_ = _loc6_.get(ColorSet) as ColorSet;
            if(_loc5_)
            {
               if(DataUtils.validString(param4))
               {
                  _loc7_ = _loc5_.setColorAspect(param3,param4);
                  if(!_loc7_)
                  {
                     _loc7_ = _loc5_.addColorAspect(new SkinPartId(param2,param2),param4,param3);
                  }
               }
               else
               {
                  _loc7_ = _loc5_.addColorAspect(new SkinPartId(param2,param2),"",param3);
               }
            }
         }
      }
      
      public static function getPartColor(param1:Entity, param2:String, param3:String = "") : Number
      {
         var _loc6_:Entity = null;
         var _loc5_:ColorSet = null;
         var _loc7_:ColorAspectData = null;
         var _loc4_:Rig = param1.get(Rig);
         if(_loc4_)
         {
            _loc6_ = _loc4_.getPart(param2);
            if(_loc6_)
            {
               _loc5_ = _loc6_.get(ColorSet) as ColorSet;
               if(_loc5_)
               {
                  if(DataUtils.validString(param3))
                  {
                     _loc7_ = _loc5_.getColorAspect(param3);
                  }
                  else
                  {
                     _loc7_ = _loc5_.getColorAspectLast();
                  }
                  if(_loc7_)
                  {
                     return _loc7_.value;
                  }
               }
            }
         }
         return NaN;
      }
      
      public static function bitmapPart(param1:Entity, param2:String) : void
      {
         var _loc3_:Display = null;
         var _loc4_:Entity = getPart(param1,param2);
         try
         {
            _loc4_.remove(Rig);
            _loc4_.remove(Skin);
            _loc4_.remove(ColorSet);
            _loc4_.remove(MetaPart);
            _loc4_.remove(Part);
            _loc4_.remove(PartLayer);
            _loc4_.remove(SkinPart);
            _loc3_ = _loc4_.get(Display);
            DisplayUtils.convertToBitmapSprite(_loc3_.displayObject);
         }
         catch(error:Error)
         {
            trace("ERROR: CharUtils :: bitmapPart : No displayObject for " + param2 + ":: " + error);
         }
      }
      
      public static function getPartLayer(param1:Entity, param2:String) : PartLayer
      {
         var _loc3_:Entity = CharUtils.getPart(param1,param2);
         if(_loc3_)
         {
            return _loc3_.get(PartLayer) as PartLayer;
         }
         return null;
      }
      
      public static function getDisplayObject(param1:Entity) : DisplayObjectContainer
      {
         return Display(param1.get(Display)).displayObject;
      }
      
      public static function getTimeline(param1:Entity, param2:int = 0) : Timeline
      {
         return AnimationControl(param1.get(AnimationControl)).getEntityAt(param2).get(Timeline);
      }
      
      public static function getRigAnim(param1:Entity, param2:int = 0) : RigAnimation
      {
         return AnimationControl(param1.get(AnimationControl)).getAnimAt(param2);
      }
      
      public static function animAtLastFrame(param1:Entity, param2:Class) : Boolean
      {
         var _loc3_:Timeline = null;
         var _loc4_:RigAnimation = CharUtils.getRigAnim(param1);
         if(_loc4_)
         {
            if(ClassUtils.getClassByObject(_loc4_.current) == param2)
            {
               _loc3_ = CharUtils.getTimeline(param1);
               if(_loc3_)
               {
                  if(_loc3_.currentIndex == _loc3_.data.duration - 1)
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }
      
      public static function setState(param1:Entity, param2:String) : void
      {
         var _loc3_:FSMControl = param1.get(FSMControl);
         if(_loc3_)
         {
            CharUtils.stateDrivenOn(param1);
            _loc3_.setState(param2);
         }
      }
      
      public static function getStateType(param1:Entity) : String
      {
         var _loc2_:FSMControl = param1.get(FSMControl);
         if(_loc2_)
         {
            return _loc2_.state.type;
         }
         return null;
      }
      
      public static function setAnim(param1:Entity, param2:Class, param3:Boolean = false, param4:int = 0, param5:int = 0, param6:Boolean = false, param7:Boolean = false) : void
      {
         var _loc14_:RigAnimation = null;
         var _loc10_:FSMControl = null;
         var _loc11_:CharacterMovement = null;
         var _loc15_:AnimationSequencer = null;
         var _loc12_:Timeline = null;
         var _loc8_:Boolean = false;
         var _loc13_:AnimationControl = param1.get(AnimationControl);
         var _loc9_:Entity = _loc13_.getEntityAt(param5);
         if(_loc9_)
         {
            _loc14_ = _loc9_.get(RigAnimation);
            if(_loc14_)
            {
               if(param5 == 0)
               {
                  _loc10_ = param1.get(FSMControl);
                  if(_loc10_)
                  {
                     _loc10_.active = param7;
                  }
                  _loc11_ = param1.get(CharacterMovement);
                  if(_loc11_)
                  {
                     _loc11_.active = param7;
                  }
               }
               if(param6)
               {
                  _loc15_ = _loc9_.get(AnimationSequencer);
                  if(_loc15_)
                  {
                     _loc15_.active = false;
                  }
               }
               if(!param3)
               {
                  _loc14_.next = param2;
                  _loc14_.waitForEnd = false;
                  if(_loc14_.next && _loc14_.next == param2)
                  {
                     _loc15_ = AnimationControl(param1.get(AnimationControl)).getEntityAt(param5).get(AnimationSequencer);
                     if(_loc15_)
                     {
                        if(_loc15_.active)
                        {
                           _loc15_.interrupt = true;
                        }
                     }
                     _loc12_ = _loc9_.get(Timeline);
                     if(_loc12_)
                     {
                        _loc12_.lock = true;
                     }
                  }
               }
               else
               {
                  _loc8_ = false;
                  _loc15_ = AnimationControl(param1.get(AnimationControl)).getEntityAt(param5).get(AnimationSequencer);
                  if(_loc15_)
                  {
                     _loc8_ = _loc15_.active;
                  }
                  if(_loc8_)
                  {
                     _loc15_.currentSequence = AnimationSequence.create(param2);
                  }
                  else
                  {
                     _loc14_.next = param2;
                     if(_loc14_.next && _loc14_.next == param2)
                     {
                        _loc14_.waitForEnd = true;
                     }
                  }
               }
               if(ClassUtils.getClassByObject(_loc14_.current) == param2)
               {
                  _loc14_.duration = param4;
               }
               else
               {
                  _loc14_.nextDuration = param4;
               }
            }
         }
      }
      
      public static function stateDrivenOn(param1:Entity, param2:Boolean = false, param3:int = 0) : void
      {
         var _loc4_:AnimationControl = null;
         var _loc7_:AnimationSequencer = null;
         var _loc5_:AnimationControl = null;
         var _loc6_:FSMControl = param1.get(FSMControl);
         if(_loc6_)
         {
            if(!_loc6_.active)
            {
               if(param2)
               {
                  _loc4_ = param1.get(AnimationControl);
                  if(_loc4_)
                  {
                     _loc7_ = _loc4_.getEntityAt(0).get(AnimationSequencer);
                     if(_loc7_)
                     {
                        if(_loc7_.active)
                        {
                           _loc7_.interruptSequence();
                        }
                     }
                  }
               }
               else
               {
                  _loc6_.active = true;
               }
               _loc5_ = param1.get(AnimationControl);
               if(_loc5_)
               {
                  if(_loc5_.primary)
                  {
                     _loc5_.primary.duration = param3;
                  }
               }
            }
         }
      }
      
      public static function stateDrivenOff(param1:Entity, param2:int = 1) : void
      {
         var _loc3_:CharacterMovement = null;
         var _loc5_:AnimationControl = null;
         var _loc4_:AnimationControl = null;
         var _loc7_:AnimationSequencer = null;
         var _loc6_:FSMControl = param1.get(FSMControl);
         if(_loc6_)
         {
            if(_loc6_.active)
            {
               _loc6_.active = false;
               _loc3_ = param1.get(CharacterMovement);
               if(_loc3_)
               {
                  _loc3_.active = false;
               }
               _loc5_ = param1.get(AnimationControl);
               if(_loc5_)
               {
                  _loc5_.primary.duration = param2;
               }
               _loc4_ = param1.get(AnimationControl);
               if(_loc4_)
               {
                  _loc7_ = _loc4_.getEntityAt(0).get(AnimationSequencer);
                  if(_loc7_.defaultSequence)
                  {
                     _loc7_.currentSequence = _loc7_.defaultSequence;
                  }
               }
            }
         }
      }
      
      public static function setAnimSequence(param1:Entity, param2:Vector.<Class>, param3:Boolean = false) : void
      {
         var _loc6_:int = 0;
         var _loc7_:AnimationControl = param1.get(AnimationControl);
         var _loc5_:Entity = _loc7_.getEntityAt();
         var _loc8_:AnimationSequencer = _loc5_.get(AnimationSequencer);
         if(_loc8_ == null)
         {
            _loc8_ = new AnimationSequencer();
            _loc5_.add(_loc8_);
         }
         var _loc4_:AnimationSequence = new AnimationSequence();
         _loc6_ = 0;
         while(_loc6_ < param2.length)
         {
            _loc4_.add(new AnimationData(param2[_loc6_]));
            _loc6_++;
         }
         _loc4_.loop = param3;
         _loc8_.currentSequence = _loc4_;
         _loc8_.start = true;
      }
      
      public static function freeze(param1:Entity, param2:Boolean = true) : void
      {
         var _loc5_:Eyes = null;
         var _loc4_:AnimationControl = param1.get(AnimationControl);
         if(_loc4_)
         {
            _loc4_.pause(param2);
         }
         EntityUtils.freeze(param1,param2);
         var _loc3_:Entity = CharUtils.getPart(param1,"eyes");
         if(_loc3_)
         {
            _loc5_ = _loc3_.get(Eyes);
            if(_loc5_)
            {
               _loc5_.locked = param2;
            }
         }
      }
      
      public static function eyesFollowTarget(param1:Entity, param2:Entity = null, param3:DisplayObject = null) : void
      {
         var _loc4_:Entity = null;
         var _loc5_:Eyes = null;
         if(param3 == null)
         {
            if(param2 == null)
            {
               trace("Error :: CharUtils : eyesFollowTarget : Either target entity or a targetDisplay must be specified.");
               return;
            }
            param3 = EntityUtils.getDisplayObject(param2);
         }
         if(param3 != null)
         {
            _loc4_ = getPart(param1,"eyes");
            if(_loc4_ != null)
            {
               _loc5_ = _loc4_.get(Eyes);
               if(_loc5_ != null)
               {
                  _loc5_.targetDisplay = param3;
               }
            }
            return;
         }
         trace("Error :: CharUtils : eyesFollowTarget : targetDisplay is null.");
      }
      
      public static function eyesFollowMouse(param1:Entity) : void
      {
         var _loc3_:Eyes = null;
         var _loc2_:Entity = getPart(param1,"eyes");
         if(_loc2_ != null)
         {
            _loc3_ = _loc2_.get(Eyes);
            if(_loc3_ != null)
            {
               _loc3_.targetDisplay = null;
            }
         }
      }
      
      public static function getDialog(param1:Entity, param2:String = "") : *
      {
         var _loc3_:Dialog = param1.get(Dialog);
         if(_loc3_)
         {
            if(param2 == "")
            {
               return _loc3_.current;
            }
            return _loc3_.getDialog(param2);
         }
      }
      
      public static function setDialogCurrent(param1:Entity, param2:String) : void
      {
         var _loc3_:Dialog = null;
         if(param1)
         {
            _loc3_ = param1.get(Dialog);
            if(_loc3_)
            {
               _loc3_.setCurrentById(param2);
            }
         }
      }
      
      public static function sayDialog(param1:Entity, param2:String = "") : void
      {
         var _loc3_:Dialog = param1.get(Dialog);
         if(_loc3_)
         {
            if(DataUtils.validString(param2))
            {
               _loc3_.sayById(param2);
            }
            else
            {
               _loc3_.sayCurrent();
            }
         }
      }
      
      public static function dialogComplete(param1:Entity, param2:Function) : void
      {
         var _loc3_:Dialog = param1.get(Dialog);
         if(_loc3_)
         {
            _loc3_.complete.addOnce(param2);
         }
      }
      
      public static function assignDialog(param1:Entity, param2:Group = null, param3:String = "", param4:Boolean = false, param5:Number = 0, param6:Number = 1, param7:Boolean = true) : void
      {
         var _loc10_:Edge = null;
         var _loc9_:Dialog = null;
         var _loc12_:OwningGroup = null;
         var _loc8_:CharacterDialogGroup = null;
         var _loc11_:Display = param1.get(Display);
         if(_loc11_)
         {
            _loc10_ = param1.get(Edge);
            if(!_loc10_)
            {
               _loc10_ = new Edge();
               _loc10_.unscaled = _loc11_.displayObject.getBounds(_loc11_.displayObject);
               param1.add(_loc10_);
            }
            _loc9_ = param1.get(Dialog);
            if(!_loc9_)
            {
               _loc9_ = new Dialog();
               param1.add(_loc9_);
            }
            _loc9_.faceSpeaker = param4;
            _loc9_.dialogPositionPercents = new Point(param5,param6);
            if(!param1.has(Talk))
            {
               param1.add(new Talk());
            }
            if(param7)
            {
               if(param2 == null)
               {
                  _loc12_ = param1.get(OwningGroup);
                  if(_loc12_)
                  {
                     param2 = _loc12_.group;
                  }
               }
               if(param2 != null)
               {
                  _loc8_ = param2.getGroupById("characterDialogGroup") as CharacterDialogGroup;
                  if(_loc8_)
                  {
                     _loc8_.assignDialog(param1,param3);
                  }
                  else
                  {
                     trace("Error :: CharUtils : assignDialog :: CharacterDialogGroup must be added to group in order to assign dialog.");
                  }
               }
               else
               {
                  trace("Error :: CharUtils : assignDialog :: group must be define in order assign dialog from CharacterDialogGroup.");
               }
            }
         }
         else
         {
            trace("Error :: CharUtils : assignDialog :: entity must have a Display for method to work.");
         }
      }
      
      public static function hasSpecialAbility(param1:Entity, param2:*) : Boolean
      {
         var _loc3_:SpecialAbilityControl = param1.get(SpecialAbilityControl) as SpecialAbilityControl;
         if(_loc3_)
         {
            if(param2 is String)
            {
               return _loc3_.getSpecialById(String(param2)) != null;
            }
            if(param2 is Class)
            {
               return _loc3_.getSpecialByClass(Class(param2)) != null;
            }
            if(param2 is SpecialAbilityData)
            {
               return _loc3_.getSpecialById(SpecialAbilityData(param2).id) != null;
            }
         }
         return false;
      }
      
      public static function addSpecialAbility(param1:Entity, param2:SpecialAbilityData, param3:Boolean = false) : SpecialAbilityData
      {
         var _loc7_:SpecialAbilityData = null;
         var _loc4_:Character = null;
         var _loc6_:SpecialAbilityControl = null;
         var _loc5_:Interaction = null;
         if(param1 != null)
         {
            _loc4_ = param1.get(Character);
            if(_loc4_)
            {
               if(_loc4_.type == "portrait")
               {
                  return null;
               }
            }
            _loc6_ = param1.get(SpecialAbilityControl) as SpecialAbilityControl;
            if(!_loc6_)
            {
               _loc6_ = new SpecialAbilityControl();
               param1.add(_loc6_);
               if(param1.get(Player) != null)
               {
                  _loc6_.userActivated = true;
                  if(PlatformUtils.isDesktop)
                  {
                     _loc5_ = param1.get(Interaction);
                     if(_loc5_)
                     {
                        if(_loc5_.keyDown)
                        {
                           _loc5_.keyDown.add(_loc6_.onKeyDownHandler);
                        }
                     }
                  }
               }
            }
            _loc7_ = _loc6_.checkExistingType(param2);
            param2 = _loc6_.addSpecial(param2);
            param2.activate = param3;
         }
         return _loc7_;
      }
      
      public static function removeSpecialAbilityById(param1:Entity, param2:String, param3:Boolean = false) : void
      {
         var _loc4_:SpecialAbilityData = null;
         var _loc5_:SpecialAbilityControl = param1.get(SpecialAbilityControl);
         if(_loc5_)
         {
            _loc4_ = _loc5_.getSpecialById(param2);
            if(_loc4_)
            {
               removeSpecialAbility(param1,_loc4_,param3);
            }
         }
      }
      
      public static function removeSpecialAbilityByClass(param1:Entity, param2:Class, param3:Boolean = false) : void
      {
         var _loc5_:SpecialAbilityData = null;
         var _loc4_:SpecialAbilityControl = param1.get(SpecialAbilityControl);
         if(_loc4_)
         {
            _loc5_ = _loc4_.getSpecialByClass(param2);
            if(_loc5_)
            {
               removeSpecialAbility(param1,_loc5_,param3);
            }
         }
      }
      
      public static function removeSpecialAbility(param1:Entity, param2:SpecialAbilityData, param3:Boolean = false) : void
      {
         var _loc5_:Group = null;
         var _loc4_:SpecialAbilityControl = param1.get(SpecialAbilityControl) as SpecialAbilityControl;
         if(_loc4_)
         {
            _loc4_.removeSpecialByClass(param2.specialClass);
            if(param3)
            {
               _loc5_ = OwningGroup(param1.get(OwningGroup)).group;
               _loc5_.shellApi.specialAbilityManager.removeSpecialAbility(param1,param2.id);
            }
         }
      }
      
      public static function removeCharacterLevelSpecialAbilities(param1:Entity, param2:ProfileData) : void
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc3_:int = int(param2.specialAbilities.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = param2.specialAbilities[_loc4_];
            CharUtils.removeSpecialAbilityById(param1,_loc5_,false);
            _loc4_++;
         }
      }
      
      public static function triggerSpecialAbility(param1:Entity) : void
      {
         var _loc2_:SpecialAbilityControl = param1.get(SpecialAbilityControl) as SpecialAbilityControl;
         if(_loc2_)
         {
            _loc2_.trigger = true;
         }
      }
      
      public static function setScale(param1:Entity, param2:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc3_:Edge = param1.get(Edge);
         var _loc8_:Spatial = param1.get(Spatial);
         if(_loc3_ != null && _loc8_.scale != 0)
         {
            _loc4_ = _loc3_.rectangle.top / _loc8_.scale;
            _loc6_ = _loc3_.rectangle.bottom / _loc8_.scale;
            _loc5_ = _loc3_.rectangle.left / _loc8_.scale;
            _loc7_ = _loc3_.rectangle.right / _loc8_.scale;
            _loc9_ = _loc6_ * param2 - _loc3_.rectangle.bottom;
            _loc3_.rectangle.top = _loc4_ * param2;
            _loc3_.rectangle.bottom = _loc6_ * param2;
            _loc3_.rectangle.left = _loc5_ * param2;
            _loc3_.rectangle.right = _loc7_ * param2;
            _loc8_.y -= _loc9_;
         }
         _loc8_.scale = param2;
      }
      
      public static function setAlpha(param1:Entity, param2:Number) : void
      {
         var _loc3_:Display = param1.get(Display);
         _loc3_.alpha = param2;
      }
      
      public static function setDirection(param1:Entity, param2:Boolean) : void
      {
         var _loc3_:Spatial = param1.get(Spatial);
         if(_loc3_.scaleX > 0 && param2 || _loc3_.scaleX < 0 && !param2)
         {
            _loc3_.scaleX *= -1;
         }
      }
      
      public static function getEdge(param1:Entity) : Edge
      {
         var _loc2_:Edge = param1.get(Edge);
         if(!_loc2_)
         {
            _loc2_ = new Edge();
            _loc2_.unscaled.setTo(0,0,0,0);
         }
         return _loc2_;
      }
      
      public static function position(param1:Entity, param2:Number = NaN, param3:Number = NaN) : void
      {
         var _loc4_:Edge = null;
         var _loc5_:Spatial = param1.get(Spatial);
         if(!isNaN(param2))
         {
            _loc5_.x = param2;
         }
         if(!isNaN(param3))
         {
            _loc4_ = param1.get(Edge);
            if(_loc4_)
            {
               param3 -= _loc4_.rectangle.bottom;
            }
            _loc5_.y = param3;
         }
      }
      
      public static function moveToTarget(param1:Entity, param2:Number, param3:Number, param4:Boolean = false, param5:Function = null, param6:Point = null) : Destination
      {
         return CharUtils.followPath(param1,new <Point>[new Point(param2,param3)],param5,param4,false,param6);
      }
      
      public static function followPath(param1:Entity, param2:Vector.<Point>, param3:Function = null, param4:Boolean = true, param5:Boolean = false, param6:Point = null, param7:Boolean = false) : Destination
      {
         var _loc9_:Group = null;
         param1.remove(CharacterWander);
         var _loc10_:FSMControl = param1.get(FSMControl);
         if(!_loc10_)
         {
            _loc9_ = OwningGroup(param1.get(OwningGroup)).group;
            _loc10_ = CharacterGroup(_loc9_.getGroupById("characterGroup")).addFSM(param1);
            _loc10_ = param1.get(FSMControl);
         }
         _loc10_.active = true;
         var _loc8_:Destination = MotionUtils.followPath(param1,param2,param3,param4,param5,param6);
         _loc8_.motionToZero.push("x");
         _loc8_.ignorePlatformTarget = param7;
         return _loc8_;
      }
      
      public static function followEntity(param1:Entity, param2:Entity, param3:Point = null, param4:Boolean = false, param5:Boolean = true) : Destination
      {
         var _loc7_:Group = null;
         if(!param1.get(FSMControl))
         {
            _loc7_ = OwningGroup(param1.get(OwningGroup)).group;
            CharacterGroup(_loc7_.getGroupById("characterGroup")).addFSM(param1);
         }
         var _loc6_:Destination = MotionUtils.followEntity(param1,param2,param3,param4,param5);
         _loc6_.ignorePlatformTarget = false;
         return _loc6_;
      }
      
      public static function stopFollowEntity(param1:Entity) : void
      {
         param1.remove(TargetEntity);
         param1.remove(Destination);
      }
      
      public static function faceTargetEntity(param1:Entity, param2:Entity) : void
      {
         var _loc4_:Spatial = param1.get(Spatial);
         var _loc3_:Spatial = param2.get(Spatial);
         if(_loc4_.x < _loc3_.x)
         {
            setDirection(param1,true);
         }
         else
         {
            setDirection(param1,false);
         }
      }
      
      public static function lockControls(param1:Entity, param2:Boolean = true, param3:Boolean = true) : void
      {
         var _loc5_:MotionControl = param1.get(MotionControl);
         if(_loc5_)
         {
            _loc5_.lockInput = param2;
            _loc5_.moveToTarget = false;
            _loc5_.inputActive = false;
         }
         var _loc4_:TargetEntity = param1.get(TargetEntity);
         if(_loc4_)
         {
            _loc4_.active = !param3;
         }
      }
      
      public static function removeCollisions(param1:Entity) : void
      {
         param1.remove(SceneCollider);
         param1.remove(PlatformCollider);
         param1.remove(ClimbCollider);
         param1.remove(WaterCollider);
         param1.remove(HazardCollider);
         param1.remove(BitmapCollider);
         param1.remove(ZoneCollider);
         param1.remove(MotionBounds);
         param1.remove(WallCollider);
         param1.remove(BounceWireCollider);
      }
      
      public static function getFriction(param1:Entity) : Point
      {
         var _loc3_:Platform = null;
         var _loc2_:CurrentHit = param1.get(CurrentHit);
         if(_loc2_ != null)
         {
            if(_loc2_.hit != null)
            {
               _loc3_ = _loc2_.hit.get(Platform);
               if(_loc3_ != null)
               {
                  if(_loc3_.friction != null)
                  {
                     return _loc3_.friction;
                  }
               }
            }
         }
         return null;
      }
      
      public static function playImpactAudio(param1:Entity) : void
      {
         var _loc2_:HitAudio = null;
         if(param1)
         {
            _loc2_ = param1.get(HitAudio);
            if(_loc2_ != null)
            {
               _loc2_.active = true;
               _loc2_.action = "impact";
            }
         }
      }
      
      public static function poseCharacter(param1:Entity, param2:CharacterPoseData) : void
      {
         var _loc14_:Entity = null;
         var _loc13_:Entity = null;
         var _loc4_:Spatial = null;
         var _loc5_:Spatial = null;
         var _loc8_:Display = null;
         var _loc12_:DisplayObjectContainer = null;
         var _loc6_:PartPoseData = null;
         var _loc9_:DrawLimb = null;
         var _loc3_:MovieClip = null;
         param1.remove(AnimationControl);
         param1.remove(RigAnimation);
         var _loc11_:Rig = param1.get(Rig);
         var _loc10_:Entity = SkinUtils.getSkinPartEntity(param1,"eyes");
         if(DataUtils.validString(param2.mouthState))
         {
            SkinUtils.setSkinPart(param1,"mouth",param2.mouthState,false);
         }
         if(DataUtils.validString(param2.eyeState))
         {
            SkinUtils.setEyeStates(param1,param2.eyeState);
         }
         if(param2.lookTarget != null)
         {
            CharUtils.eyesFollowTarget(param1,null,param2.lookTarget);
         }
         for each(var _loc7_:String in param2.PART_ORDER)
         {
            _loc14_ = _loc11_.getJoint(_loc7_);
            _loc14_.remove(AnimationSlot);
            _loc13_ = _loc11_.getPart(_loc7_);
            _loc4_ = _loc14_.get(Spatial);
            if(_loc13_ != null)
            {
               _loc13_.remove(Sleep);
               if(_loc7_ == "item")
               {
                  _loc13_.remove(ItemMotion);
               }
               _loc5_ = _loc13_.get(Spatial);
               _loc12_ = EntityUtils.getDisplayObject(_loc13_);
            }
            _loc6_ = param2.getPart(_loc7_);
            if(!isNaN(_loc6_.x))
            {
               _loc4_.x = _loc6_.x;
               if(_loc13_ != null)
               {
                  _loc5_.x = _loc12_.x = _loc6_.x;
               }
            }
            if(!isNaN(_loc6_.y))
            {
               _loc4_.y = _loc6_.y;
               if(_loc13_ != null)
               {
                  _loc5_.y = _loc12_.y = _loc6_.y;
               }
            }
            if(_loc6_.limb)
            {
               _loc9_ = _loc13_.get(DrawLimb);
               if(!param2.container.hasOwnProperty("mlimb_" + _loc7_))
               {
                  _loc9_.pose = false;
                  continue;
               }
               _loc13_ = _loc11_.getPart(_loc7_);
               _loc8_ = _loc13_.get(Display);
               _loc9_.pose = true;
               _loc3_ = param2.container["mlimb_" + _loc7_];
               _loc8_.swapDisplayObject(_loc3_);
            }
            if(!isNaN(_loc6_.rotation))
            {
               _loc4_.rotation = _loc6_.rotation;
               if(_loc13_ != null)
               {
                  _loc5_.rotation = _loc12_.rotation = _loc6_.rotation;
               }
            }
         }
      }
   }
}

