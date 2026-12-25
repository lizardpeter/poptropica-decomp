package game.scenes.mocktropica.robotBossBattle.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.utils.Dictionary;
   import game.scenes.mocktropica.robotBossBattle.classes.State;
   import org.osflash.signals.Signal;
   
   public class StateMachine extends Component
   {
      
      private var _defaultState:State;
      
      private var stateStack:Vector.<State>;
      
      private var _currentState:State;
      
      private var states:Dictionary;
      
      private var entity:Entity;
      
      public var onStateChanged:Signal;
      
      public function StateMachine(targetEntity:Entity = null)
      {
         super();
         this.entity = targetEntity;
         this.states = new Dictionary();
         this.onStateChanged = new Signal(Entity,State);
         this.stateStack = new Vector.<State>();
      }
      
      public function pushState(id:String) : void
      {
         this.stateStack.push(this._currentState);
         this.setState(id);
      }
      
      public function popState() : void
      {
         if(this.stateStack.length == 0)
         {
            this._currentState = this._defaultState;
         }
         else
         {
            this._currentState = this.stateStack.pop();
         }
      }
      
      public function emptyStack() : void
      {
         this.stateStack.length = 0;
      }
      
      public function setDefaultState(id:String) : void
      {
         this._defaultState = this.states[id];
      }
      
      public function addState(state:State) : void
      {
         this.states[state.id] = state;
      }
      
      public function setState(id:String) : void
      {
         var s:State = this.states[id];
         if(s)
         {
            this._currentState = s;
            if(s.onEnter != null)
            {
               s.onEnter();
            }
            this.onStateChanged.dispatch(this.entity,s);
         }
      }
      
      public function setEntity(e:Entity) : void
      {
         this.entity = e;
      }
      
      public function getEntity() : Entity
      {
         return this.entity;
      }
      
      public function getState(id:String) : State
      {
         return this.states[id];
      }
      
      public function get currentState() : State
      {
         return this._currentState;
      }
   }
}

