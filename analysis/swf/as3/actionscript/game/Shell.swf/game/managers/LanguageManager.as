package game.managers
{
   import engine.Manager;
   import engine.managers.FileManager;
   import engine.util.Command;
   import flash.utils.Dictionary;
   import game.util.DataUtils;
   
   public class LanguageManager extends Manager
   {
      
      private var _fileManager:FileManager;
      
      public const LANGUAGES_FOLDER:String = "languages/";
      
      public const DELIMITER:String = ".";
      
      private var _dictionary:Dictionary = new Dictionary();
      
      private var _numStrings:int = 0;
      
      public function LanguageManager()
      {
         super();
      }
      
      override protected function construct() : void
      {
         if(this.shellApi.getManager(FileManager))
         {
            this.getFileManager(this.shellApi.getManager(FileManager));
         }
         else
         {
            this.shellApi.managerAdded.add(this.getFileManager);
         }
      }
      
      private function getFileManager(param1:Manager) : void
      {
         if(param1 is FileManager)
         {
            this.shellApi.managerAdded.remove(this.getFileManager);
            this._fileManager = FileManager(param1);
            this.loadAndAddXML("shared");
         }
      }
      
      final public function get numStrings() : int
      {
         return this._numStrings;
      }
      
      final public function get dictionary() : Dictionary
      {
         return this._dictionary;
      }
      
      final public function clear() : void
      {
         this._dictionary = new Dictionary();
         this._numStrings = 0;
      }
      
      final public function get(param1:String, param2:String = "") : *
      {
         var _loc5_:int = 0;
         var _loc6_:* = this._dictionary;
         var _loc3_:Array = param1.split(".");
         var _loc4_:int = _loc3_.length - 1;
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc6_[_loc3_[_loc5_]];
            if(!_loc6_)
            {
               return param2;
            }
            _loc5_++;
         }
         _loc6_ = _loc6_[_loc3_[_loc4_]];
         return _loc6_ ? _loc6_ : param2;
      }
      
      final public function add(param1:String, param2:String) : void
      {
         var _loc5_:int = 0;
         var _loc6_:* = undefined;
         var _loc7_:Dictionary = this._dictionary;
         var _loc3_:Array = param1.split(".");
         var _loc4_:int = _loc3_.length - 1;
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc7_[_loc3_[_loc5_]];
            if(!_loc6_)
            {
               _loc6_ = _loc7_[_loc3_[_loc5_]] = new Dictionary();
            }
            _loc7_ = _loc6_;
            _loc5_++;
         }
         _loc7_[_loc3_[_loc4_]] = param2;
         ++this._numStrings;
      }
      
      final public function addXML(param1:XML, param2:String = "") : void
      {
         if(param2)
         {
            param2 += ".";
         }
         var _loc4_:XMLList = param1.children();
         for each(var _loc3_:XML in _loc4_)
         {
            if(_loc3_.hasComplexContent())
            {
               this.addXML(_loc3_,param2 + _loc3_.name());
            }
            else
            {
               this.add(param2 + _loc3_.name(),_loc3_);
            }
         }
      }
      
      final public function loadAndAddXML(param1:String, param2:String = "", param3:Function = null) : void
      {
         param2 = DataUtils.validString(param2) ? param2 : this.shellApi.preferredLanguage;
         param1 = _fileManager.dataPrefix + "languages/" + param2 + "/" + param1 + "/language.xml";
         _fileManager.loadFile(param1,Command.create(this.addLoadedXML,param3));
      }
      
      final private function addLoadedXML(param1:XML, param2:Function = null) : void
      {
         this.addXML(param1);
         if(param2 != null)
         {
            param2();
         }
      }
      
      final public function remove(param1:String) : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:* = this._dictionary;
         var _loc2_:Array = param1.split(".");
         var _loc3_:int = _loc2_.length - 1;
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc5_[_loc2_[_loc4_]];
            if(!_loc5_)
            {
               return false;
            }
            _loc4_++;
         }
         if(_loc5_[_loc2_[_loc3_]])
         {
            delete _loc5_[_loc2_[_loc3_]];
            --this._numStrings;
            return true;
         }
         return false;
      }
      
      final public function removeXML(param1:XML, param2:String = "") : void
      {
         if(param2)
         {
            param2 += ".";
         }
         var _loc4_:XMLList = param1.children();
         for each(var _loc3_:XML in _loc4_)
         {
            if(_loc3_.hasComplexContent())
            {
               this.removeXML(_loc3_,param2 + _loc3_.name());
            }
            else
            {
               this.remove(param2 + _loc3_.name());
            }
         }
      }
      
      final public function loadAndRemoveXML(param1:String, param2:String = "", param3:Function = null) : void
      {
         param2 = param2 ? param2 : this.shellApi.preferredLanguage;
         param1 = _fileManager.dataPrefix + "languages/" + param2 + "/" + param1 + "/language.xml";
         _fileManager.loadFile(param1,Command.create(this.removeLoadedXML,param3));
      }
      
      final private function removeLoadedXML(param1:XML, param2:Function = null) : void
      {
         this.removeXML(param1);
         if(param2 != null)
         {
            param2();
         }
      }
      
      final public function debugTrace() : void
      {
         trace("===Language Manager Debug Trace===");
         this.traceDictionary(this._dictionary);
         trace("Num Strings:",this._numStrings);
      }
      
      final public function traceDictionary(param1:Dictionary, param2:String = "") : void
      {
         var _loc3_:* = undefined;
         if(param2)
         {
            param2 += ".";
         }
         for(var _loc4_:String in param1)
         {
            _loc3_ = param1[_loc4_];
            if(_loc3_ is Dictionary)
            {
               this.traceDictionary(_loc3_,param2 + _loc4_);
            }
            else
            {
               trace(param2 + _loc4_ + " = " + _loc3_);
            }
         }
      }
   }
}

