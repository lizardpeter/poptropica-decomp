package game.scenes.virusHunter.joesCondo.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.group.Group;
   import game.scenes.virusHunter.joesCondo.systems.ActionClickSystem;
   import game.systems.actionChain.ActionCommand;
   
   public class ActionClick extends Component
   {
      
      public var action:ActionCommand;
      
      public var interactor:Entity;
      
      public var callback:Function;
      
      public var triggerOnce:Boolean = false;
      
      public function ActionClick(group:Group, action:ActionCommand, interactor:Entity = null, finalCallback:Function = null)
      {
         super();
         if(group.getSystem(ActionClickSystem) == null)
         {
            group.addSystem(new ActionClickSystem());
         }
         this.interactor = interactor;
         this.action = action;
         this.callback = finalCallback;
      }
   }
}

