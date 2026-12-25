package game.scenes.examples.characterPopup
{
   import ash.core.Entity;
   import com.greensock.easing.Strong;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.ui.TransitionData;
   import game.scene.template.PlatformerGameScene;
   import game.ui.elements.ProgressBox;
   import game.ui.keyboard.KeyboardPopup;
   import game.ui.popup.CharacterDialogWindow;
   import game.util.SceneUtil;
   import game.util.TextUtils;
   
   public class CharacterPopup extends PlatformerGameScene
   {
      
      private var _text:TextField;
      
      private var _progressPercent:Number;
      
      private var _progressWindow:ProgressBox;
      
      private var _charDialogWindow:CharacterDialogWindow;
      
      private var _dialogIds:Vector.<String> = new <String>["firstMessage","secondMessage","thirdMessage","fourthMessage"];
      
      private var _dialogIndex:int = 0;
      
      public function CharacterPopup()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/characterPopup/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         setupExampleButtons();
         super.shellApi.eventTriggered.add(handleEventTriggered);
         super.loaded();
      }
      
      private function setupExampleButtons() : void
      {
         var btnClip:MovieClip = null;
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",20,14017023);
         btnClip = MovieClip(super._hitContainer).btn1;
         ButtonCreator.createButtonEntity(btnClip,this,standardPopup);
         ButtonCreator.addLabel(btnClip,"Popup",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn2;
         ButtonCreator.createButtonEntity(btnClip,this,keyboardPopup);
         ButtonCreator.addLabel(btnClip,"Keyboard",labelFormat,"centered");
         _text = MovieClip(super._hitContainer).textBox.tf as TextField;
         _text.text = "";
         btnClip = MovieClip(super._hitContainer).btn3;
         ButtonCreator.createButtonEntity(btnClip,this,charDialogWindowPopup);
         ButtonCreator.addLabel(btnClip,"Char Message",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn4;
         ButtonCreator.createButtonEntity(btnClip,this,null);
         ButtonCreator.addLabel(btnClip,"Blank",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn5;
         ButtonCreator.createButtonEntity(btnClip,this,Command.create(progressDialogWindow,"none"));
         ButtonCreator.addLabel(btnClip,"Message",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn6;
         ButtonCreator.createButtonEntity(btnClip,this,Command.create(progressDialogWindow,"waiting"));
         ButtonCreator.addLabel(btnClip,"Waiting",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn7;
         ButtonCreator.createButtonEntity(btnClip,this,Command.create(progressDialogWindow,"loading"));
         ButtonCreator.addLabel(btnClip,"Loading",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn8;
         ButtonCreator.createButtonEntity(btnClip,this,Command.create(progressDialogWindow,"complete"));
         ButtonCreator.addLabel(btnClip,"Complete",labelFormat,"centered");
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "showPopup")
         {
            standardPopup();
         }
      }
      
      private function standardPopup(button:Entity = null) : void
      {
         var popup:CharacterPopupScreen = super.addChildGroup(new CharacterPopupScreen(super.overlayContainer)) as CharacterPopupScreen;
         popup.id = "characterPopupScreen";
      }
      
      private function keyboardPopup(button:Entity) : void
      {
         var keyboard:KeyboardPopup = addChildGroup(new KeyboardPopup()) as KeyboardPopup;
         keyboard.config(null,null,true,true,true,false);
         keyboard.groupPrefix = "ui/keyboard/";
         keyboard.keyboardType = "text";
         keyboard.textFormat = new TextFormat("CreativeBlock BB",24,16777215);
         keyboard.bufferRatio = 0.1;
         keyboard.init(overlayContainer);
         keyboard.keyInput.add(onKeyInput);
         keyboard.ready.addOnce(onKeyboardLoaded);
         keyboard.ready.addOnce(Command.create(onKeyboardLoaded,keyboard));
         super.addChildGroup(keyboard);
         _text.text = "";
      }
      
      private function onKeyboardLoaded(keyboard:KeyboardPopup) : void
      {
         keyboard.setTransitions();
      }
      
      public function onKeyInput(value:String) : void
      {
         _text.text += value;
      }
      
      private function charDialogWindowPopup(button:Entity) : void
      {
         if(!_charDialogWindow)
         {
            _charDialogWindow = new CharacterDialogWindow(super.overlayContainer);
            _charDialogWindow.config(null,null,false,false,false,false);
            _charDialogWindow.ready.addOnce(Command.create(onCharDialogReady,_charDialogWindow));
            super.addChildGroup(_charDialogWindow);
         }
         else
         {
            playMessage();
         }
      }
      
      private function onCharDialogReady(obj:*, charDialog:CharacterDialogWindow) : void
      {
         var transitionData:TransitionData = new TransitionData();
         var xPos:int = super.shellApi.viewportWidth / 2 - charDialog.screen.width / 2;
         transitionData.init(xPos,-charDialog.screen.height,xPos,20,Strong.easeOut);
         charDialog.transitionIn = transitionData;
         charDialog.transitionOut = transitionData.duplicateSwitch(Strong.easeOut);
         charDialog.adjustChar("drHare",charDialog.screen,new Point(charDialog.screen.width * 0.12,charDialog.screen.height * 0.43),0.5);
         charDialog.textField = TextUtils.refreshText(charDialog.screen.content.tf);
         charDialog.textField.embedFonts = true;
         charDialog.textField.defaultTextFormat = new TextFormat("CreativeBlock BB",18,0);
         _dialogIndex = 0;
         playMessage();
      }
      
      private function playMessage() : void
      {
         if(!_charDialogWindow.isOpened)
         {
            _charDialogWindow.messageComplete.addOnce(onMessageComplete);
            _charDialogWindow.playMessage(_dialogIds[_dialogIndex],true,true);
            _dialogIndex++;
            if(_dialogIndex == _dialogIds.length)
            {
               _dialogIndex = 0;
            }
         }
      }
      
      private function progressDialogWindow(button:Entity = null, state:String = "none") : void
      {
         _progressWindow = new ProgressBox(super.overlayContainer);
         _progressWindow.setup(state,"Window title","Helpful descriptive message",true,true);
         super.addChildGroup(_progressWindow);
         setupProgressState(state);
      }
      
      private function setupProgressState(state:* = "complete") : void
      {
         switch(state)
         {
            case "waiting":
               SceneUtil.delay(_progressWindow,4,Command.create(onComplete,"loading"));
               break;
            case "loading":
               _progressPercent = 0;
               SceneUtil.addTimedEvent(_progressWindow,new TimedEvent(0.2,0,updateProgress));
         }
      }
      
      private function onComplete(nextState:* = "complete") : void
      {
         _progressWindow.setState(nextState);
         setupProgressState(nextState);
      }
      
      private function updateProgress() : void
      {
         if(_progressPercent >= 1)
         {
            onComplete();
            return;
         }
         _progressPercent += 0.05;
         _progressWindow.progressPercent = _progressPercent;
      }
      
      private function onMessageComplete() : void
      {
         trace("message has completed");
      }
   }
}

