package game.managers
{
   import engine.Manager;
   import flash.net.SharedObject;
   
   public class LongTermMemoryManager extends Manager
   {
      
      private var _lso:SharedObject;
      
      private var _devLso:SharedObject;
      
      public function LongTermMemoryManager()
      {
         super();
         establishLSO();
      }
      
      private function establishLSO() : void
      {
         var _loc2_:Object = null;
         _lso = SharedObject.getLocal("poptropica","/");
         _devLso = SharedObject.getLocal("poptropica_dev","/");
         var _loc1_:Boolean = false;
         if(_lso.size == 0)
         {
            _lso = SharedObject.getLocal("poptropica");
            _loc1_ = true;
            if(_lso.size > 0)
            {
               trace("LongTermMemoryManager :: found lso at default location");
            }
         }
         else
         {
            trace("LongTermMemoryManager :: found lso at global location");
         }
         if(_lso.size == 0)
         {
            getLSO("Shell.swf");
         }
         if(_lso.size == 0)
         {
            getLSO("IosShell.swf");
         }
         if(_lso.size == 0)
         {
            getLSO("MobileShell.swf");
         }
         if(_loc1_)
         {
            if(_lso.size > 0)
            {
               _loc2_ = _lso.data.profiles;
            }
            _lso.clear();
            _lso = SharedObject.getLocal("poptropica","/");
            if(_loc2_ != null)
            {
               _lso.data.profiles = _loc2_;
               _lso.flush();
            }
            else
            {
               trace("LongTermMemoryManager :: No backup lso found.");
            }
         }
      }
      
      public function save(param1:String, param2:*) : void
      {
         var _loc3_:Array = param1.split(".");
         if(_loc3_.length == 1)
         {
            _lso.data[param1] = param2;
         }
         else if(_loc3_.length == 2)
         {
            if(_lso.data[_loc3_[0]] == null)
            {
               _lso.data[_loc3_[0]] = {};
            }
            _lso.data[_loc3_[0]][_loc3_[1]] = param2;
         }
         else if(_loc3_.length == 3)
         {
            if(_lso.data[_loc3_[0]][_loc3_[1]] == null)
            {
               _lso.data[_loc3_[0]][_loc3_[1]] = {};
            }
            _lso.data[_loc3_[0]][_loc3_[1]][[_loc3_[2]]] = param2;
         }
         else if(_loc3_.length == 4)
         {
            if(_lso.data[_loc3_[0]][_loc3_[1]][_loc3_[2]] == null)
            {
               _lso.data[_loc3_[0]][_loc3_[1]][_loc3_[2]] = {};
            }
            _lso.data[_loc3_[0]][_loc3_[1]][_loc3_[2]][_loc3_[3]] = param2;
         }
         _lso.flush();
      }
      
      public function clear(param1:String = null) : void
      {
         if(param1 == null)
         {
            _lso.clear();
            _devLso.clear();
         }
         else
         {
            save(param1,null);
         }
      }
      
      public function data(param1:String) : *
      {
         var _loc2_:Array = param1.split(".");
         if(_loc2_.length == 1)
         {
            return _lso.data[param1];
         }
         if(_loc2_.length == 2)
         {
            return _lso.data[_loc2_[0]][_loc2_[1]];
         }
         if(_loc2_.length == 3)
         {
            return _lso.data[_loc2_[0]][_loc2_[1]][[_loc2_[2]]];
         }
         if(_loc2_.length == 4)
         {
            return _lso.data[_loc2_[0]][_loc2_[1]][_loc2_[2]][_loc2_[3]];
         }
      }
      
      public function setDevProperty(param1:String, param2:*) : void
      {
         _devLso.data[param1] = param2;
         _devLso.flush();
      }
      
      public function getDevProperty(param1:String) : *
      {
         return _devLso.data[param1];
      }
      
      public function addDevCommand(param1:String) : void
      {
         if(_devLso.data.commands == null)
         {
            _devLso.data.commands = [];
         }
         if(_devLso.data.commands.length > 0)
         {
            if(param1 != _devLso.data.commands[0])
            {
               _devLso.data.commands.unshift(param1);
            }
         }
         else
         {
            _devLso.data.commands.unshift(param1);
         }
      }
      
      public function clearDevCommandHistory() : void
      {
         _devLso.clear();
      }
      
      public function get devCommandHistory() : Array
      {
         return _devLso.data.commands;
      }
      
      public function get devConsoleUnlocked() : Boolean
      {
         return _devLso.data.gen3Unlocked;
      }
      
      public function set devConsoleUnlocked(param1:Boolean) : void
      {
         _devLso.data.gen3Unlocked = param1;
         _lso.flush();
      }
      
      private function getLSO(param1:String) : void
      {
         try
         {
            _lso = SharedObject.getLocal("poptropica",param1);
         }
         catch(e:Error)
         {
            trace("LongTermMemoryManager :: Error getting lso " + param1 + " : " + e);
         }
         if(_lso.size > 0)
         {
            trace("LongTermMemoryManager :: found lso at " + param1 + " location.");
         }
      }
   }
}

