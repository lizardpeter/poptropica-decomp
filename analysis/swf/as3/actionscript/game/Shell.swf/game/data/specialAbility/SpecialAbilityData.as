package game.data.specialAbility
{
   import ash.core.Entity;
   import game.components.specialAbility.SpecialAbilityControl;
   import game.data.ParamData;
   import game.data.ParamList;
   import game.data.tracking.TrackingData;
   import game.scene.template.ActionsGroup;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import org.osflash.signals.Signal;
   
   public class SpecialAbilityData
   {
      
      public static const BEFORE_ACTIONS_ID:String = "before_actions";
      
      public static const AFTER_ACTIONS_ID:String = "after_actions";
      
      public static const NOW_ACTIONS_ID:String = "now_actions";
      
      public static const ANIMATION:String = "animation";
      
      public static const PARTICLES:String = "particles";
      
      public var control:SpecialAbilityControl;
      
      public var specialClass:Class;
      
      public var specialAbility:SpecialAbility;
      
      public var actionsGroup:ActionsGroup;
      
      public var id:String;
      
      public var params:ParamList;
      
      public var state:String;
      
      public var triggerable:Boolean = true;
      
      public var isActive:Boolean = false;
      
      public var _invalidate:Boolean;
      
      public var entity:Entity;
      
      public var useActionBtn:Boolean = false;
      
      private var _activate:Boolean = false;
      
      public var stageW:Number = 2400;
      
      public var stageH:Number = 1000;
      
      public var saveToProfile:Boolean = false;
      
      public var fullyLoaded:Signal = new Signal(SpecialAbilityData);
      
      public var numTriggers:int = 0;
      
      public var timeSinceTrigger:Number = 0;
      
      public var trackData:TrackingData;
      
      public var trackPending:Boolean = false;
      
      private var _validIslands:Array;
      
      private var abilityType:String;
      
      private var _removeFlag:Boolean;
      
      public function SpecialAbilityData(param1:Class = null, param2:String = "", ... rest)
      {
         super();
         this.specialClass = param1;
         this.id = DataUtils.validString(param2) ? param2 : String(param1);
         params = new ParamList();
         params.addArray(rest);
      }
      
      public function get type() : String
      {
         if(abilityType)
         {
            return abilityType;
         }
         return id;
      }
      
      public function set type(param1:String) : void
      {
         abilityType = param1;
      }
      
      public function addValidIsland(param1:String) : void
      {
         if(!_validIslands)
         {
            _validIslands = [];
         }
         _validIslands.push(param1);
      }
      
      public function get activate() : Boolean
      {
         return _activate;
      }
      
      public function set activate(param1:Boolean) : void
      {
         _activate = param1;
         _invalidate = true;
         control._invalidate = true;
      }
      
      public function get removeFlag() : Boolean
      {
         return _removeFlag;
      }
      
      public function remove() : void
      {
         if(!_removeFlag)
         {
            activate = false;
            _removeFlag = true;
            control._invalidate = true;
         }
      }
      
      public function parse(param1:XML) : void
      {
         var _loc8_:String = null;
         var _loc3_:SpecialAbilityTypes = null;
         var _loc5_:XMLList = null;
         var _loc6_:ParamData = null;
         var _loc7_:int = 0;
         var _loc4_:Array = null;
         this.id = DataUtils.getString(param1.attribute("id"));
         if(param1.hasOwnProperty("className"))
         {
            _loc8_ = DataUtils.getString(param1.className);
         }
         else
         {
            _loc8_ = "game.data.specialAbility.SpecialAbility";
         }
         try
         {
            this.specialClass = ClassUtils.getClassByName(_loc8_);
            trace("SpecialAbilityData : parse : special ability class is: " + specialClass);
         }
         catch(error:Error)
         {
            trace("Error :: SpecialAbilityData : parse : unable to find class: " + DataUtils.getString(_loc8_));
         }
         if(param1.hasOwnProperty("save"))
         {
            saveToProfile = DataUtils.getBoolean(param1.save);
         }
         var _loc2_:Array = _loc8_.split(".");
         var _loc9_:String = _loc2_[_loc2_.length - 1];
         if(this.specialClass)
         {
            _loc3_ = new SpecialAbilityTypes();
            this.abilityType = _loc3_.getType(_loc9_);
            _loc3_ = null;
         }
         if(param1.hasOwnProperty("type"))
         {
            this.abilityType = DataUtils.getString(param1.type);
         }
         if(this.abilityType == null)
         {
            this.abilityType = _loc9_;
         }
         trace("SpecialAbilityData: Type: " + this.abilityType);
         if(param1.hasOwnProperty("parameters"))
         {
            _loc5_ = param1.parameters.param;
            _loc7_ = 0;
            while(_loc7_ < _loc5_.length())
            {
               _loc6_ = new ParamData(_loc5_[_loc7_]);
               if(_loc6_.id == "tracking")
               {
                  _loc4_ = String(_loc6_.value).split(",");
                  if(_loc4_.length > 0)
                  {
                     this.trackData = new TrackingData();
                     trackData.campaign = _loc4_[0];
                     if(_loc4_.length > 1)
                     {
                        trackData.choice = _loc4_[1];
                        if(_loc4_.length > 2)
                        {
                           trackData.subChoice = _loc4_[2];
                        }
                     }
                  }
               }
               else
               {
                  this.params.push(new ParamData(_loc5_[_loc7_]));
               }
               _loc7_++;
            }
         }
         if(param1.hasOwnProperty("tracking"))
         {
            this.trackData = new TrackingData(param1.tracking);
         }
         if(param1.hasOwnProperty("triggerable"))
         {
            this.triggerable = DataUtils.getBoolean(param1.triggerable);
         }
         if(param1.hasOwnProperty("useButton"))
         {
            this.useActionBtn = DataUtils.getBoolean(param1.useButton);
         }
         if(param1.hasOwnProperty("validIslands"))
         {
            _validIslands = DataUtils.getArray(param1.validIslands);
         }
         if(param1.hasOwnProperty("actions"))
         {
            this.actionsGroup = new ActionsGroup(this.id);
            this.actionsGroup.addActionDatas(XML(param1.actions),this.id);
         }
      }
      
      private function createTracking() : void
      {
      }
      
      public function getInitParam(param1:String) : String
      {
         return params.byId(param1);
      }
      
      public function clone() : SpecialAbilityData
      {
         var _loc1_:SpecialAbilityData = new SpecialAbilityData(this.specialClass,this.abilityType);
         _loc1_.params = this.params;
         _loc1_.triggerable = this.triggerable;
         _loc1_.isActive = false;
         return _loc1_;
      }
      
      public function isValidIsland(param1:String) : Boolean
      {
         if(_validIslands != null)
         {
            if(_validIslands.indexOf(param1) == -1)
            {
               return false;
            }
         }
         return true;
      }
   }
}

