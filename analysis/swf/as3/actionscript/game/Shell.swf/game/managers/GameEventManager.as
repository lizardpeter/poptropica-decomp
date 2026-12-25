package game.managers
{
   import engine.Manager;
   import engine.managers.GroupManager;
   import engine.util.Command;
   import flash.utils.Dictionary;
   import game.data.scene.ConditionData;
   import game.data.scene.EventGroupData;
   import game.data.scene.EventGroupParser;
   import game.util.Utils;
   import org.osflash.signals.Signal;
   
   public class GameEventManager extends Manager
   {
      
      public var eventTriggered:Signal = new Signal(String);
      
      private var _events:Dictionary = new Dictionary();
      
      private var _eventGroups:Dictionary = new Dictionary(true);
      
      public function GameEventManager()
      {
         super();
      }
      
      public function complete(param1:String, param2:String, param3:Boolean = false) : Boolean
      {
         if(_events[param2] == null)
         {
            _events[param2] = new Vector.<String>();
         }
         var _loc4_:Vector.<String> = _events[param2];
         if(_loc4_.indexOf(param1) == -1)
         {
            _loc4_.push(param1);
            checkEventGroups(param2);
            if(!param3)
            {
               saveEventsToProfile(param2);
            }
            return true;
         }
         return false;
      }
      
      public function restore(param1:Dictionary, param2:String = null) : void
      {
         var _loc3_:Number = NaN;
         var _loc5_:Array = null;
         var _loc6_:String = null;
         var _loc4_:uint = 0;
         if(param2 != null)
         {
            _loc5_ = param1[param2];
            _loc3_ = _loc5_.length;
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               complete(_loc5_[_loc4_],param2,true);
               _loc4_++;
            }
            saveEventsToProfile(param2);
         }
         else
         {
            for(_loc6_ in param1)
            {
               _loc5_ = param1[_loc6_];
               _loc3_ = _loc5_.length;
               _loc4_ = 0;
               while(_loc4_ < _loc3_)
               {
                  complete(_loc5_[_loc4_],_loc6_,true);
                  _loc4_++;
               }
               saveEventsToProfile(_loc6_);
            }
         }
      }
      
      public function remove(param1:String, param2:String, param3:Boolean = true) : Boolean
      {
         var _loc5_:Vector.<String> = undefined;
         var _loc4_:Number = NaN;
         if(_events[param2] != null)
         {
            _loc5_ = _events[param2];
            _loc4_ = _loc5_.indexOf(param1);
            if(_loc4_ > -1)
            {
               _loc5_.splice(_loc4_,1);
               saveEventsToProfile(param2);
               if(param3)
               {
                  refreshEventGroups(param1,param2);
               }
               return true;
            }
         }
         return false;
      }
      
      public function trigger(param1:String, param2:String, param3:Boolean = false, param4:Boolean = true) : Boolean
      {
         var _loc6_:Vector.<String> = undefined;
         var _loc5_:Boolean = false;
         if(param3)
         {
            _loc5_ = complete(param1,param2);
         }
         else
         {
            _loc6_ = _events[param2];
            if(_loc6_)
            {
               if(_loc6_.indexOf(param1) == -1)
               {
                  _loc6_.push(param1);
                  checkEventGroups(param2);
                  _loc6_.pop();
                  _loc5_ = true;
               }
            }
            else
            {
               trace("Triggered Event was not part of an eligible island");
            }
         }
         dispatchEventTrigger(param1,param4);
         return _loc5_;
      }
      
      public function check(param1:String, param2:String) : Boolean
      {
         var _loc3_:Vector.<String> = undefined;
         if(_events[param2] != null)
         {
            _loc3_ = _events[param2];
            return _loc3_.indexOf(param1) > -1;
         }
         return false;
      }
      
      public function getEvents(param1:String) : Vector.<String>
      {
         if(_events[param1] == null)
         {
            _events[param1] = new Vector.<String>();
         }
         return _events[param1];
      }
      
      public function reset(param1:String = null, param2:Boolean = true) : void
      {
         if(param1 != null)
         {
            _events[param1] = new Vector.<String>();
         }
         else
         {
            _events = new Dictionary();
         }
         if(param2)
         {
            if(param1 != null)
            {
               shellApi.profileManager.active.events[param1] = [];
            }
            else
            {
               shellApi.profileManager.active.events = new Dictionary();
            }
            shellApi.profileManager.save();
         }
      }
      
      public function createEventGroups(param1:XML, param2:String) : void
      {
         var _loc3_:EventGroupParser = new EventGroupParser();
         _eventGroups[param2] = _loc3_.parse(param1);
      }
      
      public function checkEventGroups(param1:String) : void
      {
         var _loc3_:Dictionary = null;
         var _loc2_:Boolean = false;
         if(_eventGroups[param1] != null)
         {
            _loc3_ = _eventGroups[param1];
            if(_loc3_ != null)
            {
               for each(var _loc4_:EventGroupData in _loc3_)
               {
                  _loc2_ = checkEventConditions(_loc4_.conditions,param1);
                  if(_loc2_)
                  {
                     if(_loc4_.onlyTrigger)
                     {
                        trigger(_loc4_.event,param1,false);
                     }
                     else if(_loc4_.triggerAndSave)
                     {
                        trigger(_loc4_.event,param1,true);
                     }
                     else
                     {
                        complete(_loc4_.event,param1);
                     }
                  }
                  else if(check(_loc4_.event,param1))
                  {
                     remove(_loc4_.event,param1);
                  }
               }
            }
         }
      }
      
      private function dispatchEventTrigger(param1:String, param2:Boolean = true, param3:String = null) : void
      {
         var _loc4_:GroupManager = GroupManager(this.shellApi.getManager(GroupManager));
         if(!_loc4_.systemManager.updating)
         {
            eventTriggered.dispatch(param1,param2,false,param3);
         }
         else
         {
            _loc4_.systemManager.updateComplete.addOnce(Command.create(eventTriggered.dispatch,param1,param2,false,param3));
         }
      }
      
      private function saveEventsToProfile(param1:String) : void
      {
         if(shellApi.profileManager.active.events[param1] == null)
         {
            shellApi.profileManager.active.events[param1] = [];
         }
         if(_events[param1])
         {
            shellApi.profileManager.active.events[param1] = Utils.convertVectorToArray(_events[param1]);
         }
         shellApi.saveGame();
      }
      
      private function checkEventConditions(param1:ConditionData, param2:String) : Boolean
      {
         var _loc4_:ConditionData = null;
         var _loc6_:Number = NaN;
         var _loc5_:String = param1.type;
         var _loc3_:Number = 0;
         if(_loc5_ == EventGroupParser.EVENT)
         {
            return check(param1.event,param2);
         }
         _loc6_ = 0;
         while(_loc6_ < param1.conditions.length)
         {
            _loc4_ = param1.conditions[_loc6_];
            if(checkEventConditions(_loc4_,param2))
            {
               if(!_loc4_.not)
               {
                  _loc3_++;
               }
            }
            else if(_loc4_.not)
            {
               _loc3_++;
            }
            _loc6_++;
         }
         if(_loc5_ == EventGroupParser.AND && _loc3_ == param1.conditions.length || _loc5_ == EventGroupParser.OR && _loc3_ > 0)
         {
            return true;
         }
         return false;
      }
      
      private function refreshEventGroups(param1:String, param2:String) : void
      {
         var _loc5_:int = 0;
         checkEventGroups(param2);
         var _loc6_:Vector.<String> = _events[param2];
         var _loc3_:Vector.<String> = _loc6_.slice();
         _loc3_.unshift("default");
         var _loc4_:int = int(_loc3_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            dispatchEventTrigger(_loc3_[_loc5_],true,param1);
            _loc5_++;
         }
      }
   }
}

