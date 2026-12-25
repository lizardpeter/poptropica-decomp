package game.scene.template
{
   import engine.group.Group;
   import engine.util.Command;
   import flash.utils.Dictionary;
   import game.data.ParamDataTypes;
   import game.data.ParamList;
   import game.systems.actionChain.ActionChain;
   import game.systems.actionChain.ActionCommand;
   import game.systems.actionChain.ActionCommandData;
   import game.util.DataUtils;
   
   public class ActionsGroup extends Group
   {
      
      public static const GROUP_ID:String = "actionsGroup";
      
      private var _group:Group;
      
      public var actionChains:Dictionary;
      
      private var _actionChainsMade:Array;
      
      public function ActionsGroup(param1:String = null)
      {
         super();
         this.id = "actionsGroup";
         if(param1)
         {
            this.id += "_" + param1;
         }
      }
      
      public function setupGroup(param1:Group, param2:XML = null) : void
      {
         _group = param1;
         addActionDatas(param2);
         param1.addChildGroup(this);
      }
      
      public function revertAllChains() : void
      {
         for each(var _loc1_:ActionChain in _actionChainsMade)
         {
            _loc1_.revokeActions();
         }
      }
      
      public function getActionChain(param1:String, param2:Dictionary = null) : ActionChain
      {
         var _loc5_:ActionChain = null;
         var _loc7_:ParamList = null;
         var _loc6_:ActionCommand = null;
         var _loc4_:Function = null;
         for(var _loc8_:String in actionChains)
         {
            if(_loc8_ == param1)
            {
               _loc5_ = new ActionChain(_group);
               for each(var _loc3_:ActionCommandData in actionChains[_loc8_])
               {
                  _loc7_ = ParamDataTypes.convertParams(_loc3_.params,_group,param2);
                  if(_loc7_.getParamByIndex(0).type == "function")
                  {
                     if(_group.hasOwnProperty(_loc7_.getParamByIndex(0).value))
                     {
                        _loc4_ = _group[_loc7_.getParamByIndex(0).value];
                        _loc7_.removeParamByIndex(0);
                        _loc4_ = createCommand(_loc4_,_loc7_);
                        _loc6_ = new _loc3_.className(_loc4_);
                     }
                  }
                  else
                  {
                     _loc6_ = create(_loc3_.className,_loc7_);
                  }
                  _loc6_.lockInput = _loc3_.lockOnAction;
                  _loc6_.startDelay = _loc3_.startDelay;
                  _loc6_.endDelay = _loc3_.endDelay;
                  _loc6_.noWait = _loc3_.noWait;
                  _loc5_.addAction(_loc6_);
               }
               if(!_actionChainsMade)
               {
                  _actionChainsMade = [];
               }
               _actionChainsMade.push(_loc5_);
               return _loc5_;
            }
         }
         return null;
      }
      
      public function addActionDatas(param1:XML, param2:String = null) : void
      {
         var _loc6_:Array = null;
         var _loc3_:ActionCommandData = null;
         var _loc5_:String = null;
         if(param1 != null)
         {
            if(param1.hasOwnProperty("@id"))
            {
               this.id += "_" + param1.attribute("id")[0];
            }
            actionChains = new Dictionary();
            for each(var _loc7_:XML in param1.actionChain)
            {
               _loc6_ = [];
               for each(var _loc4_:XML in _loc7_.action)
               {
                  _loc3_ = new ActionCommandData();
                  _loc3_.parseXML(_loc4_);
                  _loc6_.push(_loc3_);
               }
               _loc5_ = DataUtils.getString(_loc7_.attribute("id"));
               if(param2)
               {
                  _loc5_ += "_" + param2;
               }
               actionChains[_loc5_] = _loc6_;
            }
         }
      }
      
      private function create(param1:Class, param2:ParamList) : *
      {
         if(!param2)
         {
            return null;
         }
         switch(param2.length)
         {
            case 0:
               return new param1();
            case 1:
               return new param1(param2.byIndex(0));
            case 2:
               return new param1(param2.byIndex(0),param2.byIndex(1));
            case 3:
               return new param1(param2.byIndex(0),param2.byIndex(1),param2.byIndex(2));
            case 4:
               return new param1(param2.byIndex(0),param2.byIndex(1),param2.byIndex(2),param2.byIndex(3));
            case 5:
               return new param1(param2.byIndex(0),param2.byIndex(1),param2.byIndex(2),param2.byIndex(3),param2.byIndex(4));
            case 6:
               return new param1(param2.byIndex(0),param2.byIndex(1),param2.byIndex(2),param2.byIndex(3),param2.byIndex(4),param2.byIndex(5));
            case 7:
               return new param1(param2.byIndex(0),param2.byIndex(1),param2.byIndex(2),param2.byIndex(3),param2.byIndex(4),param2.byIndex(5),param2.byIndex(6));
            case 8:
               return new param1(param2.byIndex(0),param2.byIndex(1),param2.byIndex(2),param2.byIndex(3),param2.byIndex(4),param2.byIndex(5),param2.byIndex(6),param2.byIndex(7));
            case 9:
               return new param1(param2.byIndex(0),param2.byIndex(1),param2.byIndex(2),param2.byIndex(3),param2.byIndex(4),param2.byIndex(5),param2.byIndex(6),param2.byIndex(7),param2.byIndex(8));
            case 10:
               return new param1(param2.byIndex(0),param2.byIndex(1),param2.byIndex(2),param2.byIndex(3),param2.byIndex(4),param2.byIndex(5),param2.byIndex(6),param2.byIndex(7),param2.byIndex(8),param2.byIndex(9));
            default:
               throw new Error("Actions Group :: Properties cannot exceed a limit of 10.");
         }
      }
      
      private function createCommand(param1:Function, param2:ParamList) : Function
      {
         if(!param2)
         {
            return null;
         }
         switch(param2.length)
         {
            case 0:
               return Command.create(param1);
            case 1:
               return Command.create(param1,param2.byIndex(0));
            case 2:
               return Command.create(param1,param2.byIndex(0),param2.byIndex(1));
            case 3:
               return Command.create(param1,param2.byIndex(0),param2.byIndex(1),param2.byIndex(2));
            case 4:
               return Command.create(param1,param2.byIndex(0),param2.byIndex(1),param2.byIndex(2),param2.byIndex(3));
            case 5:
               return Command.create(param1,param2.byIndex(0),param2.byIndex(1),param2.byIndex(2),param2.byIndex(3),param2.byIndex(4));
            case 6:
               return Command.create(param1,param2.byIndex(0),param2.byIndex(1),param2.byIndex(2),param2.byIndex(3),param2.byIndex(4),param2.byIndex(5));
            case 7:
               return Command.create(param1,param2.byIndex(0),param2.byIndex(1),param2.byIndex(2),param2.byIndex(3),param2.byIndex(4),param2.byIndex(5),param2.byIndex(6));
            case 8:
               return Command.create(param1,param2.byIndex(0),param2.byIndex(1),param2.byIndex(2),param2.byIndex(3),param2.byIndex(4),param2.byIndex(5),param2.byIndex(6),param2.byIndex(7));
            case 9:
               return Command.create(param1,param2.byIndex(0),param2.byIndex(1),param2.byIndex(2),param2.byIndex(3),param2.byIndex(4),param2.byIndex(5),param2.byIndex(6),param2.byIndex(7),param2.byIndex(8));
            case 10:
               return Command.create(param1,param2.byIndex(0),param2.byIndex(1),param2.byIndex(2),param2.byIndex(3),param2.byIndex(4),param2.byIndex(5),param2.byIndex(6),param2.byIndex(7),param2.byIndex(8),param2.byIndex(9));
            default:
               throw new Error("Actions Group :: Properties cannot exceed a limit of 10.");
         }
      }
   }
}

