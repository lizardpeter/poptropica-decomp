package game.ui.elements
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.ui.TransitionData;
   import game.ui.photo.Photo;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TextUtils;
   import org.osflash.signals.Signal;
   
   public class DialogPicturePopup extends Popup
   {
      
      private const PREFIX:String = "ui/popups/";
      
      private const ASSET:String = "dialogPicturePopup.swf";
      
      private const SOUND:String = "ui_button_click.mp3";
      
      private const TEXT_FONT:String = "CreativeBlock BB";
      
      private const FONT_SCALE:Number = 0.55;
      
      private const MAX_FONT_SIZE:int = 24;
      
      public var photo:Photo;
      
      public var buttonClicked:Signal = new Signal(Boolean);
      
      public var photoPrepared:Signal = new Signal(DialogPicturePopup);
      
      private var _content:MovieClip;
      
      private var _display:DisplayObjectContainer;
      
      protected var _button1:Entity;
      
      protected var _button2:Entity;
      
      private var _gotoMap:Boolean;
      
      private var _twoButtons:Boolean;
      
      private var _dialogText:String;
      
      private var _button1Text:String;
      
      private var _button2Text:String;
      
      private var _photoAsset:String;
      
      private var _photoPrefix:String;
      
      protected var _confirmed:Boolean;
      
      public function DialogPicturePopup(param1:DisplayObjectContainer = null, param2:Boolean = false, param3:Boolean = false)
      {
         _gotoMap = param2;
         _twoButtons = param3;
         super(param1);
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.init(param1);
         this.transitionIn = new TransitionData();
         this.transitionIn.duration = 0.3;
         this.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight);
         this.transitionOut = this.transitionIn.duplicateSwitch();
         this.pauseParent = true;
         this.darkenBackground = true;
         this.autoOpen = false;
         this.groupPrefix = "ui/popups/";
         this.screenAsset = "dialogPicturePopup.swf";
         super.load();
      }
      
      public function configData(param1:String, param2:String) : void
      {
         _photoPrefix = param2;
         _photoAsset = param1;
      }
      
      override public function loaded() : void
      {
         super.preparePopup();
         SceneUtil.lockInput(this,false);
         _content = screen["content"];
         layout.centerUI(_content);
         var _loc1_:MovieClip = _content["confirmButton"];
         if(!_twoButtons)
         {
            _loc1_.x = _content.width / 2;
         }
         _button1 = ButtonCreator.createButtonEntity(_loc1_,this,onConfirmClicked);
         _loc1_ = _content["cancelButton"];
         if(!_twoButtons)
         {
            _content.removeChild(_loc1_);
         }
         else
         {
            _button2 = ButtonCreator.createButtonEntity(_loc1_,this,onCancelClicked);
         }
         _display = _content["display"];
         updateText(_dialogText,_button1Text,_button2Text);
         _loc1_ = _display["image"]["container"];
         photo = new Photo(_loc1_);
         photo.configData(_photoAsset,_photoPrefix);
         photo.ready.addOnce(photoReady);
         addChildGroup(photo);
      }
      
      public function photoReady(... rest) : void
      {
         photoPrepared.dispatch(this);
         if(photoPrepared.numListeners == 0)
         {
            bitmap();
         }
      }
      
      public function onCharLoaded(param1:Entity, param2:Boolean) : void
      {
         if(param2)
         {
            bitmapDisplay();
         }
      }
      
      public function bitmapDisplay() : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(5,1,bitmap)).countByUpdate = true;
      }
      
      private function bitmap() : void
      {
         super.convertToBitmapSprite(_display);
         open(groupReady);
      }
      
      public function updateText(param1:String = null, param2:String = null, param3:String = null) : void
      {
         var _loc4_:TextField = null;
         if(param1 != null)
         {
            _dialogText = param1;
            if(_content != null)
            {
               _loc4_ = TextField(_display["tf"]);
               formatText(_loc4_,_dialogText,2);
            }
         }
         if(param2 != null)
         {
            _button1Text = param2;
            if(_button1 != null)
            {
               _loc4_ = TextField(EntityUtils.getDisplayObject(_button1)["buttonText"]);
               formatText(_loc4_,_button1Text);
            }
         }
         if(_twoButtons && param3 != null)
         {
            _button2Text = param3;
            if(_button2 != null)
            {
               _loc4_ = TextField(EntityUtils.getDisplayObject(_button2)["buttonText"]);
               formatText(_loc4_,_button2Text);
            }
         }
      }
      
      private function formatText(param1:TextField, param2:String, param3:int = 1) : void
      {
         param1 = TextUtils.refreshText(param1,"CreativeBlock BB");
         var _loc4_:TextFormat = new TextFormat("CreativeBlock BB",24,16777215);
         var _loc5_:Number = param1.width * param3 / (param2.length * 0.55);
         _loc4_.size = Math.min(24,_loc5_);
         param1.setTextFormat(_loc4_);
         param1.defaultTextFormat = _loc4_;
         param1.text = param2;
      }
      
      public function onCancelClicked(param1:Entity) : void
      {
         pressButton(false);
      }
      
      public function onConfirmClicked(param1:Entity) : void
      {
         pressButton(true);
      }
      
      private function pressButton(param1:Boolean) : void
      {
         _confirmed = param1;
         close(false,transitionComplete);
         buttonClicked.dispatch(param1);
         AudioUtils.play(parent,"effects/" + "ui_button_click.mp3");
      }
      
      public function transitionComplete() : void
      {
         if(_gotoMap && _confirmed)
         {
            shellApi.loadScene(shellApi.sceneManager.gameData.mapClass);
         }
         else
         {
            shellApi.defaultCursor = "navigationArrow";
         }
         remove();
      }
   }
}

