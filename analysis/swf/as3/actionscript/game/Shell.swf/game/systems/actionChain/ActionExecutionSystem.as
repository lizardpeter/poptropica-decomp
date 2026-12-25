package game.systems.actionChain
{
   import ash.core.Engine;
   import ash.core.Entity;
   import game.components.actionChain.ActionExecutor;
   import game.nodes.actionChain.ActionExecutionNode;
   import game.systems.GameSystem;
   
   public class ActionExecutionSystem extends GameSystem
   {
      
      private var _execEntity:Entity;
      
      private var _executor:ActionExecutor;
      
      public function ActionExecutionSystem()
      {
         super(ActionExecutionNode,updateNode,null,null);
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         if(this._executor == null)
         {
            this._executor = new ActionExecutor(this.group);
            if(ActionCommand.DefaultExecutor == null)
            {
               ActionCommand.DefaultExecutor = this._executor;
            }
            if(this._execEntity == null)
            {
               this._execEntity = new Entity();
            }
            this._execEntity.add(this._executor);
            this.group.addEntity(this._execEntity);
         }
         super.addToEngine(param1);
      }
      
      public function getDefaultExecutor() : ActionExecutor
      {
         return this._executor;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.removeEntity(this._execEntity);
         this._execEntity = null;
         this._executor = null;
         super.removeFromEngine(param1);
      }
      
      private function updateNode(param1:ActionExecutionNode, param2:Number) : void
      {
         param1.executionList.update(param2);
      }
      
      private function nodeAdded(param1:ActionExecutionNode) : void
      {
      }
      
      private function nodeRemoved(param1:ActionExecutionNode) : void
      {
      }
   }
}

