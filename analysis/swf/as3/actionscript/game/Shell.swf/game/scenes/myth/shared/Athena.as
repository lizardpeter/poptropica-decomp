package game.scenes.myth.shared
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.Skin;
   import game.components.entity.character.part.SkinPart;
   import game.components.motion.WaveMotion;
   import game.components.timeline.Timeline;
   import game.creators.ui.WordBalloonCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.animation.entity.character.SoarDown;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.AudioGroup;
   import game.scene.template.CharacterDialogGroup;
   import game.scene.template.CharacterGroup;
   import game.scenes.myth.shared.components.ElectrifyComponent;
   import game.scenes.myth.shared.systems.ElectrifySystem;
   import game.systems.motion.WaveMotionSystem;
   import game.ui.popup.Popup;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TextUtils;
   
   public class Athena extends Popup
   {
      
      private const TALK_DELAY:int = 90;
      
      private var _dialogTimedEvent:TimedEvent;
      
      private var _athena:Entity;
      
      private var _textField:TextField;
      
      private var _currentDialogEvent:String;
      
      private var characterDialogGroup:CharacterDialogGroup;
      
      public function Athena(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = true;
         super.autoOpen = false;
         super.groupPrefix = "scenes/myth/shared/";
         super.init(container);
         _currentDialogEvent = shellApi.sceneName.toLowerCase();
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles(["athena.swf"],false,true,loaded);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("athena.swf",true) as MovieClip;
         DisplayUtils.convertToBitmapSprite(screen.content.scroll,null,2);
         this.layout.centerUI(super.screen.content);
         loadCloseButton();
         shellApi.triggerEvent("open_scroll");
         var characterGroup:CharacterGroup = new CharacterGroup();
         var charContainer:DisplayObjectContainer = super.screen.content;
         characterGroup.addToolTips = false;
         characterGroup.setupGroup(this,charContainer,super.getData("npcs.xml"),onCharactersLoaded);
         characterDialogGroup = parent.getGroupById("characterDialogGroup") as CharacterDialogGroup;
         setupScroll();
         super.addSystem(new ElectrifySystem(),2);
         super.addSystem(new WaveMotionSystem(),10);
      }
      
      protected function onCharactersLoaded() : void
      {
         var sprite:Sprite = null;
         var startX:Number = NaN;
         var startY:Number = NaN;
         var colorFill:GlowFilter = null;
         var colorGlow:GlowFilter = null;
         var whiteOutline:GlowFilter = null;
         var filters:Array = null;
         var number:int = 0;
         _athena = super.getEntityById("athena");
         characterDialogGroup.assignDialog(_athena);
         var audioGroup:AudioGroup = getGroupById("audioGroup") as AudioGroup;
         audioGroup.addAudioToEntity(_athena);
         var audio:Audio = _athena.get(Audio);
         audio.playCurrentAction("random");
         var display:Display = _athena.get(Display);
         var electrify:ElectrifyComponent = new ElectrifyComponent();
         var spatial:Spatial = _athena.get(Spatial);
         CharUtils.setAnim(_athena,SoarDown);
         var timeline:Timeline = getEntityById("athena").get(Timeline);
         timeline.gotoAndStop(9);
         if(!PlatformUtils.isMobileOS)
         {
            colorFill = new GlowFilter(16777215,1,100,100,1,1,true);
            colorGlow = new GlowFilter(16777215,1,20,20,1,1);
            whiteOutline = new GlowFilter(16777215,1,8,8,1,1,true);
            filters = new Array(colorFill,whiteOutline,colorGlow);
            display.displayObject.filters = filters;
         }
         var waveMotion:WaveMotion = new WaveMotion();
         var waveMotionData:WaveMotionData = new WaveMotionData("y",10,0.02);
         waveMotion.add(waveMotionData);
         var background:MovieClip = screen.bg;
         background.width = shellApi.viewportWidth;
         background.height = shellApi.viewportHeight;
         background.x = 0.5 * shellApi.viewportWidth;
         background.y = 0.5 * shellApi.viewportHeight;
         for(number = 0; number < 10; )
         {
            sprite = new Sprite();
            startX = Math.random() * 120 - 60;
            startY = Math.random() * 280 - 140;
            sprite.graphics.lineStyle(1,16777215);
            sprite.graphics.moveTo(startX,startY);
            electrify.sparks.push(sprite);
            electrify.lastX.push(startX);
            electrify.lastY.push(startY);
            electrify.childNum.push(display.displayObject.numChildren);
            display.displayObject.addChildAt(sprite,display.displayObject.numChildren);
            number++;
         }
         _athena.add(waveMotion).add(electrify).add(new SpatialAddition());
         super.loaded();
         SceneUtil.addTimedEvent(this,new TimedEvent(0.25,1,triggerPopup));
      }
      
      private function triggerPopup() : void
      {
         super.open();
         triggerDialogue();
      }
      
      private function setupScroll() : void
      {
         var checkBox:* = null;
         var timeline:* = null;
         var item:* = null;
         var number:int = 0;
         var data:DialogData = null;
         var textFormat:TextFormat = new TextFormat("WebLetterer BB",18,6566920,false,false,false,null,null,"center",null,0,null,0);
         data = characterDialogGroup.allDialogData["athena"][_currentDialogEvent];
         if(data != null)
         {
            _textField = TextUtils.refreshText(screen.content.text);
            _textField.embedFonts = true;
            _textField.wordWrap = true;
            _textField.defaultTextFormat = textFormat;
            _textField.text = data.dialog;
            if(_currentDialogEvent != "mountolympus")
            {
               _textField.y += 30;
            }
         }
      }
      
      protected function triggerDialogue() : void
      {
         Sleep(_athena.get(Sleep)).sleeping = false;
         var dialog:Dialog = _athena.get(Dialog) as Dialog;
         dialog.allowOverwrite = true;
         var dialogData:DialogData = DialogData(dialog.getDialog(_currentDialogEvent));
         updateTalkAnimation(_athena);
         showDialog(dialogData);
      }
      
      protected function updateTalkAnimation(on:Boolean = true) : void
      {
         var mouth:SkinPart = null;
         var eyeState:SkinPart = null;
         var skin:Skin = _athena.get(Skin);
         if(skin)
         {
            mouth = skin.getSkinPart("mouth");
            eyeState = skin.getSkinPart("eyeState");
            if(on)
            {
               mouth.setValue("talk",false);
               eyeState.setValue("casual",false);
               eyeState.lock = true;
               mouth.lock = true;
               CharUtils.stateDrivenOn(_athena,true);
            }
            else if(mouth.value == "talk")
            {
               mouth.lock = false;
               eyeState.lock = false;
               mouth.revertValue();
               eyeState.revertValue();
               CharUtils.stateDrivenOff(_athena,90);
            }
         }
      }
      
      protected function showDialog(dialogData:DialogData) : void
      {
         if(_dialogTimedEvent != null)
         {
            _dialogTimedEvent.stop();
         }
         _textField.text = dialogData.dialog;
         var time:Number = dialogData.timeOverride;
         if(isNaN(time))
         {
            time = WordBalloonCreator.getDialogTime(dialogData.dialog,shellApi.profileManager.active.dialogSpeed);
         }
         _dialogTimedEvent = SceneUtil.addTimedEvent(this,new TimedEvent(time,1,Command.create(onDialogComplete,dialogData)));
      }
      
      protected function onDialogComplete(dialog:DialogData = null) : void
      {
         updateTalkAnimation(false);
      }
   }
}

