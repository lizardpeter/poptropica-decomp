package game.scenes.poptropolis.archery.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import game.scenes.poptropolis.archery.components.Flag;
   import game.scenes.poptropolis.archery.nodes.ArrowNode;
   import game.scenes.poptropolis.archery.nodes.FlagNode;
   import game.scenes.poptropolis.archery.nodes.TreeNode;
   import game.scenes.poptropolis.archery.nodes.WindNode;
   
   public class ArcherySystem extends System
   {
      
      private var _arrows:NodeList;
      
      private var _flags:NodeList;
      
      private var _winds:NodeList;
      
      private var _trees:NodeList;
      
      private var easing:Number = 0.15;
      
      public function ArcherySystem()
      {
         super();
         super._defaultPriority = 2;
      }
      
      override public function addToEngine(systemsManager:Engine) : void
      {
         _arrows = systemManager.getNodeList(ArrowNode);
         _flags = systemManager.getNodeList(FlagNode);
         _winds = systemManager.getNodeList(WindNode);
         _trees = systemManager.getNodeList(TreeNode);
      }
      
      override public function update(time:Number) : void
      {
         var arrow:ArrowNode = null;
         var flag:FlagNode = null;
         var wind:WindNode = null;
         var tree:TreeNode = null;
         var spatial:Spatial = null;
         var xPos:Number = NaN;
         var yPos:Number = NaN;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var a:MovieClip = null;
         var d:MovieClip = null;
         var variance:Number = NaN;
         var w:MovieClip = null;
         var fs:Spatial = null;
         arrow = _arrows.head;
         while(arrow)
         {
            spatial = arrow.entity.get(Spatial);
            xPos = spatial.x;
            yPos = spatial.y;
            if(arrow.arrow.firing)
            {
               if(spatial.scaleY > arrow.arrow.finalScale)
               {
                  xPos += (arrow.arrow.targetX - spatial.x) * easing;
                  yPos += (arrow.arrow.targetY - spatial.y) * easing;
                  spatial.x = xPos;
                  spatial.y = yPos - 100 * Math.sin(3.141592653589793 * (1 - (arrow.arrow.finalScale - spatial.scaleY) * 10 / (arrow.arrow.finalScale - 100)));
                  spatial.scaleY += (arrow.arrow.finalScale - 0.05 - spatial.scaleY) * easing * 0.5;
                  spatial.scaleX += (arrow.arrow.finalScale * 0.2 - spatial.scaleX) * easing * 0.5;
                  spatial.rotation += -3;
               }
               else
               {
                  arrow.arrow.firing = false;
                  arrow.arrow.fired = true;
                  if(arrow.arrow.finalScale == 0)
                  {
                     arrow.display.visible = false;
                  }
                  arrow.arrow.arrowReady.dispatch();
               }
            }
            else if(!arrow.arrow.fired)
            {
               dx = arrow.arrow.mouse.x - spatial.x;
               dy = arrow.arrow.mouse.y - spatial.y;
               spatial.rotation = Math.atan2(dy,dx) * 180 / 3.141592653589793 + 20;
            }
            else
            {
               a = arrow.display.displayObject["arrow"] as MovieClip;
               if(a.currentFrame < 11)
               {
                  a.nextFrame();
               }
            }
            arrow = arrow.next;
         }
         flag = _flags.head;
         while(flag)
         {
            updateFlag(flag.flag);
            d = flag.display.displayObject as MovieClip;
            d.graphics.clear();
            d.graphics.lineStyle(1.5,8601383);
            d.graphics.beginFill(12144451);
            d.graphics.moveTo(flag.flag.p0.x,flag.flag.p0.y);
            d.graphics.curveTo(flag.flag.p1.x,flag.flag.p1.y,flag.flag.p2.x,flag.flag.p2.y);
            d.graphics.curveTo(flag.flag.p3.x,flag.flag.p3.y,flag.flag.p5.x,flag.flag.p5.y);
            d.graphics.curveTo(flag.flag.p4.x,flag.flag.p4.y,flag.flag.p0.x,flag.flag.p0.y);
            if(Math.random() * 30 < 1)
            {
               flag.flag.speed = Math.random() * 0.05 + 0.05;
            }
            flag = flag.next;
         }
         tree = _trees.head;
         wind = _winds.head;
         var t:MovieClip = tree.display.displayObject as MovieClip;
         var ts:Spatial = tree.entity.get(Spatial);
         var tdx:Number = tree.tree.targetRot - ts.rotation;
         var ax:Number = tdx * tree.tree.spring;
         tree.tree.vx += ax;
         tree.tree.vx *= tree.tree.friction;
         ts.rotation += tree.tree.vx;
         t.leaf1.rotation += tree.tree.vx * -3;
         t.leaf2.rotation += tree.tree.vx * -1.5;
         t.leaf3.rotation += tree.tree.vx;
         t.leaf4.rotation += tree.tree.vx;
         t.leaf5.rotation += tree.tree.vx * 3;
         t.leaf6.rotation += tree.tree.vx * -3;
         t.leaf7.rotation += tree.tree.vx * -6;
         tree.tree.targetRot = randRange(-wind.wind.windSpeed / 15,wind.wind.windSpeed / 15);
         flag = _flags.head;
         wind = _winds.head;
         while(wind)
         {
            variance = randRange(-1,1);
            wind.wind.windSpeed += variance / 2;
            if(wind.wind.windSpeed > 50)
            {
               wind.wind.windSpeed = 50;
            }
            if(wind.wind.windSpeed < -50)
            {
               wind.wind.windSpeed = -50;
            }
            w = wind.display.displayObject as MovieClip;
            w.windSpeed.text = Math.abs(Math.ceil(wind.wind.windSpeed / 5));
            fs = flag.entity.get(Spatial);
            if(wind.wind.windSpeed < 0)
            {
               w.flag.gotoAndStop(2);
               fs.scaleX = -1;
               fs.x = 592;
               flag.flag.leftOffset = 20;
            }
            else
            {
               w.flag.gotoAndStop(1);
               fs.scaleX = 1;
               fs.x = 590;
               flag.flag.leftOffset = 0;
            }
            wind = wind.next;
         }
      }
      
      private function updateFlag(flag:Flag) : void
      {
         flag.p1t += flag.speed;
         flag.p2t += flag.speed;
         flag.p3t += flag.speed;
         flag.p4t += flag.speed;
         flag.p1.y = flag.p1StartY + flag.leftOffset + 20 * Math.sin(flag.p1t);
         flag.p2.y = flag.p2StartY + flag.leftOffset + 20 * Math.sin(flag.p2t);
         flag.p3.y = flag.p3StartY + flag.leftOffset + 20 * Math.sin(flag.p3t);
         flag.p4.y = flag.p4StartY + flag.leftOffset + 20 * Math.sin(flag.p4t);
      }
      
      override public function removeFromEngine(systemsManager:Engine) : void
      {
         systemsManager.releaseNodeList(ArrowNode);
         _arrows = null;
      }
      
      private function randRange(min:Number, max:Number) : Number
      {
         return Math.floor(Math.random() * (max - min + 1)) + min;
      }
   }
}

