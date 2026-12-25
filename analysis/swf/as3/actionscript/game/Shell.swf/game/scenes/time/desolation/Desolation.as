package game.scenes.time.desolation
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.group.Group;
   import engine.group.TransportGroup;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.geom.Transform;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.character.LookData;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.scenes.time.shared.emitters.Debris;
   import game.util.PerformanceUtils;
   import game.util.SkinUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.easing.Quadratic;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.DiscZone;
   import org.flintparticles.twoD.zones.LineZone;
   
   public class Desolation extends PlatformerGameScene
   {
      
      private var timeButton:Entity;
      
      private var _events:TimeEvents;
      
      private var _colorTransform:ColorTransform;
      
      private var _backgroundShapeX:Number = 0;
      
      private var _brackdropShapeX:Number = 0;
      
      public function Desolation()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/desolation/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         _events = this.events as TimeEvents;
         if(super.shellApi.checkHasItem("timeDevice"))
         {
            placeTimeDeviceButton();
         }
         else
         {
            this.shellApi.eventTriggered.add(handleEventTrigger);
         }
         createBackground();
         if(PerformanceUtils.qualityLevel > 60)
         {
            blackParticles();
         }
         createFuturePlayer();
         var sign:Entity = ButtonCreator.createButtonEntity(this._hitContainer["sign1"],this,showSignPopup,this._hitContainer,null,null,true,true);
         ToolTipCreator.addToEntity(sign);
         super.ready.addOnce(onReady);
      }
      
      private function onReady(group:Group) : void
      {
         var _transportGroup:TransportGroup = null;
         if(super.shellApi.checkEvent("teleport"))
         {
            _transportGroup = this.addChildGroup(new TransportGroup()) as TransportGroup;
            _transportGroup.transportIn(player,true,0.1);
         }
      }
      
      private function handleEventTrigger(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "gotItem_" + "timeDevice")
         {
            placeTimeDeviceButton();
         }
      }
      
      private function showSignPopup(button:Entity) : void
      {
         var popup:TimeSign = super.addChildGroup(new TimeSign(super.overlayContainer)) as TimeSign;
         popup.id = "timeSign";
      }
      
      private function createBackground() : void
      {
         var bkgd:Entity = getEntityById("backgroundCustom");
         var display:Display = bkgd.get(Display);
         var ground:Entity = getEntityById("ground");
         var groundDisplay:Display = ground.get(Display);
         var redOffset:Number = Math.random() * 160 - 100;
         var greenOffset:Number = 0;
         var blueOffset:Number = 0;
         _colorTransform = new ColorTransform(1,1,1,1,redOffset,greenOffset,blueOffset,0);
         trace(redOffset);
         var groundTransform:Transform = new Transform(groundDisplay.displayObject);
         groundTransform.colorTransform = _colorTransform;
         groundDisplay.displayObject = this.convertToBitmapSprite(groundDisplay.displayObject).sprite;
         var holder:MovieClip = MovieClip(display.displayObject.getChildByName("holder"));
         holder.mouseEnabled = false;
         var holderTransform:Transform = new Transform(holder);
         holderTransform.colorTransform = _colorTransform;
         _backgroundShapeX = -10;
         shellApi.loadFile(shellApi.assetPrefix + "scenes/time/desolation/backgroundShape.swf",Command.create(shapeLoaded,holder));
         var backdrop:Entity = getEntityById("backdropCustom");
         var backdropDisplay:Display = backdrop.get(Display);
         var bdVector:MovieClip = MovieClip(backdropDisplay.displayObject.getChildByName("bdVector"));
         bdVector.mouseEnabled = false;
         _brackdropShapeX = -10;
         shellApi.loadFile(shellApi.assetPrefix + "scenes/time/desolation/backdropShape.swf",Command.create(backdropShapeLoaded,bdVector));
      }
      
      private function shapeLoaded(shape:MovieClip, holder:MovieClip) : void
      {
         shape.gotoAndStop(Math.ceil(Math.random() * shape.totalFrames));
         holder.addChildAt(shape,0);
         var sprite:Sprite = createBitmapSprite(shape);
         sprite.x = _backgroundShapeX;
         sprite.y = 410 - (Math.random() * 100 - 50);
         sprite.rotation = -10 + 20 * Math.random();
         sprite.scaleX = sprite.scaleY = 0.5 + 0.5 * Math.random();
         _backgroundShapeX += sprite.width / 2 - 100;
         if(holder.width < 2600)
         {
            shapeLoaded(shape,holder);
         }
         else
         {
            finishBackground(holder);
         }
      }
      
      private function backdropShapeLoaded(shape:MovieClip, bdVector:MovieClip) : void
      {
         var backdrop:Entity = null;
         var backdropDisplay:Display = null;
         var transform:Transform = null;
         shape.gotoAndStop(Math.ceil(Math.random() * shape.totalFrames));
         bdVector.addChild(shape);
         var sprite:Sprite = createBitmapSprite(shape);
         sprite.x = _brackdropShapeX;
         sprite.y = 400 - (Math.random() * 150 + 50);
         sprite.rotation = -10 + 20 * Math.random();
         sprite.scaleX = sprite.scaleY = Math.random() * 0.4 + 0.4;
         _brackdropShapeX += sprite.width / 2 - 100;
         if(bdVector.width < 2600)
         {
            backdropShapeLoaded(shape,bdVector);
         }
         else
         {
            backdrop = getEntityById("backdropCustom");
            backdropDisplay = backdrop.get(Display);
            transform = new Transform(bdVector);
            transform.colorTransform = _colorTransform;
            backdropDisplay.displayObject = this.convertToBitmapSprite(backdropDisplay.displayObject).sprite;
            super.loaded();
         }
      }
      
      private function finishBackground(holder:MovieClip) : void
      {
         var smokeEmitter:Emitter2D = null;
         var bkgd:Entity = getEntityById("backgroundCustom");
         var display:Display = bkgd.get(Display);
         if(PerformanceUtils.qualityLevel < 60)
         {
            display.displayObject = this.convertToBitmapSprite(display.displayObject).sprite;
         }
         else
         {
            smokeEmitter = new Emitter2D();
            smokeEmitter.counter = new Random(2,3);
            smokeEmitter.addInitializer(new ImageClass(Blob,[Math.random() * 7 + 6,9398337],true));
            smokeEmitter.addInitializer(new Position(new DiscZone(null,5)));
            smokeEmitter.addInitializer(new Velocity(new LineZone(new Point(20,-80),new Point(30,-100))));
            smokeEmitter.addInitializer(new Lifetime(7,7));
            smokeEmitter.addAction(new ScaleImage(1,2.5));
            smokeEmitter.addAction(new Age(Quadratic.easeIn));
            smokeEmitter.addAction(new Move());
            smokeEmitter.addAction(new Accelerate(10));
            EmitterCreator.create(this,holder,smokeEmitter,1000,450);
         }
      }
      
      private function createFuturePlayer() : void
      {
         var playerLook:LookData = SkinUtils.getLook(this.player,false);
         var futurePlayer:Entity = this.getEntityById("char1");
         if(playerLook.getAspect("eyes") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"eyes",playerLook.getAspect("eyes").value);
         }
         if(playerLook.getAspect("eyeState") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"eyeState",playerLook.getAspect("eyeState").value);
         }
         if(playerLook.getAspect("gender") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"gender",playerLook.getAspect("gender").value);
         }
         if(playerLook.getAspect("hair") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"hair",playerLook.getAspect("hair").value);
         }
         if(playerLook.getAspect("overshirt") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"overshirt",playerLook.getAspect("overshirt").value);
         }
         if(playerLook.getAspect("pants") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"pants",playerLook.getAspect("pants").value);
         }
         if(playerLook.getAspect("shirt") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"shirt",playerLook.getAspect("shirt").value);
         }
         if(playerLook.getAspect("skinColor") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"skinColor",playerLook.getAspect("skinColor").value);
         }
      }
      
      private function blackParticles() : void
      {
         var debris:Debris = new Debris();
         debris.init(new Rectangle(0,0,this.shellApi.viewportWidth,this.shellApi.viewportHeight));
         EmitterCreator.createSceneWide(this,debris);
      }
      
      private function placeTimeDeviceButton() : void
      {
         if(shellApi.checkHasItem("timeDevice"))
         {
            timeButton = new Entity();
            timeButton.add(new TimeDeviceButton());
            TimeDeviceButton(timeButton.get(TimeDeviceButton)).placeButton(timeButton,this);
         }
      }
   }
}

