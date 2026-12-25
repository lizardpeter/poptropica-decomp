package game.scenes.virusHunter.brain.systems
{
   import ash.core.Entity;
   import com.greensock.TweenLite;
   import com.greensock.TweenMax;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.scenes.virusHunter.brain.components.BrainBoss;
   import game.scenes.virusHunter.brain.components.IKSegment;
   import game.scenes.virusHunter.brain.components.NeuronReach;
   import game.scenes.virusHunter.brain.nodes.IKReachNode;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   
   public class NeuronReachSystem extends IKReachSystem
   {
      
      private static const ELECTRIC_ZAP:String = "electric_zap_03.mp3";
      
      private var _neuronInMotion:NeuronReach;
      
      public function NeuronReachSystem($container:DisplayObjectContainer, $group:Group)
      {
         super($container,$group);
      }
      
      override protected function updateNode($node:IKReachNode, $time:Number) : void
      {
         var brainBoss:BrainBoss = null;
         var ikReach:NeuronReach = null;
         var damageTarg:DamageTarget = null;
         var brainBossOnNeuron:Boolean = false;
         var targetPoint:Point = null;
         var targetDisplay:Display = null;
         var audio:Audio = null;
         var tween:TweenLite = null;
         var target:Point = null;
         var i:int = 0;
         var segmentA:IKSegment = null;
         var segmentB:IKSegment = null;
         var connectedNeuron:NeuronReach = null;
         var bossEntity:Entity = _sceneGroup.getEntityById("bossVirus");
         if(bossEntity)
         {
            brainBoss = bossEntity.get(BrainBoss);
         }
         for each(var ikReachEntity:Entity in $node.ikReachBatch.ikReachBatch)
         {
            ikReach = NeuronReach(ikReachEntity.get(NeuronReach));
            damageTarg = ikReachEntity.get(DamageTarget);
            brainBossOnNeuron = false;
            if(brainBoss)
            {
               if(brainBoss.onNeuron == ikReach.neuron)
               {
                  brainBossOnNeuron = true;
               }
            }
            if(damageTarg.isHit == true && !brainBossOnNeuron && ikReach.hitWaitTime <= 0)
            {
               ikReach.hitWaitTime = ikReach.minHitWaitTime;
               if(!ikReach.reaching)
               {
                  TweenMax.to(ikReach.display,0,{"colorMatrixFilter":{
                     "contrast":1.5,
                     "brightness":2
                  }});
                  TweenMax.to(ikReach.display,1,{"colorMatrixFilter":{}});
                  ikReach.reaching = true;
                  ikReach.targetEntity = _sceneGroup.getEntityById("player");
                  ikReach.reverting = false;
                  ikReach.reachPoint = new Point(ikReach.display["ikNode_1"].x,ikReach.display["ikNode_1"].y);
                  ikReach.connectedToPoint = null;
                  ikReach.pauseMotion = false;
                  ikReach.connectedTo = null;
               }
               else
               {
                  TweenMax.to(ikReach.display,0,{"colorMatrixFilter":{
                     "contrast":1,
                     "brightness":0.5
                  }});
                  TweenMax.to(ikReach.display,1,{"colorMatrixFilter":{}});
                  ikReach.reaching = false;
                  ikReach.revertToOriginal();
               }
            }
            damageTarg.isHit = false;
            if(ikReach.hitWaitTime > 0)
            {
               ikReach.hitWaitTime -= $time;
            }
            if(ikReach.reaching == true && !brainBossOnNeuron)
            {
               if(!ikReach.pauseMotion)
               {
                  _targetPoint = ikReach.reachPoint;
                  if(!ikReach.connectedToPoint)
                  {
                     ikReach.targetEntity = _sceneGroup.getEntityById("player");
                     targetDisplay = ikReach.targetEntity.get(Display);
                     targetPoint = localToLocal(targetDisplay.displayObject,ikReach.display);
                  }
                  else
                  {
                     targetPoint = ikReach.connectedToPoint;
                     audio = ikReachEntity.get(Audio);
                     if(!audio)
                     {
                        audio = new Audio();
                        ikReachEntity.add(audio);
                     }
                     if(audio.isPlaying("effects/" + "electric_zap_03.mp3"))
                     {
                        audio.play("effects/" + "electric_zap_03.mp3",false);
                     }
                  }
                  if(_targetPoint != targetPoint)
                  {
                     _targetPoint = targetPoint;
                     tween = new TweenLite(ikReach.reachPoint,1,{
                        "x":_targetPoint.x,
                        "y":_targetPoint.y
                     });
                  }
                  target = reach(ikReach.segments[0],ikReach.reachPoint.x,ikReach.reachPoint.y);
                  for each(var ikSegment:IKSegment in ikReach.segments)
                  {
                     target = reach(ikSegment,target.x,target.y);
                  }
                  for(i = ikReach.segments.length - 1; i > 0; )
                  {
                     segmentA = ikReach.segments[i];
                     segmentB = ikReach.segments[i - 1];
                     position(segmentB,segmentA);
                     i--;
                  }
                  connectedNeuron = nearbyValidNeuron(ikReach,$node);
                  if(connectedNeuron != null && ikReach.connectedToPoint == null)
                  {
                     ikReach.connectedToPoint = localToLocal(connectedNeuron.display,ikReach.display);
                     ikReach.connectedTo = connectedNeuron;
                     ikReach.neuron.connectedNeuron = connectedNeuron.neuron;
                     connectedNeuron.connectedBy = ikReach;
                     TweenMax.allTo([connectedNeuron.display,ikReach.display],0,{"colorMatrixFilter":{
                        "contrast":1.5,
                        "brightness":2
                     }});
                     TweenMax.allTo([connectedNeuron.display,ikReach.display],1,{
                        "colorMatrixFilter":{},
                        "onComplete":freezeNeuron,
                        "onCompleteParams":[ikReach,ikReachEntity]
                     });
                  }
               }
            }
            else
            {
               ikReach.revertToOriginal();
            }
         }
      }
      
      private function freezeNeuron($ikReach:NeuronReach, $ikReachEntity:Entity) : void
      {
         $ikReach.pauseMotion = true;
         var audio:Audio = $ikReachEntity.get(Audio);
         if(!audio)
         {
            audio = new Audio();
            $ikReachEntity.add(audio);
         }
         audio.play("effects/" + "electric_zap_03.mp3",false);
      }
      
      private function nearbyValidNeuron($ikReach:NeuronReach, $ikReachNode:IKReachNode) : NeuronReach
      {
         var ikReach:NeuronReach = null;
         var headPoint:Point = null;
         var localFootPoint:Point = null;
         for each(var ikReachEntity:Entity in $ikReachNode.ikReachBatch.ikReachBatch)
         {
            ikReach = NeuronReach(ikReachEntity.get(NeuronReach));
            if(ikReach != $ikReach && ikReach != $ikReach.connectedBy)
            {
               headPoint = new Point(ikReach.display["ikNode_16"].x,ikReach.display["ikNode_16"].y);
               localFootPoint = localToLocal($ikReach.display["ikNode_0"],ikReach.display["ikNode_16"]);
               if(pointDistance(localFootPoint,headPoint) < 120)
               {
                  return ikReach;
               }
            }
         }
         return null;
      }
      
      private function pointDistance($fr:Point, $to:Point) : Number
      {
         return Math.sqrt(($fr.x - $to.x) * ($fr.x - $to.x) + ($fr.y - $to.y) * ($fr.y - $to.y));
      }
   }
}

