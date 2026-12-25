package game.scenes.lands.shared.systems.weather
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Audio;
   import engine.components.Camera;
   import engine.systems.CameraSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.TileBitmapHits;
   import game.scenes.lands.shared.nodes.WeatherColliderNode;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.util.AudioUtils;
   
   public class SandStormSystem extends WeatherSystemBase
   {
      
      private const stormSoundURL:String = "desert_01_loop.mp3";
      
      private var colliderNodes:NodeList;
      
      private var blockedTiles:Vector.<Number>;
      
      private var camera:Camera;
      
      private var sandClip:Sprite;
      
      private var stormDirection:int = 1;
      
      private var landGroup:LandGroup;
      
      private var tileHits:TileBitmapHits;
      
      private var waitCount:int = 0;
      
      private var gameData:LandGameData;
      
      private var particles:Vector.<Object>;
      
      private var maxStormSlant:Number = 8;
      
      private var stormColor:uint = 15124394;
      
      private var stormAlpha:Number = 0.1;
      
      private var _started:Boolean = false;
      
      private var _fading:Boolean = false;
      
      private var accelerationPt:Point;
      
      public function SandStormSystem(group:LandGroup)
      {
         super();
         this.landGroup = group;
         this.gameData = group.gameData;
         this.tileHits = group.gameData.tileHits;
         this.initBlockedTiles(group.gameData);
      }
      
      override public function update(time:Number) : void
      {
         var r:int = 0;
         var c:int = 0;
         var node:WeatherColliderNode = null;
         this.updateParticles();
         if(this.landGroup.gameEntity.sleeping || this.stopped)
         {
            return;
         }
         if(!this._fading)
         {
            if(this.particles.length < 60 && Math.random() < 0.2)
            {
               this.makeNewParticle();
            }
            if(!this._started)
            {
               this._started = true;
               AudioUtils.play(this.group,"ambient/" + "desert_01_loop.mp3",1,true,["fade","music"]);
            }
         }
         else if(this.particles.length == 0)
         {
            this.stopped = true;
            return;
         }
         var mod:int = waitCount++ % 5;
         node = this.colliderNodes.head;
         while(node)
         {
            r = node.spatial.y / 32;
            if(!(r >= this.blockedTiles.length || r < 0))
            {
               if(this.stormDirection > 0 && node.spatial.x <= this.blockedTiles[r] || this.stormDirection < 0 && node.spatial.x >= this.blockedTiles[r])
               {
                  node.motion.parentAcceleration = this.accelerationPt;
               }
            }
            node = node.next;
         }
         if(mod == 0)
         {
            for(r = this.blockedTiles.length - 1; r >= 0; )
            {
               this.blockedTiles[r] = this.tileHits.findBlockedX(r,this.stormDirection);
               r--;
            }
         }
      }
      
      public function updateParticles() : void
      {
         var y:Number = NaN;
         var maxY:Number = NaN;
         var x:Number = NaN;
         var c:int = 0;
         var particle:Object = null;
         var clip:Shape = null;
         var i:int = 0;
         var camera_dx:Number = this.camera.targetDeltaX;
         var camera_dy:Number = this.camera.targetDeltaY;
         var view:Rectangle = this.camera.viewport;
         for(i = this.particles.length - 1; i >= 0; i--)
         {
            particle = this.particles[i];
            clip = particle.clip;
            clip.x = clip.x + particle.vx;
            clip.y += particle.vy;
            y = clip.y;
            x = clip.x;
            if(x < view.x - 48)
            {
               if(this._fading)
               {
                  this.removeParticle(i);
               }
               else
               {
                  if(this.stormDirection > 0)
                  {
                     clip.x = view.x - 10 - 10 * Math.random();
                  }
                  else
                  {
                     clip.x = view.right + (32 - camera_dx) * Math.random();
                  }
                  clip.y = view.top + Math.random() * view.height;
               }
            }
            else if(x > view.right + 48)
            {
               if(this._fading)
               {
                  this.removeParticle(i);
               }
               else
               {
                  clip.x = view.x + (-32 - camera_dx) * Math.random();
               }
               clip.y = view.top + Math.random() * view.height;
            }
            else
            {
               if(camera_dy > 0)
               {
                  if(y < view.y - camera_dy - 36)
                  {
                     if(this._fading)
                     {
                        this.removeParticle(i);
                     }
                     else
                     {
                        clip.y = view.bottom - camera_dy * Math.random();
                     }
                     continue;
                  }
               }
               else if(y > view.bottom + 36)
               {
                  if(this._fading)
                  {
                     this.removeParticle(i);
                  }
                  else if(camera_dy == 0)
                  {
                     clip.y = view.top - 2 - 36 * Math.random();
                  }
                  else
                  {
                     clip.y = view.top - camera_dy * Math.random();
                  }
                  continue;
               }
               if(y >= 0)
               {
                  if(y <= view.bottom)
                  {
                     if(this.stormDirection > 0)
                     {
                        if(x > this.blockedTiles[Math.floor(y / 32)])
                        {
                           clip.y = view.y + view.width * Math.random();
                           clip.x = view.x - 32 - 16 * Math.random();
                        }
                     }
                     else if(x < this.blockedTiles[Math.floor(y / 32)])
                     {
                        clip.y = view.top + view.width * Math.random();
                        clip.x = view.right + 32 + 16 * Math.random();
                     }
                  }
               }
            }
         }
      }
      
      override public function fade() : void
      {
         this._fading = true;
      }
      
      private function removeParticle(index:int) : void
      {
         this.sandClip.removeChildAt(index);
         if(index < this.particles.length - 1)
         {
            this.particles[index] = this.particles.pop();
         }
         else
         {
            this.particles.pop();
         }
      }
      
      private function makeNewParticle() : void
      {
         var size:Number = NaN;
         var o:Object = {};
         var s:Shape = new Shape();
         var g:Graphics = s.graphics;
         if(Math.random() < 0.7)
         {
            size = 0.12 + 0.1 * Math.random();
            g.beginFill(this.stormColor,1 - size);
            g.drawCircle(0,0,1 + 10 * size);
            o.vx = this.stormDirection * (16 + 16 * Math.random());
         }
         else
         {
            size = 0.06 + 0.92 * Math.random();
            g.beginFill(this.stormColor,0.6 * (1 - size));
            g.drawCircle(0,0,1 + 36 * size);
            o.vx = this.stormDirection * (24 + 12 * Math.random());
         }
         s.x = -4;
         s.y = this.camera.viewport.top + Math.random() * this.camera.viewportHeight;
         o.vy = -1 + 2 * Math.random();
         o.clip = s;
         this.particles.push(o);
         this.sandClip.addChild(s);
      }
      
      private function beginStopStorm() : void
      {
         this._fading = true;
         var sndEntity:Entity = this.group.getEntityById("sceneSound");
         if(!sndEntity)
         {
            return;
         }
         var audio:Audio = sndEntity.get(Audio) as Audio;
         if(!audio)
         {
            return;
         }
         audio.fade("desert_01_loop.mp3",0);
      }
      
      private function initBlockedTiles(gd:LandGameData) : void
      {
         var i:int = 0;
         var sampleMap:TileMap = gd.tileMaps["trees"];
         this.blockedTiles = new Vector.<Number>(sampleMap.rows,true);
         for(i = this.blockedTiles.length - 1; i >= 0; )
         {
            this.blockedTiles[i] = 0;
            i--;
         }
      }
      
      private function nodeRemoved(node:WeatherColliderNode) : void
      {
         if(node.collider.isHit)
         {
            node.collider.isHit = false;
            node.life.regenRate = node.collider.saveRegen;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.particles = new Vector.<Object>();
         if(Math.random() < 0.5)
         {
            this.stormDirection = 1;
         }
         else
         {
            this.stormDirection = -1;
         }
         this.accelerationPt = new Point(3600 * this.stormDirection,0);
         var parentClip:DisplayObjectContainer = this.landGroup.curScene.hitContainer;
         this.sandClip = new Sprite();
         this.weatherClip = this.sandClip;
         this.sandClip.mouseChildren = this.sandClip.mouseEnabled = false;
         this.sandClip.x = 0;
         parentClip.addChildAt(this.sandClip,0);
         this.colliderNodes = systemManager.getNodeList(WeatherColliderNode);
         this.colliderNodes.nodeRemoved.add(this.nodeRemoved);
         this.camera = (this.group.getSystem(CameraSystem) as CameraSystem).camera;
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         var node:WeatherColliderNode = null;
         if(this.sandClip && this.sandClip.parent)
         {
            this.sandClip.parent.removeChild(this.sandClip);
            this.sandClip = null;
         }
         AudioUtils.stop(this.group,"desert_01_loop.mp3");
         node = this.colliderNodes.head;
         while(node)
         {
            if(node.motion.parentAcceleration == this.accelerationPt)
            {
               node.motion.parentAcceleration = null;
            }
            node.entity.remove(WeatherColliderNode);
            node = node.next;
         }
         systemManager.releaseNodeList(WeatherColliderNode);
         this.colliderNodes = null;
      }
   }
}

