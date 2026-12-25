package game.creators.ui
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.components.SpatialOffset;
   import engine.creators.InteractionCreator;
   import engine.data.AudioWrapper;
   import engine.util.Command;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.motion.FollowTarget;
   import game.components.ui.ToolTipActive;
   import game.components.ui.WordBalloon;
   import game.data.scene.characterDialog.DialogData;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.TextUtils;
   import org.osflash.signals.Signal;
   
   public class WordBalloonCreator
   {
      
      private static const DIALOG_MIN_TIME:Number = 1;
      
      private static const DIALOG_TIME_MULTIPLIER:Number = 0.05;
      
      private const BASE_TEXT_MARGIN:int = 14;
      
      public function WordBalloonCreator()
      {
         super();
      }
      
      public static function getDialogTime(param1:String, param2:Number = NaN) : Number
      {
         if(isNaN(param2))
         {
            param2 = 2;
         }
         return 1 + param2 * 0.05 * param1.length;
      }
      
      public function createEntity(param1:MovieClip, param2:Entity, param3:DialogData, param4:Point = null, param5:Entity = null, param6:DialogData = null, param7:Number = NaN, param8:Boolean = false, param9:Rectangle = null) : Entity
      {
         var _loc19_:Spatial = null;
         var _loc13_:Point = null;
         var _loc20_:ToolTipActive = null;
         var _loc16_:Audio = null;
         var _loc11_:AudioWrapper = null;
         var _loc10_:Number = NaN;
         if(isNaN(param7))
         {
            param7 = 2;
         }
         var _loc25_:Entity = new Entity();
         var _loc22_:Display = new Display(param1);
         _loc25_.add(_loc22_);
         var _loc14_:Dialog = param2.get(Dialog);
         _loc19_ = param2.get(Spatial);
         var _loc15_:SpatialOffset = new SpatialOffset();
         _loc25_.add(_loc15_);
         _loc22_ = param2.get(Display);
         if(_loc22_)
         {
            _loc13_ = DisplayUtils.localToLocal(_loc22_.container,param1.parent);
            _loc15_.x = _loc13_.x;
            _loc15_.y = _loc13_.y;
         }
         var _loc17_:Spatial = new Spatial(_loc19_.x,_loc19_.y);
         _loc17_.scaleX = _loc17_.scaleY = 0;
         _loc25_.add(_loc17_);
         if(param4 != null)
         {
            _loc15_.x += param4.x;
            _loc15_.y += param4.y;
         }
         _loc25_.add(new Sleep(false,true));
         EntityUtils.addParentChild(_loc25_,param2);
         var _loc12_:WordBalloon = new WordBalloon();
         _loc12_.cameraLimits = param9;
         _loc12_.removed = new Signal();
         _loc12_.dialogData = param3;
         if(param8)
         {
            InteractionCreator.addToEntity(_loc25_,["down","over","out","up"]);
            if(param6)
            {
               _loc12_.answer = param6;
               _loc12_.answerTarget = param5;
               _loc12_.speak = false;
               if(AppConfig.platformType == "desktop")
               {
                  ToolTipCreator.addUIRollover(_loc25_,"click");
                  _loc20_ = _loc25_.get(ToolTipActive);
                  _loc20_.useParentDisplayForHitTest = false;
               }
            }
         }
         else if(param3.dialog)
         {
            if(param3.audioUrl)
            {
               _loc16_ = param2.get(Audio);
               if(!_loc16_.isPlaying("speech/" + param3.audioUrl))
               {
                  _loc11_ = _loc16_.play("speech/" + param3.audioUrl);
                  _loc11_.complete.addOnce(Command.create(audioDone,_loc12_));
                  _loc12_.lifespan = 100000000;
               }
            }
            else
            {
               _loc12_.lifespan = 1 + param7 * 0.05 * param3.dialog.length;
            }
            _loc12_.speak = true;
         }
         _loc25_.add(_loc12_);
         var _loc24_:FollowTarget = new FollowTarget();
         _loc24_.target = _loc19_;
         _loc24_.rate = 0.2;
         _loc25_.add(_loc24_);
         var _loc23_:TextField = param1["tf"] as TextField;
         _loc23_ = TextUtils.refreshText(_loc23_);
         _loc23_.mouseEnabled = false;
         _loc23_.autoSize = "center";
         if(param3.dialog)
         {
            _loc23_.htmlText = TextUtils.formatAsBlock(param3.dialog);
         }
         _loc23_.width = _loc23_.textWidth + 10;
         if(param3.textStyleData != null)
         {
            TextUtils.applyStyle(param3.textStyleData,_loc23_);
         }
         var _loc21_:Number = 14 + _loc23_.width / 50;
         if(AppConfig.platformType == "mobile")
         {
            _loc23_.scaleX = _loc23_.scaleY = 2;
         }
         param1.bg.height = _loc23_.textHeight * _loc23_.scaleX + _loc21_ * 1.75;
         param1.bg.width = _loc23_.textWidth * _loc23_.scaleY + _loc21_ * 2;
         var _loc18_:Rectangle = param1.bg.getBounds(param1);
         _loc23_.x = -_loc23_.width / 2;
         _loc23_.y = _loc18_.top + _loc21_ * 0.78;
         if(!param6)
         {
            _loc10_ = 1;
            if(Spatial(param2.get(Spatial)).scaleX < 0)
            {
               _loc10_ = -1;
            }
            param1.line.scaleX = _loc10_;
         }
         if(param3.triggerEvent && param3.triggerEvent.triggerFirst)
         {
         }
         return _loc25_;
      }
      
      private function audioDone(param1:WordBalloon) : void
      {
         param1.lifespan = 0;
      }
   }
}

