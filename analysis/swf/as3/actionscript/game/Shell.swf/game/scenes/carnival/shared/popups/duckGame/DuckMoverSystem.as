package game.scenes.carnival.shared.popups.duckGame
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.components.Tween;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.motion.FollowTarget;
   import org.osflash.signals.Signal;
   
   public class DuckMoverSystem extends System
   {
      
      public static const CENTER_X:int = 488;
      
      public static const CENTER_Y:int = 330;
      
      public static const POND_RADIUS:Number = 220;
      
      public static const DUCK_RADIUS:Number = 60;
      
      private static const DUCK_HOOK_COLLIDE_DISTANCE:Number = 40;
      
      private var nodes:NodeList;
      
      private var _poleHookConnector:Entity;
      
      private var _centerPt:Point;
      
      private var _dummyCollideEntity:Entity;
      
      public var duckCaught:Signal;
      
      public function DuckMoverSystem()
      {
         super();
         _centerPt = new Point(488,330);
         _dummyCollideEntity = new Entity();
         _dummyCollideEntity.add(new Spatial());
         _dummyCollideEntity.add(new DuckMover());
         duckCaught = new Signal();
      }
      
      override public function update(time:Number) : void
      {
         var sp:Spatial = null;
         var dir:DuckMover = null;
         var e:Entity = null;
         var duckOnLine:Entity = null;
         var node:DuckMoverNode = null;
         var d:Number = NaN;
         var follow:FollowTarget = null;
         var mc:MovieClip = null;
         var closestDuckDistance:Number = 36;
         var wc:PoleHookConnection = _poleHookConnector.get(PoleHookConnection);
         node = nodes.head;
         while(node)
         {
            e = node.entity;
            dir = node.duckMover;
            sp = Spatial(node.entity.get(Spatial));
            sp.x = sp.x + dir.dx;
            sp.y += dir.dy;
            checkCollisions(node);
            if(wc.isHookDown() && !wc.duckOnLine && e.get(DuckMover) != null)
            {
               d = checkDistanceToHook(e);
               if(d < closestDuckDistance)
               {
                  trace("[DuckMoverSystem] caught duck!");
                  closestDuckDistance = d;
                  duckOnLine = e;
               }
            }
            node = node.next;
         }
         if(duckOnLine)
         {
            wc.duckOnLine = duckOnLine;
            follow = new FollowTarget(wc.entity2.get(Spatial));
            follow.offset = new Point(0,50);
            duckOnLine.add(follow);
            duckOnLine.remove(DuckMover);
            duckCaught.dispatch(duckOnLine);
            mc = MovieClip(Display(e.get(Display)).displayObject);
            mc.parent.addChild(mc);
         }
      }
      
      private function checkDistanceToHook(e:Entity) : Number
      {
         var sp2:Spatial = null;
         var pt2:Point = null;
         var d:Number = NaN;
         var duckOnHook:* = null;
         var sp1:Spatial = e.get(Spatial);
         var pt1:Point = new Point(sp1.x,sp1.y);
         var wc:PoleHookConnection = _poleHookConnector.get(PoleHookConnection);
         var closestDuckDistance:Number = 40;
         var hook:Entity = wc.entity2;
         sp2 = hook.get(Spatial);
         pt2 = new Point(sp2.x,sp2.y + 40);
         return Point.distance(pt1,pt2);
      }
      
      private function checkCollisions(n:DuckMoverNode) : void
      {
         var sp2:Spatial = null;
         var pt2:Point = null;
         var c2:DuckMover = null;
         var newRot:Number = NaN;
         var t:Tween = null;
         var newDirRot:Number = NaN;
         var collided:Boolean = false;
         var node:DuckMoverNode = null;
         var e:Entity = n.entity;
         var sp1:Spatial = n.entity.get(Spatial);
         var pt1:Point = new Point(sp1.x,sp1.y);
         var c1:DuckMover = n.entity.get(DuckMover);
         var d:Number = Point.distance(pt1,_centerPt);
         if(d > 220)
         {
            sp2 = _dummyCollideEntity.get(Spatial);
            pt2 = new Point(pt1.x - 488,pt1.y - 330);
            pt2.normalize(d * 1.1);
            pt2.x += 488;
            pt2.y += 330;
            sp2.x = pt2.x;
            sp2.y = pt2.y;
            c2 = _dummyCollideEntity.get(DuckMover);
            c2.dx = -c1.dx;
            c2.dy = -c1.dy;
            collide(e,_dummyCollideEntity);
            collided = true;
            sp1.x += c1.dx;
            sp1.y += c1.dy;
            newDirRot = Math.atan2(c1.dy,c1.dx) / 3.141592653589793 * 180;
            newRot = sp1.rotation + (newDirRot - sp1.rotation) * 0.2;
            t = e.get(Tween);
            t.to(sp1,1,{"rotation":newRot});
         }
         if(!collided)
         {
            node = nodes.head;
            while(node)
            {
               if(node != n)
               {
                  sp2 = node.entity.get(Spatial);
                  pt2 = new Point(sp2.x,sp2.y);
                  if(Point.distance(pt1,pt2) < 60)
                  {
                     collided = true;
                     collide(node.entity,n.entity);
                  }
               }
               node = node.next;
            }
            if(collided)
            {
               newDirRot = Math.atan2(c1.dy,c1.dx) / 3.141592653589793 * 180;
               newRot = sp1.rotation + (newDirRot - sp1.rotation) * 0.5;
               t = e.get(Tween);
               t.to(sp1,1,{"rotation":newRot});
            }
         }
      }
      
      private function collide(e1:Entity, e2:Entity) : void
      {
         var sp1:Spatial = e1.get(Spatial);
         var sp2:Spatial = e2.get(Spatial);
         var c1:DuckMover = e1.get(DuckMover);
         var c2:DuckMover = e2.get(DuckMover);
         var dx:Number = sp1.x - sp2.x;
         var dy:Number = sp1.y - sp2.y;
         var collisionAngle:Number = Math.atan2(dy,dx);
         var speed1:Number = Math.sqrt(c1.dx * c1.dx + c1.dy * c1.dy);
         var speed2:Number = Math.sqrt(c2.dx * c2.dx + c2.dy * c2.dy);
         var direction1:Number = Math.atan2(c1.dy,c1.dx);
         var direction2:Number = Math.atan2(c2.dy,c2.dx);
         var dx1:Number = speed1 * Math.cos(direction1 - collisionAngle);
         var dy1:Number = speed1 * Math.sin(direction1 - collisionAngle);
         var dx2:Number = speed2 * Math.cos(direction2 - collisionAngle);
         var dy2:Number = speed2 * Math.sin(direction2 - collisionAngle);
         var mass:Number;
         var finaldx1:Number = ((1 - (mass = 1)) * dx1 + (mass + mass) * dx2) / (mass + mass);
         var finaldx2:Number = ((mass + mass) * dx1 + (mass - mass) * dx2) / (mass + mass);
         var finaldy1:Number = dy1;
         var finaldy2:Number = dy2;
         c1.dx = Math.cos(collisionAngle) * finaldx1 + Math.cos(collisionAngle + 3.141592653589793 / 2) * finaldy1;
         c1.dy = Math.sin(collisionAngle) * finaldx1 + Math.sin(collisionAngle + 3.141592653589793 / 2) * finaldy1;
         c2.dx = Math.cos(collisionAngle) * finaldx2 + Math.cos(collisionAngle + 3.141592653589793 / 2) * finaldy2;
         c2.dy = Math.sin(collisionAngle) * finaldx2 + Math.sin(collisionAngle + 3.141592653589793 / 2) * finaldy2;
         sp1.x += c1.dx;
         sp1.y += c1.dy;
         sp2.x += c2.dx;
         sp2.y += c2.dy;
      }
      
      override public function addToEngine(system:Engine) : void
      {
         this.nodes = system.getNodeList(DuckMoverNode);
      }
      
      override public function removeFromEngine(system:Engine) : void
      {
         system.releaseNodeList(DuckMoverNode);
         this.nodes = null;
      }
      
      public function set poleHookConnector(value:Entity) : void
      {
         _poleHookConnector = value;
      }
   }
}

