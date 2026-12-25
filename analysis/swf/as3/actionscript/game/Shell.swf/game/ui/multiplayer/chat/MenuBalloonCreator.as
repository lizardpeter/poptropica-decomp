package game.ui.multiplayer.chat
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.multiplayer.chat.MenuBalloon;
   import game.components.multiplayer.chat.MenuBalloonRow;
   import game.components.multiplayer.chat.MsgBalloon;
   import game.components.smartFox.SFScenePlayer;
   import game.components.ui.ToolTipActive;
   import game.creators.ui.ButtonCreator;
   import game.util.EntityUtils;
   
   public class MenuBalloonCreator
   {
      
      private var _menuBalloonEntity:Entity;
      
      private var _clip:MovieClip;
      
      private var _chat:Chat;
      
      private var _textFormat:TextFormat;
      
      private var _rows:Vector.<Entity> = new Vector.<Entity>();
      
      private var _dividers:Vector.<Entity> = new Vector.<Entity>();
      
      private var _rowsLoaded:int;
      
      private var _msgMenuHeight:Number;
      
      private var _lastSubjectString:String;
      
      public function MenuBalloonCreator(param1:Chat, param2:MovieClip)
      {
         super();
         _chat = param1;
         _clip = param2;
      }
      
      public function create() : Entity
      {
         _menuBalloonEntity = new Entity();
         _menuBalloonEntity = EntityUtils.createSpatialEntity(_chat,_clip);
         var _loc1_:MenuBalloon = new MenuBalloon(_chat.shellApi.smartFox);
         _loc1_.updated.add(updateMenuBalloon);
         _menuBalloonEntity.add(_loc1_);
         _textFormat = new TextFormat();
         _textFormat.align = "center";
         _textFormat.bold = true;
         _textFormat.font = "CreativeBlock BB";
         _textFormat.size = 24;
         _textFormat.color = 0;
         return _menuBalloonEntity;
      }
      
      private function updateMenuBalloon(param1:MenuBalloon) : void
      {
         var _loc5_:Entity = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:SFScenePlayer = MsgBalloon(_chat.msgReceived.get(MsgBalloon)).sfPlayer;
         expandBG();
         switch(_chat.state)
         {
            case Chat.STATE_CHAT_CATEGORIES:
               if(_loc2_)
               {
                  if(_loc2_.last_msg_obj)
                  {
                     if(_loc2_.last_msg_obj.getLong("chat_reply_num") > 0)
                     {
                        _loc5_ = newRow("Reply",_loc2_.last_msg_obj.getInt("chat_message_id"));
                        MenuBalloonRow(_loc5_.get(MenuBalloonRow)).reply = true;
                        _rows.push(_loc5_);
                     }
                  }
               }
               _loc3_ = 0;
               while(_loc3_ < param1.data.length)
               {
                  _rows.push(newRow(param1.data[_loc3_].string,param1.data[_loc3_].id));
                  if(_loc3_ > 0)
                  {
                     _dividers.push(newDivider(Spatial(_rows[_loc3_].get(Spatial)).y - Chat.CHAT_ROW_SPACING / 2));
                  }
                  _loc3_++;
               }
               if(_loc3_ < _rows.length)
               {
                  _dividers.push(newDivider(Spatial(_rows[_loc3_].get(Spatial)).y - Chat.CHAT_ROW_SPACING / 2));
               }
               break;
            case Chat.STATE_CHAT_MESSAGES:
               _loc4_ = 0;
               while(_loc4_ < param1.data.length)
               {
                  _rows.push(newRow(param1.data[_loc4_].string,param1.data[_loc4_].id));
                  if(_loc4_ > 0)
                  {
                     _dividers.push(newDivider(Spatial(_rows[_loc4_].get(Spatial)).y - Chat.CHAT_ROW_SPACING / 2));
                  }
                  _loc4_++;
               }
         }
         resize();
      }
      
      private function newRow(param1:String, param2:int, param3:Object = null) : Entity
      {
         var _loc6_:int = 0;
         var _loc4_:TextField = new TextField();
         _loc4_.width = Chat.CHAT_TEXT_WIDTH;
         _loc4_.height = 25;
         _loc4_.setTextFormat(_textFormat);
         _loc4_.defaultTextFormat = _textFormat;
         _loc4_.embedFonts = true;
         _loc4_.antiAliasType = "normal";
         _loc4_.autoSize = "center";
         _loc4_.wordWrap = true;
         _loc4_.multiline = true;
         _loc4_.maxChars = 0;
         if(param3)
         {
            _loc4_.text = param3.label;
         }
         else
         {
            _loc4_.text = param1;
         }
         _loc4_.mouseEnabled = false;
         _loc4_.mouseWheelEnabled = false;
         _loc4_.x = -_loc4_.width * 0.5;
         var _loc8_:Entity = ButtonCreator.loadButtonEntity("scenes/hub/arcade/chat/chat_option.swf",_chat,onRow,Display(_menuBalloonEntity.get(Display)).displayObject,null,Command.create(createRow,_loc4_,param3),null,false);
         var _loc5_:MenuBalloonRow = new MenuBalloonRow(param1,param2,_chat.state);
         _loc8_.add(_loc5_);
         if(param3)
         {
            _loc5_.buttonHandler = param3.handler;
            _loc5_.buttonParam = param3.param;
         }
         var _loc9_:Number = _loc4_.height + Chat.CHAT_TEXT_Y_BUFFER;
         var _loc7_:Spatial = new Spatial();
         _loc7_.x = 0;
         _loc7_.y = nextRowY();
         _loc7_.height = _loc9_;
         _loc7_.width = Chat.CHAT_ROW_WIDTH;
         _loc8_.add(_loc7_);
         return _loc8_;
      }
      
      private function createRow(param1:Entity, param2:TextField, param3:Object) : void
      {
         var _loc4_:MovieClip = Display(param1.get(Display)).displayObject as MovieClip;
         _loc4_.height = param2.height + Chat.CHAT_TEXT_Y_BUFFER;
         param2.y = _loc4_.height * 0.5 - param2.height * 0.5;
         param2.scaleY /= _loc4_.scaleY;
         param2.y /= _loc4_.scaleY;
         _loc4_.addChild(param2);
         if(param3)
         {
            _loc4_["button"].visible = true;
         }
         Display(_menuBalloonEntity.get(Display)).displayObject.addChild(_loc4_);
         if(!_chat.isOpen)
         {
            param1.remove(ToolTipActive);
         }
         _rowsLoaded = _rowsLoaded + 1;
         if(_rowsLoaded >= _rows.length)
         {
            _chat.chatReady();
         }
      }
      
      private function nextRowY() : Number
      {
         var _loc1_:int = 0;
         var _loc2_:Number = Chat.CHAT_ROW_SPACING;
         _loc1_ = 0;
         while(_loc1_ < _rows.length)
         {
            _loc2_ += Chat.CHAT_ROW_SPACING + Spatial(_rows[_loc1_].get(Spatial)).height;
            _loc1_++;
         }
         return _loc2_;
      }
      
      private function newDivider(param1:Number) : Entity
      {
         var _loc2_:Shape = new Shape();
         _loc2_.graphics.lineStyle(1,0,1);
         _loc2_.graphics.moveTo(Chat.CHAT_TEXT_WIDTH / -2,0);
         _loc2_.graphics.lineTo(Chat.CHAT_TEXT_WIDTH / 2,0);
         var _loc4_:DisplayObjectContainer = new Sprite();
         _loc4_.addChild(_loc2_);
         Display(_menuBalloonEntity.get(Display)).displayObject.addChild(_loc4_);
         var _loc3_:Entity = EntityUtils.createSpatialEntity(_chat,_loc4_);
         Spatial(_loc3_.get(Spatial)).x = 0;
         Spatial(_loc3_.get(Spatial)).y = param1;
         return _loc3_;
      }
      
      private function resize() : void
      {
         var _loc4_:Number = Chat.CHAT_ROW_SPACING + Chat.CHAT_BUBBLE_SHADOW_HEIGHT;
         for each(var _loc3_:Entity in _rows)
         {
            _loc4_ += Spatial(_loc3_.get(Spatial)).height + Chat.CHAT_ROW_SPACING;
         }
         var _loc1_:DisplayObject = Display(_menuBalloonEntity.get(Display)).displayObject["bg"] as DisplayObject;
         _loc1_.height = _loc4_;
         var _loc2_:Rectangle = _loc1_.getBounds(Display(_menuBalloonEntity.get(Display)).displayObject);
         _loc1_.y -= _loc2_.y;
         _msgMenuHeight = _loc4_;
      }
      
      private function reset() : void
      {
         collapseBG();
         _rowsLoaded = 0;
         clear();
      }
      
      private function onRow(param1:Entity) : void
      {
         var _loc2_:String = null;
         var _loc3_:MenuBalloonRow = param1.get(MenuBalloonRow);
         switch(_chat.state)
         {
            case Chat.STATE_CHAT_CATEGORIES:
               _lastSubjectString = _loc3_.string;
               _chat.shellApi.track("ChatSubject",_loc3_.string);
               _chat.state = Chat.STATE_CHAT_MESSAGES;
               reset();
               if(!_loc3_.reply)
               {
                  MenuBalloon(_menuBalloonEntity.get(MenuBalloon)).getMessages(_loc3_.id);
               }
               else
               {
                  MenuBalloon(_menuBalloonEntity.get(MenuBalloon)).getReplies(_loc3_.id);
               }
               Display(_chat.backButton.get(Display)).visible = true;
               break;
            case Chat.STATE_CHAT_MESSAGES:
               _chat.send(_loc3_);
               _loc2_ = _loc3_.string;
               if(_loc2_.length > 64)
               {
                  _loc2_ = _loc2_.slice(0,64);
               }
               _chat.shellApi.track("ChatText",_loc2_,_lastSubjectString);
               if(_loc3_.buttonHandler)
               {
                  if(_chat.sfSceneGroup.scene[_loc3_.buttonHandler])
                  {
                     _chat.sfSceneGroup.scene[_loc3_.buttonHandler](_chat.targetedPlayer,_loc3_.buttonParam);
                  }
               }
               _chat.close();
         }
      }
      
      public function back() : void
      {
         reset();
         MenuBalloon(_menuBalloonEntity.get(MenuBalloon)).back();
      }
      
      public function clear() : void
      {
         for each(var _loc2_:Entity in _rows)
         {
            _chat.removeEntity(_loc2_);
         }
         for each(var _loc1_:Entity in _dividers)
         {
            _chat.removeEntity(_loc1_);
         }
         _rows = new Vector.<Entity>();
         _dividers = new Vector.<Entity>();
      }
      
      public function expandBG() : void
      {
         var _loc1_:DisplayObjectContainer = Display(_menuBalloonEntity.get(Display)).displayObject["bg"] as DisplayObjectContainer;
         _loc1_.visible = true;
         var _loc2_:DisplayObjectContainer = Display(_menuBalloonEntity.get(Display)).displayObject["portrait"]["loading"] as DisplayObjectContainer;
         _loc2_.visible = false;
      }
      
      public function collapseBG() : void
      {
         var _loc1_:DisplayObjectContainer = Display(_menuBalloonEntity.get(Display)).displayObject["bg"] as DisplayObjectContainer;
         _loc1_.visible = false;
         var _loc2_:DisplayObjectContainer = Display(_menuBalloonEntity.get(Display)).displayObject["portrait"]["loading"] as DisplayObjectContainer;
         _loc2_.visible = true;
      }
      
      public function hideToolTips() : void
      {
         for each(var _loc1_:Entity in _rows)
         {
            _loc1_.remove(ToolTipActive);
         }
      }
      
      public function showToolTips() : void
      {
         for each(var _loc1_:Entity in _rows)
         {
            _loc1_.add(new ToolTipActive());
         }
      }
      
      public function get msgMenuHeight() : Number
      {
         return _msgMenuHeight;
      }
   }
}

