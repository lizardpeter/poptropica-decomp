package game.ui.multiplayer.chat
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.group.Group;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.multiplayer.chat.MsgBalloon;
   import game.util.EntityUtils;
   
   public class MsgBalloonCreator
   {
      
      private var _entity:Entity;
      
      private var _clip:MovieClip;
      
      private var _group:Group;
      
      private var _msgText:TextField;
      
      public function MsgBalloonCreator(param1:Group, param2:MovieClip)
      {
         super();
         _group = param1;
         _clip = param2;
      }
      
      public function create() : Entity
      {
         _entity = new Entity();
         _entity = EntityUtils.createSpatialEntity(_group,_clip);
         var _loc1_:MsgBalloon = new MsgBalloon();
         _loc1_.updated.add(updateMsgBalloon);
         _entity.add(_loc1_);
         var _loc2_:TextFormat = new TextFormat();
         _loc2_.align = "center";
         _loc2_.bold = true;
         _loc2_.font = "CreativeBlock BB";
         _loc2_.size = 24;
         _loc2_.color = 0;
         _msgText = new TextField();
         _msgText.width = Chat.CHAT_TEXT_WIDTH;
         _msgText.height = 25;
         _msgText.setTextFormat(_loc2_);
         _msgText.defaultTextFormat = _loc2_;
         _msgText.embedFonts = true;
         _msgText.antiAliasType = "normal";
         _msgText.autoSize = "center";
         _msgText.wordWrap = true;
         _msgText.multiline = true;
         _msgText.maxChars = 0;
         _msgText.text = "";
         _msgText.mouseEnabled = false;
         _msgText.mouseWheelEnabled = false;
         _msgText.x = -_msgText.width * 0.5;
         _clip.addChild(_msgText);
         return _entity;
      }
      
      private function updateMsgBalloon(param1:MsgBalloon) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:Rectangle = null;
         Display(_entity.get(Display)).visible = false;
         if(param1.msg)
         {
            _msgText.text = param1.msg;
            _loc2_ = Display(_entity.get(Display)).displayObject["bg"];
            _loc2_.height = _msgText.height + Chat.CHAT_TEXT_Y_BUFFER;
            _msgText.y = (_loc2_.height - Chat.CHAT_BUBBLE_SHADOW_HEIGHT) * 0.5 - _msgText.height * 0.5;
            _loc3_ = _loc2_.getBounds(Display(_entity.get(Display)).displayObject);
            _loc2_.y -= _loc3_.y;
         }
      }
   }
}

