package game.scenes.virusHunter.heart.components.virusStates
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.scenes.virusHunter.heart.components.QuadVirus;
   
   public class QuadVirusState extends Component
   {
      
      protected var virus:Entity;
      
      protected var quadVirus:QuadVirus;
      
      protected var spatial:Spatial;
      
      protected var motion:Motion;
      
      public var onStateDone:Function;
      
      public function QuadVirusState(virus:Entity)
      {
         super();
         spatial = virus.get(Spatial) as Spatial;
         motion = virus.get(Motion) as Motion;
         quadVirus = virus.get(QuadVirus) as QuadVirus;
         this.virus = virus;
      }
      
      public function start() : void
      {
      }
      
      public function update(time:Number) : void
      {
      }
   }
}

