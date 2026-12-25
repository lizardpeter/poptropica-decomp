package game.scenes.testIsland.drewTest.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.scenes.testIsland.drewTest.classes.SurfacePoint;
   import game.scenes.testIsland.drewTest.nodes.DynamicWaterNode;
   import game.scenes.testIsland.drewTest.nodes.SplasherNode;
   
   public class DynamicWaterSystem extends System
   {
      
      private var waters:NodeList;
      
      private var splashers:NodeList;
      
      public function DynamicWaterSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var water:DynamicWaterNode = null;
         var splasher:SplasherNode = null;
         water = waters.head;
         while(water)
         {
            this.updateWater(water,time);
            splasher = splashers.head;
            while(splasher)
            {
               if(Math.abs(splasher.motion.velocity.y) >= 5)
               {
                  if(!splasher.splash.hasSplashed && splasher.display.displayObject.hitTestObject(water.display.displayObject))
                  {
                     splasher.splash.hasSplashed = true;
                     this.createWave(water,splasher);
                     trace("In!");
                  }
                  else if(splasher.splash.hasSplashed && !splasher.display.displayObject.hitTestObject(water.display.displayObject))
                  {
                     splasher.splash.hasSplashed = false;
                     trace("Out!");
                  }
               }
               splasher = splasher.next;
            }
            water = water.next;
         }
      }
      
      private function createWave(water:DynamicWaterNode, splasher:SplasherNode) : void
      {
         var i:uint = 0;
         var surface:SurfacePoint = null;
         var value:Number = NaN;
         var distance:Number = NaN;
         water.water.resetSurface = true;
         var magnitude:Point = new Point();
         magnitude.x = water.water.magnitudeFactor * splasher.motion.velocity.x;
         magnitude.y = water.water.magnitudeFactor * splasher.motion.velocity.y;
         var speed:Number = water.water.speedFactor * splasher.motion.velocity.y;
         var velocityY:Number = splasher.motion.velocity.y;
         for(i = 0; i < water.water.points.size; )
         {
            surface = water.water.points.itemAt(i);
            surface.isMoving = true;
            value = 1000;
            distance = Math.abs(splasher.spatial.x - surface.point.x);
            if(distance > value)
            {
               distance = value;
            }
            surface.magnitude.y += magnitude.y * ((distance - value) / -value);
            surface.speed = speed * ((distance - value) / -value);
            i++;
         }
      }
      
      private function updateWater(water:DynamicWaterNode, time:Number) : void
      {
         this.resetSurfacePoints(water);
         this.updateSurfacePoints(water,time);
         this.drawWater(water);
      }
      
      private function updateSurfacePoints(water:DynamicWaterNode, time:Number) : void
      {
         var i:uint = 0;
         var surface:SurfacePoint = null;
         if(!water.water.resetSurface)
         {
            return;
         }
         water.water.resetSurface = false;
         for(i = 0; i < water.water.points.size; )
         {
            surface = water.water.points.itemAt(i);
            if(updateSurfaceDecay(surface,time,water))
            {
               water.water.resetSurface = true;
               this.updateSurfaceTime(surface,time);
               this.updateSurfacePoint(surface,water);
            }
            i++;
         }
      }
      
      private function updateSurfaceDecay(surface:SurfacePoint, time:Number, water:DynamicWaterNode) : Boolean
      {
         surface.magnitude.y -= water.water.magnitudeDecay * time;
         if(surface.magnitude.y < water.water.minMagnitude)
         {
            surface.magnitude.y = water.water.minMagnitude;
         }
         if(surface.magnitude.y == water.water.minMagnitude && Math.abs(surface.point.y - surface.center.y) < 1)
         {
            surface.isMoving = false;
            surface.magnitude.x = 0;
            surface.magnitude.y = 0;
            surface.time = 0;
            surface.point.y = surface.center.y;
         }
         return surface.isMoving;
      }
      
      private function updateSurfaceTime(surface:SurfacePoint, time:Number) : void
      {
         surface.time += time * surface.speed;
         while(surface.time >= 3.141592653589793 * 2)
         {
            surface.time -= 3.141592653589793 * 2;
         }
      }
      
      private function updateSurfacePoint(surface:SurfacePoint, water:DynamicWaterNode) : void
      {
         surface.point.y = surface.center.y + Math.sin(surface.time) * surface.magnitude.y;
         surface.point.x = surface.center.x + Math.cos(surface.time) * surface.magnitude.x;
      }
      
      private function resetSurfacePoints(water:DynamicWaterNode) : void
      {
         var i:uint = 0;
         var x:Number = NaN;
         var y:Number = NaN;
         var surface:SurfacePoint = null;
         if(!water.water.resetPoints)
         {
            return;
         }
         var offsetX:Number = water.water.box.width / (water.water.numPoints - 1);
         for(i = 0; i < water.water.numPoints; )
         {
            x = water.water.box.left + offsetX * i;
            y = water.water.box.bottom - water.water.height;
            surface = new SurfacePoint(x,y);
            water.water.points.add(surface);
            i++;
         }
         water.water.resetPoints = false;
         this.drawWater(water);
      }
      
      private function drawWater(water:DynamicWaterNode) : void
      {
         var i:uint = 0;
         var current:SurfacePoint = null;
         var next:SurfacePoint = null;
         var mX:Number = NaN;
         var mY:Number = NaN;
         if(!water.water.resetSurface)
         {
            return;
         }
         var graphics:Graphics = Sprite(water.display.displayObject).graphics;
         graphics.clear();
         graphics.beginFill(26367,0.35);
         var first:SurfacePoint = water.water.points.first;
         graphics.moveTo(first.point.x,first.point.y);
         for(i = 0; i < water.water.points.size - 1; )
         {
            current = water.water.points.itemAt(i);
            next = water.water.points.itemAt(i + 1);
            mX = (current.point.x + next.point.x) / 2;
            mY = (current.point.y + next.point.y) / 2;
            graphics.curveTo(current.point.x,current.point.y,mX,mY);
            i++;
         }
         graphics.lineTo(water.water.box.right,water.water.box.bottom);
         graphics.lineTo(water.water.box.left,water.water.box.bottom);
         graphics.lineTo(first.point.x,first.point.y);
         graphics.endFill();
      }
      
      override public function addToEngine(system:Engine) : void
      {
         this.waters = system.getNodeList(DynamicWaterNode);
         this.splashers = system.getNodeList(SplasherNode);
      }
      
      override public function removeFromEngine(system:Engine) : void
      {
         system.releaseNodeList(DynamicWaterNode);
         system.releaseNodeList(SplasherNode);
         this.waters = null;
         this.splashers = null;
      }
   }
}

