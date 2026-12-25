package game.scenes.carnival.apothecary
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.components.Tween;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.creators.ui.ButtonCreator;
   import game.data.ui.TransitionData;
   import game.scenes.carnival.apothecary.chemicals.data.ChemicalGraphics;
   import game.scenes.carnival.apothecary.components.Molecules;
   import game.scenes.carnival.apothecary.systems.MoleculesSystem;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import org.osflash.signals.Signal;
   
   public class ReactorPopup extends Popup
   {
      
      public var gun:MovieClip;
      
      private var clickSurface:Entity;
      
      private var moleculesEntity:Entity;
      
      public var gunEntity:Entity;
      
      public var getProduct:Signal;
      
      private var _formula:String;
      
      public function ReactorPopup(container:DisplayObjectContainer = null, $formula:String = null)
      {
         _formula = $formula;
         super(container);
         getProduct = new Signal();
      }
      
      override public function destroy() : void
      {
         MovieClip(super.screen.content).removeEventListener("mouseMove",onMove);
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.3;
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight - 150);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.groupPrefix = "scenes/carnival/apothecary/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles(["reactorPopup.swf"],false,true,loaded);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("reactorPopup.swf",true) as MovieClip;
         super.loadCloseButton();
         super.loaded();
         initGraphics();
         initEntities();
         initSystems();
         initAudio();
         initAnnimation();
         super.screen.content.chemHolder.mouseChildren = false;
         super.screen.content.chemHolder.mouseEnabled = false;
      }
      
      private function initAudio() : void
      {
         AudioUtils.play(this,"effects/chemTank_loop.mp3",1,true);
      }
      
      private function initGraphics() : void
      {
         gun = super.screen.content.gun;
         ChemicalGraphics.H_GRAPHIC = super.screen.H;
         ChemicalGraphics.OH_GRAPHIC = super.screen.OH;
         ChemicalGraphics.CL_GRAPHIC = super.screen.Cl;
         ChemicalGraphics.NA_GRAPHIC = super.screen.Na;
         ChemicalGraphics.FR_GRAPHIC = super.screen.fructose;
         ChemicalGraphics.GL_GRAPHIC = super.screen.glucose;
         ChemicalGraphics.BR_GRAPHIC = super.screen.Br;
         ChemicalGraphics.P1_GRAPHIC = super.screen.p1;
         ChemicalGraphics.P2_GRAPHIC = super.screen.p2;
         ChemicalGraphics.P3_GRAPHIC = super.screen.p3;
         ChemicalGraphics.X1_GRAPHIC = super.screen.x1;
         ChemicalGraphics.X2_GRAPHIC = super.screen.x2;
         ChemicalGraphics.X3_GRAPHIC = super.screen.x3;
         ChemicalGraphics.BUBBLE_1 = super.screen.bubble1;
         ChemicalGraphics.BUBBLE_2 = super.screen.bubble2;
         ChemicalGraphics.BUBBLE_3 = super.screen.bubble3;
      }
      
      private function initEntities() : void
      {
         moleculesEntity = new Entity();
         super.screen.content.infoText.formula = _formula;
         switch(_formula)
         {
            case "salt":
               moleculesEntity.add(new Molecules(super.screen.content,this,"salt",5));
               break;
            case "sugar":
               moleculesEntity.add(new Molecules(super.screen.content,this,"sugar",4));
               break;
            case "sodiumThiopental":
               moleculesEntity.add(new Molecules(super.screen.content,this,"sodiumThiopental",3));
               break;
            case "chemX":
               moleculesEntity.add(new Molecules(super.screen.content,this,"chemX",4));
               break;
            default:
               moleculesEntity.add(new Molecules(super.screen.content,this));
         }
         super.addEntity(moleculesEntity);
         gunEntity = new Entity();
         gunEntity.add(new Display(super.screen.content.gun));
         gunEntity.add(new Spatial());
         gunEntity.add(new Tween());
         super.addEntity(gunEntity);
         clickSurface = ButtonCreator.createButtonEntity(super.screen.content.clickSurface,this,onClickSurface,null,null,"target");
      }
      
      private function initAnnimation() : void
      {
         this.screen.content.gun.cacheAsBitmap = true;
         this.screen.content.gun.mouseEnabled = false;
         this.screen.content.gun.mouseChildren = false;
      }
      
      private function onMove($event:MouseEvent) : void
      {
         var angle:Number = Math.atan2(this.screen.content.mouseY - this.screen.content.gun.y,this.screen.content.mouseX - this.screen.content.gun.x);
         this.screen.content.gun.rotation = angle * (180 / 3.141592653589793) + 180;
      }
      
      private function onClickSurface($entity:Entity) : void
      {
         Molecules(moleculesEntity.get(Molecules)).popCatalyst(new Point(super.screen.content.mouseX,super.screen.content.mouseY));
      }
      
      public function updateReactionNum($reagents:int, $products:int) : void
      {
         var rTenDigit:int = Math.floor($reagents / 10);
         var rSigDigit:int = $reagents - rTenDigit * 10;
         var pTenDigit:int = Math.floor($products / 10);
         var pSigDigit:int = $products - pTenDigit * 10;
         this.screen.content.metrics.rDigit1.gotoAndStop(rTenDigit + 1);
         this.screen.content.metrics.rDigit2.gotoAndStop(rSigDigit + 1);
         this.screen.content.metrics.pDigit1.gotoAndStop(pTenDigit + 1);
         this.screen.content.metrics.pDigit2.gotoAndStop(pSigDigit + 1);
      }
      
      public function reactLight() : void
      {
         this.screen.content.reactionLight.gotoAndPlay(2);
      }
      
      private function initSystems() : void
      {
         super.addSystem(new MoleculesSystem(super.screen.content,this));
      }
      
      public function finishReaction() : void
      {
         if(_formula != null)
         {
            getProduct.dispatch(this,_formula);
         }
         this.close();
      }
   }
}

