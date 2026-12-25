package game.scenes.poptropolis.skiing.systems
{
   import ash.core.Entity;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.scenes.poptropolis.common.StateString;
   import game.scenes.poptropolis.skiing.GatePartner;
   import game.scenes.poptropolis.skiing.Skiing;
   import game.scenes.poptropolis.skiing.components.ObstacleType;
   import org.osflash.signals.Signal;
   
   public class SkiingCollisionSystem extends System
   {
      
      private var _player:Entity;
      
      private var _entities:Vector.<Entity>;
      
      private var _finishLine:Entity;
      
      public var collision:Signal;
      
      private var _cData:Object = {};
      
      private var _debugRects:Array;
      
      private var prevPlayerSp:Point;
      
      public function SkiingCollisionSystem()
      {
         super();
         collision = new Signal();
         prevPlayerSp = new Point(0,0);
      }
      
      public function init(__player:Entity, __entities:Vector.<Entity>) : void
      {
         var cl:Array = null;
         var i:int = 0;
         var container:Sprite = null;
         var o:Object = null;
         var d1:Number = NaN;
         var w1:Number = NaN;
         var w2:Number = NaN;
         var d2:Number = NaN;
         _player = __player;
         _entities = __entities;
         setupRace();
         if(Skiing.DEBUG_SHOW_COLLISION_RECTS)
         {
            _debugRects = [];
            cl = [16711680,65280,255,0,16777215];
            for(i = 0; i < 5; )
            {
               container = new Sprite();
               container.graphics.beginFill(cl[i],1);
               container.graphics.lineStyle(1,cl[i]);
               container.graphics.drawCircle(0,0,7);
               container.graphics.endFill();
               Display(_player.get(Display)).displayObject.parent.addChild(container);
               _debugRects.push(container);
               i++;
            }
         }
         _cData["gate"] = {
            "offset":new Point(-105 / 2,60 / 2),
            "width":50,
            "depth":120
         };
         _cData["rampSmall"] = {
            "offset":new Point(0,0),
            "width":90,
            "depth":40
         };
         _cData["rampBig"] = {
            "offset":new Point(0,0),
            "width":130,
            "depth":45
         };
         _cData["obstacleHead"] = {
            "offset":new Point(0,0),
            "width":200,
            "depth":100
         };
         _cData["obstacleStatue"] = {
            "offset":new Point(0,0),
            "width":100,
            "depth":80
         };
         _cData["obstacleFoot"] = {
            "offset":new Point(0,0),
            "width":100,
            "depth":50
         };
         _cData["obstacleRock0"] = {
            "offset":new Point(0,0),
            "width":100,
            "depth":60
         };
         _cData["obstacleRock1"] = {
            "offset":new Point(0,0),
            "width":215,
            "depth":60
         };
         _cData["obstacleRock2"] = {
            "offset":new Point(0,0),
            "width":100,
            "depth":60
         };
         _cData["obstacleRock3"] = {
            "offset":new Point(0,0),
            "width":100,
            "depth":60
         };
         _cData["obstacleTree"] = {
            "offset":new Point(0,0),
            "width":100,
            "depth":60
         };
         _cData["finishLineFront"] = {
            "offset":new Point(0,0),
            "width":100,
            "depth":2000
         };
         var m1:Number = 1.7;
         var m2:Number = 0.576;
         for(var t:String in _cData)
         {
            o = _cData[t];
            d1 = o.depth / (2 * Math.sqrt(m1 * m1 + 1));
            w1 = d1 * m1;
            w2 = o.width / (2 * Math.sqrt(m2 * m2 + 1));
            d2 = w2 * m2;
            o.x1 = o.offset.x - w1 - w2;
            o.y1 = o.offset.y + d1 - d2;
            o.x2 = o.offset.x + w1 - w2;
            o.y2 = o.offset.y - d1 - d2;
            o.x3 = o.offset.x + w1 + w2;
            o.y3 = o.offset.y - d1 + d2;
            o.x4 = o.offset.x - w1 + w2;
            o.y4 = o.offset.y + d1 + d2;
         }
      }
      
      public function setupRace() : void
      {
      }
      
      override public function update(time:Number) : void
      {
         var i:int = 0;
         var t:String = null;
         var r:* = null;
         var sp:Spatial = null;
         var o:Object = null;
         var o2:Object = null;
         var e2:Entity = null;
         var sp2:Spatial = null;
         var pt1:Point = null;
         var pt2:Point = null;
         var pt3:Point = null;
         var pt4:Point = null;
         var intersection:Point = null;
         var playerSp:Spatial = Spatial(_player.get(Spatial));
         var st:String = _player.get(StateString).state;
         if(st == "skiing")
         {
            for each(var e:Entity in _entities)
            {
               t = e.get(ObstacleType).type;
               o = _cData[t];
               sp = Spatial(e.get(Spatial));
               if(e.get(StateString).state != "hit")
               {
                  o2 = {};
                  for(i = 0; i < 4; )
                  {
                     o2["pt" + (i + 1)] = new Point(o["x" + (i + 1)] + sp.x,o["y" + (i + 1)] + sp.y);
                     i++;
                  }
                  if(isPointInQuad(o2.pt1,o2.pt2,o2.pt3,o2.pt4,new Point(playerSp.x,playerSp.y + Skiing.PLAYER_OFFSET_Y)))
                  {
                     trace("QUAD IIIIIIIIIIIIIIIIIIIIIIIIINNNNSIDE!!!!!!!!!!!! type:" + t);
                     collision.dispatch(e);
                  }
                  else if(t == "gate")
                  {
                     if(e.get(GatePartner))
                     {
                        if(e.get(StateString).state != "hit")
                        {
                           e2 = e.get(GatePartner).partner;
                           sp2 = e2.get(Spatial) as Spatial;
                           pt1 = new Point(sp.x,sp.y);
                           pt2 = new Point(sp2.x,sp2.y);
                           pt3 = new Point(prevPlayerSp.x,prevPlayerSp.y);
                           pt3.y = pt3.y + Skiing.PLAYER_OFFSET_Y;
                           pt4 = new Point(playerSp.x,playerSp.y + Skiing.PLAYER_OFFSET_Y);
                           intersection = intersectSegment(pt1,pt2,pt3,pt4);
                           if(intersection)
                           {
                              e.get(StateString).state = "hit";
                              collision.dispatch(e);
                              trace("LINnnnnnnnnnnne INNNNSIDE!!!!!!!!!!!!");
                           }
                        }
                     }
                  }
               }
            }
            if(Point.distance(prevPlayerSp,new Point(playerSp.x,playerSp.y)) > 5)
            {
               prevPlayerSp.x = playerSp.x;
               prevPlayerSp.y = playerSp.y;
            }
         }
      }
      
      private function intersectSegment(p1:Point, p2:Point, p3:Point, p4:Point) : Point
      {
         var arr:Array = [p1,p2,p3,p4];
         var v12:Object = {
            "x":p2.x - p1.x,
            "y":p2.y - p1.y
         };
         var v34:Object = {
            "x":p4.x - p3.x,
            "y":p4.y - p3.y
         };
         var d:Number = v12.x * v34.y - v12.y * v34.x;
         if(!d)
         {
            return null;
         }
         var a:Number = p3.x - p1.x;
         var b:Number = p3.y - p1.y;
         var t:Number = (a * v34.y - b * v34.x) / d;
         var s:Number = (b * v12.x - a * v12.y) / -d;
         if(t < 0 || t > 1 || s < 0 || s > 1)
         {
            return null;
         }
         return new Point(p1.x + v12.x * t,p1.y + v12.y * t);
      }
      
      private function checkInside(o:Object, x:Number, y:Number) : Boolean
      {
         var i:int = 0;
         var k:Number = NaN;
         var m:Number = NaN;
         var inside:Boolean = false;
         if(y >= o.y1 && y <= o.y3)
         {
            k = (o.x4 - o.x1) / (o.y4 - o.y1);
            m = o.x1 - k * o.y1;
            if(x >= k * y + m)
            {
               k = (o.x3 - o.x2) / (o.y3 - o.y2);
               m = o.x2 - k * o.y2;
               if(x <= k * y + m)
               {
                  inside = true;
               }
            }
         }
         _debugRects[4].x = x;
         _debugRects[4].y = y - 50;
         _debugRects[0].parent.addChild(_debugRects[4]);
         trace("=========" + o.x1);
         for(i = 0; i < 4; )
         {
            _debugRects[i].x = o["x" + (i + 1)];
            _debugRects[i].y = o["y" + (i + 1)];
            _debugRects[i].parent.addChild(_debugRects[i]);
            i++;
         }
         return inside;
      }
      
      private function isPointInQuad(point1:*, point2:*, point3:*, point4:*, testPoint:*) : Boolean
      {
         if(inTriangle(point1,point2,point3,testPoint))
         {
            return true;
         }
         if(inTriangle(point4,point1,point3,testPoint))
         {
            return true;
         }
         return false;
      }
      
      private function dot(vect1:Point, vect2:Point) : Number
      {
         return vect1.x * vect2.x + vect1.y * vect2.y;
      }
      
      private function inTriangle(t1:Point, t2:Point, t3:Point, point:Point) : Boolean
      {
         var invDenom:Number = NaN;
         var u:Number = NaN;
         var v:Number = NaN;
         var dot00:Number = NaN;
         var dot01:Number = NaN;
         var dot02:Number = NaN;
         var dot11:Number = NaN;
         var dot12:Number = NaN;
         var v0:Point = new Point();
         var v1:Point = new Point();
         var v2:Point = new Point();
         v0.x = t3.x - t1.x;
         v1.x = t2.x - t1.x;
         v2.x = point.x - t1.x;
         v0.y = t3.y - t1.y;
         v1.y = t2.y - t1.y;
         v2.y = point.y - t1.y;
         dot00 = dot(v0,v0);
         dot01 = dot(v0,v1);
         dot02 = dot(v0,v2);
         dot11 = dot(v1,v1);
         dot12 = dot(v1,v2);
         invDenom = 1 / (dot00 * dot11 - dot01 * dot01);
         u = (dot11 * dot02 - dot01 * dot12) * invDenom;
         v = (dot00 * dot12 - dot01 * dot02) * invDenom;
         return u > 0 && v > 0 && u + v < 1;
      }
   }
}

