package game.ui.multiplayer.chat
{
   import ash.core.Entity;
   import com.greensock.easing.Elastic;
   import com.smartfoxserver.v2.entities.User;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   import com.smartfoxserver.v2.entities.data.SFSObject;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.UIView;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.entity.character.Character;
   import game.components.entity.character.Talk;
   import game.components.multiplayer.chat.MenuBalloon;
   import game.components.multiplayer.chat.MenuBalloonRow;
   import game.components.multiplayer.chat.MsgBalloon;
   import game.components.smartFox.SFScenePlayer;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.WordBalloonCreator;
   import game.data.TimedEvent;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.display.BitmapWrapper;
   import game.scene.template.CharacterGroup;
   import game.scene.template.SFSceneGroup;
   import game.scene.template.SceneUIGroup;
   import game.ui.hud.Hud;
   import game.util.AudioUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TweenUtils;
   import org.osflash.signals.Signal;
   
   public class Chat extends UIView
   {
      
      public static var GROUP_ID:String = "chat";
      
      public static var CHAT_ROW_SPACING:int = 5;
      
      public static var CHAT_ROW_DEFAULT_HEIGHT:int = 58;
      
      public static var CHAT_ROW_WIDTH:int = 366;
      
      public static var CHAT_TEXT_WIDTH:int = 310;
      
      public static var CHAT_TEXT_Y_BUFFER:int = 34;
      
      public static var CHAT_BUBBLE_SHADOW_HEIGHT:Number = 6.5;
      
      public static var STATE_CHAT_CLOSED:int = 0;
      
      public static var STATE_CHAT_CATEGORIES:int = 1;
      
      public static var STATE_CHAT_MESSAGES:int = 2;
      
      public static const TRACK_CHAT_OPENED:String = "ChatClickedAS3";
      
      public static const TRACK_CHAT_SUBJECT:String = "ChatSubject";
      
      public static const TRACK_CHAT_TEXT:String = "ChatText";
      
      public static const CMD_GET_CHAT:String = "C";
      
      public static const CMD_GET_MESSAGES:String = "CM";
      
      public static const CMD_GET_REPLIES:String = "CR";
      
      public static const KEY_CHAT_CATEGORIES:String = "CC";
      
      public static const KEY_CHAT_CATEGORY_ID:String = "CC_ID";
      
      public static const KEY_CHAT_MESSAGE_ID:String = "CM_ID";
      
      public static const KEY_CHAT_KEYWORDS:String = "C_KW";
      
      public static const KEY_CHAT_MESSAGES:String = "CMM";
      
      public var chatOpen:Signal = new Signal(Boolean);
      
      public var state:int;
      
      private var _targetedPlayer:Entity;
      
      private var _lastSubjectString:String;
      
      private var _optionsLoaded:int = 0;
      
      private var _msgBalloon:Entity;
      
      private var _menuBalloon:Entity;
      
      private var _msgBalloonCreator:MsgBalloonCreator;
      
      private var _menuBalloonCreator:MenuBalloonCreator;
      
      private var _clip:MovieClip;
      
      private var _sfSceneGroup:SFSceneGroup;
      
      private var _background:Entity;
      
      private var _backgroundTint:BitmapWrapper;
      
      private var _textFormat:TextFormat;
      
      private var _msgText:TextField;
      
      private var _chatCharGroup:CharacterGroup;
      
      private var _targetPortrait:Entity;
      
      private var _playerPortrait:Entity;
      
      private var _targetLook:LookData;
      
      private var _hud:Hud;
      
      private var _backButton:Entity;
      
      private var _closeButton:Entity;
      
      private var _chatOpen:Boolean;
      
      public function Chat(param1:SFSceneGroup)
      {
         _sfSceneGroup = param1;
         super();
         super.id = GROUP_ID;
      }
      
      override public function added() : void
      {
         shellApi.loadFile(shellApi.assetPrefix + "scenes/hub/arcade/chat/chat.swf",buildChat);
      }
      
      override public function destroy() : void
      {
         chatOpen.removeAll();
         chatOpen = null;
         _lastSubjectString = null;
         _clip = null;
         _backgroundTint = null;
         _textFormat = null;
         _msgText = null;
         _targetLook = null;
         _hud = null;
         super.destroy();
      }
      
      private function buildChat(param1:MovieClip) : void
      {
         _clip = param1;
         _sfSceneGroup.scene.overlayContainer.addChild(param1);
         _msgBalloonCreator = new MsgBalloonCreator(this,param1["msg_recieved"] as MovieClip);
         _menuBalloonCreator = new MenuBalloonCreator(this,param1["msg_menu"] as MovieClip);
         _msgBalloon = _msgBalloonCreator.create();
         _menuBalloon = _menuBalloonCreator.create();
         _chatCharGroup = new CharacterGroup();
         _chatCharGroup.id = "charCharGroup";
         _chatCharGroup.setupGroup(this);
         var _loc3_:LookConverter = new LookConverter();
         var _loc5_:LookData = _targetLook = _loc3_.lookDataFromPlayerLook(shellApi.profileManager.active.look);
         _playerPortrait = _chatCharGroup.createDummy("player",_loc5_,"left","",Display(_menuBalloon.get(Display)).displayObject["portrait"]["avatarHolder"],this,null,true,NaN,"dummy");
         Character(_playerPortrait.get(Character)).costumizable = false;
         _targetPortrait = _chatCharGroup.createDummy("target",_targetLook,"right","",Display(_msgBalloon.get(Display)).displayObject["portrait"]["avatarHolder"],this,null,true,NaN,"dummy");
         _targetPortrait.add(new Talk());
         Character(_targetPortrait.get(Character)).costumizable = false;
         Display(_msgBalloon.get(Display)).visible = false;
         Display(_menuBalloon.get(Display)).visible = false;
         _background = new Entity();
         var _loc4_:MovieClip = new MovieClip();
         _loc4_.graphics.beginFill(0);
         _loc4_.graphics.drawRect(0,0,shellApi.viewportWidth,shellApi.viewportHeight);
         _loc4_.graphics.endFill();
         _backgroundTint = super.convertToBitmap(_loc4_);
         _loc4_.alpha = 0.4;
         _sfSceneGroup.scene.overlayContainer.addChildAt(_loc4_,0);
         _background.add(new Display(_loc4_));
         _loc4_.visible = false;
         var _loc6_:Interaction = InteractionCreator.addToEntity(_background,["click"],_loc4_);
         _loc6_.click.add(close);
         super.addEntity(_background);
         var _loc7_:SceneUIGroup = _sfSceneGroup.scene.getGroupById("ui") as SceneUIGroup;
         _hud = _loc7_.hud as Hud;
         _closeButton = ButtonCreator.createButtonEntity(param1["closeButton"],this,onClose,null,null,null,false);
         _backButton = ButtonCreator.createButtonEntity(param1["backButton"],this,onBack,null,null,null,false);
         var _loc2_:Spatial = _closeButton.get(Spatial);
         _loc2_.x = shellApi.camera.viewportWidth - _loc2_.width * 0.6;
         _loc2_.y = _loc2_.height * 0.6;
         var _loc8_:Spatial = _backButton.get(Spatial);
         _loc8_.x = _loc2_.x - _loc8_.width * 0.6 - _loc2_.width * 0.5;
         _loc8_.y = _loc8_.height * 0.6;
         Display(_closeButton.get(Display)).visible = false;
         Display(_backButton.get(Display)).visible = false;
      }
      
      public function chatReady() : void
      {
         if(_chatOpen)
         {
            if(MsgBalloon(_msgBalloon.get(MsgBalloon)).msg && MsgBalloon(_msgBalloon.get(MsgBalloon)).msg != "")
            {
               Display(_msgBalloon.get(Display)).visible = true;
            }
            Display(_menuBalloon.get(Display)).visible = true;
         }
         centerBalloons();
      }
      
      public function openChat(param1:Entity) : void
      {
         var _loc2_:String = null;
         var _loc5_:Number = NaN;
         this.state = STATE_CHAT_CATEGORIES;
         _targetedPlayer = param1;
         EntityUtils.getDisplayObject(_background).visible = true;
         var _loc3_:SFScenePlayer = param1.get(SFScenePlayer);
         MsgBalloon(_msgBalloon.get(MsgBalloon)).sfPlayer = _loc3_;
         SkinUtils.removeLook(_targetPortrait,_targetLook);
         _targetLook = SkinUtils.getLook(param1);
         SkinUtils.applyLook(_targetPortrait,_targetLook);
         if(_loc3_.last_msg_obj)
         {
            _loc2_ = _loc3_.last_msg_obj.getUtfString("chat_message");
         }
         if(_loc2_ != null && _loc2_ != "")
         {
            Display(_msgBalloon.get(Display)).visible = true;
            MsgBalloon(_msgBalloon.get(MsgBalloon)).msg = _loc2_;
            _loc5_ = WordBalloonCreator.getDialogTime(_loc2_,super.shellApi.profileManager.active.dialogSpeed);
            Talk(_targetPortrait.get(Talk)).isStart = true;
            SceneUtil.addTimedEvent(this,new TimedEvent(_loc5_,1,stopTalkAni));
         }
         else
         {
            MsgBalloon(_msgBalloon.get(MsgBalloon)).msg = null;
         }
         MenuBalloon(_menuBalloon.get(MenuBalloon)).getCategories();
         chatOpen.dispatch(true);
         _hud.show(false);
         shellApi.track("ChatClickedAS3",shellApi.sceneName);
         if(!_chatOpen)
         {
            _menuBalloonCreator.showToolTips();
            _chatOpen = true;
         }
         Display(_closeButton.get(Display)).visible = true;
         var _loc4_:ISFSObject = new SFSObject();
         _loc4_.putUtfString("AT","T");
         _loc4_.putInt("TU_ID",SFScenePlayer(_sfSceneGroup.mySFPlayer.get(SFScenePlayer)).user.id);
         shellApi.smartFox.send(new ExtensionRequest("A",_sfSceneGroup.stampObj(_loc4_),shellApi.smartFox.lastJoinedRoom));
         AudioUtils.play(this,"effects/GUI_onClick.mp3");
      }
      
      public function send(param1:MenuBalloonRow) : void
      {
         var _loc3_:User = MsgBalloon(_msgBalloon.get(MsgBalloon)).sfPlayer.user;
         var _loc2_:ISFSObject = new SFSObject();
         _loc2_.putInt("TU_ID",_loc3_.id);
         _loc2_.putUtfString("AT","C");
         _loc2_.putInt("CM_ID",param1.id);
         shellApi.smartFox.send(new ExtensionRequest("A",_sfSceneGroup.stampObj(_loc2_),shellApi.smartFox.lastJoinedRoom));
      }
      
      private function centerBalloons() : void
      {
         var _loc2_:Spatial = _msgBalloon.get(Spatial);
         _loc2_.scaleX = 1;
         _loc2_.scaleY = 1;
         var _loc3_:Spatial = _menuBalloon.get(Spatial);
         _loc3_.scaleX = 1;
         _loc3_.scaleY = 1;
         var _loc1_:Vector.<Point> = balloonCenterPoints();
         if(PerformanceUtils.qualityLevel > 40)
         {
            TweenUtils.entityTo(_msgBalloon,Spatial,1,{
               "x":_loc1_[0].x,
               "y":_loc1_[0].y,
               "scale":1,
               "ease":Elastic.easeOut
            });
            TweenUtils.entityTo(_menuBalloon,Spatial,1.2,{
               "x":_loc1_[1].x,
               "y":_loc1_[1].y,
               "scale":1,
               "ease":Elastic.easeOut
            });
         }
         else
         {
            _loc2_.x = _loc1_[0].x;
            _loc2_.y = _loc1_[0].y;
            _loc3_.x = _loc1_[1].x;
            _loc3_.y = _loc1_[1].y;
         }
      }
      
      private function balloonsFromTarget(param1:Entity) : void
      {
         var _loc5_:Spatial = null;
         var _loc4_:Vector.<Point> = undefined;
         var _loc3_:Spatial = _msgBalloon.get(Spatial);
         _loc3_.scaleX = 1;
         _loc3_.scaleY = 1;
         var _loc6_:Spatial = _menuBalloon.get(Spatial);
         _loc6_.scaleX = 1;
         _loc6_.scaleY = 1;
         var _loc2_:Vector.<Point> = balloonCenterPoints();
         if(PerformanceUtils.qualityLevel > 40)
         {
            _loc5_ = param1.get(Spatial);
            _loc4_ = balloonCenterPoints(new Point(_loc5_.x,_loc5_.y));
            _loc4_[0] = DisplayUtils.localToLocalPoint(_loc4_[0],_sfSceneGroup.scene.hitContainer,_sfSceneGroup.scene.overlayContainer);
            _loc4_[1] = DisplayUtils.localToLocalPoint(_loc4_[1],_sfSceneGroup.scene.hitContainer,_sfSceneGroup.scene.overlayContainer);
            _loc4_[0] = Point.interpolate(_loc4_[0],_loc2_[0],0.5);
            _loc4_[1] = Point.interpolate(_loc4_[1],_loc2_[1],0.5);
            _loc3_.x = _loc4_[0].x;
            _loc3_.y = _loc4_[0].y;
            _loc6_.x = _loc4_[1].x;
            _loc6_.y = _loc4_[1].y;
            _loc3_.scaleX = 0.8;
            _loc3_.scaleY = 0.8;
            _loc6_.scaleX = 0.8;
            _loc6_.scaleY = 0.8;
            TweenUtils.entityTo(_msgBalloon,Spatial,1,{
               "x":_loc2_[0].x,
               "y":_loc2_[0].y,
               "scale":1,
               "ease":Elastic.easeOut
            });
            TweenUtils.entityTo(_menuBalloon,Spatial,1.2,{
               "x":_loc2_[1].x,
               "y":_loc2_[1].y,
               "scale":1,
               "ease":Elastic.easeOut
            });
         }
         else
         {
            _loc3_.x = _loc2_[0].x;
            _loc3_.y = _loc2_[0].y;
            _loc6_.x = _loc2_[1].x;
            _loc6_.y = _loc2_[1].y;
         }
      }
      
      private function balloonCenterPoints(param1:Point = null) : Vector.<Point>
      {
         var _loc7_:Vector.<Point> = new Vector.<Point>();
         var _loc5_:Spatial = _msgBalloon.get(Spatial);
         var _loc8_:Spatial = new Spatial();
         _loc8_.height = _menuBalloonCreator.msgMenuHeight;
         var _loc2_:Number = _loc8_.height / _loc8_.scaleY + _loc5_.height / _loc5_.scaleY;
         var _loc4_:Point = new Point();
         var _loc6_:Point = new Point();
         var _loc3_:Number = Display(_msgBalloon.get(Display)).displayObject["bg"].height * _loc5_.scaleY;
         if(!param1)
         {
            if(MsgBalloon(_msgBalloon.get(MsgBalloon)).msg && MsgBalloon(_msgBalloon.get(MsgBalloon)).msg != "")
            {
               _loc4_.x = shellApi.camera.viewportWidth * 0.5;
               _loc4_.y = shellApi.camera.viewportHeight * 0.5 - _loc3_ - _loc8_.height * 0.4;
               _loc6_.x = shellApi.camera.viewportWidth * 0.5;
               _loc6_.y = shellApi.camera.viewportHeight * 0.5 - _loc8_.height * 0.4;
            }
            else
            {
               _loc4_.x = _loc6_.x = shellApi.camera.viewportWidth * 0.5;
               _loc4_.y = _loc6_.y = shellApi.camera.viewportHeight * 0.5 - _loc3_ - _loc8_.height * 0.4;
            }
         }
         else
         {
            _loc4_.x = param1.x;
            _loc4_.y = param1.y - _loc3_ - _loc8_.height * 0.5;
            _loc6_.x = param1.x;
            _loc6_.y = param1.y - _loc8_.height * 0.5;
         }
         _loc7_[0] = _loc4_;
         _loc7_[1] = _loc6_;
         return _loc7_;
      }
      
      public function close(... rest) : void
      {
         this.state = STATE_CHAT_CLOSED;
         _chatOpen = false;
         EntityUtils.getDisplayObject(_background).visible = false;
         Display(_msgBalloon.get(Display)).visible = false;
         Display(_menuBalloon.get(Display)).visible = false;
         _menuBalloonCreator.hideToolTips();
         _menuBalloonCreator.clear();
         var _loc3_:Talk = _targetPortrait.get(Talk);
         _loc3_.isStart = false;
         _loc3_.isEnd = false;
         chatOpen.dispatch(false);
         _hud.show();
         Display(_closeButton.get(Display)).visible = false;
         Display(_backButton.get(Display)).visible = false;
         var _loc2_:ISFSObject = new SFSObject();
         _loc2_.putUtfString("AT","CA");
         _loc2_.putInt("TU_ID",SFScenePlayer(_sfSceneGroup.mySFPlayer.get(SFScenePlayer)).user.id);
         shellApi.smartFox.send(new ExtensionRequest("A",_sfSceneGroup.stampObj(_loc2_),shellApi.smartFox.lastJoinedRoom));
      }
      
      private function onClose(param1:Entity) : void
      {
         AudioUtils.play(this,"effects/ui_close_cancel.mp3");
         close();
      }
      
      private function onBack(param1:Entity) : void
      {
         this.state = STATE_CHAT_CATEGORIES;
         Display(_backButton.get(Display)).visible = false;
         _menuBalloonCreator.back();
      }
      
      private function stopTalkAni() : void
      {
         var _loc1_:Talk = _targetPortrait.get(Talk);
         if(_loc1_ != null)
         {
            _loc1_.isEnd = true;
         }
      }
      
      public function get msgReceived() : Entity
      {
         return _msgBalloon;
      }
      
      public function get msgMenu() : Entity
      {
         return _menuBalloon;
      }
      
      public function get isOpen() : Boolean
      {
         return _chatOpen;
      }
      
      public function get backButton() : Entity
      {
         return _backButton;
      }
      
      public function get sfSceneGroup() : SFSceneGroup
      {
         return _sfSceneGroup;
      }
      
      public function get targetedPlayer() : Entity
      {
         return _targetedPlayer;
      }
   }
}

