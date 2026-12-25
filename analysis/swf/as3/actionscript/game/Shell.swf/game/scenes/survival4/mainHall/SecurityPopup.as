package game.scenes.survival4.mainHall
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.timeline.Timeline;
   import game.components.ui.Button;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.KeyboardCreator;
   import game.data.TimedEvent;
   import game.data.ui.ButtonData;
   import game.scene.template.AudioGroup;
   import game.scenes.carrot.shared.rabbotEars.components.Current;
   import game.scenes.carrot.shared.rabbotEars.systems.CurrentSystem;
   import game.scenes.survival4.Survival4Events;
   import game.ui.popup.Popup;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.TextUtils;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class SecurityPopup extends Popup
   {
      
      private var _voiceLock:Entity;
      
      private var _events:Survival4Events;
      
      private var _audioGroup:AudioGroup;
      
      private var _keyLock:Entity;
      
      private var _masterLock:Entity;
      
      private var _buffer:Number;
      
      private var _readOut:Vector.<TextField>;
      
      private var _blinkNumber:int = 0;
      
      private var _currentDigit:int = 0;
      
      private const PASSWORD:String = "0451";
      
      private const KEYPRESS:String = "keypress";
      
      private const RANDOM:String = "random";
      
      private const FAIL:String = "fail";
      
      private var _enteredPassword:String = "";
      
      public var complete:Signal;
      
      public var bufferRatio:Number = 0.12;
      
      public var keyboardType:String = "numeric";
      
      public var startY:Number = 0;
      
      public var BUTTON_TEXT_FORMAT:TextFormat = new TextFormat("Helvetica Bold",30,5917250);
      
      public var READ_OUT_TEXT_FORMAT:TextFormat = new TextFormat("LCDMono",24,0);
      
      public function SecurityPopup(container:DisplayObjectContainer = null)
      {
         super(container);
         complete = new Signal(Popup);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         super.groupPrefix = "scenes/survival4/mainHall/";
         super.pauseParent = true;
         super.autoOpen = false;
         this.hideSceneWhenOpen = true;
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles(new Array("securityPanel.swf"),false,true,loaded);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("securityPanel.swf",true) as MovieClip;
         this.fitToDimensions(super.screen.content,true);
         addSystem(new CurrentSystem(3));
         _events = super.shellApi.islandEvents as Survival4Events;
         _audioGroup = parent.getGroupById("audioGroup") as AudioGroup;
         var asset:MovieClip = super.screen.content;
         var clip:MovieClip = asset["background"];
         DisplayUtils.convertToBitmapSprite(clip,null,2);
         createKeys(super.screen);
         createLocks();
         loadCloseButton();
         super.shellApi.eventTriggered.add(eventTriggers);
         super.loaded();
         super.open();
         SceneUtil.lockInput(this,false);
      }
      
      private function createKeys(container:DisplayObjectContainer) : void
      {
         var buttonData:ButtonData = null;
         var i:int = 0;
         var j:int = 0;
         var keyLabel:* = null;
         var layout:Vector.<Vector.<ButtonData>> = KeyboardCreator.getLayout(keyboardType);
         layout[layout.length - 1].pop();
         var col:int = 0;
         for(i = layout.length - 2; i >= 0; )
         {
            for(j = 0; j < layout[i].length; )
            {
               buttonData = layout[i][j];
               buttonData.row = col;
               buttonData.column = j;
               super.loadFile("key.swf",onKeyAssetLoaded,buttonData,layout[i].length);
               j++;
            }
            col++;
            i--;
         }
         buttonData = layout[layout.length - 1][0];
         buttonData.row = 3;
         buttonData.column = 0;
         super.loadFile("key.swf",onKeyAssetLoaded,buttonData,3);
      }
      
      public function onKeyAssetLoaded(asset:DisplayObjectContainer, buttonData:ButtonData, totalColumns:int) : void
      {
         var labelContainer:DisplayObjectContainer = null;
         if(!_buffer)
         {
            _buffer = asset.width * bufferRatio;
         }
         var startX:int = -((asset.width + _buffer) * totalColumns) * 0.5 + asset.width * 0.5;
         var x:int = startX + (asset.width + _buffer) * buttonData.column;
         var y:int = startY + (asset.height + _buffer) * buttonData.row + asset.height * 0.5;
         asset.scaleX *= buttonData.unitWidth;
         asset.scaleY *= buttonData.unitHeight;
         var clip:MovieClip = MovieClip(asset).content;
         clip.x = x;
         clip.y = y;
         var buttonEntity:Entity = ButtonCreator.createButtonEntity(clip,this,Command.create(onKeyClicked,buttonData.value),MovieClip(super.screen).content.keyContainer);
         Button(buttonEntity.get(Button)).value = buttonData.value;
         _audioGroup.addAudioToEntity(buttonEntity);
         if(buttonData.labelText != "")
         {
            labelContainer = clip.labelContainer;
            if(!labelContainer)
            {
               labelContainer = clip;
            }
            ButtonCreator.addLabel(labelContainer,buttonData.labelText,BUTTON_TEXT_FORMAT,"centered");
         }
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var timeline:Timeline = null;
         var audio:Audio = null;
         if(event == "tally_ho_down")
         {
            timeline = _voiceLock.get(Timeline);
            timeline.gotoAndStop(1);
            audio = _keyLock.get(Audio);
            audio.playCurrentAction("random");
         }
      }
      
      private function createLocks() : void
      {
         var timeline:Timeline = null;
         var current:Current = null;
         var grid:Entity = null;
         var number:int = 0;
         _voiceLock = TimelineUtils.convertClip(super.screen.content.voiceLock,this);
         _audioGroup.addAudioToEntity(_voiceLock);
         var audio:Audio = _voiceLock.get(Audio);
         audio.playCurrentAction("random");
         if(shellApi.checkEvent("tally_ho_down"))
         {
            timeline = _voiceLock.get(Timeline);
            timeline.gotoAndStop(1);
         }
         _keyLock = TimelineUtils.convertClip(super.screen.content.keyLock,this);
         _audioGroup.addAudioToEntity(_keyLock);
         _masterLock = TimelineUtils.convertClip(super.screen.content.masterLock,this);
         _audioGroup.addAudioToEntity(_masterLock);
         if(PerformanceUtils.qualityLevel > 50)
         {
            current = new Current(242,242,0,13,5,5,75,3,44447);
            if(shellApi.checkEvent("tally_ho_down"))
            {
               current.maxOffset = 15;
            }
            grid = EntityUtils.createSpatialEntity(this,new Sprite(),super.screen.content.grid);
            grid.add(current);
         }
         _readOut = new Vector.<TextField>();
         for(number = 0; number < 4; )
         {
            _readOut.push(TextUtils.refreshText(super.screen.content.getChildByName("digit" + number)));
            _readOut[number].embedFonts = true;
            _readOut[number].defaultTextFormat = READ_OUT_TEXT_FORMAT;
            _readOut[number].text = "_";
            number++;
         }
      }
      
      public function onKeyClicked(buttonEntity:Entity, value:*) : void
      {
         _readOut[_currentDigit].text = value;
         _currentDigit++;
         var audio:Audio = buttonEntity.get(Audio);
         audio.playCurrentAction("keypress" + (Math.round(Math.random() * 2) + 1));
         if(_currentDigit == 4)
         {
            SceneUtil.lockInput(this);
            checkPassword();
         }
      }
      
      private function checkPassword() : void
      {
         var number:int = 0;
         var timeline:Timeline = null;
         var audio:Audio = null;
         _currentDigit = 0;
         for(number = 0; number < 4; )
         {
            _enteredPassword += _readOut[number].text.toString();
            number++;
         }
         if(_enteredPassword == "0451")
         {
            shellApi.triggerEvent("code_entered",true);
            timeline = _keyLock.get(Timeline);
            timeline.gotoAndStop(1);
            audio = _keyLock.get(Audio);
            audio.playCurrentAction("random");
            if(shellApi.checkEvent("tally_ho_down"))
            {
               timeline = _masterLock.get(Timeline);
               timeline.gotoAndStop(1);
               audio = _masterLock.get(Audio);
               audio.playCurrentAction("random");
            }
            SceneUtil.addTimedEvent(this,new TimedEvent(2,1,correctPassword));
         }
         else
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(1,1,blinkCode));
         }
      }
      
      private function blinkCode(toDashes:Boolean = true) : void
      {
         var audio:Audio = null;
         var number:int = 0;
         if(toDashes)
         {
            audio = _keyLock.get(Audio);
            audio.playCurrentAction("fail");
            _blinkNumber++;
            for(number = 0; number < 4; )
            {
               _readOut[number].text = "_";
               number++;
            }
            SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,Command.create(blinkCode,false)));
         }
         else if(_blinkNumber <= 2)
         {
            for(number = 0; number < 4; )
            {
               _readOut[number].text = _enteredPassword.substr(number,1);
               number++;
            }
            SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,blinkCode));
         }
         else
         {
            number = 0;
            while(number < 4)
            {
               _readOut[number].text = "_";
               number++;
            }
            _blinkNumber = 0;
            _enteredPassword = "";
            _currentDigit = 0;
            SceneUtil.lockInput(this,false);
         }
      }
      
      override public function close(removeOnClose:Boolean = true, onCloseHandler:Function = null) : void
      {
         SceneUtil.lockInput(this,false);
         super.shellApi.eventTriggered.remove(this.eventTriggers);
         super.close();
      }
      
      private function correctPassword() : void
      {
         complete.dispatch(this);
      }
   }
}

