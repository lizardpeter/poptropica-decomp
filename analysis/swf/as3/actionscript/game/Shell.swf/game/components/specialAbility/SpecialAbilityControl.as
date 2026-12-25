package game.components.specialAbility
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Interaction;
   import game.data.specialAbility.SpecialAbilityData;
   import game.managers.WallClock;
   
   public class SpecialAbilityControl extends Component
   {
      
      public var _invalidate:Boolean;
      
      private var _spaceBarTimer:WallClock;
      
      private var _numPresses:int = 0;
      
      public var userActivated:Boolean = false;
      
      private var _specials:Vector.<SpecialAbilityData>;
      
      private var _trigger:Boolean;
      
      private var _actionBtnUsers:Vector.<String>;
      
      public function SpecialAbilityControl()
      {
         super();
         _specials = new Vector.<SpecialAbilityData>();
      }
      
      public function get specials() : Vector.<SpecialAbilityData>
      {
         return _specials;
      }
      
      public function get trigger() : Boolean
      {
         return _trigger;
      }
      
      public function set trigger(param1:Boolean) : void
      {
         _trigger = param1;
         if(_trigger)
         {
            _invalidate = true;
         }
      }
      
      public function get hasActionBtnUsers() : Boolean
      {
         return _actionBtnUsers != null && _actionBtnUsers.length > 0;
      }
      
      public function addActionBtnUser(param1:String) : void
      {
         if(_actionBtnUsers == null)
         {
            _actionBtnUsers = new Vector.<String>();
         }
         _actionBtnUsers.push(param1);
      }
      
      public function removeActionBtnUser(param1:String) : void
      {
         var _loc2_:int = 0;
         if(_actionBtnUsers != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _actionBtnUsers.length)
            {
               if(_actionBtnUsers[_loc2_] == param1)
               {
                  _actionBtnUsers.splice(_loc2_,1);
               }
               _loc2_++;
            }
         }
      }
      
      public function onTrigger(... rest) : void
      {
         this.trigger = true;
      }
      
      public function onKeyDownHandler(param1:Entity) : void
      {
         if(Interaction(param1.get(Interaction)).keyIsDown == 32)
         {
            Interaction(param1.get(Interaction)).keyUp.add(onKeyUpHandler);
         }
      }
      
      private function onKeyUpHandler(param1:Entity) : void
      {
         if(Interaction(param1.get(Interaction)).keyIsUp == 32)
         {
            onTrigger();
         }
      }
      
      public function addSpecial(param1:SpecialAbilityData) : SpecialAbilityData
      {
         var _loc2_:SpecialAbilityData = getSpecialByType(param1.type);
         if(_loc2_ == param1)
         {
            return _loc2_;
         }
         if(_loc2_)
         {
            _loc2_.remove();
         }
         param1.control = this;
         _specials.push(param1);
         return param1;
      }
      
      public function checkExistingType(param1:SpecialAbilityData) : SpecialAbilityData
      {
         var _loc2_:SpecialAbilityData = getSpecialByType(param1.type);
         if(_loc2_ != param1)
         {
            return _loc2_;
         }
         return null;
      }
      
      public function getSpecialByType(param1:String) : SpecialAbilityData
      {
         var _loc3_:SpecialAbilityData = null;
         var _loc2_:uint = 0;
         _loc2_ = 0;
         while(_loc2_ < _specials.length)
         {
            _loc3_ = _specials[_loc2_];
            if(_loc3_.type == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getSpecialByClass(param1:Class) : SpecialAbilityData
      {
         var _loc3_:SpecialAbilityData = null;
         var _loc2_:uint = 0;
         _loc2_ = 0;
         while(_loc2_ < _specials.length)
         {
            _loc3_ = _specials[_loc2_];
            if(_loc3_.specialClass == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getSpecialById(param1:String) : SpecialAbilityData
      {
         var _loc3_:SpecialAbilityData = null;
         var _loc2_:uint = 0;
         _loc2_ = 0;
         while(_loc2_ < _specials.length)
         {
            _loc3_ = _specials[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getSpecialAt(param1:int) : SpecialAbilityData
      {
         if(param1 > -1 && param1 < _specials.length)
         {
            return _specials[param1];
         }
         trace(" Error :: SpecialAbilityControl :: getSpecialAbilityAt :: No entity at index " + param1);
         return null;
      }
      
      public function getSpecialLast() : SpecialAbilityData
      {
         if(_specials.length > 0)
         {
            return _specials[_specials.length - 1];
         }
         return null;
      }
      
      public function removeSpecialById(param1:String) : void
      {
         var _loc2_:SpecialAbilityData = getSpecialById(param1);
         if(_loc2_)
         {
            _loc2_.remove();
         }
      }
      
      public function removeSpecialByType(param1:String) : void
      {
         var _loc2_:SpecialAbilityData = getSpecialByType(param1);
         if(_loc2_)
         {
            _loc2_.remove();
         }
      }
      
      public function removeSpecialByClass(param1:Class) : void
      {
         var _loc2_:SpecialAbilityData = getSpecialByClass(param1);
         if(_loc2_)
         {
            _loc2_.remove();
         }
      }
      
      public function removeSpecialLast() : void
      {
         if(_specials.length > 0)
         {
            _specials[_specials.length - 1].remove();
         }
      }
      
      public function removeSpecialAll() : void
      {
         var _loc1_:uint = 0;
         _loc1_ = 0;
         while(_loc1_ < _specials.length)
         {
            _specials[_loc1_].remove();
            _loc1_++;
         }
      }
   }
}

