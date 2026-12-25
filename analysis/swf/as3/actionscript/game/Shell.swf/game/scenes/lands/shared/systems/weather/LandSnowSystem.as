package game.scenes.lands.shared.systems.weather
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.components.Camera;
   import engine.systems.CameraSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.display.Sprite;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.TileBitmapHits;
   import game.scenes.lands.shared.nodes.WeatherColliderNode;
   import game.scenes.lands.shared.tileLib.TileMap;
   
   public class LandSnowSystem extends WeatherSystemBase
   {
      
      private var colliderNodes:NodeList;
      
      private var topTiles:Vector.<uint>;
      
      private var particles:Vector.<Object>;
      
      private var camera:Camera;
      
      private var snowDrift:Number;
      
      private var snowClip:Sprite;
      
      private var landGroup:LandGroup;
      
      private var tileHits:TileBitmapHits;
      
      private var waitCount:int = 0;
      
      private var gameData:LandGameData;
      
      private var _fading:Boolean = false;
      
      public function LandSnowSystem(group:LandGroup)
      {
         super();
         this.landGroup = group;
         this.gameData = group.gameData;
         this.tileHits = group.gameData.tileHits;
         this.initTopTiles(group.gameData);
      }
      
      override public function update(time:Number) : void
      {
         var c:int = 0;
         var node:WeatherColliderNode = null;
         this.updateSnow();
         if(this.landGroup.gameEntity.sleeping || this.stopped)
         {
            return;
         }
         if(!this._fading)
         {
            if(this.particles.length < 80 && Math.random() < 0.2)
            {
               this.makeNewParticle();
            }
         }
         else if(this.particles.length <= 0)
         {
            this.stopped = true;
            return;
         }
         var mod:int = waitCount++ % 6;
         if(mod == 0)
         {
            for(c = this.topTiles.length - 1; c >= 0; )
            {
               this.topTiles[c] = 32 * (this.tileHits.findTopFilled(c) + 0.5);
               c--;
            }
         }
         else if(mod == 1)
         {
            node = this.colliderNodes.head;
            while(node)
            {
               c = (node.spatial.x - this.gameData.mapOffsetX) / 32;
               if(!(c >= this.topTiles.length || c < 0))
               {
                  if(node.spatial.y <= this.topTiles[c])
                  {
                     if(!node.collider.isHit)
                     {
                        node.collider.isHit = true;
                        node.collider.saveRegen = node.life.regenRate;
                        node.life.regenRate = 0;
                     }
                  }
                  else if(node.collider.isHit)
                  {
                     node.collider.isHit = false;
                     node.life.regenRate = node.collider.saveRegen;
                  }
               }
               node = node.next;
            }
         }
      }
      
      public function updateSnow() : void
      {
         var y:Number = NaN;
         var maxY:Number = NaN;
         var x:Number = NaN;
         var c:int = 0;
         var snow:Object = null;
         var clip:Shape = null;
         var i:int = 0;
         var camera_dx:Number = this.camera.targetDeltaX;
         var camera_dy:Number = this.camera.targetDeltaY;
         for(i = this.particles.length - 1; i >= 0; i--)
         {
            snow = this.particles[i];
            clip = snow.clip;
            clip.x = clip.x + snow.vx;
            clip.y += snow.vy;
            y = clip.y;
            x = clip.x;
            if(camera_dx >= 0)
            {
               if(x < this.camera.viewport.x - 36)
               {
                  if(this._fading)
                  {
                     this.removeSnow(i);
                  }
                  else
                  {
                     clip.x = camera.viewport.right - camera_dx * Math.random();
                  }
                  continue;
               }
            }
            else if(x > this.camera.viewport.right + 36)
            {
               if(this._fading)
               {
                  this.removeSnow(i);
               }
               else
               {
                  clip.x = camera.viewport.left - camera_dx * Math.random();
               }
               continue;
            }
            if(camera_dy > 0)
            {
               if(y < this.camera.viewport.y - camera_dy - 36)
               {
                  if(this._fading)
                  {
                     this.removeSnow(i);
                  }
                  else
                  {
                     clip.y = this.camera.viewport.bottom - camera_dy * Math.random();
                  }
                  continue;
               }
            }
            else if(y > this.camera.viewport.bottom + 36)
            {
               if(this._fading)
               {
                  this.removeSnow(i);
               }
               else if(camera_dy == 0)
               {
                  clip.y = this.camera.viewport.top - 2 - 36 * Math.random();
               }
               else
               {
                  clip.y = this.camera.viewport.top - camera_dy * Math.random();
               }
               continue;
            }
            c = (x - this.gameData.mapOffsetX) / 32;
            if(!(c < 0 || c >= this.topTiles.length))
            {
               if(y > this.topTiles[c])
               {
                  if(camera_dx != 0 && Math.random() < 0.5)
                  {
                     if(camera_dx > 0)
                     {
                        clip.x = camera.viewport.right + 64 - camera_dx * Math.random();
                     }
                     else
                     {
                        clip.x = camera.viewport.left - 64 - camera_dx * Math.random();
                     }
                     clip.y = this.camera.viewport.y + this.camera.viewportHeight * Math.random();
                  }
                  else if(camera_dy > 0)
                  {
                     clip.y = this.camera.viewport.y - 64 - camera_dy * Math.random();
                     clip.x = this.camera.viewport.x + Math.random() * this.camera.viewport.width;
                  }
                  else
                  {
                     clip.y = this.camera.viewport.y - 64 - camera_dy * Math.random();
                     clip.x = this.camera.viewport.x + Math.random() * this.camera.viewport.width;
                  }
               }
            }
         }
      }
      
      override public function fade() : void
      {
         this._fading = true;
      }
      
      private function removeSnow(index:int) : void
      {
         this.snowClip.removeChildAt(index);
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
         var o:Object = {};
         var s:Shape = new Shape();
         var g:Graphics = s.graphics;
         g.beginFill(16777215);
         g.drawCircle(0,0,2 + 2 * Math.random());
         s.x = this.camera.viewport.left + Math.random() * this.camera.viewportWidth;
         s.y = this.camera.viewport.top - 4;
         o.vx = this.snowDrift - 1 + 2 * Math.random();
         o.vy = 1 + 2 * Math.random();
         o.clip = s;
         this.particles.push(o);
         this.snowClip.addChild(s);
      }
      
      private function initTopTiles(gd:LandGameData) : void
      {
         var i:int = 0;
         var sampleMap:TileMap = gd.tileMaps["trees"];
         this.topTiles = new Vector.<uint>(sampleMap.cols,true);
         for(i = this.topTiles.length - 1; i >= 0; )
         {
            this.topTiles[i] = 0;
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
         this.snowDrift = -1 + 2 * Math.random();
         this.particles = new Vector.<Object>();
         var parentClip:DisplayObjectContainer = this.landGroup.curScene.hitContainer;
         this.snowClip = new Sprite();
         this.weatherClip = this.snowClip;
         this.snowClip.mouseChildren = this.snowClip.mouseEnabled = false;
         parentClip.addChild(this.snowClip);
         this.colliderNodes = systemManager.getNodeList(WeatherColliderNode);
         this.colliderNodes.nodeRemoved.add(this.nodeRemoved);
         this.camera = (this.group.getSystem(CameraSystem) as CameraSystem).camera;
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         var node:WeatherColliderNode = null;
         if(this.snowClip && this.snowClip.parent)
         {
            this.snowClip.parent.removeChild(this.snowClip);
            this.snowClip = null;
         }
         this.particles.length = 0;
         node = this.colliderNodes.head;
         while(node)
         {
            node.entity.remove(WeatherColliderNode);
            node = node.next;
         }
         systemManager.releaseNodeList(WeatherColliderNode);
         this.colliderNodes = null;
      }
   }
}

