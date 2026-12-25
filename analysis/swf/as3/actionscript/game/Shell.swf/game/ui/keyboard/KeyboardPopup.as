package game.ui.keyboard
{
   import ash.core.Entity;
   import com.greensock.easing.Bounce;
   import com.greensock.easing.Strong;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextFormat;
   import game.components.ui.Button;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.KeyboardCreator;
   import game.data.ui.ButtonData;
   import game.data.ui.TransitionData;
   import game.ui.popup.Popup;
   import org.osflash.signals.Signal;
   
   public class KeyboardPopup extends Popup
   {
      
      public const CLOSED_KEYBOARD:String = "closed_keyboard";
      
      public var keyInput:Signal = new Signal();
      
      private var _buffer:Number;
      
      public var bufferRatio:Number = 0.1;
      
      public var startY:Number = 0;
      
      public var textFormat:TextFormat = new TextFormat("CreativeBlock BB",24,16777215);
      
      public var keyboardType:String = "numeric_text";
      
      public function KeyboardPopup(param1:DisplayObjectContainer = null)
      {
         super(param1);
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.init(param1);
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles(new Array("keyboard.swf"),false,true,loaded);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("keyboard.swf",true) as MovieClip;
         this.fitToDimensions(super.screen);
         this.createBitmap(this.screen.content.bg);
         createKeys(super.screen);
         super.createCloseButton(super.screen.content.closeButton.button,true);
         super.loaded();
      }
      
      public function setTransitions(param1:Boolean = true, param2:int = 40) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:TransitionData = null;
         if(screen != null && shellApi != null)
         {
            _loc5_ = shellApi.viewportWidth / 2 - MovieClip(screen).width / 2 / MovieClip(screen).scaleX;
            _loc3_ = shellApi.viewportHeight - (MovieClip(screen).height - param2) / MovieClip(screen).scaleY;
            _loc4_ = new TransitionData();
            _loc4_.init(_loc5_,shellApi.viewportHeight,_loc5_,_loc3_,Bounce.easeOut);
            this.transitionIn = _loc4_;
            this.transitionOut = _loc4_.duplicateSwitch(Strong.easeOut);
            if(param1)
            {
               super.open();
            }
         }
         trace("KeyboardPopup :: WARNING :: setTransitions :: calling too early, must be called after loaded");
      }
      
      private function createKeys(param1:DisplayObjectContainer) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:* = null;
         var _loc5_:ButtonData = null;
         var _loc2_:Vector.<Vector.<ButtonData>> = KeyboardCreator.getLayout(keyboardType);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_[_loc3_].length)
            {
               _loc5_ = _loc2_[_loc3_][_loc4_];
               _loc5_.row = _loc3_;
               _loc5_.column = _loc4_;
               super.loadFile("key.swf",onKeyAssetLoaded,_loc5_,_loc2_[_loc3_].length);
               _loc4_++;
            }
            _loc3_++;
         }
      }
      
      public function onKeyAssetLoaded(param1:DisplayObjectContainer, param2:ButtonData, param3:int) : void
      {
         var _loc8_:DisplayObjectContainer = null;
         if(!_buffer)
         {
            _buffer = param1.width * bufferRatio;
         }
         var _loc7_:int = -((param1.width + _buffer) * param3) * 0.5 + param1.width * 0.5;
         var _loc5_:int = _loc7_ + (param1.width + _buffer) * param2.column;
         var _loc6_:int = startY + (param1.height + _buffer) * param2.row + param1.height * 0.5;
         param1.scaleX *= param2.unitWidth;
         param1.scaleY *= param2.unitHeight;
         var _loc9_:MovieClip = MovieClip(param1).content;
         _loc9_.x = _loc5_;
         _loc9_.y = _loc6_;
         if(param2.labelText != "")
         {
            _loc8_ = _loc9_.labelContainer;
            if(!_loc8_)
            {
               _loc8_ = _loc9_;
            }
            ButtonCreator.addLabel(_loc8_,param2.labelText,textFormat,"centered");
         }
         var _loc4_:Entity = ButtonCreator.createButtonEntity(_loc9_,this,Command.create(onKeyClicked,param2.value),MovieClip(super.screen).content.keyContainer,null,null,true,true);
         Button(_loc4_.get(Button)).value = param2.value;
      }
      
      public function onKeyClicked(param1:Entity, param2:*) : void
      {
         keyInput.dispatch(param2);
      }
      
      override public function close(param1:Boolean = false, param2:Function = null) : void
      {
         shellApi.triggerEvent("closed_keyboard");
         super.close(param1);
      }
   }
}

