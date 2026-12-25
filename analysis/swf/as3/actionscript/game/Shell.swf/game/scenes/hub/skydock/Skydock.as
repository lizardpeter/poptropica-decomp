package game.scenes.hub.skydock
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.SpatialAddition;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import game.components.ParticleMovement;
   import game.components.hit.Zone;
   import game.components.motion.WaveMotion;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ButtonCreator;
   import game.data.WaveMotionData;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.hub.shared.groups.Snowballs;
   import game.scenes.survival1.shared.components.SurvivalWind;
   import game.scenes.survival1.shared.components.WindBlock;
   import game.scenes.survival1.shared.systems.SurvivalWindSystem;
   import game.systems.ParticleMovementSystem;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.Material;
   import nape.shape.Circle;
   import nape.shape.Polygon;
   import org.flintparticles.twoD.emitters.Emitter2D;
   
   public class Skydock extends PlatformerGameScene
   {
      
      private var snowQualityLevel:int = 100;
      
      private var _snowballs:Snowballs;
      
      public function Skydock()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/hub/skydock/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         setupIsland();
         setupMultiplayer();
         _snowballs = new Snowballs(100,this.getEntityById("zoneSnowball").get(Zone));
         this.addChildGroup(_snowballs);
         _snowballs.addPlayer(this.getEntityById("reporter"),true);
         setupNapePlatforms();
         player.add(new WindBlock());
         setupSnow();
      }
      
      private function setupMultiplayer() : void
      {
         var entity:Entity = super.getEntityById("zoneMPDZ");
         var zone:Zone = entity.get(Zone);
         zone.pointHit = true;
         zone.exitted.addOnce(enableMultiplayer);
      }
      
      private function enableMultiplayer(... p) : void
      {
         shellApi.sceneManager.enableMultiplayer(false,false);
         var entity:Entity = super.getEntityById("zoneMPDZ");
         this.removeEntity(entity);
         _snowballs.enableMultiplayer();
      }
      
      private function setupIsland() : void
      {
         var previousScene:String = null;
         var _loc2_:String = null;
         var islandBanner:DisplayObject = this._hitContainer["islandBanner"];
         islandBanner.visible = false;
         var previousIsland:String = this.shellApi.profileManager.active.previousIsland;
         if(DataUtils.validString(previousIsland))
         {
            if(!(previousIsland == "hub" || previousIsland == "map" && previousIsland == "start" || previousIsland == "lands"))
            {
               previousScene = this.shellApi.profileManager.active.lastScene[previousIsland];
               if(!previousScene)
               {
                  return;
               }
               previousIsland = previousIsland.replace(/[0-9]+$/,"Episodic");
               _loc2_ = this.shellApi.assetPrefix + "scenes/map/map/islands/";
               this.shellApi.loadFile(_loc2_ + previousIsland + "/island.swf",this.islandLoaded);
            }
         }
      }
      
      private function islandLoaded(clip:MovieClip) : void
      {
         var scale:Number = NaN;
         var container:DisplayObjectContainer = null;
         var entity:Entity = null;
         var wave:WaveMotion = null;
         var islandBanner:DisplayObject = this._hitContainer["islandBanner"];
         if(clip)
         {
            islandBanner.visible = true;
            scale = 1;
            if(PerformanceUtils.qualityLevel >= 50)
            {
               container = this.getEntityById("backdrop").get(Display).displayObject;
               container.mouseChildren = true;
               scale = 1.2;
               clip.x = 3430;
               clip.y = 1084;
               clip.scaleX = clip.scaleY = scale;
               container.addChild(clip);
               islandBanner.x = 3430;
               islandBanner.y = 1108;
               container.addChild(islandBanner);
            }
            else
            {
               clip.x = 3430;
               clip.y = 1084;
               this._hitContainer.addChild(clip);
               this._hitContainer.addChild(islandBanner);
            }
            ButtonCreator.createButtonEntity(clip,this,this.islandClicked,null,null,null,true,true,scale);
            entity = EntityUtils.createSpatialEntity(this,islandBanner);
            entity.add(new SpatialAddition());
            wave = new WaveMotion();
            wave.add(new WaveMotionData("y",7,1.6,"sin",0,true));
            entity.add(wave);
         }
         else
         {
            islandBanner.parent.removeChild(islandBanner);
         }
      }
      
      private function islandClicked(entity:Entity) : void
      {
         var previousScene:String = null;
         var sceneClass:Class = null;
         try
         {
            previousScene = this.shellApi.profileManager.active.lastScene[this.shellApi.profileManager.active.previousIsland];
            if(DataUtils.validString(previousScene))
            {
               sceneClass = ClassUtils.getClassByName(previousScene);
               this.shellApi.loadScene(sceneClass,NaN,NaN,null,NaN,NaN,onIslandLoadFailure);
            }
            else
            {
               onIslandLoadFailure();
            }
         }
         catch(error:Error)
         {
            onIslandLoadFailure();
         }
      }
      
      private function onIslandLoadFailure() : void
      {
         trace(this,":: ERROR :: onIslandLoadFailure : was an error trying to redirect to last scene, redirecting to map.");
         var mapClass:Class = shellApi.islandManager.gameData.mapClass;
         this.shellApi.loadScene(mapClass);
      }
      
      private function setupSnow() : void
      {
         var entity:Entity = null;
         var wind:SurvivalWind = new SurvivalWind(new Rectangle(0,0,shellApi.camera.viewportWidth,shellApi.camera.viewportHeight),5,30,100,125,100);
         var emitter:Emitter2D = wind.wind;
         entity = EmitterCreator.create(this,overlayContainer,emitter);
         entity.add(wind).add(new ParticleMovement()).add(new Id("wind")).add(new Audio());
         DisplayUtils.moveToBack(entity.get(Display).displayObject);
         emitter.start();
         emitter.runAhead(30);
         addSystem(new SurvivalWindSystem());
         addSystem(new ParticleMovementSystem(this));
      }
      
      private function setupNapePlatforms() : void
      {
         var platforms:Body = new Body(BodyType.STATIC);
         var arch:Circle = new Circle(802,new Vec2(3434,1775));
         arch.material = Material.sand();
         var fort1:Polygon = new Polygon(Polygon.box(61,61));
         fort1.localCOM = new Vec2(275,1050);
         fort1.material = Material.sand();
         var fort2:Polygon = new Polygon(Polygon.box(61,61));
         fort2.localCOM = new Vec2(794,1050);
         fort2.material = Material.sand();
         var fort3:Polygon = new Polygon(Polygon.box(61,61));
         fort3.localCOM = new Vec2(4317,712);
         fort3.material = Material.sand();
         platforms.shapes.add(arch);
         platforms.shapes.add(fort1);
         platforms.shapes.add(fort2);
         platforms.shapes.add(fort3);
         platforms.cbTypes.add(_snowballs.groundCollisionType);
         platforms.space = _snowballs.napeSpace.space;
      }
   }
}

