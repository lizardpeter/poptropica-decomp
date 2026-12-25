package game.scenes.myth.mountOlympus3.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import flash.display.MovieClip;
   import game.scenes.myth.mountOlympus3.bossStates.ZeusState;
   import game.scenes.myth.mountOlympus3.components.Gust;
   import game.scenes.myth.mountOlympus3.nodes.CloudCharacterStateNode;
   import game.scenes.myth.mountOlympus3.nodes.GustNode;
   import game.scenes.myth.mountOlympus3.nodes.ZeusStateNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   
   public class GustSystem extends GameSystem
   {
      
      private static const EFFECTS:String = "effects";
      
      private static const HIT:String = "hit";
      
      private static const SPAWN:String = "spawn";
      
      private var pointCount:Number = 0;
      
      private var wait:Number = 0;
      
      private var lineColor:uint = 13355416;
      
      public var lineAlpha:Number = 0.2;
      
      private var _playerNode:CloudCharacterStateNode;
      
      private var _zeusNode:ZeusStateNode;
      
      public function GustSystem()
      {
         super(GustNode,updateNode);
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var playerNode:NodeList = systemManager.getNodeList(CloudCharacterStateNode);
         var zeusNode:NodeList = systemManager.getNodeList(ZeusStateNode);
         _playerNode = playerNode.head as CloudCharacterStateNode;
         _zeusNode = zeusNode.head as ZeusStateNode;
         super.addToEngine(systemManager);
      }
      
      private function updateNode(node:GustNode, time:Number) : void
      {
         var gust:Gust = node.gust;
         switch(node.gust.state)
         {
            case "spawn":
               node.display.visible = true;
               node.spatial.x = _zeusNode.spatial.x;
               node.spatial.y = _zeusNode.spatial.y;
               gust.rotation = GeomUtils.degreeToRadian(node.spatial.rotation = GeomUtils.degreesBetween(_playerNode.spatial.x,_playerNode.spatial.y,_zeusNode.spatial.x,_zeusNode.spatial.y));
               gust.t = 30;
               gust.curID = 0;
               gust.vx = 20;
               gust.stx = 0;
               gust.active = true;
               makeWhirl(node);
               node.audio.playCurrentAction("spawn");
               gust.state = "blow";
               break;
            case "blow":
               updateGustDisplay(node);
               checkForHit(node);
               break;
            case "off":
            case "end":
         }
      }
      
      private function checkForHit(node:GustNode) : void
      {
         if(_playerNode.fsmControl.state.type != "cloudHurt" && testHit(node))
         {
            node.audio.stopAll("effects");
            node.audio.playCurrentAction("hit");
            _playerNode.hazardCollider.isHit = true;
            _playerNode.hazardCollider.coolDown = 1;
            _playerNode.hazardCollider.interval = 0.1;
            _playerNode.motion.acceleration.x = node.gust.vx * Math.cos(node.gust.rotation) * 300;
            _playerNode.motion.acceleration.y = node.gust.vx * Math.sin(node.gust.rotation) * 300;
            _playerNode.fsmControl.setState("cloudHurt");
         }
      }
      
      private function updateGustDisplay(node:GustNode) : void
      {
         var w:Object = null;
         var i:Number = NaN;
         var dy:Number = NaN;
         var gust:Gust = node.gust;
         gust.stx = gust.stx + gust.vx;
         if(gust.t-- <= 0)
         {
            if(gust.whirls.length == 0)
            {
               node.display.visible = false;
               node.gust.state = "off";
               node.sleep.sleeping = true;
               ZeusState(_zeusNode.fsmControl.state).moveToNext();
               return;
            }
         }
         else if(gust.t % 6 == 0 && gust.whirls.length < 8)
         {
            makeWhirl(node);
         }
         for(i = gust.whirls.length - 1; i >= 0; )
         {
            w = gust.whirls[i];
            w.alph -= 2;
            if(w.alph < 20)
            {
               gust.whirls.splice(i,1);
            }
            if(w.mode == 1)
            {
               if(w.t < w.maxT)
               {
                  doSine(node,w);
               }
               else if(Math.random() < 0.5)
               {
                  w.mode = 2;
                  dy = Math.cos(w.t);
                  w.t = Math.atan2(dy,gust.vx);
                  if(dy < 0)
                  {
                     w.dt = -0.3;
                  }
                  else
                  {
                     w.dt = 0.3;
                  }
               }
               else
               {
                  w.maxT += Gust.duration;
               }
            }
            else
            {
               doSpiral(w);
            }
            i--;
         }
         doDraw(node);
      }
      
      public function doDraw(node:GustNode) : void
      {
         var w:Object = null;
         var pts:Array = null;
         var pt:Object = null;
         var prev:Object = null;
         var i:Number = NaN;
         var j:Number = NaN;
         var gust:Gust = node.gust;
         var clip:MovieClip = node.display.displayObject as MovieClip;
         clip.graphics.clear();
         for(i = gust.whirls.length - 1; i >= 0; )
         {
            w = gust.whirls[i];
            pts = w.pts;
            prev = pts[0];
            clip.graphics.lineStyle(1.5,16777215,w.alph);
            clip.graphics.moveTo(prev.x,prev.y);
            for(j = 1; j < pts.length; )
            {
               pt = pts[j];
               clip.graphics.curveTo(prev.x,prev.y,(pt.x + prev.x) / 2,(pt.y + prev.y) / 2);
               prev = pt;
               j++;
            }
            i--;
         }
      }
      
      private function doSine(node:GustNode, w:Object) : void
      {
         var gust:Gust = node.gust;
         var clip:MovieClip = node.display.displayObject as MovieClip;
         var pts:Array = w.pts;
         if(pts.length >= 20)
         {
            pts.shift();
         }
         var prev:Object = pts[pts.length - 1];
         w.t += 0.5;
         pts.push({
            "x":prev.x + gust.vx,
            "y":w.y + w.A * Math.sin(w.t)
         });
      }
      
      private function doSpiral(w:Object) : void
      {
         var pts:Array = w.pts;
         if(pts.length >= 60)
         {
            pts.shift();
         }
         var prev:Object = pts[pts.length - 1];
         w.t += w.dt;
         w.A *= 0.96;
         pts.push({
            "x":prev.x + w.A * Math.cos(w.t),
            "y":prev.y + w.A * Math.sin(w.t)
         });
      }
      
      public function makeWhirl(node:GustNode) : void
      {
         var gust:Gust = node.gust;
         var clip:MovieClip = node.display.displayObject as MovieClip;
         var w:Object = {};
         w.A = 6 + 2 * Math.random();
         w.t = 2 * 3.141592653589793 * Math.random();
         w.maxT = (1.5 + 2 * Math.random()) * 3.141592653589793;
         w.alph = 100;
         w.mode = 1;
         w.x = gust.stx - 20 + 40 * Math.random();
         w.y = -50 + 100 * Math.random();
         var pt:Object = {
            "x":w.x + 4,
            "y":w.y + w.A * Math.sin(w.t)
         };
         w.pts = [pt];
         gust.whirls.push(w);
      }
      
      public function testHit(node:GustNode) : Boolean
      {
         var gust:Gust = node.gust;
         var clip:MovieClip = node.display.displayObject as MovieClip;
         var a:Number = gust.rotation;
         var dx:Number = Math.cos(a);
         var dy:Number = Math.sin(a);
         var x:Number = _playerNode.spatial.x - node.spatial.x;
         var y:Number = _playerNode.spatial.y - node.spatial.y;
         if(x * x + y * y > gust.stx * gust.stx)
         {
            return false;
         }
         var dot:Number = x * dx + y * dy;
         x -= dot * dx;
         y -= dot * dy;
         if(x * x + y * y < 4000)
         {
            return true;
         }
         return false;
      }
   }
}

