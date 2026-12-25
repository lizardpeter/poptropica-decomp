package game.scenes.gameJam.dancingZombie.systems
{
   import ash.core.Node;
   import game.scenes.gameJam.dancingZombie.nodes.BeatDrivenNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   import org.osflash.signals.Signal;
   
   public class BeatDriverSystem extends GameSystem
   {
      
      private var _totalTime:Number = 0;
      
      private var _currentDuration:Number = 0;
      
      private var _currentMeasure:int = 0;
      
      private var _beatHit:Boolean = false;
      
      private var _beatMeasure:int = 4;
      
      public var _beatHitFlag:Boolean = false;
      
      private var _latencyAverageTries:int = 0;
      
      private var _latencyAverageTotal:Number = 0;
      
      public var beatLength:Number = 0;
      
      public var beatWindow:Number = 0;
      
      public var beatLatency:Number = 0;
      
      public var onBeat:Signal;
      
      private var _started:Boolean = false;
      
      public function BeatDriverSystem()
      {
         super(BeatDrivenNode,updateNode);
         super._defaultPriority = 2;
         onBeat = new Signal();
      }
      
      public function start() : void
      {
         _started = true;
      }
      
      override public function update(time:Number) : void
      {
         var node:Node = null;
         if(_started)
         {
            _currentDuration += time;
            _beatHit = false;
            if(_currentDuration > beatLength)
            {
               _beatHit = true;
               _beatHitFlag = false;
               onBeat.dispatch();
               _currentDuration -= beatLength;
               _currentMeasure++;
               if(_currentMeasure > _beatMeasure)
               {
                  _currentMeasure = 1;
               }
            }
            node = super.nodeList.head;
            while(node)
            {
               if(!EntityUtils.sleeping(node.entity))
               {
                  nodeUpdateFunction(node,time);
               }
               node = node.next;
            }
         }
      }
      
      private function updateNode(node:BeatDrivenNode, time:Number) : void
      {
         node.beatDriven.measure = _currentMeasure;
         node.beatDriven.beatHit = _beatHit;
      }
      
      public function inBeatRange() : Boolean
      {
         var difference:Number = NaN;
         if(!_beatHitFlag)
         {
            difference = _currentDuration - beatLength;
            updateBeatLatency(difference);
            trace(this," :: inBeatRange : currentDuration:",_currentDuration,"difference:",difference,"latency:",beatLatency,"beatWindow:",beatWindow);
            if(Math.abs(_currentDuration + beatLatency - beatLength) < beatWindow)
            {
               _beatHitFlag = true;
               trace("Beat HIT");
               return true;
            }
         }
         trace("Beat MISSED");
         return false;
      }
      
      private function updateBeatLatency(difference:Number) : void
      {
         _latencyAverageTries++;
         _latencyAverageTotal += difference;
         if(_latencyAverageTries > 5)
         {
            beatLatency = Math.abs(_latencyAverageTotal / _latencyAverageTries);
         }
      }
   }
}

