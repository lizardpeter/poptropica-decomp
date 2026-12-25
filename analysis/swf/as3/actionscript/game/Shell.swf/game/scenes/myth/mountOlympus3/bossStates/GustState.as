package game.scenes.myth.mountOlympus3.bossStates
{
   public class GustState extends ZeusState
   {
      
      public function GustState()
      {
         super();
         type = "gust";
      }
      
      override public function start() : void
      {
         node.boss.gustSleep.sleeping = false;
         node.boss.gust.state = "spawn";
         super.start();
      }
   }
}

