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
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.TileBitmapHits;
   import game.scenes.lands.shared.nodes.WeatherColliderNode;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.util.AudioUtils;
   
   public class LandRainSystem extends WeatherSystemBase
   {
      
      private const rainSoundURL:String = "rain_light_loop.mp3";
      
      private const thunderSoundURL:String = "thunder.mp3";
      
      private var colliderNodes:NodeList;
      
      private var blockedTilesY:Vector.<Number>;
      
      private var rainStrength:Number;
      
      private var camera:Camera;
      
      private var rainClip:Shape;
      
      private var landGroup:LandGroup;
      
      private var tileHits:TileBitmapHits;
      
      private var waitCount:int = 0;
      
      private var gameData:LandGameData;
      
      private var maxRainSlant:Number = 32;
      
      private var _rainColor:uint;
      
      private var _rainAlpha:Number = 0.2;
      
      private var isAcidRain:Boolean;
      
      private var rainStarted:Boolean = false;
      
      private var _fading:Boolean = false;
      
      public function LandRainSystem(group:LandGroup, rainColor:uint = 16777215, isAcid:Boolean = false)
      {
         super();
         this.landGroup = group;
         this._rainColor = rainColor;
         this.isAcidRain = isAcid;
         this.gameData = group.gameData;
         this.tileHits = group.gameData.tileHits;
         this.initTopTiles(group.gameData);
      }
      
      public function set rainAlpha(alpha:Number) : void
      {
         this._rainAlpha = alpha;
      }
      
      override public function update(time:Number) : void
      {
         var c:int = 0;
         var node:WeatherColliderNode = null;
         this.drawRain();
         if(this.landGroup.gameEntity.sleeping || this.stopped)
         {
            return;
         }
         if(!this._fading)
         {
            if(this.rainStrength < 26)
            {
               if(!this.rainStarted && this.rainStrength > 12)
               {
                  this.rainStarted = true;
                  AudioUtils.play(this.group,"ambient/" + "rain_light_loop.mp3",1,true,["fade","music"]);
               }
               this.rainStrength += 0.01;
            }
            else if(Math.random() < 0.005)
            {
               AudioUtils.play(this.group,"ambient/" + "thunder.mp3",1,false,"effects");
            }
         }
         else
         {
            this.rainStrength -= 0.04;
            if(this.rainStrength <= 2)
            {
               this.stopped = true;
               return;
            }
         }
         var mod:int = waitCount++ % 7;
         if(mod == 0)
         {
            for(c = this.blockedTilesY.length - 1; c >= 0; )
            {
               this.blockedTilesY[c] = this.tileHits.findTopY((c + 0.5) * 32 + this.gameData.mapOffsetX);
               c--;
            }
         }
         else if(mod == 1)
         {
            node = this.colliderNodes.head;
            while(node)
            {
               c = (node.spatial.x - this.gameData.mapOffsetX) / 32;
               if(!(c >= this.blockedTilesY.length || c < 0))
               {
                  if(node.spatial.y <= this.blockedTilesY[c])
                  {
                     if(this.isAcidRain && node.entity == this.landGroup.getPlayer())
                     {
                        node.collider.isHit = true;
                        node.life.drainHit(this.rainStrength * 3.5 * time);
                     }
                     else if(!node.collider.isHit)
                     {
                        node.collider.isHit = true;
                        node.collider.saveRegen = node.life.regenRate;
                        node.life.regenRate = 0;
                     }
                  }
                  else if(node.collider.isHit)
                  {
                     node.collider.isHit = false;
                     if(!this.isAcidRain)
                     {
                        node.life.regenRate = node.collider.saveRegen;
                     }
                  }
               }
               node = node.next;
            }
         }
      }
      
      public function drawRain() : void
      {
         var maxY:Number = NaN;
         var x:Number = NaN;
         var c:int = 0;
         var i:int = 0;
         var g:Graphics = this.rainClip.graphics;
         g.clear();
         g.lineStyle(1.1,this._rainColor,this._rainAlpha);
         for(i = 1; i <= this.rainStrength; )
         {
            x = Math.random() * this.camera.viewportWidth;
            c = (x + this.camera.viewportX - this.gameData.mapOffsetX) / 32;
            if(c < this.blockedTilesY.length)
            {
               maxY = this.blockedTilesY[c] - this.camera.viewportY;
               if(maxY >= 0)
               {
                  maxY = maxY / 2 * (1 + Math.random());
                  g.moveTo(x,maxY);
                  g.lineTo(x + this.maxRainSlant,maxY - 1200);
               }
            }
            i++;
         }
      }
      
      override public function fade() : void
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
         audio.fade("rain_light_loop.mp3",0);
      }
      
      private function initTopTiles(gd:LandGameData) : void
      {
         var i:int = 0;
         var sampleMap:TileMap = gd.tileMaps["trees"];
         this.blockedTilesY = new Vector.<Number>(sampleMap.cols,true);
         for(i = this.blockedTilesY.length - 1; i >= 0; )
         {
            this.blockedTilesY[i] = 0;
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
         this.rainStrength = 1;
         var parentClip:DisplayObjectContainer = this.landGroup.curScene.overlayContainer;
         this.rainClip = new Shape();
         this.weatherClip = this.rainClip;
         parentClip.addChildAt(this.rainClip,0);
         this.colliderNodes = systemManager.getNodeList(WeatherColliderNode);
         this.colliderNodes.nodeRemoved.add(this.nodeRemoved);
         this.camera = (this.group.getSystem(CameraSystem) as CameraSystem).camera;
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         var node:WeatherColliderNode = null;
         if(this.rainClip && this.rainClip.parent)
         {
            this.rainClip.parent.removeChild(this.rainClip);
            this.rainClip = null;
         }
         AudioUtils.stop(this.group,"rain_light_loop.mp3");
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

