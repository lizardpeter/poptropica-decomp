package game.data.scene.characterDialog
{
   import engine.group.Group;
   import flash.utils.Dictionary;
   import game.managers.LanguageManager;
   import game.util.DataUtils;
   
   public class DialogParser
   {
      
      public static const CONVERSATION:String = "conversation";
      
      public static const QUESTION:String = "question";
      
      public static const ANSWER:String = "answer";
      
      public static const STATEMENT:String = "statement";
      
      public static const RANDOM_SET:String = "randomSet";
      
      private var _group:Group;
      
      private var _scene:String;
      
      public function DialogParser(param1:Group)
      {
         super();
         this._group = param1;
         var _loc2_:String = this._group.shellApi.sceneName;
         this._scene = _loc2_.slice(0,1).toLowerCase() + _loc2_.slice(1);
      }
      
      public function parse(param1:XML) : Dictionary
      {
         var _loc6_:XMLList = null;
         var _loc5_:String = null;
         var _loc4_:uint = 0;
         var _loc7_:uint = 0;
         var _loc3_:Dictionary = new Dictionary(true);
         var _loc2_:XMLList = param1.children() as XMLList;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length())
         {
            _loc6_ = _loc2_[_loc4_].children();
            _loc5_ = _loc2_[_loc4_].attribute("id");
            _loc3_[_loc5_] = new Dictionary();
            _loc7_ = 0;
            while(_loc7_ < _loc6_.length())
            {
               parseDialog(_loc6_[_loc7_],_loc3_[_loc5_],_loc5_);
               _loc7_++;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function parseDialog(param1:XML, param2:Dictionary, param3:String) : void
      {
         var _loc6_:String = null;
         var _loc5_:DialogData = null;
         var _loc4_:String = String(param1.name());
         if(_loc4_ == "conversation")
         {
            parseConversation(param1,param2,param3);
         }
         else if(_loc4_ == "statement")
         {
            _loc5_ = create(param1,"statement");
            _loc5_.entityID = param3;
            if(_loc5_.event == null)
            {
               _loc5_.event = "default";
            }
            _loc6_ = _loc5_.event;
            if(_loc5_.id != null)
            {
               _loc6_ = _loc5_.id;
            }
            param2[_loc6_] = _loc5_;
         }
         else if(_loc4_ == "randomSet")
         {
            _loc6_ = DataUtils.getString(param1.attribute("id"));
            _loc5_ = new DialogData();
            _loc5_.id = _loc6_;
            if(_loc6_ == null)
            {
               _loc6_ = DataUtils.getString(param1.attribute("event"));
            }
            if(_loc6_ == null)
            {
               _loc6_ = "default";
            }
            _loc5_.event = _loc6_;
            _loc5_.dialogSet = getDialogDataListFromXML(param1);
            param2[_loc6_] = _loc5_;
         }
      }
      
      private function getDialogDataListFromXML(param1:XML) : Vector.<DialogData>
      {
         var _loc4_:uint = 0;
         var _loc2_:Vector.<DialogData> = new Vector.<DialogData>();
         var _loc3_:XMLList = param1.children();
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length())
         {
            _loc2_.push(create(_loc3_[_loc4_],String(param1.name())));
            _loc4_++;
         }
         return _loc2_;
      }
      
      private function findUniqueKey(param1:DialogData, param2:Dictionary) : void
      {
         var _loc3_:int = 0;
         if(param2["default"] != null)
         {
            _loc3_ = 0;
            while(param2["default" + _loc3_] != null)
            {
               _loc3_++;
            }
            param2["default" + _loc3_] = param2;
         }
      }
      
      private function parseConversation(param1:XML, param2:Dictionary, param3:String) : void
      {
         var _loc12_:XMLList = null;
         var _loc4_:* = null;
         var _loc9_:XML = null;
         var _loc8_:Exchange = null;
         var _loc14_:String = null;
         var _loc5_:uint = 0;
         var _loc7_:uint = 0;
         var _loc6_:XMLList = param1.children();
         var _loc13_:Conversation = new Conversation();
         _loc13_.questions = new Vector.<Exchange>();
         _loc13_.entityId = param3;
         var _loc10_:String = DataUtils.getString(param1.attribute("id"));
         _loc13_.forceSpeaker = DataUtils.getBoolean(param1.attribute("forceSpeaker"));
         var _loc11_:String = DataUtils.getString(param1.attribute("event"));
         _loc13_.triggeredByEvent = DataUtils.getString(param1.attribute("triggeredByEvent"));
         if(_loc11_ == null)
         {
            if(_loc13_.triggeredByEvent != null)
            {
               _loc11_ = _loc13_.triggeredByEvent;
            }
            else
            {
               _loc11_ = "default";
            }
         }
         _loc13_.id = _loc10_;
         _loc13_.event = _loc11_;
         if(_loc10_)
         {
            _loc14_ = _loc10_;
         }
         else
         {
            _loc14_ = _loc11_;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length())
         {
            _loc12_ = XML(_loc6_[_loc5_]).children();
            _loc8_ = new Exchange();
            _loc7_ = 0;
            while(_loc7_ < _loc12_.length())
            {
               _loc9_ = _loc12_[_loc7_];
               if(String(_loc9_.name()) == "question")
               {
                  _loc8_.question = create(_loc9_,"question",_loc10_ + "question" + _loc5_);
                  _loc8_.question.entityID = param3;
               }
               else if(String(_loc9_.name()) == "answer")
               {
                  _loc8_.answer = create(_loc9_,"answer",_loc10_ + "answer" + _loc5_);
                  _loc8_.answer.entityID = param3;
               }
               else
               {
                  trace("DialogParser :: Error, unknown exchange type.");
               }
               _loc7_++;
            }
            _loc13_.questions.unshift(_loc8_);
            _loc5_++;
         }
         param2[_loc14_] = _loc13_;
      }
      
      private function create(param1:XML, param2:String = null, param3:String = null) : DialogData
      {
         var _loc7_:DialogTriggerEvent = null;
         var _loc9_:String = null;
         var _loc5_:String = null;
         var _loc6_:DialogData = new DialogData();
         var _loc8_:String = DataUtils.getString(param1.attribute("triggerEvent"));
         var _loc11_:String = DataUtils.getString(param1.attribute("id"));
         if(param2 == null)
         {
            param2 = DataUtils.getString(param1.attribute("type"));
         }
         if(_loc11_ != null)
         {
            param3 = _loc11_;
         }
         var _loc12_:LanguageManager = LanguageManager(this._group.shellApi.getManager(LanguageManager));
         var _loc4_:String = DataUtils.getString(param1.toString());
         if(DataUtils.validString(_loc4_))
         {
            if(_loc4_.search(/text\d/) != -1)
            {
               if(_loc4_.indexOf(".") == -1)
               {
                  _loc4_ = "island." + this._scene + "." + _loc4_;
               }
               else
               {
                  _loc4_ = "island." + _loc4_;
               }
               _loc9_ = _loc12_.get(_loc4_);
               if(_loc9_)
               {
                  _loc4_ = _loc9_;
               }
            }
         }
         _loc6_.dialog = _loc4_;
         _loc6_.id = param3;
         _loc6_.type = param2;
         _loc6_.link = DataUtils.getString(param1.attribute("link"));
         _loc6_.triggeredByEvent = DataUtils.getString(param1.attribute("triggeredByEvent"));
         _loc6_.linkEntityId = DataUtils.getString(param1.attribute("linkEntityId"));
         _loc6_.timeOverride = DataUtils.useNumber(param1.attribute("timeOverride"),NaN);
         _loc6_.forceOnScreen = DataUtils.getBoolean(param1.attribute("forceOnScreen"));
         _loc6_.audioUrl = DataUtils.getString(param1.attribute("audioUrl"));
         if(DataUtils.getString(param1.attribute("style")) != "" && DataUtils.getString(param1.attribute("style")) != null)
         {
            _loc6_.style = DataUtils.getString(param1.attribute("style"));
         }
         if(_loc6_.audioUrl)
         {
            _loc6_.audioUrl = _group.shellApi.preferredLanguage + "/" + _loc6_.audioUrl;
            _loc5_ = _group.shellApi.profileManager.active.gender;
            if(_loc5_ == "female" && _loc6_.audioUrl.toLowerCase().indexOf("playerma") != -1)
            {
               _loc6_.audioUrl = _loc6_.audioUrl.replace("MA","FA");
            }
            if(_loc5_ == "male" && _loc6_.audioUrl.toLowerCase().indexOf("playerfa") != -1)
            {
               _loc6_.audioUrl = _loc6_.audioUrl.replace("FA","MA");
            }
         }
         var _loc10_:String = DataUtils.getString(param1.attribute("event"));
         if(_loc10_ == null)
         {
            if(_loc6_.triggeredByEvent != null)
            {
               _loc10_ = _loc6_.triggeredByEvent;
            }
            else
            {
               _loc10_ = "default";
            }
         }
         _loc6_.event = _loc10_;
         if(_loc8_ != null)
         {
            _loc7_ = new DialogTriggerEvent();
            _loc7_.event = _loc8_;
            _loc7_.args = DataUtils.getArray(param1.attribute("triggerEventArgs"));
            _loc7_.triggerFirst = false;
            if(param1.attribute("triggerFirst"))
            {
               _loc7_.triggerFirst = DataUtils.getBoolean(param1.attribute("triggerFirst"));
            }
            _loc6_.triggerEvent = _loc7_;
         }
         return _loc6_;
      }
   }
}

