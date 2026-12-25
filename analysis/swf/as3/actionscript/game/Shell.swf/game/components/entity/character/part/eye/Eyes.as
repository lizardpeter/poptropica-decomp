package game.components.entity.character.part.eye
{
   import ash.core.Component;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.data.character.part.eye.EyeBallData;
   import game.util.DataUtils;
   
   public class Eyes extends Component
   {
      
      public var _state:String = "";
      
      public var locked:Boolean = false;
      
      public var previousState:String;
      
      public var permanentState:String;
      
      public var _stateInvalidate:Boolean;
      
      public var requiresUpdate:Boolean;
      
      public var blinkIndex:int;
      
      public var isBlinking:Boolean = false;
      
      public var targetDisplay:DisplayObject;
      
      public var _pupilInvalidate:Boolean;
      
      public var pupilAngle:Number;
      
      public var previousPupilState:*;
      
      public var pupilRadiusPercent:Number = 1;
      
      private var _pupilState:*;
      
      private var _pupilsFollow:Boolean;
      
      private var _pupilsManual:Boolean;
      
      public var _lashInvalidate:Boolean;
      
      public var _lashState:String;
      
      public var _hasLashes:Boolean;
      
      public var isLashFollow:Boolean;
      
      public var isLidFollow:Boolean;
      
      public var lidPercent:Number;
      
      public var _lidLineInvalidate:Boolean;
      
      public var _lidLineState:String;
      
      public var _lidFillInvalidate:Boolean;
      
      public var _lidFillState:String;
      
      public var canBlink:Boolean;
      
      public var blinkSequence:Vector.<Number> = new <Number>[75,100,100,100,80];
      
      public var blinkChance:int = 500;
      
      private var _outline:MovieClip;
      
      private var _lids:MovieClip;
      
      private var _lidLine:MovieClip;
      
      private var _lidFill:MovieClip;
      
      private var _lidFillLine:MovieClip;
      
      private var _lashes:MovieClip;
      
      private var _eye1:EyeBallData;
      
      private var _eye2:EyeBallData;
      
      public function Eyes()
      {
         super();
      }
      
      public function get state() : String
      {
         return _state;
      }
      
      public function set state(param1:String) : void
      {
         if(!locked)
         {
            if(_state != param1 || _pupilsManual)
            {
               _state = param1;
               _stateInvalidate = true;
            }
         }
      }
      
      public function previousStore() : void
      {
         if(!DataUtils.validString(previousState))
         {
            if(!DataUtils.validString(_state))
            {
               _state = permanentState;
            }
            previousState = _state;
         }
         if(!DataUtils.validString(previousPupilState))
         {
            previousPupilState = _pupilsManual ? _pupilState : "";
         }
      }
      
      public function previousApply() : void
      {
         this.state = previousState;
         previousState = null;
         if(DataUtils.validString(previousPupilState))
         {
            this.pupilState = previousPupilState;
            previousPupilState = null;
         }
      }
      
      public function get pupilState() : *
      {
         return _pupilState;
      }
      
      public function set pupilState(param1:*) : void
      {
         if(!locked)
         {
            _pupilState = param1;
            _pupilInvalidate = true;
         }
      }
      
      public function get pupilsFollow() : Boolean
      {
         return _pupilsFollow;
      }
      
      public function set pupilsFollow(param1:Boolean) : void
      {
         _pupilsFollow = param1;
         if(_pupilsFollow)
         {
            _pupilsManual = false;
         }
      }
      
      public function get pupilsManual() : Boolean
      {
         return _pupilsManual;
      }
      
      public function set pupilsManual(param1:Boolean) : void
      {
         _pupilsManual = param1;
         if(_pupilsManual)
         {
            _pupilsFollow = false;
         }
      }
      
      public function get lashState() : String
      {
         return _lashState;
      }
      
      public function set lashState(param1:String) : void
      {
         if(hasLashes)
         {
            if(param1 != _lashState)
            {
               _lashState = param1;
               if(param1 == "off")
               {
                  _lashes.visible = false;
                  _lashes.stop();
                  _lashInvalidate = false;
               }
               else
               {
                  _lashInvalidate = true;
               }
            }
         }
      }
      
      public function get hasLashes() : Boolean
      {
         return _hasLashes;
      }
      
      public function set hasLashes(param1:Boolean) : void
      {
         _hasLashes = param1;
         if(_lashes)
         {
            _lashes.visible = param1;
         }
      }
      
      public function get lidLineState() : String
      {
         return _lidLineState;
      }
      
      public function set lidLineState(param1:String) : void
      {
         if(param1 != _lidLineState)
         {
            _lidLineState = param1;
            if(param1 == "off")
            {
               _lidLine.visible = false;
               _lidLine.stop();
               _lidLineInvalidate = false;
            }
            else
            {
               _lidLineInvalidate = true;
            }
         }
         else if(param1 != "off")
         {
            if(!_lidLine.visible)
            {
               _lidLine.visible = true;
            }
         }
      }
      
      public function get lidFillState() : String
      {
         return _lidFillState;
      }
      
      public function set lidFillState(param1:String) : void
      {
         if(param1 != _lidFillState)
         {
            _lidFillState = param1;
            if(param1 == "off")
            {
               _lids.visible = false;
               _lidFillInvalidate = false;
            }
            else
            {
               _lidFillInvalidate = true;
            }
         }
      }
      
      public function get outline() : MovieClip
      {
         return _outline;
      }
      
      public function get lids() : MovieClip
      {
         return _lids;
      }
      
      public function get lidLine() : MovieClip
      {
         return _lidLine;
      }
      
      public function get lidFill() : MovieClip
      {
         return _lidFill;
      }
      
      public function get lidFillLine() : MovieClip
      {
         return _lidFillLine;
      }
      
      public function get lashes() : MovieClip
      {
         return _lashes;
      }
      
      public function get eye1() : EyeBallData
      {
         return _eye1;
      }
      
      public function get eye2() : EyeBallData
      {
         return _eye2;
      }
      
      public function applyDisplay(param1:DisplayObjectContainer) : void
      {
         var _loc2_:MovieClip = null;
         if(param1)
         {
            _loc2_ = MovieClip(param1).getChildAt(0) as MovieClip;
            if(_loc2_)
            {
               _outline = MovieClip(_loc2_.outline);
               _lids = MovieClip(_loc2_.lids);
               _lidFill = MovieClip(_lids.lidFill);
               _lidFillLine = MovieClip(_lids.lidLine);
               _lidLine = MovieClip(_loc2_.lidLineStatic);
               _lashes = MovieClip(_loc2_.lashes);
               _lidFill.gotoAndStop("standard");
               _lidFillLine.gotoAndStop("standard");
               _lidLine.stop();
               _lidLine.visible = false;
               _lashes.gotoAndStop("standard");
               _eye1 = new EyeBallData(MovieClip(_loc2_.eye1));
               _eye2 = new EyeBallData(MovieClip(_loc2_.eye2));
               requiresUpdate = true;
            }
         }
      }
   }
}

