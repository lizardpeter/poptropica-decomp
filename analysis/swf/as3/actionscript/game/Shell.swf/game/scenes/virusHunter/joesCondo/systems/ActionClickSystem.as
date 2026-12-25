package game.scenes.virusHunter.joesCondo.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import game.components.scene.SceneInteraction;
   import game.scenes.virusHunter.joesCondo.components.ActionClick;
   import game.scenes.virusHunter.joesCondo.nodes.ActionClickNode;
   import game.systems.actionChain.ActionCommand;
   import game.systems.actionChain.ActionExecutionSystem;
   
   public class ActionClickSystem extends ListIteratingSystem
   {
      
      public function ActionClickSystem()
      {
         super(ActionClickNode,nodeUpdate,nodeAdded,nodeRemoved);
      }
      
      override public function update(time:Number) : void
      {
      }
      
      public function nodeUpdate(node:ActionClickNode, time:Number) : void
      {
      }
      
      public function nodeAdded(node:ActionClickNode) : void
      {
         InteractionCreator.addToEntity(node.entity,["click"]);
         var sceneInteraction:SceneInteraction = node.entity.get(SceneInteraction);
         if(!sceneInteraction)
         {
            sceneInteraction = new SceneInteraction();
            node.entity.add(sceneInteraction,SceneInteraction);
         }
         sceneInteraction.reached.add(onEntityReached);
      }
      
      public function nodeRemoved(node:ActionClickNode) : void
      {
      }
      
      private function onEntityReached(curInteractor:Entity, interacted:Entity) : void
      {
         var click:ActionClick = interacted.get(ActionClick);
         if(click == null)
         {
            return;
         }
         if(click.interactor != null && click.interactor != curInteractor)
         {
            return;
         }
         click.action.run(this.group,Command.create(actionDone,interacted));
      }
      
      private function onEntityClicked(curInteractor:Entity, interacted:Entity) : void
      {
      }
      
      private function actionDone(action:ActionCommand, entity:Entity) : void
      {
         var click:ActionClick = entity.get(ActionClick) as ActionClick;
         if(click.callback != null)
         {
            click.callback(entity);
         }
      }
      
      override public function addToEngine(e:Engine) : void
      {
         if(this.group.getSystem(ActionExecutionSystem) == null)
         {
            this.group.addSystem(new ActionExecutionSystem(),2);
         }
         super.addToEngine(e);
      }
      
      override public function removeFromEngine(engine:Engine) : void
      {
      }
   }
}

