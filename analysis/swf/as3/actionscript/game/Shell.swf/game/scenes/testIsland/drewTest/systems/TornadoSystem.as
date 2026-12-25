package game.scenes.testIsland.drewTest.systems
{
   import flash.display.DisplayObjectContainer;
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import game.scenes.testIsland.drewTest.classes.TornadoParticle;
   import game.scenes.testIsland.drewTest.nodes.TornadoNode;
   import game.systems.GameSystem;
   import game.util.Utils;
   import org.flintparticles.common.displayObjects.Blob;
   
   public class TornadoSystem extends GameSystem
   {
      
      public const VELOCITY_FACTOR:Number = 0.002;
      
      public function TornadoSystem()
      {
         super(TornadoNode,updateNode);
      }
      
      public function updateNode(node:TornadoNode, time:Number) : void
      {
         this.updateTime(node,time);
         var velocityX:Number = -node.motion.velocity.x * 0.002;
         this.updateCircles(node,time,velocityX);
         this.updateParticles(node,time,velocityX);
      }
      
      private function draw(node:TornadoNode) : void
      {
         var graphics:Graphics = Sprite(node.display.displayObject).graphics;
         var top:Shape = node.tornado.circles.last;
         var bottom:Shape = node.tornado.circles.first;
         graphics.clear();
         graphics.beginFill(16711680,0.5);
         graphics.moveTo(top.x - top.width / 2,top.y);
         graphics.curveTo(bottom.x - bottom.width / 2,top.y / 2,bottom.x - bottom.width / 2,0);
         graphics.lineTo(bottom.x + bottom.width / 2,0);
         graphics.curveTo(bottom.x + bottom.width / 2,top.y / 2,top.x + top.width / 2,top.y);
         graphics.lineTo(top.x - top.width / 2,top.y);
         graphics.endFill();
      }
      
      private function updateTime(node:TornadoNode, time:Number) : void
      {
         node.tornado.time += node.tornado.speed * time;
         while(node.tornado.time >= 3.141592653589793 * 2)
         {
            node.tornado.time -= 3.141592653589793 * 2;
         }
      }
      
      private function updateCircles(node:TornadoNode, time:Number, velocityX:Number) : void
      {
         var i:uint = 0;
         var circle:Shape = null;
         this.resetCircles(node);
         for(i = 0; i < node.tornado.circles.size; )
         {
            circle = node.tornado.circles.itemAt(i);
            this.updateCircleX(circle,node,velocityX);
            i++;
         }
      }
      
      private function updateCircleX(circle:Shape, node:*, velocityX:Number) : void
      {
         var magnitude:Number = -circle.y * node.tornado.magnitude;
         var radians:Number = Math.cos(node.tornado.time - node.tornado.delay * -circle.y);
         circle.x = magnitude * radians;
         circle.x += velocityX * -circle.y;
      }
      
      private function resetCircles(node:TornadoNode) : void
      {
         var circle:Shape = null;
         var lastIndex:uint = 0;
         var i:uint = 0;
         var box:Rectangle = null;
         var matrix:Matrix = null;
         if(!node.tornado.resetCircles)
         {
            return;
         }
         if(node.tornado.circles.size > node.tornado.numCircles)
         {
            while(node.tornado.circles.size > node.tornado.numCircles)
            {
               circle = node.tornado.circles.itemAt(node.tornado.numCircles);
               node.display.displayObject.removeChild(circle);
               node.tornado.circles.removeAt(node.tornado.numCircles);
            }
         }
         else if(node.tornado.circles.size < node.tornado.numCircles)
         {
            lastIndex = 0;
            if(node.tornado.circles.size > 0)
            {
               lastIndex = node.display.displayObject.getChildIndex(node.tornado.circles.last) + 1;
            }
            while(node.tornado.circles.size < node.tornado.numCircles)
            {
               circle = new Shape();
               node.display.displayObject.addChildAt(circle,lastIndex++);
               node.tornado.circles.addLast(circle);
            }
         }
         var radius:Number = node.tornado.startRadius;
         for(i = 0; i < node.tornado.circles.size; )
         {
            circle = node.tornado.circles.itemAt(i);
            circle.x = 0;
            circle.y = i * -node.tornado.circleOffsetY - node.tornado.startRadius * 0.5;
            box = new Rectangle(-radius,-radius,radius * 2,radius * 2);
            matrix = new Matrix();
            matrix.createGradientBox(box.width,box.height,0,box.left,box.top);
            circle.graphics.clear();
            circle.graphics.beginGradientFill("radial",[node.tornado.circleColor,1118481],[1,0],[100,255],matrix);
            circle.graphics.drawCircle(0,0,box.width * 0.5);
            circle.graphics.endFill();
            radius += node.tornado.circleOffsetX;
            i++;
         }
         node.tornado.resetCircles = false;
      }
      
      private function updateParticles(node:TornadoNode, time:Number, velocityX:Number) : void
      {
         var i:uint = 0;
         var particle:TornadoParticle = null;
         this.resetParticles(node);
         this.updateParticleCount(node);
         var height:Number = node.tornado.height;
         for(i = 0; i < node.tornado.particles.size; )
         {
            particle = node.tornado.particles.itemAt(i);
            this.updateParticleTime(particle,time,node);
            this.updateParticleY(particle,time,node,height);
            this.updateParticleX(particle,node,velocityX);
            this.updateParticleRotation(particle,time);
            this.updateParticleLayer(particle,node);
            i++;
         }
      }
      
      private function updateParticleTime(particle:TornadoParticle, time:Number, node:TornadoNode) : void
      {
         particle.time += (node.tornado.speed + particle.velocityX) * time;
         while(particle.time >= 3.141592653589793 * 2)
         {
            particle.time -= 3.141592653589793 * 2;
         }
      }
      
      private function updateParticleY(particle:TornadoParticle, time:Number, node:TornadoNode, height:Number) : void
      {
         particle.shape.y += particle.velocityY * node.tornado.speed * time;
         if(particle.shape.y < -height)
         {
            node.tornado.dead.push(particle);
         }
      }
      
      private function updateParticleX(particle:TornadoParticle, node:TornadoNode, velocityX:Number) : void
      {
         var magnitude:Number = -particle.shape.y * node.tornado.magnitude;
         var radians:Number = Math.cos(node.tornado.time - node.tornado.delay * -particle.shape.y);
         var circleRatio:Number = node.tornado.circleOffsetX * 2 / node.tornado.circleOffsetY;
         particle.shape.x = magnitude * radians;
         particle.shape.x += Math.cos(particle.time) * (node.tornado.startRadius + magnitude * circleRatio);
         particle.shape.x += Math.cos(particle.time) * node.tornado.particleOffsetX;
         particle.shape.x += velocityX * -particle.shape.y;
      }
      
      private function updateParticleRotation(particle:TornadoParticle, time:Number) : void
      {
         particle.shape.rotation += particle.rotation * time;
      }
      
      private function updateParticleLayer(particle:TornadoParticle, node:TornadoNode) : void
      {
         if(particle.isForward && Math.sin(particle.time) < 0 || !particle.isForward && Math.sin(particle.time) > 0)
         {
            this.swapLayer(particle,node.display.displayObject);
         }
      }
      
      private function updateParticleCount(node:TornadoNode) : void
      {
         var particle:TornadoParticle = null;
         var container:DisplayObjectContainer = node.display.displayObject;
         while(node.tornado.dead.length > 0)
         {
            particle = node.tornado.dead.pop();
            if(node.tornado.particles.size > node.tornado.numParticles)
            {
               node.tornado.particles.remove(particle);
               container.removeChild(particle.shape);
            }
            else
            {
               this.createParticle(node,particle);
            }
         }
         while(node.tornado.particles.size < node.tornado.numParticles)
         {
            this.createParticle(node,null);
         }
      }
      
      private function resetParticles(node:TornadoNode) : void
      {
         if(!node.tornado.resetParticles)
         {
            return;
         }
         while(node.tornado.particles.size > 0)
         {
            node.display.displayObject.removeChild(node.tornado.particles.first);
            node.tornado.particles.removeAt(0);
         }
         while(node.tornado.particles.size < node.tornado.numParticles)
         {
            this.createParticle(node,null);
         }
         node.tornado.resetParticles = false;
      }
      
      private function createParticle(node:TornadoNode, particle:TornadoParticle) : void
      {
         var shape:Blob = null;
         var container:DisplayObjectContainer = node.display.displayObject;
         var color:uint = uint(node.tornado.particleColors[Utils.randInRange(0,node.tornado.particleColors.length - 1)]);
         if(particle)
         {
            Blob(particle.shape).color = color;
            particle.shape.x = 0;
         }
         else
         {
            shape = new Blob(8,color);
            particle = new TornadoParticle(shape);
            container.addChild(particle.shape);
            node.tornado.particles.add(particle);
         }
         if(!node.tornado.resetParticles)
         {
            particle.shape.y = 0;
         }
         else
         {
            particle.shape.y = Utils.randNumInRange(-node.tornado.height,0);
         }
         this.swapLayer(particle,container);
      }
      
      private function swapLayer(particle:TornadoParticle, container:DisplayObjectContainer) : void
      {
         if(particle.isForward)
         {
            particle.isForward = false;
            container.setChildIndex(particle.shape,0);
         }
         else
         {
            particle.isForward = true;
            container.setChildIndex(particle.shape,container.numChildren - 1);
         }
      }
   }
}

