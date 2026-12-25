package game.scenes.survival1.shared
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import game.components.ParticleMovement;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.hit.CurrentHit;
   import game.components.motion.ShakeMotion;
   import game.components.scene.Cold;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ButtonCreator;
   import game.data.animation.entity.character.Tremble;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.shrink.mainStreet.StreamerSystem.Streamer;
   import game.scenes.shrink.mainStreet.StreamerSystem.StreamerSystem;
   import game.scenes.survival1.Survival1Events;
   import game.scenes.survival1.cave.Cave;
   import game.scenes.survival1.cliffside.Cliffside;
   import game.scenes.survival1.hillside.Hillside;
   import game.scenes.survival1.knollside.Knollside;
   import game.scenes.survival1.shared.components.SurvivalWind;
   import game.scenes.survival1.shared.components.ThermostatGaugeComponent;
   import game.scenes.survival1.shared.components.WindBlock;
   import game.scenes.survival1.shared.components.WindFlag;
   import game.scenes.survival1.shared.components.WindFlagScale;
   import game.scenes.survival1.shared.popups.FirePopup;
   import game.scenes.survival1.shared.systems.SurvivalWindSystem;
   import game.scenes.survival1.shared.systems.ThermostatSystem;
   import game.scenes.survival1.shared.systems.WindFlagScaleSystem;
   import game.scenes.survival1.shared.systems.WindFlagSystem;
   import game.scenes.survival1.woods.Woods;
   import game.systems.ParticleMovementSystem;
   import game.systems.hit.ItemHitSystem;
   import game.systems.motion.ShakeMotionSystem;
   import game.ui.elements.DialogPicturePopup;
   import game.ui.showItem.ShowItem;
   import game.util.CharUtils;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SkinUtils;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class SurvivalScene extends PlatformerGameScene
   {
      
      private static const SURVIVAL_HUD:String = "scenes/survival1/shared/hud.swf";
      
      private var thermostat:Entity;
      
      private var fireStarter:Entity;
      
      private var windFlag:Entity;
      
      private var flag:Entity;
      
      private var fireAsset:MovieClip;
      
      private var _events:Survival1Events;
      
      private var cabbageLoop:int = 0;
      
      private var flagQualityLevel:int = 100;
      
      private var snowQualityLevel:int = 100;
      
      private var enviornmentQualityLevel:int = 60;
      
      public var wind:SurvivalWind;
      
      public function SurvivalScene()
      {
         super();
      }
      
      override public function loaded() : void
      {
         _events = super.events as Survival1Events;
         super.loaded();
         if(shellApi.sceneName == "Cave")
         {
            removeEntity(flag);
         }
         else
         {
            player.add(new WindBlock());
            viewportEmitter();
            addChildGroup(new EnviornmentInteractions(this,_hitContainer,player,enviornmentQualityLevel));
         }
         addSystem(new ShakeMotionSystem(),10);
         var itemHitSystem:ItemHitSystem = super.getSystem(ItemHitSystem) as ItemHitSystem;
         if(itemHitSystem)
         {
            itemHitSystem.gotItem.removeAll();
            itemHitSystem.gotItem.add(handleGotItem);
         }
      }
      
      protected function handleGotItem(item:Entity) : void
      {
         var itemID:String = item.get(Id).id;
         if(itemID.indexOf("handbook") != 0)
         {
            if(itemID == "nest" || itemID == "logs" || itemID == "mittens" || itemID == "dryKindling" || itemID == "wetKindling" || itemID == "striker")
            {
               if(!fireStarter)
               {
                  addFireHud();
               }
            }
            if(itemID == "flint")
            {
               removeEntity(this.getEntityById("flintSparkle"));
               if(!fireStarter)
               {
                  addFireHud();
               }
            }
            super.shellApi.getItem(itemID,null,true);
         }
         else
         {
            super.shellApi.getItem(itemID,null,true);
            getSurvivalPage(itemID);
         }
      }
      
      override protected function addUI(container:Sprite) : void
      {
         shellApi.loadFile(shellApi.assetPrefix + "scenes/survival1/shared/hud.swf",Command.create(addSurvivalHud,container));
      }
      
      private function viewportEmitter() : void
      {
         var entity:Entity = null;
         var emitter:Emitter2D = null;
         var spatial:Spatial = null;
         var flagHeight:Number = NaN;
         var clip:MovieClip = null;
         var post:MovieClip = null;
         var knots:MovieClip = null;
         wind = new SurvivalWind(new Rectangle(0,0,shellApi.camera.viewportWidth,shellApi.camera.viewportHeight),1,15,800,200,100,0,snowQualityLevel);
         if(wind.ignoreMe)
         {
            entity = EntityUtils.createSpatialEntity(this,new MovieClip());
            entity.add(wind).add(new Audio());
         }
         else
         {
            emitter = wind.wind;
            entity = EmitterCreator.create(this,overlayContainer,emitter);
            entity.add(wind).add(new ParticleMovement()).add(new Id("wind")).add(new Audio());
            DisplayUtils.moveToBack(entity.get(Display).displayObject);
            emitter.start();
            emitter.runAhead(30);
         }
         if(PerformanceUtils.qualityLevel >= flagQualityLevel)
         {
            removeEntity(flag);
            spatial = windFlag.get(Spatial);
            flagHeight = 32;
            clip = new MovieClip();
            post = Display(windFlag.get(Display)).displayObject;
            knots = post["knots"];
            clip.y = -post.height + flagHeight / 2 + 8;
            entity = EntityUtils.createSpatialEntity(this,clip,post);
            DisplayUtils.moveToBack(entity.get(Display).displayObject);
            entity.add(new WindFlag(wind,player.get(WindBlock))).add(new Streamer(clip,90,null,false,2,2,1,4,20,flagHeight,0,4114785));
            DisplayUtils.moveToBack(entity.get(Display).displayObject);
            DisplayUtils.moveToOverUnder(clip,post,false);
            addSystem(new StreamerSystem());
            addSystem(new WindFlagSystem());
         }
         else
         {
            flag.add(new WindFlag(wind,player.get(WindBlock),1.5)).add(new WindFlagScale()).add(new Sleep(false,true));
            addSystem(new WindFlagScaleSystem());
         }
         addSystem(new SurvivalWindSystem());
         if(!wind.ignoreMe)
         {
            addSystem(new ParticleMovementSystem(this));
         }
      }
      
      private function addSurvivalHud(asset:MovieClip, container:Sprite) : void
      {
         var spatial:Spatial = null;
         var entity:Entity = null;
         var interaction:Interaction = null;
         var textField:* = null;
         var shakeMotion:ShakeMotion = null;
         var system:ThermostatSystem = null;
         var gauge:ThermostatGaugeComponent = new ThermostatGaugeComponent();
         var currentTemperature:Number = shellApi.getUserField("temperature",shellApi.island) as Number;
         asset.thermostat.mouseEnabled = false;
         asset.thermostat.mouseChildren = false;
         thermostat = EntityUtils.createSpatialEntity(this,asset.thermostat,super.overlayContainer);
         spatial = thermostat.get(Spatial);
         spatial.scale = spatial.scale * 0.725;
         spatial.x = 10;
         spatial.y = super.shellApi.viewportHeight - 10;
         DisplayUtils.moveToBack(thermostat.get(Display).displayObject);
         entity = EntityUtils.createSpatialEntity(this,asset.thermostat.bar);
         spatial = entity.get(Spatial);
         shakeMotion = new ShakeMotion(new RectangleZone(-1,-1,1,1));
         shakeMotion.active = false;
         thermostat.add(new SpatialAddition()).add(shakeMotion);
         gauge.maskSpatial = spatial;
         gauge.shakeMotion = shakeMotion;
         gauge.blueLiquidDisplayObject = asset.thermostat.blueLiquid;
         gauge.blueOrbDisplayObject = asset.thermostat.blueOrb;
         gauge.redLiquidDisplayObject = asset.thermostat.redLiquid;
         gauge.redOrbDisplayObject = asset.thermostat.redOrb;
         if(shellApi.checkEvent("beginning_landing"))
         {
            gauge.active = true;
         }
         player.add(gauge).add(new Cold());
         system = new ThermostatSystem();
         system.frozen.addOnce(freeze);
         system.shiver.addOnce(shiver);
         if(!DataUtils.isNull(currentTemperature))
         {
            if(currentTemperature == 0 || !shellApi.checkEvent("beginning_landing"))
            {
               currentTemperature = 98.6;
            }
            if(!shellApi.checkEvent("froze"))
            {
               gauge.temperature = currentTemperature;
               gauge.maskSpatial.scaleY = currentTemperature / 100;
               gauge.redLiquidDisplayObject.alpha = gauge.maskSpatial.scaleY;
               gauge.redOrbDisplayObject.alpha = gauge.maskSpatial.scaleY;
            }
            else
            {
               shellApi.removeEvent("froze");
               gauge.temperature = 98.6;
               gauge.maskSpatial.scaleY = 0.986;
               shellApi.setUserField("temperature",gauge.temperature,shellApi.island);
            }
         }
         else
         {
            shellApi.removeEvent("froze");
            gauge.temperature = 98.6;
            gauge.maskSpatial.scaleY = 0.986;
            shellApi.setUserField("temperature",gauge.temperature,shellApi.island);
         }
         Display(thermostat.get(Display)).container.setChildIndex(Display(thermostat.get(Display)).displayObject,0);
         fireAsset = asset.fire;
         fireAsset.x = 65;
         fireAsset.y = super.shellApi.viewportHeight - 10;
         asset.windFlag.mouseEnabled = false;
         asset.windFlag.mouseChildren = false;
         windFlag = EntityUtils.createSpatialEntity(this,asset.windFlag,overlayContainer);
         DisplayUtils.moveToBack(windFlag.get(Display).displayObject);
         var flagSpatial:Spatial = windFlag.get(Spatial);
         flagSpatial.x = fireAsset.x + fireAsset.width + asset.windFlag.width;
         flagSpatial.y = fireAsset.y - 10;
         flag = EntityUtils.createSpatialEntity(this,asset.flag,overlayContainer);
         BitmapTimelineCreator.convertToBitmapTimeline(flag,asset.flag);
         Timeline(flag.get(Timeline)).play();
         spatial = flag.get(Spatial);
         spatial.x = flagSpatial.x;
         spatial.y = flagSpatial.y - flagSpatial.height + spatial.height / 2 + 12;
         DisplayUtils.moveToBack(flag.get(Display).displayObject);
         if(shellApi.checkHasItem("mittens") || shellApi.checkHasItem("dryKindling") || shellApi.checkHasItem("wetKindling") || shellApi.checkHasItem("flint") || shellApi.checkHasItem("nest") || shellApi.checkHasItem("logs") || shellApi.checkHasItem("striker"))
         {
            fireStarter = ButtonCreator.createButtonEntity(fireAsset,this,launchFirePopup,super.overlayContainer);
            interaction = fireStarter.get(Interaction);
            interaction.click.add(launchFirePopup);
            DisplayUtils.moveToBack(fireStarter.get(Display).displayObject);
            Display(fireStarter.get(Display)).container.setChildIndex(Display(fireStarter.get(Display)).displayObject,0);
         }
         else
         {
            fireAsset.visible = false;
         }
         addSystem(system,10);
         super.addUI(container);
      }
      
      override public function destroy() : void
      {
         var thermostatComponent:ThermostatGaugeComponent = null;
         if(player)
         {
            thermostatComponent = player.get(ThermostatGaugeComponent);
            if(thermostatComponent.active)
            {
               shellApi.setUserField("temperature",thermostatComponent.temperature,shellApi.island);
            }
         }
         super.destroy();
      }
      
      private function shiver() : void
      {
         var gauge:ThermostatGaugeComponent = player.get(ThermostatGaugeComponent);
         gauge.active = false;
         CharUtils.setAnim(player,Tremble,false,150);
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("freezing");
         dialog.complete.addOnce(setCold);
      }
      
      private function setCold(dialogData:DialogData) : void
      {
         SkinUtils.setSkinPart(player,"mouth","Angry",false);
         SkinUtils.setSkinPart(player,"eyeState","Open",false);
         var gauge:ThermostatGaugeComponent = player.get(ThermostatGaugeComponent);
         gauge.active = true;
      }
      
      private function freeze() : void
      {
         shellApi.completeEvent("froze");
         var freezePopup:DialogPicturePopup = new DialogPicturePopup(overlayContainer);
         freezePopup.updateText("oh no! you\'ve gotten too cold. time to start over!","try again");
         freezePopup.configData("freezePopup.swf","scenes/survival1/shared/freezePopup/");
         freezePopup.removed.add(resetScene);
         addChildGroup(freezePopup);
      }
      
      private function resetScene(group:Group) : void
      {
         switch(shellApi.sceneName.toLowerCase())
         {
            case "cave":
               shellApi.loadScene(Cave);
               break;
            case "cliffside":
               shellApi.loadScene(Cliffside);
               break;
            case "hillside":
               shellApi.loadScene(Hillside);
               break;
            case "knollside":
               shellApi.loadScene(Knollside);
               break;
            case "woods":
               shellApi.loadScene(Woods);
         }
      }
      
      private function launchFirePopup(entity:Entity) : void
      {
         var groundId:Id = null;
         var windX:int = 0;
         var currentHit:CurrentHit = player.get(CurrentHit);
         var dialog:Dialog = player.get(Dialog);
         var motion:Motion = player.get(Motion);
         if(this.shellApi.sceneName == "Cave")
         {
            this.shellApi.triggerEvent("fire_awakened_bear");
         }
         else if(currentHit.hit)
         {
            groundId = currentHit.hit.get(Id);
            if(motion.velocity.x == 0 && motion.velocity.y == 0)
            {
               if(!(groundId.id == "snow" || groundId.id == "ground" || groundId.id == "baseGround"))
               {
                  dialog.sayById("not_here");
               }
               else
               {
                  if(this.shellApi.checkEvent("in_fire_zone"))
                  {
                     if(this.shellApi.checkEvent("boulder_in_position"))
                     {
                        windX = 0;
                     }
                     else
                     {
                        windX = -1;
                     }
                  }
                  else
                  {
                     windX = this.wind.windVelocity > 0 ? 1 : -1;
                  }
                  this.addChildGroup(new FirePopup(this.overlayContainer,windX));
               }
            }
         }
      }
      
      private function addFireHud() : void
      {
         var interaction:Interaction = null;
         fireStarter = ButtonCreator.createButtonEntity(fireAsset,this,launchFirePopup,super.overlayContainer);
         interaction = fireStarter.get(Interaction);
         interaction.click.add(launchFirePopup);
         DisplayUtils.moveToBack(fireStarter.get(Display).displayObject);
         Display(fireStarter.get(Display)).container.setChildIndex(Display(fireStarter.get(Display)).displayObject,0);
         fireAsset.visible = true;
      }
      
      private function getSurvivalPage(item:String) : void
      {
         var showItem:ShowItem = super.getGroupById("showItemGroup") as ShowItem;
         if(!showItem)
         {
            showItem = new ShowItem();
            addChildGroup(showItem);
         }
         showItem.transitionComplete.addOnce(Command.create(cleanUpPageLogic,item));
      }
      
      private function cleanUpPageLogic(item:String) : void
      {
         if(!shellApi.checkHasItem("handbookPages"))
         {
            shellApi.getItem("handbookPages",null,false);
         }
         shellApi.removeItem(item);
      }
   }
}

