package game.scenes.photoBoothIsland.startScreen.systems
{
   import flash.display.Shape;
   import game.scenes.start.startScreen.classes.BaseCloud;
   import game.scenes.start.startScreen.classes.CloudParticle;
   import game.scenes.start.startScreen.nodes.CloudNode;
   import game.systems.GameSystem;
   import game.util.Utils;
   
   public class CloudSystem extends GameSystem
   {
      
      private var drag:Number = 2;
      
      public function CloudSystem()
      {
         super(CloudNode,updateNode,nodeAdded,nodeRemoved);
         this._defaultPriority = 2;
      }
      
      private function updateNode(node:CloudNode, time:Number) : void
      {
         this.createParticles(node,time);
         this.updateClouds(node,time);
         this.updateParticles(node,time);
      }
      
      private function updateClouds(node:CloudNode, time:Number) : void
      {
         var i:int = 0;
         var cloud:BaseCloud = null;
         for(i = 0; i < node.cloud.clouds.length; )
         {
            cloud = node.cloud.clouds[i];
            cloud.time += node.cloud.cloudRate * time;
            while(cloud.time >= 3.141592653589793)
            {
               cloud.time -= 3.141592653589793 * 2;
            }
            cloud.shape.y = cloud.centerY + Math.sin(cloud.time) * node.cloud.cloudRadius;
            i++;
         }
      }
      
      private function createParticles(node:CloudNode, time:Number) : void
      {
         var i:int = 0;
         var x:Number = NaN;
         var radius:Number = NaN;
         var lifetime:Number = NaN;
         var velocityY:Number = NaN;
         if(!node.cloud.burst)
         {
            return;
         }
         node.cloud.burstTime += time;
         if(node.cloud.burstTime < node.cloud.burstDelay)
         {
            return;
         }
         node.cloud.burstTime = 0;
         node.cloud.burst = false;
         for(i = 0; i < node.cloud.numParticles; )
         {
            x = Utils.randNumInRange(100,860);
            radius = Utils.randNumInRange(20,50);
            lifetime = Utils.randNumInRange(1,1.5);
            velocityY = Utils.randNumInRange(-300,-700);
            this.setupParticle(node,node.cloud.backColor,x,radius,lifetime,velocityY,false);
            this.setupParticle(node,node.cloud.frontColor,x,radius * 0.7,lifetime,velocityY,true);
            i++;
         }
      }
      
      private function setupParticle(node:CloudNode, color:uint, x:Number, radius:Number, lifetime:Number, velocityY:Number, front:Boolean) : void
      {
         var shape:Shape = new Shape();
         var particle:CloudParticle = new CloudParticle(shape,lifetime,velocityY);
         node.cloud.particles.push(particle);
         shape.graphics.clear();
         shape.graphics.beginFill(color);
         shape.graphics.drawCircle(0,0,radius);
         shape.graphics.endFill();
         shape.x = x;
         shape.y = 0;
         if(front)
         {
            node.cloud.front.addChildAt(shape,0);
         }
         else
         {
            node.cloud.back.addChildAt(shape,0);
         }
      }
      
      private function updateParticles(node:CloudNode, time:Number) : void
      {
         var i:int = 0;
         var particle:CloudParticle = null;
         var scale:Number = NaN;
         var drag:Number = 1 - this.drag * time;
         for(i = 0; i < node.cloud.particles.length; )
         {
            particle = node.cloud.particles[i];
            particle.velocityY = particle.velocityY * drag;
            particle.shape.y += particle.velocityY * time;
            particle.lifetime -= time;
            scale = particle.lifetime / particle.lifetimeStart;
            particle.shape.scaleX = scale + 0.1;
            particle.shape.scaleY = scale + 0.1;
            if(particle.lifetime <= 0)
            {
               particle.shape.parent.removeChild(particle.shape);
               node.cloud.particles.splice(i,1);
               i--;
            }
            i++;
         }
      }
      
      private function nodeAdded(node:CloudNode) : void
      {
         var i:int = 0;
         var shape:Shape = null;
         var cloud:BaseCloud = null;
         var time:Number = NaN;
         var numClouds:int = 14;
         for(i = 0; i <= numClouds; )
         {
            time = Math.random() * (3.141592653589793 * 2);
            shape = new Shape();
            shape.graphics.beginFill(node.cloud.backColor);
            shape.graphics.drawCircle(0,0,55);
            shape.graphics.drawCircle(0,node.cloud.cloudHeight,55);
            shape.graphics.endFill();
            shape.x = this.group.shellApi.viewportWidth / numClouds * i;
            node.cloud.back.addChild(shape);
            cloud = new BaseCloud(shape,0,time);
            node.cloud.clouds.push(cloud);
            shape = new Shape();
            shape.graphics.beginFill(node.cloud.frontColor);
            shape.graphics.drawCircle(0,0,50);
            shape.graphics.drawCircle(0,node.cloud.cloudHeight,50);
            shape.graphics.endFill();
            shape.graphics.beginFill(node.cloud.frontColor);
            shape.graphics.drawRect(-50,0,100,node.cloud.cloudHeight);
            shape.graphics.endFill();
            shape.x = this.group.shellApi.viewportWidth / numClouds * i;
            node.cloud.front.addChild(shape);
            cloud = new BaseCloud(shape,0,time);
            node.cloud.clouds.push(cloud);
            i++;
         }
      }
      
      private function nodeRemoved(node:CloudNode) : void
      {
         var i:int = 0;
         var particle:CloudParticle = null;
         var cloud:BaseCloud = null;
         for(i = 0; i < node.cloud.particles.length; )
         {
            particle = node.cloud.particles[i];
            particle.shape.parent.removeChild(particle.shape);
            particle.shape = null;
            i++;
         }
         for(i = 0; i < node.cloud.clouds.length; )
         {
            cloud = node.cloud.clouds[i];
            cloud.shape.parent.removeChild(cloud.shape);
            cloud.shape = null;
            i++;
         }
      }
   }
}

