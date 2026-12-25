package game.ui.elements
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.timeline.Timeline;
   import game.components.ui.ProgressBar;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ProgressBarCreator;
   import game.ui.popup.Popup;
   import game.util.DisplayPositionUtils;
   import game.util.EntityUtils;
   import game.util.TextUtils;
   import game.util.TimelineUtils;
   
   public class ProgressBox extends Popup
   {
      
      public static const GROUP_ID:String = "progressPopup";
      
      public static const STATE_NONE:String = "none";
      
      public static const STATE_WAITING:String = "waiting";
      
      public static const STATE_COMPLETE:String = "complete";
      
      public static const STATE_LOADING:String = "loading";
      
      private var _message:String;
      
      private var _title:String = "";
      
      private const ASSET:String = "progress_dialog_box.swf";
      
      public var createClose:Boolean = false;
      
      private var _state:String = "none";
      
      private var _completeButton:Entity;
      
      private var _buttonText:String = "Complete";
      
      private var _messageTF:TextField;
      
      private var _buttonTF:TextField;
      
      private var _waitTickerEntity:Entity;
      
      private var _progressBarEntity:Entity;
      
      private var _disableButton:Boolean = false;
      
      private const _buttonLabelFormat:TextFormat = new TextFormat("CreativeBlock BB",26,16777215);
      
      private const _statusFormat:TextFormat = new TextFormat("CreativeBlock BB",24,16777215);
      
      public function ProgressBox(param1:DisplayObjectContainer = null)
      {
         super(param1);
         super.id = "progressPopup";
      }
      
      public function setup(param1:String = "none", param2:String = "", param3:String = "", param4:Boolean = true, param5:Boolean = false, param6:String = "Complete") : void
      {
         _state = param1;
         _title = param2;
         _message = param3;
         _buttonText = param6;
         this.createClose = param5;
         super.darkenBackground = param4;
      }
      
      override public function destroy() : void
      {
         _waitTickerEntity = null;
         _progressBarEntity = null;
         _completeButton = null;
         super.destroy();
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "ui/elements/";
         super.screenAsset = "progress_dialog_box.swf";
         super.init(param1);
         super.load();
      }
      
      override public function loaded() : void
      {
         var _loc2_:MovieClip = null;
         var _loc1_:ProgressBarCreator = null;
         if(!this._isRemoved)
         {
            super.preparePopup();
            DisplayObject(super.screen).visible = false;
            _messageTF = TextUtils.convertText(super.screen.status,_statusFormat,_message);
            super.screen.title = TextUtils.refreshText(super.screen.title,"CreativeBlock BB");
            this.title = _title;
            _loc2_ = super.screen.waiting_ticker;
            _loc2_.visible = false;
            _waitTickerEntity = EntityUtils.createSpatialEntity(this,_loc2_);
            TimelineUtils.convertClip(_loc2_,this,_waitTickerEntity,null,false,8);
            _loc2_ = super.screen.complete_btn;
            _loc2_.visible = false;
            _buttonTF = TextUtils.convertText(_loc2_.base.tf,_buttonLabelFormat,_buttonText);
            _completeButton = ButtonCreator.createButtonEntity(_loc2_,this,super.handleCloseClicked);
            _loc2_ = super.screen.load_bar;
            _loc2_.visible = false;
            _loc1_ = new ProgressBarCreator();
            _progressBarEntity = _loc1_.createFromDisplay(_loc2_,this);
            _progressBarEntity.add(new Id("progressBarBig"));
            DisplayPositionUtils.centerWithinArea(super.screen,super.shellApi.viewportWidth,super.shellApi.viewportHeight);
            if(this.createClose)
            {
               loadCloseButton("topRight",10,10,false,super.screen,completeSetup);
            }
            else
            {
               completeSetup();
            }
         }
      }
      
      private function completeSetup(... rest) : void
      {
         setState(_state);
         DisplayObject(super.screen).visible = true;
         this.groupReady();
      }
      
      public function hideDarkenBG(param1:Boolean = true) : void
      {
         if(_darkBG)
         {
            _darkBG.visible = !param1;
         }
      }
      
      public function setState(param1:String, param2:Boolean = false) : void
      {
         if(param2)
         {
            _state = param1;
         }
         switch(param1)
         {
            case "none":
               showCloseButton(true);
               showProgressBar(false);
               showCompleteButton(false);
               showWaitTicker(false);
               break;
            case "waiting":
               showCloseButton(false);
               showProgressBar(false);
               showCompleteButton(false);
               showWaitTicker(true);
               break;
            case "loading":
               showCloseButton(false);
               showWaitTicker(false);
               showProgressBar(true);
               this.buttonText = "CANCEL";
               showCompleteButton(true);
               break;
            case "complete":
               showProgressBar(false);
               showWaitTicker(false);
               showCloseButton(true);
               this.buttonText = _buttonText;
               showCompleteButton(true);
         }
      }
      
      public function showCloseButton(param1:Boolean = true) : void
      {
         if(this.closeButton)
         {
            EntityUtils.visible(super.closeButton,param1,true);
         }
      }
      
      public function showCompleteButton(param1:Boolean = true) : void
      {
         if(_completeButton)
         {
            EntityUtils.visible(_completeButton,param1,true);
         }
      }
      
      public function disableButton(param1:Boolean = true) : void
      {
         var _loc3_:Interaction = null;
         var _loc2_:Display = null;
         _disableButton = param1;
         if(_completeButton)
         {
            _loc3_ = _completeButton.get(Interaction);
            _loc3_.lock = param1;
            _loc2_ = _completeButton.get(Display);
            if(param1)
            {
               _loc2_.alpha = 0.4;
            }
            else
            {
               _loc2_.alpha = 1;
            }
         }
      }
      
      public function set buttonText(param1:String) : void
      {
         _buttonText = param1;
         if(_completeButton)
         {
            _buttonTF.text = _buttonText;
         }
      }
      
      public function showWaitTicker(param1:Boolean = true) : void
      {
         if(_waitTickerEntity)
         {
            EntityUtils.visible(_waitTickerEntity,param1,true);
            Timeline(_waitTickerEntity.get(Timeline)).reset(param1);
         }
      }
      
      public function showProgressBar(param1:Boolean = true) : void
      {
         if(_progressBarEntity)
         {
            EntityUtils.visible(_progressBarEntity,param1,true);
            DisplayObject(super.screen.load_bar_overlay).visible = param1;
         }
         else
         {
            trace("ProgressBox :: showProgressBar : no _progressBarEntity");
         }
      }
      
      public function resetProgressBar() : void
      {
         var _loc1_:ProgressBar = null;
         if(_progressBarEntity)
         {
            _loc1_ = _progressBarEntity.get(ProgressBar);
            _loc1_.reset = true;
         }
      }
      
      public function set progressPercent(param1:Number) : void
      {
         var _loc2_:ProgressBar = null;
         if(_progressBarEntity)
         {
            _loc2_ = _progressBarEntity.get(ProgressBar);
            _loc2_.percent = param1;
         }
      }
      
      public function get progressPercent() : Number
      {
         var _loc1_:ProgressBar = null;
         if(_progressBarEntity)
         {
            _loc1_ = _progressBarEntity.get(ProgressBar);
            return _loc1_.percent;
         }
         return NaN;
      }
      
      public function get message() : String
      {
         return _message;
      }
      
      public function set message(param1:String) : void
      {
         _message = param1;
         if(_messageTF)
         {
            _messageTF.text = _message;
         }
      }
      
      public function set title(param1:String) : void
      {
         _title = param1;
         if(super.screen != null)
         {
            super.screen.title.htmlText = _title;
         }
      }
   }
}

