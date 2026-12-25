package game.scenes.virusHunter.brain.neuron
{
   import ash.core.Entity;
   import com.greensock.TweenMax;
   import flash.display.MovieClip;
   import game.scenes.virusHunter.brain.Brain;
   
   public class Neuron
   {
      
      private var _displayBMC:Object;
      
      private var _brain:Brain;
      
      private var _pulseSeq:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      public var neuronReach:Entity;
      
      public var display:MovieClip;
      
      public var pulseSource:Boolean = false;
      
      public var pulsing:Boolean = false;
      
      public var connectedNeuron:Neuron;
      
      public function Neuron($mc:MovieClip, $brain:Brain)
      {
         var c:int = 0;
         super();
         display = $mc;
         for(c = 1; c <= 16; )
         {
            _pulseSeq.push(display["ikNode_" + c]);
            c++;
         }
      }
      
      public function pulse() : void
      {
         var tween:TweenMax;
         var next:* = function():void
         {
            if(pc >= 0)
            {
               tween = new TweenMax(_pulseSeq[pc],ps,{
                  "glowFilter":{
                     "color":13434675,
                     "alpha":1,
                     "blurX":15,
                     "blurY":15,
                     "quality":2
                  },
                  "colorMatrixFilter":{
                     "contrast":1.7,
                     "brightness":2
                  },
                  "onComplete":next
               });
               TweenMax.to(_pulseSeq[pc],ps * 4,{
                  "glowFilter":{
                     "color":9561600,
                     "alpha":0,
                     "blurX":10,
                     "blurY":10,
                     "quality":2,
                     "remove":true
                  },
                  "colorMatrixFilter":{},
                  "delay":ps * 15
               });
               pc--;
            }
            else
            {
               pulseConnected();
            }
         };
         pulsing = true;
         var ps:Number = 0.006666666666666667;
         var pc:int = 15;
         next();
      }
      
      private function pulseConnected() : void
      {
         if(pulsing)
         {
            pulse();
            if(connectedNeuron)
            {
               if(!connectedNeuron.pulsing)
               {
                  connectedNeuron.pulse();
               }
            }
         }
      }
   }
}

