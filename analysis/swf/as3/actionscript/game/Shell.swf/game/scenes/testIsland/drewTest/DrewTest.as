package game.scenes.testIsland.drewTest
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filesystem.File;
   import flash.filesystem.FileStream;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import flash.text.TextField;
   import flash.utils.ByteArray;
   import game.components.entity.Sleep;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.PlatformCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.entity.collider.WallCollider;
   import game.components.hit.CurrentHit;
   import game.components.motion.Threshold;
   import game.components.render.PlatformDepthCollider;
   import game.components.timeline.Timeline;
   import game.creators.motion.SceneObjectCreator;
   import game.data.comm.PopResponse;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.cavern1.shared.components.Magnet;
   import game.scenes.cavern1.shared.components.Magnetic;
   import game.scenes.cavern1.shared.components.MagneticData;
   import game.scenes.cavern1.shared.systems.MagnetSystem;
   import game.scenes.testIsland.drewTest.components.DynamicWater;
   import game.scenes.testIsland.drewTest.components.FloodWater;
   import game.scenes.testIsland.drewTest.components.Lightning;
   import game.scenes.testIsland.drewTest.components.PerlinNoise;
   import game.scenes.testIsland.drewTest.components.Splasher;
   import game.scenes.testIsland.drewTest.components.Tornado;
   import game.scenes.testIsland.drewTest.components.Wind;
   import game.scenes.testIsland.drewTest.systems.DynamicWaterSystem;
   import game.scenes.testIsland.drewTest.systems.FloodWaterSystem;
   import game.scenes.testIsland.drewTest.systems.LightningSystem;
   import game.scenes.testIsland.drewTest.systems.PerlinNoiseSystem;
   import game.scenes.testIsland.drewTest.systems.TornadoSystem;
   import game.scenes.testIsland.drewTest.systems.WindSystem;
   import game.systems.motion.BoundsCheckSystem;
   import game.systems.motion.DestinationSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.MotionTargetSystem;
   import game.systems.motion.ThresholdSystem;
   import game.util.DataUtils;
   import game.util.EntityUtils;
   import game.util.GridAlignment;
   import game.util.TimelineUtils;
   import game.util.Utils;
   import org.flintparticles.common.displayObjects.Dot;
   
   public class DrewTest extends PlatformerGameScene
   {
      
      private var text:TextField = new TextField();
      
      public function DrewTest()
      {
         super();
         this.showHits = true;
      }
      
      private static function setIslandProgression(bitmapData:BitmapData, progression:Number, radius:int = 4, multiplier:Number = 1.8, gradient:Boolean = true) : void
      {
         var divide:int = 0;
         var grayscale:Rectangle = null;
         var r:Number = NaN;
         var g:Number = NaN;
         var b:Number = NaN;
         var line:Rectangle = null;
         var y:int = 0;
         var ratio:Number = NaN;
         var multiplierFinal:Number = NaN;
         if(bitmapData != null)
         {
            if(progression >= 0 && progression <= 1)
            {
               divide = bitmapData.height * (1 - progression);
               if(progression != 1)
               {
                  grayscale = bitmapData.rect;
                  grayscale.bottom = divide;
                  r = 0.3;
                  g = 0.59;
                  b = 0.11;
                  bitmapData.applyFilter(bitmapData,grayscale,new Point(),new ColorMatrixFilter([r,g,b,0,0,r,g,b,0,0,r,g,b,0,0,0,0,0,1,0]));
               }
               if(progression > 0 && progression < 1)
               {
                  line = bitmapData.rect;
                  if(gradient)
                  {
                     line.height = 1;
                     for(y = divide - radius; y < divide + radius; )
                     {
                        line.y = y;
                        ratio = (radius - Math.abs(divide - y)) / radius;
                        multiplierFinal = Utils.convertRatio(ratio,0,1,1,multiplier);
                        bitmapData.colorTransform(line,new ColorTransform(multiplierFinal,multiplierFinal,multiplierFinal));
                        y++;
                     }
                  }
                  else
                  {
                     line.top = divide - radius;
                     line.bottom = divide + radius;
                     bitmapData.colorTransform(line,new ColorTransform(multiplier,multiplier,multiplier));
                  }
               }
            }
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/testIsland/drewTest/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var entity:Entity = null;
         var shape:* = null;
         var index:int = 0;
         super.loaded();
         this.shellApi.camera.camera.scaleTarget = 0.8;
         this.shellApi.camera.scale = this.shellApi.camera.camera.scaleTarget;
         this.addSystem(new BoundsCheckSystem());
         this.addSystem(new MagnetSystem());
         this.addSystem(new FollowTargetSystem());
         this.addSystem(new MotionTargetSystem());
         this.addSystem(new DestinationSystem());
         var ui:MovieClip = this._hitContainer["magnet"];
         this.overlayContainer.addChild(ui);
         ui.x = ui.width / 2;
         ui.y = this.shellApi.viewportHeight - ui.height / 2;
         var magnet:Entity = EntityUtils.createSpatialEntity(this,ui);
         TimelineUtils.convertClip(ui,this,magnet,null,false);
         var interaction:Interaction = InteractionCreator.addToEntity(magnet,["click"]);
         interaction.click.add(toggleMagnet);
         var clip:MovieClip = _hitContainer["magnetic"];
         entity = new SceneObjectCreator().create(clip,0.7,null,clip.x,clip.y,null,null,null,this);
         entity.add(new Sleep());
         entity.add(new PlatformCollider());
         entity.add(new WallCollider());
         entity.add(new SceneCollider());
         entity.add(new BitmapCollider());
         entity.add(new PlatformDepthCollider());
         entity.add(new CurrentHit());
         entity.add(new MagneticData(1,25));
         entity.add(new Magnetic(true));
         clip = _hitContainer["box"];
         entity = EntityUtils.createMovingEntity(this,clip);
         entity.add(new PlatformCollider());
         entity.add(new WallCollider());
         entity.add(new SceneCollider());
         entity.add(new BitmapCollider());
         entity.add(new PlatformDepthCollider());
         entity.add(new CurrentHit());
         entity.add(new MagneticData(1,35));
         Motion(entity.get(Motion)).acceleration.setTo(0,0);
         Motion(entity.get(Motion)).restVelocity = 0;
         entity.add(new Magnetic(false));
         var player:Entity = this.player;
         player.add(new MagneticData(0,400));
         player.add(new Magnet(400));
      }
      
      private function toggleMagnet(entity:Entity) : void
      {
         var polarity:MagneticData = player.get(MagneticData);
         var timeline:Timeline = entity.get(Timeline);
         var currentIndex:int = timeline.currentIndex;
         if(currentIndex + 1 >= timeline.totalFrames)
         {
            currentIndex = 0;
         }
         else
         {
            currentIndex += 1;
         }
         timeline.gotoAndStop(currentIndex);
         trace(currentIndex);
         if(currentIndex == 0)
         {
            polarity.polarity = 0;
         }
         else if(currentIndex == 1)
         {
            polarity.polarity = -1;
         }
         else if(currentIndex == 2)
         {
            polarity.polarity = 1;
         }
      }
      
      private function onDataReceived(result:PopResponse) : void
      {
         var data:URLVariables = null;
         var values:* = undefined;
         var value:* = undefined;
         try
         {
            data = result.data;
            if(data.hasOwnProperty("fields"))
            {
               text.text = "";
               values = data.fields;
               for(var key in values)
               {
                  value = JSON.parse(values[key]);
                  text.text += key + " " + value + "\n";
                  trace(key,value);
               }
            }
            else
            {
               text.text = "No fields.";
            }
         }
         catch(error:Error)
         {
            text.text = "Bad data.";
         }
      }
      
      private function onVikingLoaded(islandXML:XML, bitmapData:BitmapData) : void
      {
         var event:String = null;
         var eventsTotal:int = 0;
         var eventsCompleted:int = 0;
         var eventsXML:XMLList = islandXML.permanentEvents.children();
         for each(var eventXML:XML in eventsXML)
         {
            if(DataUtils.getBoolean(eventXML.attribute("progression")))
            {
               eventsTotal++;
               event = String(eventXML);
               if(this.shellApi.checkEvent(event,"viking"))
               {
                  eventsCompleted++;
                  trace("+",event);
               }
               else
               {
                  trace("-",event);
               }
            }
         }
         trace(eventsCompleted,eventsTotal);
         setIslandProgression(bitmapData,eventsCompleted / eventsTotal);
      }
      
      private function setPixels(bmd:BitmapData, rect:Rectangle, color:uint) : void
      {
         var y:int = 0;
         var x:int = 0;
         for(y = rect.top; y < rect.bottom; )
         {
            for(x = rect.left; x < rect.right; )
            {
               if((bmd.getPixel32(x,y) >> 24 & 0xFF) > 0)
               {
                  bmd.setPixel32(x,y,color);
               }
               x++;
            }
            y++;
         }
      }
      
      private function fileLoaded(event:Event) : void
      {
         var xml:XML = XML(URLLoader(event.currentTarget).data);
         trace(xml);
         var byteArray:ByteArray = new ByteArray();
         byteArray.writeUTFBytes(xml.toXMLString());
         var file:File = File.applicationStorageDirectory.resolvePath("data/scenes/testIsland/drewTest/testFolder/version.xml");
         file.preventBackup = true;
         var outStream:FileStream = new FileStream();
         outStream.open(file,"write");
         outStream.writeBytes(byteArray);
         outStream.close();
         var loader:URLLoader = new URLLoader();
         loader.load(new URLRequest(file.nativePath));
         loader.addEventListener("complete",onXMLLoaded);
      }
      
      private function onXMLLoaded(event:Event) : void
      {
         trace(URLLoader(event.currentTarget).data);
         trace(XML(URLLoader(event.currentTarget).data));
      }
      
      private function setupDisasterSceneCode() : void
      {
         this.setupPerlinNoise();
         this.setupTornado();
      }
      
      private function setupPerlinNoise() : void
      {
         var i:int = 0;
         this.addSystem(new PerlinNoiseSystem(),114);
         var dot:Dot = new Dot(5);
         dot.x = 580;
         dot.y = 650;
         this._hitContainer.addChild(dot);
         var entity:Entity = new Entity();
         this.addEntity(entity);
         var sprite:Sprite = new Sprite();
         sprite.mouseChildren = false;
         sprite.mouseEnabled = false;
         entity.add(new Display(sprite,this._hitContainer));
         entity.add(new Spatial(580,650));
         entity.add(new Sleep(false,true));
         entity.add(new Id("perlinNoise"));
         var noise:PerlinNoise = new PerlinNoise(400,400);
         for(i = 0; i < noise.numOctaves; )
         {
            noise.speeds.add(new Point(Utils.randNumInRange(-60,60),Utils.randNumInRange(-60,60)));
            i++;
         }
         entity.add(noise);
      }
      
      private function setupTornado() : void
      {
         this.addSystem(new TornadoSystem(),114);
         this.addSystem(new ThresholdSystem());
         var entity:Entity = new Entity();
         this.addEntity(entity);
         var sprite:Sprite = new Sprite();
         sprite.mouseChildren = false;
         sprite.mouseEnabled = false;
         entity.add(new Display(sprite,this._hitContainer));
         entity.add(new Spatial(580,920));
         entity.add(new Sleep(false,true));
         entity.add(new Id("tornado"));
         entity.add(new Tornado());
         entity.add(new Tween());
         entity.add(new AudioRange(1000));
         var audio:Audio = new Audio();
         audio.play("ambient/strong_winds_01.mp3",true,"position");
         entity.add(audio);
         var motion:Motion = new Motion();
         motion.acceleration = new Point(150,0);
         motion.friction = new Point(100);
         entity.add(motion);
         this.shellApi.camera.target = entity.get(Spatial);
         this.moveRight(entity);
      }
      
      private function moveLeft(entity:Entity) : void
      {
         var tornado:Tornado = entity.get(Tornado);
         tornado.speed = 2;
         tornado.circleColor = 52479;
         tornado.particleColors = [26367,52479,16777215];
         entity.get(Motion).acceleration.x = -150;
         var threshold:Threshold = new Threshold("x","<=");
         threshold.threshold = 1000;
         threshold.entered.addOnce(Command.create(moveRight,entity));
         entity.add(threshold);
         var object:Object = {"startRadius":100};
         var tween:Tween = entity.get(Tween);
         tween.to(tornado,2,object);
      }
      
      private function moveRight(entity:Entity) : void
      {
         var tornado:Tornado = entity.get(Tornado);
         tornado.speed = 3;
         tornado.circleColor = 0;
         tornado.particleColors = [1118481,3355443,5579264,13056];
         entity.get(Motion).acceleration.x = 150;
         var threshold:Threshold = new Threshold("x",">=");
         threshold.threshold = 2000;
         threshold.entered.addOnce(Command.create(moveLeft,entity));
         entity.add(threshold);
         var object:Object = {"startRadius":150};
         var tween:Tween = entity.get(Tween);
         tween.to(tornado,2,object);
      }
      
      private function setupWind() : void
      {
         var box:Rectangle = null;
         var boolean:Boolean = false;
         this.addSystem(new WindSystem(),114);
         var entity:Entity = new Entity();
         this.addEntity(entity);
         var sprite:Sprite = new Sprite();
         sprite.mouseChildren = false;
         sprite.mouseEnabled = false;
         if(boolean)
         {
            entity.add(new Display(sprite,this._hitContainer));
            entity.add(new Spatial(0,0));
            entity.add(new Wind(this.sceneData.cameraLimits));
         }
         else
         {
            entity.add(new Display(sprite,this.groupContainer));
            entity.add(new Spatial(-this.shellApi.viewportWidth * 0.5,-this.shellApi.viewportHeight * 0.5));
            box = new Rectangle(0,0,this.shellApi.viewportWidth,this.shellApi.viewportHeight);
            entity.add(new Wind(box));
         }
         entity.add(new Sleep(false,true));
         entity.add(new Id("wind"));
         var audio:Audio = new Audio();
         entity.add(audio);
      }
      
      private function setupLightning() : void
      {
         var box:Rectangle = null;
         var boolean:Boolean = false;
         this.addSystem(new LightningSystem(),114);
         var entity:Entity = new Entity();
         this.addEntity(entity);
         var sprite:Sprite = new Sprite();
         sprite.mouseChildren = false;
         sprite.mouseEnabled = false;
         if(boolean)
         {
            entity.add(new Display(sprite,this._hitContainer));
            entity.add(new Spatial(0,0));
            entity.add(new Lightning(this.sceneData.cameraLimits));
         }
         else
         {
            entity.add(new Display(sprite,this.groupContainer));
            entity.add(new Spatial(-this.shellApi.viewportWidth * 0.5,-this.shellApi.viewportHeight * 0.5));
            box = new Rectangle(0,0,this.shellApi.viewportWidth,this.shellApi.viewportHeight);
            entity.add(new Lightning(box));
         }
         entity.add(new Sleep(false,true));
         entity.add(new Id("lightning"));
         entity.add(new Audio());
         this.shellApi.camera.target = new Spatial(1000,600);
      }
      
      private function setupDynamicWater() : void
      {
         this.addSystem(new DynamicWaterSystem(),114);
         var entity:Entity = new Entity();
         this.addEntity(entity);
         var sprite:Sprite = new Sprite();
         sprite.mouseChildren = false;
         sprite.mouseEnabled = false;
         entity.add(new Display(sprite,this._hitContainer));
         entity.add(new Spatial(0,0));
         entity.add(new Sleep(false,true));
         entity.add(new Id("dynamicWater"));
         entity.add(new DynamicWater(this.sceneData.cameraLimits,200,50));
         this.player.add(new Splasher());
      }
      
      private function setupFlood() : void
      {
         this.addSystem(new FloodWaterSystem(),114);
         var entity:Entity = new Entity();
         this.addEntity(entity);
         var sprite:Sprite = new Sprite();
         sprite.mouseChildren = false;
         sprite.mouseEnabled = false;
         entity.add(new Display(sprite,this._hitContainer));
         entity.add(new Spatial(0,0));
         entity.add(new Sleep(false,true));
         entity.add(new Id("flood"));
         entity.add(new Tween());
         var box:Rectangle = new Rectangle(0,0,1000,1000);
         entity.add(new FloodWater(this.sceneData.cameraLimits,200,50));
      }
   }
}

