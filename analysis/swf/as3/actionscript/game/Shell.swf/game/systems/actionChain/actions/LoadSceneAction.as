package game.systems.actionChain.actions
{
   import engine.group.Group;
   import game.data.scene.DoorData;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class LoadSceneAction extends ActionCommand
   {
      
      private var doorData:DoorData = new DoorData();
      
      public function LoadSceneAction(param1:String, param2:Number = NaN, param3:Number = NaN, param4:String = null)
      {
         doorData.destinationScene = param1;
         doorData.destinationSceneX = param2;
         doorData.destinationSceneY = param3;
         doorData.destinationSceneDirection = param4;
         super();
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         param2.shellApi.loadScene(doorData);
         param1();
      }
   }
}

