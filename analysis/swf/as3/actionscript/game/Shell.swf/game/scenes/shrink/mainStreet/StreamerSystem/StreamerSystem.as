package game.scenes.shrink.mainStreet.StreamerSystem
{
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.data.motion.time.FixedTimestep;
   import game.systems.GameSystem;
   
   public class StreamerSystem extends GameSystem
   {
      
      public function StreamerSystem()
      {
         super(StreamerNode,updateNode);
         super._defaultPriority = 92;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
      }
      
      public function updateNode(node:StreamerNode, time:Number) : void
      {
         var ribbonHeight:Number = NaN;
         var point:Point = null;
         var forward:int = 0;
         var back:int = 0;
         node.streamer.whipOffset += time * node.streamer.whipSpeed * 3.141592653589793 * 2;
         if(node.streamer.whipOffset > 3.141592653589793 * 2)
         {
            node.streamer.whipOffset = 0;
         }
         var streamer:MovieClip = node.streamer.streamer;
         streamer.graphics.clear();
         streamer.graphics.lineStyle(1,node.streamer.lineColor);
         streamer.graphics.beginFill(node.streamer.streamerColor);
         var heightDifference:Number = node.streamer.ribbonStartHeight - node.streamer.ribbonEndHeight;
         var streamerRotation:Number = node.spatial.rotation + node.streamer.angleOfFixture - 90;
         for(forward = 0; forward < node.streamer.points.length; )
         {
            point = node.streamer.points[forward];
            point.x = node.streamer.sectionWidth * forward;
            point.y = node.streamer.whipIntensity * Math.sin(forward / node.streamer.points.length * 3.141592653589793 * 2 * node.streamer.whips - node.streamer.whipOffset);
            ribbonHeight = node.streamer.ribbonStartHeight - heightDifference * (forward + 1) / node.streamer.points.length;
            if(forward == 0)
            {
               streamer.graphics.moveTo(ribbonHeight / 2 * Math.sin(streamerRotation * 3.141592653589793 / 180),ribbonHeight / 2 * Math.cos(streamerRotation * 3.141592653589793 / 180));
            }
            else
            {
               streamer.graphics.lineTo(point.x,point.y + ribbonHeight / 2 * Math.cos(streamerRotation * 3.141592653589793 / 180));
            }
            forward++;
         }
         for(back = node.streamer.points.length - 1; back >= 0; )
         {
            point = node.streamer.points[back];
            ribbonHeight = node.streamer.ribbonStartHeight - heightDifference * (back + 1) / node.streamer.points.length;
            if(back == 0)
            {
               streamer.graphics.lineTo(-ribbonHeight / 2 * Math.sin(streamerRotation * 3.141592653589793 / 180),-ribbonHeight / 2 * Math.cos(streamerRotation * 3.141592653589793 / 180));
            }
            else
            {
               streamer.graphics.lineTo(point.x,point.y - ribbonHeight / 2 * Math.cos(streamerRotation * 3.141592653589793 / 180));
            }
            back--;
         }
         streamer.graphics.endFill();
         if(node.streamer.windDirectionOf == null)
         {
            return;
         }
         var dx:Number = node.streamer.windDirectionOf.x - node.spatial.x;
         var dy:Number = node.streamer.windDirectionOf.y - node.spatial.y;
         if(node.streamer.offSetByCamera)
         {
            dx += group.shellApi.camera.camera.viewportX;
            dy += group.shellApi.camera.camera.viewportY;
         }
         var rotation:Number = Math.atan2(dy,dx) * 180 / 3.141592653589793;
         if(node.streamer.clampPositive)
         {
            if(rotation < 0 && rotation >= -90)
            {
               rotation = 0;
            }
            if(rotation < -90)
            {
               rotation = 180;
            }
         }
         if(rotation - node.spatial.rotation > 180)
         {
            rotation -= 360;
         }
         if(rotation - node.spatial.rotation < -180)
         {
            rotation += 360;
         }
         node.tween.to(node.spatial,1 / node.streamer.whipSpeed,{"rotation":rotation});
      }
   }
}

