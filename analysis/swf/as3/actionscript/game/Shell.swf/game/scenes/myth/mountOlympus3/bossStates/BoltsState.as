package game.scenes.myth.mountOlympus3.bossStates
{
   import ash.core.Entity;
   import game.components.entity.Sleep;
   import game.scenes.myth.mountOlympus3.components.Bolt;
   
   public class BoltsState extends ZeusState
   {
      
      private const BOLT_DELAY:Number = 0.04;
      
      private var _timer:Number = 0;
      
      private var _boltCounter:int;
      
      public function BoltsState()
      {
         super();
         type = "bolt";
      }
      
      override public function start() : void
      {
         _timer = 0.04;
         _boltCounter = -1;
         super.updateStage = createBolts;
         super.start();
      }
      
      override public function update(time:Number) : void
      {
         super.updateStage(time);
      }
      
      private function createBolts(time:Number) : void
      {
         var numBolts:int = 0;
         var i:int = 0;
         var nextBolt:Entity = null;
         var bolt:Bolt = null;
         _timer += time;
         if(_timer >= 0.04)
         {
            numBolts = Math.floor(_timer / 0.04);
            _timer %= 0.04;
            for(i = 0; i < numBolts; )
            {
               _boltCounter++;
               if(_boltCounter >= node.boss.maxBolts)
               {
                  super.updateStage = checkBoltsComplete;
                  return;
               }
               nextBolt = node.entityPool.pool.request("boss_bolt");
               if(nextBolt != null)
               {
                  Sleep(nextBolt.get(Sleep)).sleeping = false;
                  bolt = nextBolt.get(Bolt);
                  bolt.state = "spawn";
                  bolt.index = _boltCounter;
                  node.boss.activeBolts++;
               }
               i++;
            }
         }
      }
      
      private function checkBoltsComplete(time:Number) : void
      {
         if(node.boss.activeBolts == 0)
         {
            super.moveToNext();
         }
      }
   }
}

