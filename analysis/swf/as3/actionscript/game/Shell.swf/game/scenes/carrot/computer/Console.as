package game.scenes.carrot.computer
{
   import ash.core.Entity;
   import engine.creators.InteractionCreator;
   import engine.group.Scene;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextFormat;
   import game.components.ui.TextDisplay;
   import game.creators.ui.TextDisplayCreator;
   import game.data.TimedEvent;
   import game.ui.keyboard.KeyboardPopup;
   import game.util.SceneUtil;
   import game.util.StringUtil;
   import org.osflash.signals.Signal;
   import org.osflash.signals.natives.NativeSignal;
   
   public class Console
   {
      
      private var _scene:Scene;
      
      private var _screen:MovieClip;
      
      public var complete:Signal;
      
      public var keyPress:Signal;
      
      public var enterPress:Signal;
      
      private var _screenClicked:NativeSignal;
      
      private var _keyboard:KeyboardPopup;
      
      private var _textDisplayEntity:Entity;
      
      private var _textDisplay:TextDisplay;
      
      private var _inputString:String = "";
      
      private var _passwordAccepted:Boolean = false;
      
      private var ENTER_PASSWORD:String = "enter password> ";
      
      private var ENTER_COMMAND:String = "command> ";
      
      private var PASSWORD_ACCEPTED:String = "...password accepted";
      
      private var PASSWORD_DENIED:String = "...password not recognized";
      
      private var COMMAND_ACCEPTED:String = "...robot control initiated";
      
      private var COMMAND_DENIED:String = "...command not recognized";
      
      private var CORRECT_PASSWORD:String = "fuzzybunny";
      
      private var CORRECT_COMMAND:String = "launch rabbot";
      
      public function Console(scene:Scene, screen:MovieClip)
      {
         super();
         _scene = scene;
         _screen = screen;
         complete = new Signal();
         keyPress = new Signal();
         enterPress = new Signal();
         init();
      }
      
      private function init() : void
      {
         _screenClicked = InteractionCreator.create(_screen.content.screenArea,"click");
         _screenClicked.add(onScreenClicked);
         onScreenClicked();
         var textFormat:TextFormat = new TextFormat("Foxley",20,6921899,false,false,false);
         var textArea:MovieClip = _screen.content.textArea;
         _textDisplayEntity = TextDisplayCreator.createInputText(_scene,textArea,ENTER_PASSWORD,textFormat);
         _textDisplay = _textDisplayEntity.get(TextDisplay);
         _textDisplay.hasCaret = true;
         _textDisplay.wordWrap = false;
         _textDisplay.delay = 3;
         _textDisplay.lineMax = 8;
         _textDisplay.tf.width = textArea.width * 0.7;
         _textDisplay.tf.height = textArea.height * 0.7;
      }
      
      public function destroy() : void
      {
         complete.removeAll();
         keyPress.removeAll();
         enterPress.removeAll();
         _screenClicked.removeAll();
         _scene.removeEntity(_textDisplayEntity);
      }
      
      private function onScreenClicked(e:Event = null) : void
      {
         if(_keyboard == null)
         {
            initKeyboard();
         }
         else if(!_keyboard.isOpened)
         {
            _keyboard.open();
         }
      }
      
      private function initKeyboard() : void
      {
         _keyboard = _scene.addChildGroup(new KeyboardPopup()) as KeyboardPopup;
         _keyboard.config(null,null,false,false,false,false);
         _keyboard.groupPrefix = _scene.groupPrefix + "keyboard/";
         _keyboard.keyboardType = "text";
         _keyboard.textFormat = new TextFormat("CreativeBlock BB",24,16777215);
         _keyboard.bufferRatio = 0.1;
         _keyboard.init(_scene.groupContainer);
         _keyboard.keyInput.add(onKeyInput);
         _keyboard.ready.addOnce(onKeyboardLoaded);
      }
      
      private function onKeyboardLoaded(keyboard:KeyboardPopup) : void
      {
         _keyboard.setTransitions(true,80);
      }
      
      public function onKeyInput(value:String) : void
      {
         if(_textDisplay.queue.length == 0)
         {
            if(value == "enter")
            {
               enterPress.dispatch();
               if(!_passwordAccepted)
               {
                  if(_inputString == CORRECT_PASSWORD)
                  {
                     _textDisplay.queue += "\n" + this.PASSWORD_ACCEPTED;
                     _textDisplay.queue += "\n" + this.ENTER_COMMAND;
                     _passwordAccepted = true;
                  }
                  else
                  {
                     _textDisplay.queue += "\n" + this.PASSWORD_DENIED;
                     _textDisplay.queue += "\n" + this.ENTER_PASSWORD;
                  }
               }
               else if(_inputString == CORRECT_COMMAND)
               {
                  _textDisplay.queue += "\n" + this.COMMAND_ACCEPTED;
                  _screenClicked.removeAll();
                  _keyboard.close(true);
                  SceneUtil.addTimedEvent(_scene,new TimedEvent(2,1,triggerLaunch));
               }
               else
               {
                  _textDisplay.queue += "\n" + this.COMMAND_DENIED;
                  _textDisplay.queue += "\n" + this.ENTER_COMMAND;
               }
               _inputString = "";
            }
            else if(value == "delete")
            {
               if(_inputString.length > 0)
               {
                  _inputString = StringUtil.removeLast(_inputString);
                  _textDisplay.deleteLine();
               }
               keyPress.dispatch();
            }
            else
            {
               _inputString += value.toLocaleLowerCase();
               _textDisplay.queue += value.toLocaleLowerCase();
               keyPress.dispatch();
            }
         }
      }
      
      private function triggerLaunch() : void
      {
         complete.dispatch();
      }
   }
}

