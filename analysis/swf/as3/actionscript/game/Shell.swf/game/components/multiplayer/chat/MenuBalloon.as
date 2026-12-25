package game.components.multiplayer.chat
{
   import ash.core.Component;
   import com.smartfoxserver.v2.SmartFox;
   import com.smartfoxserver.v2.core.SFSEvent;
   import com.smartfoxserver.v2.entities.data.ISFSArray;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   import com.smartfoxserver.v2.entities.data.SFSArray;
   import com.smartfoxserver.v2.entities.data.SFSObject;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   import org.osflash.signals.Signal;
   
   public class MenuBalloon extends Component
   {
      
      public var updated:Signal = new Signal(MenuBalloon);
      
      public var data:Vector.<Object>;
      
      public var stored:Vector.<Object>;
      
      private var _smartFox:SmartFox;
      
      public function MenuBalloon(param1:SmartFox)
      {
         super();
         _smartFox = param1;
         _smartFox.addEventListener("extensionResponse",onSFSExtension);
      }
      
      public function getCategories(param1:Array = null) : void
      {
         var _loc2_:ISFSObject = new SFSObject();
         if(param1)
         {
            _loc2_.putSFSArray("C_KW",SFSArray.newFromArray(param1));
         }
         _smartFox.send(new ExtensionRequest("C",_loc2_,_smartFox.lastJoinedRoom));
      }
      
      public function getMessages(param1:int) : void
      {
         var _loc2_:ISFSObject = new SFSObject();
         _loc2_.putInt("CC_ID",param1);
         _smartFox.send(new ExtensionRequest("CM",_loc2_,_smartFox.lastJoinedRoom));
      }
      
      public function getReplies(param1:int) : void
      {
         var _loc2_:ISFSObject = new SFSObject();
         _loc2_.putInt("CM_ID",param1);
         _smartFox.send(new ExtensionRequest("CR",_loc2_,_smartFox.lastJoinedRoom));
      }
      
      public function back() : void
      {
         data = stored;
         updated.dispatch(this);
      }
      
      private function onSFSExtension(param1:SFSEvent) : void
      {
         switch(param1.params.cmd)
         {
            case "C":
               parseCategories(param1.params.params as ISFSObject);
               break;
            case "CM":
               parseMessages(param1.params.params as ISFSObject);
               break;
            case "CR":
               parseMessages(param1.params.params as ISFSObject);
         }
      }
      
      private function parseCategories(param1:ISFSObject) : void
      {
         var _loc3_:int = 0;
         var _loc4_:ISFSObject = null;
         data = new Vector.<Object>();
         var _loc2_:ISFSArray = param1.getSFSArray("CC");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.size())
         {
            _loc4_ = _loc2_.getSFSObject(_loc3_);
            data.push({
               "string":_loc4_.getUtfString("chat_keyword_name"),
               "id":_loc4_.getInt("chat_keyword_id")
            });
            _loc3_++;
         }
         stored = data;
         updated.dispatch(this);
      }
      
      private function parseMessages(param1:ISFSObject) : void
      {
         var _loc3_:int = 0;
         var _loc4_:ISFSObject = null;
         data = new Vector.<Object>();
         var _loc2_:ISFSArray = param1.getSFSArray("CMM");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.size())
         {
            _loc4_ = _loc2_.getSFSObject(_loc3_);
            data.push({
               "string":_loc4_.getUtfString("chat_message"),
               "id":_loc4_.getInt("chat_message_id")
            });
            _loc3_++;
         }
         updated.dispatch(this);
      }
      
      override public function destroy() : void
      {
         _smartFox.removeEventListener("extensionResponse",onSFSExtension);
         _smartFox = null;
         data = null;
         stored = null;
         updated = null;
         super.destroy();
      }
   }
}

