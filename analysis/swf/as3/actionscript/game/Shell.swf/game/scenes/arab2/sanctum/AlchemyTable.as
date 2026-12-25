package game.scenes.arab2.sanctum
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.motion.ShakeMotion;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.ui.TransitionData;
   import game.particles.emitter.specialAbility.FlameBlast;
   import game.scenes.arab1.shared.particles.EmberParticles;
   import game.scenes.arab2.Arab2Events;
   import game.scenes.arab2.shared.FormulaPopup;
   import game.systems.motion.ShakeMotionSystem;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TweenUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.counters.Blast;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RotateToDirection;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.DiscSectorZone;
   import org.flintparticles.twoD.zones.DiscZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   import org.osflash.signals.Signal;
   
   public class AlchemyTable extends Popup
   {
      
      private const FUZE_SOUND:String = "effects/lit_fuse_01_L.mp3";
      
      private const PUFF_SOUND:String = "effects/poof_02.mp3";
      
      private const GRIND_SOUND:String = "effects/grinding_stone_01.mp3";
      
      private const CLEAR_SOUND:String = "effects/trip_01.mp3";
      
      private const COMBINE_SOUND:String = "effects/majong_slide_01.mp3";
      
      private const QUICKSILVER_SOUND:String = "effects/ls_mud_slide_01.mp3";
      
      private const BORAX_SOUND:String = "effects/sand_impact_01.mp3";
      
      private const SNAKESKIN_SOUND:String = "effects/snake_hiss_03.mp3";
      
      private const GUNPOWDER_SOUND:String = "effects/sand_impact_02.mp3";
      
      public const QUICKSILVER:String = "quicksilver";
      
      public const BORAX:String = "borax";
      
      public const SNAKESKIN:String = "snakeskin";
      
      public const GUNPOWDER:String = "gunpowder";
      
      private var sucess:Boolean = false;
      
      private var quicksilver:Entity;
      
      private var borax:Entity;
      
      private var snakeskin:Entity;
      
      private var gunpowder:Entity;
      
      private var mixer:Entity;
      
      private var litBomb:Entity;
      
      private var ingredientSamples:Array;
      
      private var currentIndex:int = 0;
      
      private var quicksilverTotal:int = 3;
      
      private var boraxTotal:int = 2;
      
      private var snakeskinTotal:int = 1;
      
      private var gunpowderTotal:int = 2;
      
      private var quicksilverCount:int = 0;
      
      private var boraxCount:int = 0;
      
      private var snakeskinCount:int = 0;
      
      private var gunpowderCount:int = 0;
      
      private var _events:Arab2Events;
      
      public var completeSignal:Signal;
      
      private var formula:Entity;
      
      public function AlchemyTable(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.3;
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.groupPrefix = "scenes/arab2/sanctum/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(["alchemy_table.swf"]);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("alchemy_table.swf",true) as MovieClip;
         this.letterbox(super.screen.content);
         this.darkenAlpha = 0.85;
         super.loadCloseButton();
         super.loaded();
         addSystem(new ShakeMotionSystem());
         setupPuzzle();
      }
      
      private function setupPuzzle() : void
      {
         var sharedPieceTL:BitmapSequence = null;
         var piece:Entity = null;
         var i:int = 0;
         if(PlatformUtils.isMobileOS)
         {
            convertContainer(screen);
            sharedPieceTL = BitmapTimelineCreator.createSequence(screen.content["piece0"]);
         }
         quicksilver = EntityUtils.createSpatialEntity(this,screen.content["quicksilver"],screen.content);
         borax = EntityUtils.createSpatialEntity(this,screen.content["borax"],screen.content);
         snakeskin = EntityUtils.createSpatialEntity(this,screen.content["snakeskin"],screen.content);
         gunpowder = EntityUtils.createSpatialEntity(this,screen.content["gunpowder"],screen.content);
         var inter:Interaction = InteractionCreator.addToEntity(quicksilver,["click"]);
         inter.click.add(Command.create(placeIngredient,"quicksilver"));
         ToolTipCreator.addToEntity(quicksilver);
         inter = InteractionCreator.addToEntity(borax,["click"]);
         inter.click.add(Command.create(placeIngredient,"borax"));
         ToolTipCreator.addToEntity(borax);
         inter = InteractionCreator.addToEntity(snakeskin,["click"]);
         inter.click.add(Command.create(placeIngredient,"snakeskin"));
         ToolTipCreator.addToEntity(snakeskin);
         inter = InteractionCreator.addToEntity(gunpowder,["click"]);
         inter.click.add(Command.create(placeIngredient,"gunpowder"));
         ToolTipCreator.addToEntity(gunpowder);
         mixer = EntityUtils.createSpatialEntity(this,screen.content["mixer"],screen.content);
         inter = InteractionCreator.addToEntity(mixer,["click"]);
         inter.click.add(Command.create(combineIngredients));
         ToolTipCreator.addToEntity(mixer);
         formula = EntityUtils.createSpatialEntity(this,screen.content["formula"],screen.content);
         inter = InteractionCreator.addToEntity(formula,["click"]);
         inter.click.add(Command.create(openFormula));
         ToolTipCreator.addToEntity(formula);
         litBomb = EntityUtils.createSpatialEntity(this,screen.content["litBomb"],screen.content);
         Display(litBomb.get(Display)).visible = false;
         ingredientSamples = [];
         var clip:MovieClip = screen.content["piece0"];
         for(i = 0; i < 8; )
         {
            clip = screen.content["piece" + i];
            if(sharedPieceTL)
            {
               piece = BitmapTimelineCreator.createBitmapTimeline(clip,true,true,sharedPieceTL,PerformanceUtils.defaultBitmapQuality);
               addEntity(piece);
            }
            else
            {
               piece = EntityUtils.createMovingTimelineEntity(this,clip,screen.content);
            }
            inter = InteractionCreator.addToEntity(piece,["click"]);
            inter.click.add(clearIngredients);
            ToolTipCreator.addToEntity(piece);
            Timeline(piece.get(Timeline)).gotoAndStop("empty");
            ingredientSamples.push(piece);
            i++;
         }
      }
      
      private function openFormula(... p) : void
      {
         var caughtPopup:FormulaPopup = new FormulaPopup(this.container);
         caughtPopup.id = "forumalPop";
         this.addChildGroup(caughtPopup);
      }
      
      private function clearIngredients(ent:*) : void
      {
         for each(var piece:Entity in ingredientSamples)
         {
            Timeline(piece.get(Timeline)).gotoAndStop("empty");
         }
         quicksilverCount = 0;
         boraxCount = 0;
         snakeskinCount = 0;
         gunpowderCount = 0;
         currentIndex = 0;
         AudioUtils.play(this,"effects/trip_01.mp3",1,false,null,null,1.5);
      }
      
      private function combineIngredients(... p) : void
      {
         SceneUtil.lockInput(this,true);
         var center:MovieClip = screen.content["center"];
         for each(var piece:Entity in ingredientSamples)
         {
            TweenUtils.entityTo(piece,Spatial,0.5,{
               "x":center.x,
               "y":center.y
            });
         }
         TweenUtils.entityTo(mixer,Spatial,1,{
            "x":center.x,
            "y":center.y - 100,
            "onComplete":smash
         });
         AudioUtils.play(this,"effects/majong_slide_01.mp3",1,false,null,null,1.5);
      }
      
      private function smash() : void
      {
         AudioUtils.play(this,"effects/grinding_stone_01.mp3",1,false,null,null,1.1);
         mixer.add(new ShakeMotion(new RectangleZone(-7,-7,7,7)));
         mixer.add(new SpatialAddition());
         SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,checkResult));
      }
      
      private function checkResult() : void
      {
         var label:String = null;
         var tl:Timeline = null;
         var clip:MovieClip = screen.content["center2"];
         TweenUtils.entityTo(mixer,Spatial,0.4,{
            "x":clip.x,
            "y":clip.y
         });
         mixer.remove(ShakeMotion);
         AudioUtils.stop(this,"effects/grinding_stone_01.mp3");
         for each(var piece:Entity in ingredientSamples)
         {
            tl = Timeline(piece.get(Timeline));
            tl.gotoAndStop("empty");
            label = tl.data.getFrame(tl.currentIndex).label;
            if(label == "quicksilver")
            {
               quicksilverCount++;
            }
            else if(label == "borax")
            {
               boraxCount++;
            }
            else if(label == "snakeskin")
            {
               snakeskinCount++;
            }
            else if(label == "gunpowder")
            {
               gunpowderCount++;
            }
         }
         sucess = quicksilverCount == quicksilverTotal && boraxCount == boraxTotal && snakeskinCount == snakeskinTotal && gunpowderCount == gunpowderTotal;
         if(sucess)
         {
            showBomb();
         }
         makePoof(1031,696);
         SceneUtil.addTimedEvent(this,new TimedEvent(1.6,1,deliverResult));
      }
      
      private function deliverResult() : void
      {
         this.popupRemoved.add(Command.create(completeSignal.dispatch,sucess));
         close(true);
      }
      
      private function showBomb(... p) : void
      {
         Display(litBomb.get(Display)).visible = true;
         var emberParticles:EmberParticles = new EmberParticles();
         EmitterCreator.create(this,screen.content,emberParticles,0,0,litBomb,null,litBomb.get(Spatial));
         emberParticles.init(this,16750848,16777113,7,30,-140,-5);
         emberParticles.stream();
         AudioUtils.play(this,"effects/lit_fuse_01_L.mp3",1,false,null,null,1.1);
      }
      
      private function makePoof(x:Number, y:Number) : void
      {
         var puff:FlameBlast = new FlameBlast();
         puff.counter = new Blast(25);
         puff.addInitializer(new Lifetime(0.2,0.35));
         puff.addInitializer(new Velocity(new DiscSectorZone(new Point(0,0),300,200,-3.141592653589793,3.141592653589793)));
         puff.addInitializer(new Position(new DiscZone(new Point(0,0),18)));
         puff.addInitializer(new ImageClass(Blob,[30,16777215],true,6));
         puff.addAction(new Age());
         puff.addAction(new Move());
         puff.addAction(new RotateToDirection());
         puff.addAction(new Fade(0.95,0));
         EmitterCreator.create(this,screen.content,puff,x,y);
         AudioUtils.play(this,"effects/poof_02.mp3",1,false,null,null,1.5);
      }
      
      private function placeIngredient(x:*, ingredient:String) : void
      {
         Timeline(ingredientSamples[currentIndex].get(Timeline)).gotoAndStop(ingredient);
         currentIndex++;
         if(currentIndex > ingredientSamples.length - 1)
         {
            currentIndex = 0;
         }
         placeSound(ingredient);
      }
      
      private function placeSound(ingredient:String) : void
      {
         switch(ingredient)
         {
            case "quicksilver":
               AudioUtils.play(this,"effects/ls_mud_slide_01.mp3",1,false,null,null,1.2);
               break;
            case "borax":
               AudioUtils.play(this,"effects/sand_impact_01.mp3",1,false,null,null,1.2);
               break;
            case "snakeskin":
               AudioUtils.play(this,"effects/snake_hiss_03.mp3",1,false,null,null,1.2);
               break;
            case "gunpowder":
               AudioUtils.play(this,"effects/sand_impact_02.mp3",1,false,null,null,1.2);
               break;
            default:
               AudioUtils.play(this,"effects/sand_impact_01.mp3",1,false,null,null,1.2);
         }
      }
      
      override public function close(removeOnClose:Boolean = true, onCloseHandler:Function = null) : void
      {
         super.close(removeOnClose,onCloseHandler);
      }
   }
}

