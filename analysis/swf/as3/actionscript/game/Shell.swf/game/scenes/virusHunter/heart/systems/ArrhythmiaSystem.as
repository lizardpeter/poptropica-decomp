package game.scenes.virusHunter.heart.systems
{
   import ash.core.Entity;
   import com.greensock.TweenLite;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.heart.components.Arrhythmia;
   import game.scenes.virusHunter.heart.nodes.ArrhythmiaNode;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.systems.GameSystem;
   
   public class ArrhythmiaSystem extends GameSystem
   {
      
      private const freq1:Number = 6.283185307179586;
      
      private const freq2:Number = 21.991148575128552;
      
      private var events:VirusHunterEvents;
      
      private var scene:ShipScene;
      
      private var pSpatial:Spatial;
      
      private var sawArrhythmia:Boolean = false;
      
      public function ArrhythmiaSystem(evts:VirusHunterEvents)
      {
         super(ArrhythmiaNode,updateNode,nodeAdded,null);
         this.events = evts;
      }
      
      public function updateNode(node:ArrhythmiaNode, time:Number) : void
      {
         var beat:Number = NaN;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var a:Arrhythmia = node.arrhythmia;
         var anim:MovieClip = node.arrhythmia.anim;
         a.timer += time;
         switch(a.state - 1)
         {
            case 0:
               if(node.damageTarget.damage > 0)
               {
                  repair(node);
               }
               else
               {
                  beat = Math.sin(6.283185307179586 * a.timer) + Math.sin(21.991148575128552 * a.timer);
                  a.muscle.scaleX = anim.scaleY = 1 + 0.01 * beat;
                  a.nerve1.rotation = a.nerve1Base + 12 * beat;
                  a.nerve2.rotation = a.nerve2Base + 12 * beat;
                  dx = node.spatial.x - this.pSpatial.x;
                  dy = node.spatial.y - this.pSpatial.y;
                  if(dx * dx + dy * dy < 90000 && !this.sawArrhythmia)
                  {
                     this.sawArrhythmia = true;
                     this.scene.playMessage("heart_secondary",false);
                  }
               }
               break;
            case 2:
               beat = Math.sin(6.283185307179586 * a.timer / 2);
               a.muscle.scaleX = anim.scaleY = 1 + 0.01 * beat;
               a.nerve1.rotation = a.nerve1Base + 12 * beat;
               a.nerve2.rotation = a.nerve2Base + 12 * beat;
               break;
            default:
               a.nerve1.rotation += (a.nerve1Base - a.nerve1.rotation) / 4;
               a.nerve2.rotation += (a.nerve2Base - a.nerve2.rotation) / 4;
         }
      }
      
      private function repair(node:ArrhythmiaNode) : void
      {
         TweenLite.to(node.arrhythmia.muscle,1,{
            "scaleX":1,
            "scaleY":1,
            "onComplete":this.fixed,
            "onCompleteParams":[node.entity]
         });
         node.arrhythmia.state = 2;
         this.scene.playMessage("heart_resolved",false);
      }
      
      public function fixed(e:Entity) : void
      {
         var a:Arrhythmia = e.get(Arrhythmia);
         this.group.shellApi.completeEvent("fixed_arrhythmia");
         a.state = 3;
         a.timer = 0;
      }
      
      public function nodeAdded(node:ArrhythmiaNode) : void
      {
         this.scene = this.group as ShipScene;
         this.pSpatial = this.group.getEntityById("player").get(Spatial);
         var a:Arrhythmia = node.arrhythmia;
         a.nerve1 = a.anim["nerve1"];
         a.nerve2 = a.anim["nerve2"];
         a.muscle = a.anim["muscle"];
         a.nerve1Base = a.nerve1.rotation;
         a.nerve2Base = a.nerve2.rotation;
         a.timer = 0;
         if(this.group.shellApi.checkEvent("fixed_arrhythmia"))
         {
            a.state = 3;
         }
         else
         {
            a.state = 1;
         }
      }
   }
}

