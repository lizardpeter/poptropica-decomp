package game.ui.multiplayer
{
   import ash.core.Entity;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   import com.smartfoxserver.v2.entities.data.SFSObject;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.UIView;
   import engine.util.Command;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.components.ui.Button;
   import game.components.ui.ToolTipActive;
   import game.creators.ui.ButtonCreator;
   import game.data.display.BitmapWrapper;
   import game.scene.template.SFSceneGroup;
   import game.scene.template.SceneUIGroup;
   import game.ui.hud.Hud;
   import game.ui.multiplayer.chat.Chat;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.TweenUtils;
   import org.flintparticles.common.utils.Maths;
   
   public class Emotes extends UIView
   {
      
      public static var GROUP_ID:String = "emotes";
      
      protected static const BUTTON_OFFSET:int = 10;
      
      protected static const BUTTON_BUFFER:int = 80;
      
      protected static var ICON_WIDTH:Number;
      
      protected static var ICON_HEIGHT:Number;
      
      public var validEmoteStates:Array = ["stand","walk"];
      
      private var _sfSceneGroup:SFSceneGroup;
      
      private var _menuIcons:Vector.<Entity>;
      
      private var _emoteIcons:Vector.<Entity>;
      
      private var _sayIcons:Vector.<Entity>;
      
      private var _thinkIcons:Vector.<Entity>;
      
      private var _gameIcons:Vector.<Entity>;
      
      public var thinkIconData:Dictionary = new Dictionary();
      
      public var gameIconData:Dictionary = new Dictionary();
      
      private var _shownIcons:Vector.<Entity> = new Vector.<Entity>();
      
      private var _emotesButton:Entity;
      
      private var _emotesClose:Entity;
      
      private var _emotesShown:Boolean = false;
      
      private var _sayButton:Entity;
      
      private var _gameButton:Entity;
      
      private var _thinkButton:Entity;
      
      private var _emoteButton:Entity;
      
      private var _background:Entity;
      
      private var _hud:Hud;
      
      protected var _backgroundTint:BitmapWrapper;
      
      public function Emotes(param1:SFSceneGroup)
      {
         _sfSceneGroup = param1;
         super();
         super.id = GROUP_ID;
      }
      
      override public function added() : void
      {
         shellApi.loadFile(shellApi.assetPrefix + "scenes/hub/arcade/emotes/emotes.swf",emotesMenu);
      }
      
      override public function destroy() : void
      {
         _hud.openingHud.remove(onHudOpen);
         _hud = null;
         _menuIcons = null;
         _emoteIcons = null;
         _sayIcons = null;
         _thinkIcons = null;
         _gameIcons = null;
         thinkIconData = null;
         gameIconData = null;
         _shownIcons = null;
         _backgroundTint = null;
         super.destroy();
      }
      
      private function emotesMenu(param1:MovieClip) : void
      {
         _sfSceneGroup.scene.overlayContainer.addChild(param1);
         _background = new Entity();
         var _loc2_:MovieClip = new MovieClip();
         _loc2_.graphics.beginFill(0);
         _loc2_.graphics.drawRect(0,0,shellApi.viewportWidth,shellApi.viewportHeight);
         _loc2_.graphics.endFill();
         _backgroundTint = super.convertToBitmap(_loc2_);
         _loc2_.alpha = 0.4;
         _sfSceneGroup.scene.overlayContainer.addChildAt(_loc2_,0);
         _background.add(new Display(_loc2_));
         _loc2_.visible = false;
         var _loc3_:Interaction = InteractionCreator.addToEntity(_background,["click"],_loc2_);
         _loc3_.click.add(onBGClicked);
         super.addEntity(_background);
         var _loc4_:SceneUIGroup = _sfSceneGroup.scene.getGroupById("ui") as SceneUIGroup;
         _hud = _loc4_.hud as Hud;
         _hud.openingHud.add(onHudOpen);
         var _loc5_:Chat = _sfSceneGroup.getGroupById(Chat.GROUP_ID) as Chat;
         if(_loc5_)
         {
            _loc5_.chatOpen.add(onHudOpen);
         }
         _emotesButton = ButtonCreator.createButtonEntity(param1["button_emotes"],this,onEmoteMenu,null,null,null,false);
         var _loc6_:Spatial = _emotesButton.get(Spatial);
         _loc6_.x = shellApi.viewportWidth - (80 / 2 + 10);
         _loc6_.y = 80 * 1.5;
         _menuIcons = new Vector.<Entity>();
         _emoteIcons = new Vector.<Entity>();
         _emoteIcons.push(ButtonCreator.createButtonEntity(param1["icon_laugh"],this,Command.create(onEmote,"Laugh"),null,null,null,false));
         _emoteIcons.push(ButtonCreator.createButtonEntity(param1["icon_smile"],this,Command.create(onEmote,"Proud"),null,null,null,false));
         _emoteIcons.push(ButtonCreator.createButtonEntity(param1["icon_cry"],this,Command.create(onEmote,"Cry"),null,null,null,false));
         _emoteIcons.push(ButtonCreator.createButtonEntity(param1["icon_tired"],this,Command.create(onEmote,"SitSleepLoop"),null,null,null,false));
         _emoteIcons.push(ButtonCreator.createButtonEntity(param1["icon_angry"],this,Command.create(onEmote,"Angry"),null,null,null,false));
         _emoteIcons.push(ButtonCreator.createButtonEntity(param1["icon_crazy"],this,Command.create(onEmote,"RobotDance"),null,null,null,false));
         _sayIcons = new Vector.<Entity>();
         _thinkIcons = new Vector.<Entity>();
         _gameIcons = new Vector.<Entity>();
         hideGroup(_menuIcons);
         hideGroup(_emoteIcons);
         hideGroup(_thinkIcons);
         hideGroup(_sayIcons);
         hideGroup(_gameIcons);
      }
      
      private function onHudOpen(param1:Boolean) : void
      {
         if(param1)
         {
            Display(_emotesButton.get(Display)).visible = false;
            hideAllEmotes();
         }
         else
         {
            Display(_emotesButton.get(Display)).visible = true;
         }
      }
      
      protected function onBGClicked(param1:Entity = null) : void
      {
         this.playCancel();
         hideAllEmotes();
      }
      
      private function onMenu(param1:Entity) : void
      {
         var _loc2_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc5_:Point = null;
         var _loc4_:Number = NaN;
         var _loc6_:Spatial = null;
         var _loc3_:int = 0;
         var _loc10_:Spatial = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         if(!_emotesShown)
         {
            _loc2_ = 360 / _menuIcons.length;
            _loc7_ = 0 - _loc2_ / 2 - 90;
            _loc5_ = new Point(_sfSceneGroup.scene.shellApi.viewportWidth / 2,_sfSceneGroup.scene.shellApi.viewportHeight / 2);
            _loc4_ = 120;
            _loc6_ = _emotesButton.get(Spatial);
            _loc3_ = 0;
            while(_loc3_ < _menuIcons.length)
            {
               _loc10_ = _menuIcons[_loc3_].get(Spatial);
               _loc8_ = _loc4_ * Math.cos(Maths.asRadians(_loc7_ + _loc2_ * _loc3_));
               _loc9_ = _loc4_ * Math.sin(Maths.asRadians(_loc7_ + _loc2_ * _loc3_));
               _loc10_.x = _loc6_.x;
               _loc10_.y = _loc6_.y;
               TweenUtils.entityTo(_menuIcons[_loc3_],Spatial,0.4,{
                  "x":_loc5_.x + _loc8_,
                  "y":_loc5_.y + _loc9_
               },"",_loc3_ * 0.05);
               Display(_menuIcons[_loc3_].get(Display)).visible = true;
               Button(_menuIcons[_loc3_].get(Button)).active = true;
               _menuIcons[_loc3_].add(new ToolTipActive());
               _loc3_++;
            }
            this.playClick();
            _emotesShown = true;
         }
         else
         {
            this.playCancel();
            hideAllEmotes();
         }
      }
      
      private function onEmoteMenu(param1:Entity) : void
      {
         var _loc2_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc5_:Point = null;
         var _loc4_:Number = NaN;
         var _loc6_:Spatial = null;
         var _loc3_:int = 0;
         var _loc10_:Spatial = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         hideGroup(_menuIcons);
         if(!_emotesShown)
         {
            _loc2_ = 360 / _emoteIcons.length;
            _loc7_ = 0 - _loc2_ / 2 - 90;
            _loc5_ = new Point(_sfSceneGroup.scene.shellApi.viewportWidth / 2,_sfSceneGroup.scene.shellApi.viewportHeight / 2);
            _loc4_ = 150;
            _loc6_ = _emotesButton.get(Spatial);
            _loc3_ = 0;
            while(_loc3_ < _emoteIcons.length)
            {
               _loc10_ = _emoteIcons[_loc3_].get(Spatial);
               _loc8_ = _loc4_ * Math.cos(Maths.asRadians(_loc7_ + _loc2_ * _loc3_));
               _loc9_ = _loc4_ * Math.sin(Maths.asRadians(_loc7_ + _loc2_ * _loc3_));
               _loc10_.x = _loc6_.x;
               _loc10_.y = _loc6_.y;
               _loc10_.width = _loc6_.width;
               _loc10_.height = _loc6_.height;
               TweenUtils.entityTo(_emoteIcons[_loc3_],Spatial,0.4,{
                  "x":_loc5_.x + _loc8_,
                  "y":_loc5_.y + _loc9_,
                  "width":_loc6_.width * 1.2,
                  "height":_loc6_.height * 1.2
               },"",_loc3_ * 0.05);
               Display(_emoteIcons[_loc3_].get(Display)).visible = true;
               Button(_emoteIcons[_loc3_].get(Button)).active = true;
               _emoteIcons[_loc3_].add(new ToolTipActive());
               _loc3_++;
            }
            _emotesShown = true;
            EntityUtils.getDisplayObject(_background).visible = true;
         }
         else
         {
            this.playCancel();
            hideAllEmotes();
         }
      }
      
      private function onSayMenu(param1:Entity) : void
      {
         var _loc3_:int = 0;
         var _loc10_:Spatial = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         hideGroup(_menuIcons);
         var _loc2_:Number = 360 / _sayIcons.length;
         var _loc7_:Number = 0 - _loc2_ / 2 - 90;
         var _loc5_:Point = new Point(_sfSceneGroup.scene.shellApi.viewportWidth / 2,_sfSceneGroup.scene.shellApi.viewportHeight / 2);
         var _loc4_:Number = 100;
         var _loc6_:Spatial = _sayButton.get(Spatial);
         _loc3_ = 0;
         while(_loc3_ < _sayIcons.length)
         {
            _loc10_ = _sayIcons[_loc3_].get(Spatial);
            _loc8_ = _loc4_ * Math.cos(Maths.asRadians(_loc7_ + _loc2_ * _loc3_));
            _loc9_ = _loc4_ * Math.sin(Maths.asRadians(_loc7_ + _loc2_ * _loc3_));
            _loc10_.x = _loc6_.x;
            _loc10_.y = _loc6_.y;
            TweenUtils.entityTo(_sayIcons[_loc3_],Spatial,0.4,{
               "x":_loc5_.x + _loc8_,
               "y":_loc5_.y + _loc9_
            },"",_loc3_ * 0.05);
            Display(_sayIcons[_loc3_].get(Display)).visible = true;
            Button(_sayIcons[_loc3_].get(Button)).active = true;
            _sayIcons[_loc3_].add(new ToolTipActive());
            _loc3_++;
         }
      }
      
      private function onThinkMenu(param1:Entity) : void
      {
         var _loc3_:int = 0;
         var _loc10_:Spatial = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         hideGroup(_menuIcons);
         var _loc2_:Number = 360 / _thinkIcons.length;
         var _loc7_:Number = 0 - _loc2_ / 2 - 90;
         var _loc5_:Point = new Point(_sfSceneGroup.scene.shellApi.viewportWidth / 2,_sfSceneGroup.scene.shellApi.viewportHeight / 2);
         var _loc4_:Number = 200;
         var _loc6_:Spatial = _thinkButton.get(Spatial);
         _loc3_ = 0;
         while(_loc3_ < _thinkIcons.length)
         {
            _loc10_ = _thinkIcons[_loc3_].get(Spatial);
            _loc8_ = _loc4_ * Math.cos(Maths.asRadians(_loc7_ + _loc2_ * _loc3_));
            _loc9_ = _loc4_ * Math.sin(Maths.asRadians(_loc7_ + _loc2_ * _loc3_));
            _loc10_.x = _loc6_.x;
            _loc10_.y = _loc6_.y;
            TweenUtils.entityTo(_thinkIcons[_loc3_],Spatial,0.4,{
               "x":_loc5_.x + _loc8_,
               "y":_loc5_.y + _loc9_
            },"",_loc3_ * 0.05);
            Display(_thinkIcons[_loc3_].get(Display)).visible = true;
            Button(_thinkIcons[_loc3_].get(Button)).active = true;
            _thinkIcons[_loc3_].add(new ToolTipActive());
            _loc3_++;
         }
      }
      
      private function onGameMenu(param1:Entity) : void
      {
         var _loc3_:int = 0;
         var _loc10_:Spatial = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         hideGroup(_menuIcons);
         var _loc2_:Number = 360 / _gameIcons.length;
         var _loc7_:Number = 0 - _loc2_ / 2 - 90;
         var _loc5_:Point = new Point(_sfSceneGroup.scene.shellApi.viewportWidth / 2,_sfSceneGroup.scene.shellApi.viewportHeight / 2);
         var _loc4_:Number = 200;
         var _loc6_:Spatial = _gameButton.get(Spatial);
         _loc3_ = 0;
         while(_loc3_ < _gameIcons.length)
         {
            _loc10_ = _gameIcons[_loc3_].get(Spatial);
            _loc8_ = _loc4_ * Math.cos(Maths.asRadians(_loc7_ + _loc2_ * _loc3_));
            _loc9_ = _loc4_ * Math.sin(Maths.asRadians(_loc7_ + _loc2_ * _loc3_));
            _loc10_.x = _loc6_.x;
            _loc10_.y = _loc6_.y;
            TweenUtils.entityTo(_gameIcons[_loc3_],Spatial,0.4,{
               "x":_loc5_.x + _loc8_,
               "y":_loc5_.y + _loc9_
            },"",_loc3_ * 0.05);
            Display(_gameIcons[_loc3_].get(Display)).visible = true;
            Button(_gameIcons[_loc3_].get(Button)).active = true;
            _gameIcons[_loc3_].add(new ToolTipActive());
            _loc3_++;
         }
      }
      
      private function onClose(param1:Entity) : void
      {
      }
      
      private function hideGroup(param1:Vector.<Entity>) : void
      {
         for each(var _loc2_:Entity in param1)
         {
            Display(_loc2_.get(Display)).visible = false;
            Button(_loc2_.get(Button)).active = false;
            _loc2_.remove(ToolTipActive);
         }
      }
      
      private function hideAllEmotes() : void
      {
         hideGroup(_menuIcons);
         hideGroup(_emoteIcons);
         hideGroup(_thinkIcons);
         hideGroup(_sayIcons);
         hideGroup(_gameIcons);
         _emotesShown = false;
         EntityUtils.getDisplayObject(_background).visible = false;
      }
      
      private function onEmote(param1:Entity, param2:String) : void
      {
         var _loc3_:Array = ["stand","walk"];
         if(validEmoteStates.indexOf(CharUtils.getStateType(shellApi.player)) != -1)
         {
            runEmote(param2);
         }
         this.playClick();
         hideAllEmotes();
      }
      
      private function onStatement(param1:Entity, param2:String, param3:String = null) : void
      {
         if(param3 != null)
         {
            runEmote(param3);
         }
         runStatement(param2);
         hideAllEmotes();
      }
      
      public function onThink(param1:Entity, param2:String) : void
      {
         runThink(param2);
         hideAllEmotes();
      }
      
      private function onGame(param1:Entity, param2:String) : void
      {
         runGame(param2);
         hideAllEmotes();
      }
      
      public function runStatement(param1:String = "Hello World!") : void
      {
         var _loc2_:ISFSObject = new SFSObject();
         _loc2_.putUtfString("AT","S");
         _loc2_.putUtfString("M",param1);
         shellApi.smartFox.send(new ExtensionRequest("A",_sfSceneGroup.stampObj(_loc2_),shellApi.smartFox.lastJoinedRoom));
      }
      
      public function runEmote(param1:String = "Laugh") : void
      {
         var _loc2_:ISFSObject = new SFSObject();
         _loc2_.putUtfString("AT","E");
         _loc2_.putUtfString("M",param1);
         shellApi.smartFox.send(new ExtensionRequest("A",_sfSceneGroup.stampObj(_loc2_),shellApi.smartFox.lastJoinedRoom));
      }
      
      private function runThink(param1:String) : void
      {
         var _loc2_:ISFSObject = new SFSObject();
         _loc2_.putUtfString("AT","T");
         _loc2_.putUtfString("M",param1);
         shellApi.smartFox.send(new ExtensionRequest("A",_sfSceneGroup.stampObj(_loc2_),shellApi.smartFox.lastJoinedRoom));
      }
      
      private function runGame(param1:String) : void
      {
         var _loc2_:ISFSObject = new SFSObject();
         _loc2_.putUtfString("AT","GA");
         _loc2_.putUtfString("M",param1);
         shellApi.smartFox.send(new ExtensionRequest("A",_sfSceneGroup.stampObj(_loc2_),shellApi.smartFox.lastJoinedRoom));
      }
      
      public function onGameIcon(param1:Entity, param2:int, param3:String) : void
      {
         var _loc4_:ISFSObject = new SFSObject();
         _loc4_.putUtfString("AT","GI");
         _loc4_.putInt("TU_ID",param2);
         _loc4_.putUtfString("M",param3);
         shellApi.smartFox.send(new ExtensionRequest("A",_sfSceneGroup.stampObj(_loc4_),shellApi.smartFox.lastJoinedRoom));
      }
      
      public function getButton() : Entity
      {
         return _emotesButton;
      }
   }
}

