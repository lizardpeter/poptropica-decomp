package game.scenes.prison.yard.states
{
   import engine.components.Audio;
   import engine.util.Command;
   import game.systems.entity.character.clipChar.MovieclipState;
   
   public class SeagullSittingAngryState extends MovieclipState
   {
      
      private var _angryNum:int;
      
      public function SeagullSittingAngryState()
      {
         super();
         this.type = "sitAngry";
      }
      
      override public function start() : void
      {
         this.setLabel("angrynest");
         _angryNum = 0;
         Audio(node.entity.get(Audio)).play("effects/seagull_squawk_01.mp3",false,["position","fade"]);
         node.timeline.handleLabel("endanger",Command.create(node.fsmControl.setState,"stand"));
      }
   }
}

