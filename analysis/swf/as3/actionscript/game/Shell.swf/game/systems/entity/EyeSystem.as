package game.systems.entity
{
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.character.part.eye.Eyes;
   import game.data.StateData;
   import game.data.character.part.eye.EyeBallData;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.EyeNode;
   import game.systems.GameSystem;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.GeomUtils;
   
   public class EyeSystem extends GameSystem
   {
      
      public static const OFF:String = "off";
      
      public static const STANDARD:String = "standard";
      
      public static const STILL:String = "_still";
      
      public static const ANGRY:String = "angry";
      
      public static const MEAN:String = "mean";
      
      public static const MEAN_STILL:String = "mean_still";
      
      public static const BLINK:String = "blink";
      
      public static const CASUAL:String = "casual";
      
      public static const CASUAL_STILL:String = "casual_still";
      
      public static const CLOSED:String = "closed";
      
      public static const CRY:String = "cry";
      
      public static const DUMMY:String = "dummy";
      
      public static const LAUGH:String = "laugh";
      
      public static const OPEN:String = "open";
      
      public static const OPEN_CASUAL:String = "open_casual";
      
      public static const SQUINT:String = "squint";
      
      public static const MANUAL:String = "manual_on";
      
      public static const TALK:String = "talk";
      
      public static const OPEN_MANUAL:String = "open_manual";
      
      public static const CASUAL_MANUAL:String = "casual_manual";
      
      public static const UP:String = "up";
      
      public static const BACK:String = "back";
      
      public static const DOWN:String = "down";
      
      public static const FRONT:String = "front";
      
      public static const CENTER:String = "center";
      
      private const LID_OFFSET:int = 25;
      
      private const LID_MEAN:String = "mean";
      
      private const LID_LAUGH:String = "laugh";
      
      private const LID_ANGRY:String = "angry";
      
      private const LID_CLOSED:String = "closed";
      
      private const _lidRotationMaxUp:int = -11;
      
      private const _lidRotationMaxDown:int = 6;
      
      private const LASHES_BLINK:String = "blink";
      
      private const LASHES_CRY:String = "cry";
      
      private const LASHES_MID:String = "mid";
      
      public function EyeSystem()
      {
         super(EyeNode,updateNode,nodeAddedFunction);
         super._defaultPriority = 92;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
         super.linkedUpdate = "animation";
         super.nodeAddedFunction = ESNodeAddedFunction;
      }
      
      private function ESNodeAddedFunction(param1:EyeNode) : void
      {
         param1.eyes.applyDisplay(param1.display.displayObject);
         updateEyeState(param1);
         var _loc2_:StateData = param1.state.getState("gender");
         param1.eyes.hasLashes = _loc2_.value == "female";
      }
      
      private function updateNode(param1:EyeNode, param2:Number) : void
      {
         var _loc3_:StateData = null;
         var _loc4_:StateData = null;
         var _loc5_:Eyes = param1.eyes;
         if(param1.state.hasChanged)
         {
            _loc3_ = param1.state.getState("gender");
            _loc5_.hasLashes = _loc3_.value == "female";
            _loc4_ = param1.state.getState("eyeState");
            if(_loc4_.invalidate)
            {
               _loc5_.state = _loc4_.value;
               _loc5_._stateInvalidate = true;
            }
         }
         updateEyeState(param1);
         if(_loc5_.state == "blink" || checkForBlink(param1,_loc5_))
         {
            updateBlink(param1,_loc5_);
         }
         if(_loc5_.lidPercent < 100)
         {
            updatePupilPosition(param1,_loc5_);
         }
         if(_loc5_.requiresUpdate)
         {
            updateLidLashStates(_loc5_);
            updateLid(_loc5_);
            _loc5_.requiresUpdate = false;
         }
      }
      
      private function updateEyeState(param1:EyeNode) : void
      {
         var _loc2_:Eyes = param1.eyes;
         if(_loc2_._stateInvalidate)
         {
            setEyeState(param1,_loc2_.state);
         }
         if(_loc2_._pupilInvalidate)
         {
            applyPupilState(param1);
         }
      }
      
      private function setEyeState(param1:EyeNode, param2:String) : void
      {
         var _loc3_:Eyes = null;
         if(DataUtils.validString(param2))
         {
            _loc3_ = param1.eyes;
            _loc3_.pupilRadiusPercent = 1;
            _loc3_.pupilsManual = false;
            switch(param2)
            {
               case "squint":
                  _loc3_.lidLineState = "off";
                  _loc3_.lashState = "standard";
                  _loc3_.lidFillState = "standard";
                  _loc3_.lidPercent = 48.3;
                  _loc3_.pupilsFollow = true;
                  _loc3_.isLidFollow = true;
                  _loc3_.isLashFollow = true;
                  _loc3_.canBlink = true;
                  break;
               case "squint_still":
                  _loc3_.lidLineState = "off";
                  _loc3_.lashState = "standard";
                  _loc3_.lidFillState = "standard";
                  _loc3_.lidPercent = 48.3;
                  _loc3_.pupilsFollow = false;
                  _loc3_.isLidFollow = true;
                  _loc3_.isLashFollow = true;
                  _loc3_.canBlink = false;
                  _loc3_.pupilState = "center";
                  break;
               case "open":
                  _loc3_.lidLineState = "off";
                  _loc3_.lashState = "standard";
                  _loc3_.lidFillState = "off";
                  _loc3_.lidPercent = 0;
                  _loc3_.pupilsFollow = true;
                  _loc3_.isLidFollow = false;
                  _loc3_.isLashFollow = false;
                  _loc3_.canBlink = true;
                  break;
               case "open_casual":
                  _loc3_.lidLineState = "off";
                  _loc3_.lashState = "standard";
                  _loc3_.lidFillState = "off";
                  _loc3_.lidPercent = 0;
                  _loc3_.pupilsFollow = false;
                  _loc3_.isLidFollow = false;
                  _loc3_.isLashFollow = false;
                  _loc3_.canBlink = true;
                  _loc3_.pupilState = "front";
                  break;
               case "open_still":
                  _loc3_.lidLineState = "off";
                  _loc3_.lashState = "standard";
                  _loc3_.lidFillState = "off";
                  _loc3_.lidPercent = 0;
                  _loc3_.pupilsFollow = false;
                  _loc3_.isLidFollow = false;
                  _loc3_.isLashFollow = false;
                  _loc3_.canBlink = false;
                  _loc3_.pupilState = "center";
                  break;
               case "casual":
                  _loc3_.lidLineState = "off";
                  _loc3_.lashState = "standard";
                  _loc3_.lidFillState = "standard";
                  _loc3_.lidPercent = 31.4;
                  _loc3_.pupilsFollow = false;
                  _loc3_.isLidFollow = true;
                  _loc3_.isLashFollow = true;
                  _loc3_.canBlink = true;
                  _loc3_.pupilState = "front";
                  break;
               case "casual_still":
                  _loc3_.lidLineState = "off";
                  _loc3_.lashState = "standard";
                  _loc3_.lidFillState = "standard";
                  _loc3_.lidPercent = 31.4;
                  _loc3_.pupilsFollow = false;
                  _loc3_.isLidFollow = true;
                  _loc3_.isLashFollow = true;
                  _loc3_.canBlink = false;
                  _loc3_.pupilState = "front";
                  break;
               case "blink":
                  _loc3_.lidLineState = "off";
                  _loc3_.lashState = "blink";
                  _loc3_.lidFillState = "standard";
                  _loc3_.pupilsFollow = false;
                  _loc3_.isLidFollow = true;
                  _loc3_.isLashFollow = false;
                  _loc3_.canBlink = false;
                  _loc3_.blinkIndex = 0;
                  break;
               case "laugh":
                  _loc3_.lidLineState = "laugh";
                  _loc3_.lashState = "off";
                  _loc3_.lidFillState = "standard";
                  _loc3_.lidPercent = 100;
                  _loc3_.pupilsFollow = false;
                  _loc3_.isLidFollow = false;
                  _loc3_.isLashFollow = false;
                  _loc3_.canBlink = false;
                  break;
               case "cry":
                  _loc3_.lidLineState = "off";
                  _loc3_.lashState = "cry";
                  _loc3_.lidFillState = "standard";
                  _loc3_.lidPercent = 100;
                  _loc3_.pupilsFollow = false;
                  _loc3_.isLidFollow = false;
                  _loc3_.isLashFollow = false;
                  _loc3_.canBlink = false;
                  break;
               case "angry":
                  _loc3_.lidLineState = "angry";
                  _loc3_.lashState = "off";
                  _loc3_.lidFillState = "standard";
                  _loc3_.lidPercent = 100;
                  _loc3_.pupilsFollow = false;
                  _loc3_.isLidFollow = false;
                  _loc3_.isLashFollow = false;
                  _loc3_.canBlink = false;
                  break;
               case "closed":
                  _loc3_.lidLineState = "off";
                  _loc3_.lashState = "mid";
                  _loc3_.lidFillState = "standard";
                  _loc3_.lidPercent = 100;
                  _loc3_.pupilsFollow = false;
                  _loc3_.isLidFollow = false;
                  _loc3_.isLashFollow = false;
                  _loc3_.canBlink = false;
                  break;
               case "mean":
                  _loc3_.lidLineState = "off";
                  _loc3_.lashState = "standard";
                  _loc3_.lidFillState = "mean";
                  _loc3_.lidPercent = 31.4;
                  _loc3_.pupilsFollow = true;
                  _loc3_.isLidFollow = true;
                  _loc3_.isLashFollow = true;
                  _loc3_.canBlink = true;
                  break;
               case "mean_still":
                  _loc3_.lidLineState = "off";
                  _loc3_.lashState = "standard";
                  _loc3_.lidFillState = "mean";
                  _loc3_.lidPercent = 31.4;
                  _loc3_.pupilsFollow = false;
                  _loc3_.isLidFollow = true;
                  _loc3_.isLashFollow = true;
                  _loc3_.canBlink = false;
                  break;
               case "open_manual":
                  _loc3_.lidLineState = "off";
                  _loc3_.lashState = "standard";
                  _loc3_.lidFillState = "off";
                  _loc3_.lidPercent = 0;
                  _loc3_.pupilsFollow = false;
                  _loc3_.isLidFollow = false;
                  _loc3_.isLashFollow = false;
                  _loc3_.canBlink = false;
                  break;
               case "casual_manual":
                  _loc3_.lidLineState = "off";
                  _loc3_.lashState = "standard";
                  _loc3_.lidFillState = "standard";
                  _loc3_.lidPercent = 31.4;
                  _loc3_.pupilsFollow = false;
                  _loc3_.isLidFollow = true;
                  _loc3_.isLashFollow = true;
                  _loc3_.canBlink = false;
                  break;
               case "talk":
                  if(_loc3_.permanentState == "open")
                  {
                     _loc3_.lidFillState = "off";
                     _loc3_.lidPercent = 0;
                     _loc3_.isLidFollow = false;
                     _loc3_.isLashFollow = false;
                  }
                  else if(_loc3_.permanentState == "squint")
                  {
                     _loc3_.lidFillState = "standard";
                     _loc3_.lidPercent = 30;
                     _loc3_.isLidFollow = true;
                     _loc3_.isLashFollow = true;
                  }
                  _loc3_.lidLineState = "off";
                  _loc3_.lashState = "standard";
                  _loc3_.pupilsFollow = false;
                  _loc3_.canBlink = false;
                  _loc3_.pupilState = "front";
                  break;
               default:
                  _loc3_.requiresUpdate = false;
                  return;
            }
            _loc3_._stateInvalidate = false;
            _loc3_.requiresUpdate = true;
         }
      }
      
      private function updateLid(param1:Eyes) : void
      {
         var _loc5_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc6_:MovieClip = param1.lids;
         var _loc4_:MovieClip = param1.lidLine;
         var _loc2_:MovieClip = param1.lashes;
         if(param1.lidPercent == 0)
         {
            _loc6_.visible = false;
            _loc4_.visible = false;
            if(_loc2_.visible)
            {
               _loc2_.y = 0;
               _loc2_.rotation = 0;
            }
         }
         else if(param1.lidPercent == 100)
         {
            _loc5_ = param1.eye1.eyeball.y + param1.eye1.eyeball.height;
            _loc6_.visible = true;
            _loc6_.rotation = 0;
            _loc6_.y = _loc5_ - 25;
            if(_loc4_.visible)
            {
               if(param1.isLidFollow)
               {
                  _loc4_.visible = false;
               }
            }
            if(_loc2_.visible)
            {
               _loc2_.rotation = 0;
               _loc2_.y = 0;
            }
         }
         else
         {
            _loc5_ = param1.eye1.eyeball.y + param1.eye1.eyeball.height * param1.lidPercent / 100;
            _loc3_ = 0;
            if(param1.pupilsFollow)
            {
               _loc3_ = getRotation(param1);
            }
            if(_loc6_.visible)
            {
               _loc6_.y = _loc5_ - 25;
               _loc6_.rotation = _loc3_;
            }
            if(_loc2_.visible)
            {
               _loc2_.y = _loc5_ - 25;
               _loc2_.rotation = _loc3_;
            }
         }
      }
      
      private function getRotation(param1:Eyes) : Number
      {
         var _loc2_:Number = 0;
         if(param1.lidPercent < 50)
         {
            _loc2_ = (50 - param1.lidPercent) / 50 * -11;
         }
         else if(param1.lidPercent > 50)
         {
            _loc2_ = (param1.lidPercent - 50) / 50 * 6;
         }
         return _loc2_;
      }
      
      private function updateLidLashStates(param1:Eyes) : void
      {
         if(param1._lashInvalidate)
         {
            param1.lashes.visible = true;
            param1.lashes.gotoAndStop(param1.lashState);
            param1._lashInvalidate = false;
         }
         if(param1._lidLineInvalidate)
         {
            param1.lidLine.visible = true;
            param1.lidLine.gotoAndStop(param1.lidLineState);
            param1._lidLineInvalidate = false;
         }
         if(param1._lidFillInvalidate)
         {
            param1.lids.visible = true;
            param1.lidFill.gotoAndStop(param1.lidFillState);
            param1.lidFillLine.gotoAndStop(param1.lidFillState);
            param1._lidFillInvalidate = false;
         }
      }
      
      private function applyPupilState(param1:EyeNode) : void
      {
         var _loc3_:Eyes = param1.eyes;
         var _loc4_:*;
         var _loc2_:Number = _loc4_ = _loc3_.pupilState;
         if(isNaN(_loc2_))
         {
            setPupilByState(_loc3_,String(_loc4_));
         }
         else
         {
            _loc3_.pupilAngle = _loc2_;
         }
      }
      
      private function setPupilByState(param1:Eyes, param2:String) : void
      {
         switch(param2)
         {
            case "up":
               param1.pupilAngle = 90;
               param1.pupilRadiusPercent = 1;
               break;
            case "down":
               param1.pupilAngle = 270;
               param1.pupilRadiusPercent = 1;
               break;
            case "front":
               param1.pupilAngle = 360;
               param1.pupilRadiusPercent = 1;
               break;
            case "back":
               param1.pupilAngle = 180;
               param1.pupilRadiusPercent = 1;
               break;
            case "center":
               param1.pupilAngle = 360;
               param1.pupilRadiusPercent = 0;
               break;
            default:
               trace("Error :: EyeSystem :: " + param2 + " is not a valid state.");
         }
      }
      
      private function updatePupilPosition(param1:EyeNode, param2:Eyes) : void
      {
         var _loc7_:Number = NaN;
         var _loc3_:EyeBallData = null;
         var _loc5_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:Point = null;
         if(param2._pupilInvalidate)
         {
            _loc7_ = GeomUtils.degreeToRadian(param2.pupilAngle);
            positionPupil(param2,param2.eye1,_loc7_);
            positionPupil(param2,param2.eye2,_loc7_);
            param2.lidPercent = getLidPercent(param2);
            param2.pupilsManual = true;
            param2._pupilInvalidate = false;
            param2.requiresUpdate = true;
         }
         else if(param2.pupilsFollow)
         {
            _loc3_ = param2.eye2;
            if(param2.targetDisplay)
            {
               _loc6_ = DisplayUtils.localToLocal(param2.targetDisplay,_loc3_.eyeball);
               _loc5_ = _loc6_.x;
               _loc4_ = _loc6_.y;
            }
            else
            {
               _loc5_ = _loc3_.eyeball.mouseX;
               _loc4_ = _loc3_.eyeball.mouseY;
            }
            positionPupil(param2,_loc3_,GeomUtils.radiansBetween(_loc5_,_loc4_,_loc3_.eyeball.x,_loc3_.eyeball.y));
            _loc3_ = param2.eye1;
            if(param2.targetDisplay)
            {
               _loc6_ = DisplayUtils.localToLocal(param2.targetDisplay,_loc3_.eyeball);
               _loc5_ = _loc6_.x;
               _loc4_ = _loc6_.y;
            }
            else
            {
               _loc5_ = _loc3_.eyeball.mouseX;
               _loc4_ = _loc3_.eyeball.mouseY;
            }
            positionPupil(param2,_loc3_,GeomUtils.radiansBetween(_loc5_,_loc4_,_loc3_.eyeball.x,_loc3_.eyeball.y));
            param2.lidPercent = getLidPercent(param2);
            param2.requiresUpdate = true;
         }
      }
      
      private function getLidPercent(param1:Eyes) : Number
      {
         var _loc2_:EyeBallData = param1.eye2;
         return (_loc2_.eyeball.height / 2 + _loc2_.pupil.y - _loc2_.pupil.height / 2) / _loc2_.eyeball.height * 100;
      }
      
      private function positionPupil(param1:Eyes, param2:EyeBallData, param3:Number) : void
      {
         param2.pupil.x = param2.pupilCenter.x + Math.cos(param3) * -(param2.pupilRange * param1.pupilRadiusPercent);
         param2.pupil.y = param2.pupilCenter.y + Math.sin(param3) * -(param2.pupilRange * param1.pupilRadiusPercent);
      }
      
      private function checkForBlink(param1:EyeNode, param2:Eyes) : Boolean
      {
         if(Math.random() * param2.blinkChance <= 1 && param2.canBlink)
         {
            param2.previousStore();
            param2.state = "blink";
            setEyeState(param1,"blink");
            return true;
         }
         return false;
      }
      
      private function updateBlink(param1:EyeNode, param2:Eyes) : void
      {
         if(param2.blinkIndex < param2.blinkSequence.length)
         {
            param2.lidPercent = param2.blinkSequence[param2.blinkIndex];
            if(param2.lidPercent > 80)
            {
               if(param2.lashState == "blink")
               {
                  param2.lashState = "cry";
               }
            }
            else if(param2.lashState = "cry")
            {
               param2.lashState = "mid";
            }
            param2.blinkIndex++;
            param2.requiresUpdate = true;
         }
         else
         {
            param2.previousApply();
            updateEyeState(param1);
         }
      }
   }
}

