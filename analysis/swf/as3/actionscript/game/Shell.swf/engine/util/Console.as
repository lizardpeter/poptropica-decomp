package engine.util
{
   import ash.core.Entity;
   import com.adobe.crypto.*;
   import com.poptropica.AppConfig;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.creators.ObjectCreator;
   import engine.group.Group;
   import engine.group.Scene;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.net.SharedObject;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.motion.FollowTarget;
   import game.components.motion.TargetSpatial;
   import game.data.ads.AdData;
   import game.data.ads.CampaignData;
   import game.data.profile.ProfileData;
   import game.managers.LongTermMemoryManager;
   import game.managers.SceneManager;
   import game.scene.template.PlatformerGameScene;
   import game.systems.PerformanceMonitorSystem;
   import game.systems.motion.NavigationSystem;
   import game.ui.popup.Popup;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.ProxyUtils;
   import game.util.SkinUtils;
   import org.osflash.signals.Signal;
   import org.osflash.signals.natives.NativeSignal;
   
   public class Console
   {
      
      public var triggerCommand:Signal;
      
      private var _commandHistoryIndex:Number = -1;
      
      private var _container:DisplayObjectContainer;
      
      private var _input:TextField;
      
      private var _output:TextField;
      
      private var _errorOutput:TextField;
      
      private var MIN_WIDTH:Number;
      
      private var MIN_HEIGHT:Number;
      
      private var MAX_WIDTH:Number;
      
      private var MAX_HEIGHT:Number;
      
      private var TEXT_PADDING:Number = 10;
      
      private var _previousCommandButton:Sprite;
      
      private var _nextCommandButton:Sprite;
      
      private var _nextCommandPressed:NativeSignal;
      
      private var _previousCommandPressed:NativeSignal;
      
      private var _versionString:String = "Core 2.26.x rc#9@20160712T1321";
      
      [Inject]
      public var _shellApi:ShellApi;
      
      [Inject]
      public var _stage:Stage;
      
      [Inject]
      public var _sceneManager:SceneManager;
      
      public function Console(param1:DisplayObjectContainer)
      {
         super();
         _container = param1;
         triggerCommand = new Signal(Array);
      }
      
      public function show() : void
      {
         MIN_WIDTH = _shellApi.viewportWidth * 0.5;
         MIN_HEIGHT = 25;
         MAX_WIDTH = _shellApi.viewportWidth - TEXT_PADDING;
         MAX_HEIGHT = _shellApi.viewportHeight - TEXT_PADDING;
         var _loc4_:TextFormat = new TextFormat("Arial",16,65280);
         var _loc3_:TextFormat = new TextFormat("Arial",12,16777215);
         var _loc1_:TextFormat = new TextFormat("Arial",12,16711680);
         var _loc2_:Number = 1;
         if(!PlatformUtils.isDesktop)
         {
            _loc2_ = 50;
            createCommandHistoryButtons();
         }
         _input = new TextField();
         _input.border = true;
         _input.width = MIN_WIDTH;
         _input.height = MIN_HEIGHT;
         _input.x = 1;
         _input.y = _loc2_;
         _input.type = "input";
         _input.multiline = false;
         _input.background = true;
         _input.backgroundColor = 0;
         _input.defaultTextFormat = _loc4_;
         _input.alpha = 0.75;
         _output = new TextField();
         _output.width = MIN_WIDTH;
         _output.height = MIN_HEIGHT;
         _output.x = 1;
         _output.y = _input.y + _input.height;
         _output.background = true;
         _output.backgroundColor = 80;
         _output.defaultTextFormat = _loc3_;
         _output.alpha = 0.6;
         _errorOutput = new TextField();
         _errorOutput.width = MIN_WIDTH;
         _errorOutput.height = MIN_HEIGHT;
         _errorOutput.x = 1;
         _errorOutput.y = _output.y + _output.height;
         _errorOutput.background = true;
         _errorOutput.backgroundColor = 0;
         _errorOutput.defaultTextFormat = _loc1_;
         _errorOutput.alpha = 0.75;
         _errorOutput.autoSize = "left";
         _container.addChild(_input);
         _container.addChild(_output);
         _container.addChild(_errorOutput);
         _container.mouseEnabled = false;
         _output.mouseEnabled = false;
         _errorOutput.mouseEnabled = false;
         log(this.versionString);
         log("Platform : " + AppConfig.platformType + "  Quality Level : " + PerformanceUtils.qualityLevel + " Stage Quality : " + _container.stage.quality + " Language: " + _shellApi.preferredLanguage,null,false);
         _stage.focus = _input;
      }
      
      public function hide() : void
      {
         if(_previousCommandButton)
         {
            _container.removeChild(_previousCommandButton);
            _previousCommandPressed.removeAll();
            _previousCommandPressed = null;
         }
         if(_nextCommandButton)
         {
            _container.removeChild(_nextCommandButton);
            _nextCommandPressed.removeAll();
            _nextCommandPressed = null;
         }
         _container.removeChild(_input);
         _container.removeChild(_output);
         _container.removeChild(_errorOutput);
         _input = null;
         _output = null;
         _errorOutput = null;
      }
      
      public function toggle() : void
      {
         if(_input == null)
         {
            show();
         }
         else
         {
            hide();
         }
      }
      
      public function processCommands() : void
      {
         var _loc1_:String = _input.text;
         _input.text = "";
         processCommand(_loc1_);
      }
      
      public function unlockConsole() : void
      {
         LongTermMemoryManager(_shellApi.getManager(LongTermMemoryManager)).devConsoleUnlocked = true;
      }
      
      public function get unlocked() : Boolean
      {
         return LongTermMemoryManager(_shellApi.getManager(LongTermMemoryManager)).devConsoleUnlocked;
      }
      
      public function shiftCommandHistoryIndex(param1:Number) : void
      {
         var _loc4_:String = null;
         var _loc3_:Array = LongTermMemoryManager(_shellApi.getManager(LongTermMemoryManager)).devCommandHistory;
         var _loc2_:Boolean = false;
         if(_loc3_ != null)
         {
            if(_loc3_.length > 0)
            {
               _commandHistoryIndex += param1;
               if(_commandHistoryIndex < 0)
               {
                  _commandHistoryIndex = 0;
               }
               else if(_commandHistoryIndex > _loc3_.length - 1)
               {
                  _commandHistoryIndex = _loc3_.length - 1;
               }
               _loc4_ = _loc3_[_commandHistoryIndex];
               if(_loc4_ != null)
               {
                  _input.text = _loc4_;
               }
            }
         }
      }
      
      public function log(param1:String, param2:* = null, param3:Boolean = true) : void
      {
         var _loc4_:String = null;
         if(this.active)
         {
            if(param2 != null)
            {
               _loc4_ = String(param2).slice(8,String(param2).length - 1);
               param1 = _loc4_ + " :: " + param1;
            }
            if(param3)
            {
               _output.text = param1;
            }
            else if(_output.text == "")
            {
               _output.appendText(param1);
            }
            else
            {
               _output.appendText("\n" + param1);
            }
            fitText(_output);
         }
      }
      
      public function logError(param1:String, param2:* = null) : void
      {
         var _loc4_:String = null;
         var _loc3_:Array = null;
         if(!this.active)
         {
            show();
         }
         if(param2 != null)
         {
            _loc4_ = String(param2).slice(8,String(param2).length - 1);
            param1 = _loc4_ + " :: " + param1;
         }
         param1 = "ERROR :: " + param1;
         if(_errorOutput.textHeight > 200)
         {
            _loc3_ = _errorOutput.text.split("ERROR :: ");
            _errorOutput.text = _errorOutput.text.slice(_loc3_[0].length + 1);
         }
         if(_errorOutput.text == "")
         {
            _errorOutput.appendText("\n" + param1);
         }
         else
         {
            _errorOutput.appendText("\n" + param1);
         }
         _errorOutput.mouseEnabled = true;
      }
      
      private function processCommand(param1:String) : void
      {
         var _loc8_:Array = null;
         var _loc18_:String = null;
         var _loc3_:String = null;
         var _loc17_:Vector.<String> = undefined;
         var _loc4_:Array = null;
         var _loc19_:Vector.<String> = undefined;
         var _loc14_:Boolean = false;
         var _loc13_:Array = null;
         var _loc6_:int = 0;
         var _loc5_:NavigationSystem = null;
         var _loc12_:PerformanceMonitorSystem = null;
         var _loc15_:String = null;
         var _loc2_:String = null;
         var _loc7_:SharedObject = null;
         var _loc10_:String = DataUtils.removeWhiteSpace(param1);
         var _loc11_:Boolean = true;
         if(_loc10_.length > 0)
         {
            _commandHistoryIndex = -1;
            _loc8_ = formatCommand(param1);
            if(MD5.hash(_loc8_[0]) == "351e21152ebf4ae342f2e5413f1c537b")
            {
               unlockConsole();
               _output.text = "Dev console unlocked!";
               return;
            }
            if(!this.unlocked)
            {
               _output.text = "Dev console locked.";
               return;
            }
            switch(_loc8_[0])
            {
               case "help":
                  _output.text = "*** Console Commands ***";
                  _output.appendText("\n\n Enter a command with parameters seperated by spaces.  Use up/down arrows or buttons to cycle through the command history.");
                  _output.appendText("\n Examples : \n \t\tshell getItem bowlOfMilk\n \t\tloadScene Vent carrot");
                  _output.appendText("\n\n \'help\'  : Brings up this help screen.");
                  _output.appendText("\n \'hide\'  : Hides the console.");
                  _output.appendText("\n \'completeEvent EVENT [ISLAND]\'  : Complete an event, optionally specify an island.");
                  _output.appendText("\n \'triggerEvent EVENT [SAVE] [ISLAND]\'  : Trigger an event, optionally save it as completed and optionally specify an island.");
                  _output.appendText("\n \'removeEvent EVENT [ISLAND]\'  : Remove an event, optionally specify an island.");
                  _output.appendText("\n \'getItem ITEM [ISLAND/STORE]\'  : Get an item, optionally specify an island or store.");
                  _output.appendText("\n \'removeItem [ITEM ISLAND/STORED]\'  : Remove an item, optionally specify an island or store.");
                  _output.appendText("\n \'fps\'  : Opens/closes the performance monitor.");
                  _output.appendText("\n \'setPart TYPE ID \'  : Assign part to player (ex. setPart hair aphrodite). Valid types: skinColor,hairColor,eyeState,eyes,marks,mouth,facial,hair,pants,shirt,overpants,overshirt,item,pack");
                  _output.appendText("\n \'showItems\'  : Show the items currently in the inventory.");
                  _output.appendText("\n \'showEvents\'  : Show all completed events.");
                  _output.appendText("\n \'showAllItems\'  : Show all obtainable items in this island.");
                  _output.appendText("\n \'showAllEvents\'  : Show all events that can be completed and saved to the server on this island.");
                  _output.appendText("\n \'showAllScenes\'  : Show all scenes that can be loaded on this island.");
                  _output.appendText("\n \'loadScene SCENE [ISLAND]\'  : Loads into a scene\'s default location, island optional. Can also use full path (ex : game.scenes.carrot.farmHouse.FarmHouse)");
                  _output.appendText("\n \'reloadScene [boolean]\' : Reloads the current scene, false uses scene default location, true uses the player\'s current position and is the default.");
                  _output.appendText("\n \'loadPopup POPUP\'  : Loads a popup. Must use the full path (ex : game.scenes.examples.basicPopup.ExamplePopup).\n       If the POPUP is in the current scene package, then you can use just the popup name (ex : \'loadPopup ExamplePopup\').");
                  _output.appendText("\n \'saveScene : Forces a save of the current scene.");
                  _output.appendText("\n \'clearHistory\'  : Clear the history of commands from memory.");
                  _output.appendText("\n \'clearItems [island]\'  : Clear the list of collected items from the active profile.  Leaving out the island param clears from all islands.");
                  _output.appendText("\n \'clearEvents [island]\'  : Clear the list of completed events from the active profile.  Leaving out the island param clears from all islands.");
                  _output.appendText("\n \'clearProfile [id]\'  : Clear the list of completed events from the active profile.    Leaving out the island param clears all profiles (same as reset data).");
                  _output.appendText("\n \'shell METHOD\'  : Call any public ShellApi methods.  Seperate \'shell\' and the method with a space.");
                  _output.appendText("\n \'shell MANAGER METHOD\'  : Call any public ShellApi manager and thier methods.  Seperate \'shellGet\', manager, and method with a space between each.");
                  _output.appendText("\n \'sceneGet METHOD\'  : Call any public methods in currently loaded scene.  Seperate \'scene\' and the method with a space.");
                  _output.appendText("\n \'showPath\'  : Toggles debugging for navigation, displaying path points and when they have been reached.  When toggled off the path display is lost");
                  _output.appendText("\n \'showEntityCount\'  : Toggles display of total entities in Ash.");
                  _output.appendText("\n \'setQualityLevel [level]\'  : A number between 0 - 100 which determines graphics quality.");
                  _output.appendText("\n \'noClip [rate]\'  :  Toggles free camera movement and player positioning.  Optionally specify a movement rate, default is .1");
                  _output.appendText("\n \'freeCamera [rate]\'  :  Toggles free camera movement.  Optionally specify a movement rate, default is .1");
                  _output.appendText("\n \'showProfileLooks\' : Shows a list of logins, avatar names, and PlayerLooks for all ProfileDatas. Useful for debugging invalid looks.");
                  _output.appendText("\n \'setGuest\' : Toggles the guest status of the current player.");
                  break;
               case "shell":
                  _loc8_.shift();
               case "completeEvent":
               case "triggerEvent":
               case "removeEvent":
               case "getItem":
               case "removeItem":
                  processShellCommand(_loc8_);
                  break;
               case "shellGet":
                  _loc8_.shift();
                  processShellGetCommand(_loc8_);
                  break;
               case "scene":
                  _loc8_.shift();
                  processSceneCommand(_loc8_);
                  break;
               case "loadScene":
                  loadScene(_loc8_);
                  break;
               case "reloadScene":
                  reloadScene(_loc8_);
                  break;
               case "setUserField":
                  _shellApi.setUserField(_loc8_[1],_loc8_[2],_shellApi.island,true);
                  break;
               case "loadPopup":
                  loadPopup(_loc8_);
                  break;
               case "clearHistory":
                  LongTermMemoryManager(_shellApi.getManager(LongTermMemoryManager)).clearDevCommandHistory();
                  break;
               case "fps":
                  break;
               case "setPart":
                  if(_loc8_.length == 3)
                  {
                     _loc18_ = _loc8_[1];
                     _loc3_ = _loc8_[2];
                     SkinUtils.setSkinPart(_shellApi.player,_loc18_,_loc3_);
                  }
                  break;
               case "showItems":
                  _loc17_ = _shellApi.getCardSet(_loc8_[1]).cardIds;
                  if(_loc17_.length > 0)
                  {
                     _output.text = "Current Items : \n";
                     showList(_loc17_);
                  }
                  else
                  {
                     _output.text = "No Items.";
                  }
                  break;
               case "showAllItems":
                  _loc4_ = [];
                  if(ProxyUtils.itemToIdMap[_shellApi.island])
                  {
                     for(var _loc9_:String in ProxyUtils.itemToIdMap[_shellApi.island])
                     {
                        _loc4_.push(_loc9_);
                     }
                  }
                  if(_loc4_.length > 0)
                  {
                     _output.text = "All Items : \n";
                     showList(_loc4_);
                  }
                  else
                  {
                     _output.text = "No Items in island.xml.";
                  }
                  break;
               case "showEvents":
                  _loc19_ = _shellApi.getEvents(_loc8_[1]);
                  if(_loc19_.length > 0)
                  {
                     _output.text = "Completed Events : \n";
                     showList(_loc19_);
                  }
                  else
                  {
                     _output.text = "No Completed Events.";
                  }
                  break;
               case "showAllEvents":
                  _loc14_ = true;
                  if(ProxyUtils.permanentEvents)
                  {
                     if(ProxyUtils.permanentEvents.length > 0)
                     {
                        _output.text = "All Events : \n";
                        showList(ProxyUtils.permanentEvents);
                        _loc14_ = false;
                     }
                  }
                  if(_loc14_)
                  {
                     _output.text = "No permanent Events in island.xml.";
                  }
                  break;
               case "showAllScenes":
                  _loc13_ = [];
                  if(_shellApi.islandEvents)
                  {
                     if(_shellApi.islandEvents.scenes)
                     {
                        _output.text = "All Scenes : \n";
                        _loc6_ = 0;
                        while(_loc6_ < _shellApi.islandEvents.scenes.length)
                        {
                           _loc13_.push(ProxyUtils.convertSceneToServerFormat(_shellApi.islandEvents.scenes[_loc6_]));
                           _loc6_++;
                        }
                        showList(_loc13_);
                     }
                  }
                  if(_loc13_.length == 0)
                  {
                     _output.text = "No scenes in IslandEvents.";
                  }
                  break;
               case "saveScene":
                  _shellApi.profileManager.active.island = _shellApi.island;
                  _shellApi.profileManager.active.scene = ClassUtils.getNameByObject(_sceneManager.currentScene);
                  _shellApi.profileManager.active.lastX = _shellApi.player.get(Spatial).x;
                  _shellApi.profileManager.active.lastY = _shellApi.player.get(Spatial).y;
                  _shellApi.profileManager.save();
                  break;
               case "hide":
                  break;
               case "Unrecognized":
                  _input.text = "";
                  _loc11_ = false;
                  break;
               case "clearEvents":
                  _shellApi.gameEventManager.reset(_loc8_[1]);
                  _shellApi.profileManager.save();
                  break;
               case "clearItems":
                  _shellApi.clearItems(_loc8_[1]);
                  break;
               case "clearProfile":
                  _shellApi.profileManager.clear(_loc8_[1]);
                  break;
               case "showPath":
                  _loc5_ = _sceneManager.currentScene.getSystem(NavigationSystem) as NavigationSystem;
                  if(_loc5_)
                  {
                     _loc5_.debug = !_loc5_.debug;
                  }
                  break;
               case "showEntityCount":
                  _loc12_ = _sceneManager.currentScene.getSystem(PerformanceMonitorSystem) as PerformanceMonitorSystem;
                  _loc12_.showEntityCount = !_loc12_.showEntityCount;
                  break;
               case "setQualityLevel":
                  PerformanceUtils.qualityLevel = _loc8_[1];
                  break;
               case "noClip":
                  toggleFreeCamera(_loc8_[1],true);
                  break;
               case "freeCamera":
                  toggleFreeCamera(_loc8_[1],false);
                  break;
               case "showProfileLooks":
                  _loc15_ = "";
                  for each(var _loc16_:ProfileData in _shellApi.profileManager.profiles)
                  {
                     _loc15_ += "Login: " + _loc16_.login + "\n";
                     _loc15_ = _loc15_ + ("Avatar Name: " + _loc16_.avatarName + "\n");
                     _loc15_ = _loc15_ + ("Player Look: " + _loc16_.look.toString() + "\n");
                     _loc15_ = _loc15_ + "\n";
                  }
                  _output.text = _loc15_;
                  break;
               case "setLanguage":
                  _loc2_ = _loc8_[1];
                  _shellApi.preferredLanguage = _loc2_;
                  _shellApi.profileManager.save();
                  break;
               case "setGuest":
                  _shellApi.profileManager.active.isGuest = !_shellApi.profileManager.active.isGuest;
                  break;
               case "setAge":
                  trace("previous age: " + _shellApi.profileManager.active.age);
                  _shellApi.profileManager.active.age = Number(_loc8_[1]);
                  _shellApi.profileManager.save();
                  trace("new age: " + _shellApi.profileManager.active.age);
                  if(!AppConfig.mobile)
                  {
                     _loc7_ = ProxyUtils.as2lso;
                     _loc7_.data.age = _shellApi.profileManager.active.age;
                     _loc7_.flush();
                  }
                  break;
               default:
                  _output.text = "Unrecognized command : \'" + _loc8_[0] + "\'";
                  _loc11_ = false;
            }
            fitText(_output);
            if(_loc11_)
            {
               LongTermMemoryManager(_shellApi.getManager(LongTermMemoryManager)).addDevCommand(decodeURI(param1));
               triggerCommand.dispatch(_loc8_);
            }
         }
      }
      
      private function toggleFreeCamera(param1:Number = NaN, param2:Boolean = false) : void
      {
         var _loc5_:Sprite = null;
         if(isNaN(param1))
         {
            param1 = 0.1;
         }
         var _loc6_:Entity = _sceneManager.currentScene.getEntityById("camera");
         var _loc3_:Entity = _sceneManager.currentScene.getEntityById("input");
         var _loc7_:Entity = _sceneManager.currentScene.getEntityById("noClipTarget");
         var _loc8_:Entity = _sceneManager.currentScene.getEntityById("player");
         var _loc4_:TargetSpatial = _loc6_.get(TargetSpatial);
         if(_loc7_ == null)
         {
            _loc5_ = new Sprite();
            PlatformerGameScene(_sceneManager.currentScene).hitContainer.addChild(_loc5_);
            _loc7_ = new Entity();
            _loc7_.add(new Display(_loc5_));
            _loc7_.add(new Spatial());
            _loc7_.add(new Id("noClipTarget"));
            EntityUtils.followTarget(_loc7_,_loc3_,param1,null,true);
            _loc4_.target = _loc7_.get(Spatial);
            _sceneManager.currentScene.addEntity(_loc7_);
            if(param2)
            {
               EntityUtils.followTarget(_loc8_,_loc3_,param1,null,true);
            }
         }
         else
         {
            _loc4_.target = _loc8_.get(Spatial);
            if(param2)
            {
               _loc8_.remove(FollowTarget);
            }
            _sceneManager.currentScene.removeEntity(_loc7_);
         }
      }
      
      private function showList(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:Number = NaN;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = _output.text;
            _output.appendText(param1[_loc3_]);
            if(_loc3_ != param1.length - 1)
            {
               _output.appendText(", ");
            }
            if(_output.textWidth > _shellApi.viewportWidth)
            {
               _output.text = _loc2_;
               _output.appendText("\n");
               _output.appendText(param1[_loc3_]);
               if(_loc3_ != param1.length - 1)
               {
                  _output.appendText(", ");
               }
            }
            _loc3_++;
         }
      }
      
      private function fitText(param1:TextField) : void
      {
         if(param1.textWidth + TEXT_PADDING >= MIN_WIDTH)
         {
            if(param1.textWidth + TEXT_PADDING > MAX_WIDTH)
            {
               param1.width = MAX_WIDTH;
               param1.wordWrap = true;
            }
            else
            {
               param1.width = param1.textWidth + TEXT_PADDING;
            }
         }
         else
         {
            param1.width = MIN_WIDTH;
         }
         if(param1.textHeight + TEXT_PADDING >= MIN_HEIGHT)
         {
            if(param1.textHeight + TEXT_PADDING > MAX_HEIGHT)
            {
               param1.height = MAX_HEIGHT;
            }
            else
            {
               param1.height = param1.textHeight + TEXT_PADDING;
            }
         }
         else
         {
            param1.height = MIN_HEIGHT;
         }
      }
      
      private function loadScene(param1:Array) : void
      {
         var _loc2_:String = null;
         var _loc6_:Class = null;
         var _loc3_:String = null;
         var _loc10_:String = null;
         var _loc9_:String = null;
         var _loc8_:String = null;
         var _loc7_:String = null;
         var _loc4_:Scene = null;
         var _loc5_:Array = param1[1].split(".");
         if(_loc5_.length == 1)
         {
            _loc3_ = "game.scenes.";
            _loc10_ = param1[1];
            _loc9_ = _loc10_.charAt(0);
            _loc8_ = _loc9_.toLowerCase() + _loc10_.slice(1);
            _loc7_ = _loc9_.toUpperCase() + _loc10_.slice(1);
            _loc2_ = _loc3_ + param1[2] + "." + _loc8_ + "." + _loc7_;
            _loc6_ = ClassUtils.getClassByName(_loc2_);
            if(!_loc6_)
            {
               param1.splice(2,0,_shellApi.island);
               _loc2_ = _loc3_ + param1[2] + "." + _loc8_ + "." + _loc7_;
               _loc6_ = ClassUtils.getClassByName(_loc2_);
            }
         }
         else
         {
            _loc6_ = ClassUtils.getClassByName(param1[1]);
         }
         if(_loc6_)
         {
            _loc4_ = ObjectCreator.construct(_loc6_,param1.slice(3));
            if(_loc4_ != null)
            {
               _shellApi.loadScene(_loc4_);
            }
         }
         else
         {
            _output.text = "ERROR : " + _loc2_ + " is not a valid scene.";
         }
      }
      
      private function reloadScene(param1:Array) : void
      {
         var _loc7_:Spatial = null;
         var _loc5_:Boolean = true;
         if(param1[1])
         {
            _loc5_ = DataUtils.getBoolean(param1[1]);
         }
         var _loc8_:Number = NaN;
         var _loc2_:Number = NaN;
         if(_shellApi.player && _loc5_)
         {
            _loc7_ = _shellApi.player.get(Spatial);
            if(_loc7_)
            {
               _loc8_ = _loc7_.x;
               _loc2_ = _loc7_.y;
            }
         }
         var _loc4_:String = _shellApi.sceneName;
         var _loc3_:String = "game.scenes." + _shellApi.island + "." + _loc4_.charAt(0).toLowerCase() + _loc4_.slice(1) + "." + _loc4_.charAt(0).toUpperCase() + _loc4_.slice(1);
         var _loc6_:Class = ClassUtils.getClassByName(_loc3_);
         _shellApi.loadScene(_loc6_,_loc8_,_loc2_);
      }
      
      private function loadPopup(param1:Array) : void
      {
         var _loc7_:Class = null;
         var _loc8_:Array = null;
         var _loc3_:Group = null;
         var _loc9_:AdData = null;
         var _loc5_:Popup = null;
         var _loc4_:String = param1[1];
         var _loc6_:Array = param1[1].split(".");
         var _loc11_:Scene = _shellApi.sceneManager.currentScene;
         if(_loc6_.length == 1)
         {
            _loc8_ = ClassUtils.getNameByObject(_loc11_).split(".");
            _loc8_[_loc8_.length - 1] = _loc8_[_loc8_.length - 1].split("::")[0];
            _loc8_.push(_loc4_);
            _loc4_ = _loc8_.join(".");
         }
         var _loc2_:String = " is not a valid Popup.";
         var _loc10_:Boolean = _loc4_.indexOf("game.scenes.custom.Ad") != -1;
         if(_loc10_)
         {
            _loc2_ = " doesn\'t have a corresponding main street quest";
         }
         _loc7_ = ClassUtils.getClassByName(_loc4_);
         if(_loc7_)
         {
            if(_loc10_)
            {
               _loc9_ = _shellApi.adManager.getAdData(_shellApi.adManager.mainStreetType,false);
               if(_loc9_)
               {
                  _loc5_ = new _loc7_();
                  _loc5_.campaignData = new CampaignData();
                  _loc5_.campaignData.campaignId = _loc9_.campaign_name;
                  _loc5_.campaignData.clickURL = _loc9_.clickURL;
                  _loc3_ = _loc11_.addChildGroup(_loc5_);
                  _loc3_.shellApi = _shellApi;
                  _loc3_["init"](_loc11_.overlayContainer);
               }
            }
            else
            {
               _loc3_ = _loc11_.addChildGroup(new _loc7_(_loc11_.overlayContainer));
            }
         }
         else
         {
            _output.text = "ERROR : " + _loc4_ + _loc2_;
         }
      }
      
      private function processShellCommand(param1:Array) : void
      {
         var _loc3_:uint = 0;
         var _loc2_:String = param1.shift();
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            param1[_loc3_] = DataUtils.castToType(param1[_loc3_]);
            _loc3_++;
         }
         _shellApi[_loc2_].apply(_shellApi,param1);
      }
      
      private function processShellGetCommand(param1:Array) : void
      {
         var _loc4_:uint = 0;
         var _loc2_:String = param1.shift();
         var _loc3_:String = param1.shift();
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            param1[_loc4_] = DataUtils.castToType(param1[_loc4_]);
            _loc4_++;
         }
         if(_loc2_ != null && _loc3_ != null)
         {
            _shellApi[_loc2_][_loc3_].apply(_shellApi,param1);
         }
         else
         {
            _output.text = "Invalid console usage : processShellGetCommand requires getter: " + _loc2_ + " & command: " + _loc3_ + " to be specifiied.";
         }
      }
      
      private function processSceneCommand(param1:Array) : void
      {
         var _loc3_:uint = 0;
         var _loc2_:String = param1.shift();
         var _loc4_:Scene = _sceneManager.currentScene;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            param1[_loc3_] = DataUtils.castToType(param1[_loc3_]);
            _loc3_++;
         }
         _loc4_[_loc2_].apply(_shellApi,param1);
      }
      
      private function formatCommand(param1:String) : Array
      {
         param1 = decodeURI(param1);
         var _loc2_:Array = param1.split(" ");
         removeExtraWhitespace(_loc2_);
         return _loc2_;
      }
      
      private function removeExtraWhitespace(param1:Array) : void
      {
         var _loc2_:String = null;
         var _loc3_:Number = NaN;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            param1[_loc3_] = DataUtils.removeWhiteSpace(_loc2_);
            _loc3_++;
         }
      }
      
      private function createCommandHistoryButtons() : void
      {
         var _loc5_:Number = _shellApi.viewportHeight * 0.075;
         var _loc4_:Number = 40;
         _previousCommandButton = new Sprite();
         _nextCommandButton = new Sprite();
         _previousCommandButton.graphics.beginFill(5395026);
         _previousCommandButton.graphics.drawRect(1,1,_loc5_,_loc5_ - 2);
         _previousCommandButton.graphics.endFill();
         var _loc2_:TextFormat = new TextFormat("Arial",40,65280);
         var _loc1_:TextField = new TextField();
         _loc1_.text = "<";
         _loc1_.x = 1 + _shellApi.viewportWidth * 0.0125;
         _loc1_.setTextFormat(_loc2_);
         _loc1_.mouseEnabled = false;
         _previousCommandButton.addChild(_loc1_);
         _nextCommandButton.graphics.beginFill(5395026);
         _nextCommandButton.graphics.drawRect(_loc5_ + _loc4_,1,_loc5_,_loc5_ - 2);
         _nextCommandButton.graphics.endFill();
         var _loc3_:TextField = new TextField();
         _loc3_.text = ">";
         _loc3_.x = _loc5_ + _loc4_ + _shellApi.viewportWidth * 0.0125;
         _loc3_.setTextFormat(_loc2_);
         _loc3_.mouseEnabled = false;
         _nextCommandButton.addChild(_loc3_);
         _previousCommandPressed = InteractionCreator.create(_previousCommandButton,"down");
         _nextCommandPressed = InteractionCreator.create(_nextCommandButton,"down");
         _previousCommandPressed.add(handlePreviousCommandPressed);
         _nextCommandPressed.add(handleNextCommandPressed);
         _previousCommandButton.alpha = 0.6;
         _nextCommandButton.alpha = 0.6;
         _container.addChild(_previousCommandButton);
         _container.addChild(_nextCommandButton);
      }
      
      private function handlePreviousCommandPressed(param1:Event) : void
      {
         shiftCommandHistoryIndex(1);
      }
      
      private function handleNextCommandPressed(param1:Event) : void
      {
         shiftCommandHistoryIndex(-1);
      }
      
      public function get active() : Boolean
      {
         return _input != null;
      }
      
      public function get versionString() : String
      {
         return _versionString;
      }
      
      public function set versionString(param1:String) : void
      {
         _versionString = param1;
      }
   }
}

