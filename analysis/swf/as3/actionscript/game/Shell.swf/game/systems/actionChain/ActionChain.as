package game.systems.actionChain
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.components.actionChain.ActionExecutor;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.SceneUtil;
   
   public class ActionChain
   {
      
      public static const NO_INDEX:int = -1;
      
      private var _actions:Vector.<ActionCommand>;
      
      private var _curAction:ActionCommand;
      
      private var _curIndex:int;
      
      private var _curState:int;
      
      public var lockInput:Boolean = false;
      
      public var lockPosition:Boolean = false;
      
      public var autoUnlock:Boolean = true;
      
      public var onComplete:Function;
      
      public var onActionStart:Function;
      
      public var onActionEnd:Function;
      
      private var _scene:Group;
      
      private var _executionEntity:Entity;
      
      private var _executing:Boolean;
      
      private var _executor:ActionExecutor;
      
      public var id:String;
      
      public function ActionChain(param1:Group, param2:Vector.<ActionCommand> = null)
      {
         super();
         this._scene = param1;
         if(param2 != null)
         {
            this._actions = param2;
         }
         else
         {
            this._actions = new Vector.<ActionCommand>();
         }
         if(param1.getSystem(ActionExecutionSystem) == null)
         {
            param1.addSystem(new ActionExecutionSystem(),2);
         }
         _executor = new ActionExecutor(this._scene);
         _executionEntity = new Entity();
         param1.addEntity(_executionEntity);
      }
      
      public function execute(param1:Function = null, param2:SpecialAbilityNode = null) : void
      {
         if(param1 != null)
         {
            onComplete = param1;
         }
         if(lockInput == true)
         {
            SceneUtil.lockInput(_scene,true,lockPosition);
         }
         this._executing = true;
         this._curIndex = -1;
         _executor.start(param2);
         if(this._executionEntity.get(ActionExecutor) == null)
         {
            _executionEntity.add(_executor);
         }
         nextAction();
      }
      
      public function nextAction() : void
      {
         if(++_curIndex == _actions.length)
         {
            endSequence();
            return;
         }
         _curAction = _actions[_curIndex];
         startAction();
      }
      
      public function startAction() : void
      {
         if(onActionStart != null)
         {
            onActionStart(_curAction);
         }
         if(_curAction.noWait == true)
         {
            _executor.addAction(_curAction,endNoWaitAction);
            nextAction();
         }
         else
         {
            _executor.addAction(_curAction,endAction);
         }
      }
      
      public function endNoWaitAction(param1:ActionCommand) : void
      {
         if(onActionEnd != null)
         {
            onActionEnd(param1);
         }
      }
      
      public function endAction(param1:ActionCommand) : void
      {
         if(onActionEnd != null)
         {
            onActionEnd(param1);
         }
         nextAction();
      }
      
      public function addAction(param1:ActionCommand) : ActionCommand
      {
         _actions.push(param1);
         return param1;
      }
      
      public function setActions(param1:Vector.<ActionCommand>) : void
      {
         _actions = param1;
      }
      
      public function addActions(param1:Vector.<ActionCommand>) : void
      {
         _actions.concat(param1);
      }
      
      public function clearActions() : void
      {
         _actions.length = 0;
         _curAction = null;
         this._executing = false;
         this._curIndex = -1;
         _executor.stop();
         _executionEntity.remove(ActionExecutor);
      }
      
      private function endSequence() : void
      {
         _curAction = null;
         _curIndex = -1;
         _executing = false;
         _executor.stop();
         _executionEntity.remove(ActionExecutor);
         if(lockInput && autoUnlock)
         {
            SceneUtil.lockInput(_scene,false);
         }
         if(onComplete != null)
         {
            onComplete(this);
         }
      }
      
      public function destroy() : void
      {
         _executor.stop();
         _scene.removeEntity(_executionEntity);
         _executionEntity.remove(ActionExecutor);
         _executor = null;
         _executionEntity = null;
         _scene = null;
         _actions = null;
      }
      
      public function revokeActions() : void
      {
         for each(var _loc1_:ActionCommand in _actions)
         {
            _loc1_.revert(group);
         }
      }
      
      public function get executor() : ActionExecutor
      {
         return _executor;
      }
      
      public function get group() : Group
      {
         return _scene;
      }
      
      public function get executing() : Boolean
      {
         return _executing;
      }
      
      public function get actionIndex() : int
      {
         return _curIndex;
      }
      
      public function get currentAction() : ActionCommand
      {
         return _curAction;
      }
      
      public function get currentState() : int
      {
         return _curState;
      }
   }
}

