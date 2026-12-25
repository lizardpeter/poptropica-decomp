package game.scenes.mocktropica.chasm
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import game.components.animation.FSMControl;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.Talk;
   import game.components.hit.BitmapHit;
   import game.components.hit.Zone;
   import game.components.motion.MotionTarget;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.particles.emitter.Rain;
   import game.scene.template.CharacterGroup;
   import game.scenes.mocktropica.MocktropicaEvents;
   import game.scenes.mocktropica.shared.MocktropicaScene;
   import game.scenes.mocktropica.shared.NarfCreator;
   import game.scenes.mocktropica.shared.components.Narf;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   import org.flintparticles.common.counters.Steady;
   import org.osflash.signals.Signal;
   
   public class Chasm extends MocktropicaScene
   {
      
      private var _boy:Entity;
      
      private var _safetyInspector:Entity;
      
      private var _dangerSign:Entity;
      
      private var _inspectorSign:Entity;
      
      private var _balloon2:Entity;
      
      private var _events:MocktropicaEvents;
      
      private var _cliffZone:Zone;
      
      private var _narfCreator:NarfCreator;
      
      private var _pets:Vector.<Entity>;
      
      private var _petFloor:Entity;
      
      private var _bitmapHit:BitmapHit;
      
      private var _narf:Narf;
      
      private var _narfEyes:MovieClip;
      
      private var _currentCurd:Entity;
      
      private var _petCreation:Entity;
      
      public function Chasm()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/mocktropica/chasm/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var rain:Rain = null;
         super.loaded();
         setupNPCs();
         setupClickables();
         _events = super.events as MocktropicaEvents;
         var int2:Entity = super.getEntityById("interactive2");
         _narfEyes = MovieClip(int2.get(Display).displayObject.getChildByName("narfEyes"));
         _narfEyes.alpha = 0;
         if(super.shellApi.checkEvent("set_rain"))
         {
            rain = new Rain();
            rain.init(new Steady(50),new Rectangle(0,0,this.shellApi.viewportWidth,this.shellApi.viewportHeight),2);
            EmitterCreator.createSceneWide(this,rain);
         }
         if(!super.shellApi.checkEvent("mainstreet_finished"))
         {
            super.removeEntity(_safetyInspector);
         }
         if(super.shellApi.checkEvent("defeated_boss"))
         {
            super.removeEntity(_safetyInspector);
         }
         if(!super.shellApi.checkEvent("boy_left_main_street_chasm"))
         {
            super.removeEntity(_boy);
            setupWallZone();
         }
         else if(!super.shellApi.checkEvent("narf_wall_complete"))
         {
            petFloor(false);
            setupWallZone();
            _boy.get(Dialog).sayCurrent();
            loadPets();
         }
         else
         {
            moveNarfWall(true);
         }
      }
      
      private function setupClickables() : void
      {
         _dangerSign = ButtonCreator.createButtonEntity(this._hitContainer["dangerSign"],this,onDangerSign);
         TimelineUtils.convertClip(this._hitContainer["dangerSign"],this,_dangerSign,null,false);
         _inspectorSign = ButtonCreator.createButtonEntity(this._hitContainer["inspectorSign"],this,onInspectorSign);
         TimelineUtils.convertClip(this._hitContainer["inspectorSign"],this,_inspectorSign,null,false);
         _balloon2 = ButtonCreator.createButtonEntity(this._hitContainer["balloon2"],this,onBalloon2);
         TimelineUtils.convertClip(this._hitContainer["balloon2"],this,_balloon2,null,false);
      }
      
      private function setupWallZone() : void
      {
         var zoneHitEntity:Entity = super.getEntityById("zoneHalt");
         _cliffZone = zoneHitEntity.get(Zone);
         _cliffZone.entered.add(enterZone);
         _cliffZone.shapeHit = false;
         _cliffZone.pointHit = true;
      }
      
      private function enterZone(zoneId:String, characterId:String) : void
      {
         if(!super.shellApi.checkEvent("mainstreet_finished"))
         {
            Dialog(super.player.get(Dialog)).sayById("cannotCross");
         }
         else if(super.shellApi.checkEvent("spoke_with_safety_inspector_chasm"))
         {
            Dialog(_safetyInspector.get(Dialog)).sayCurrent();
         }
         else
         {
            Dialog(_safetyInspector.get(Dialog)).sayById("halt");
         }
         CharUtils.moveToTarget(super.player,1752,1128,false,charSafe);
         SceneUtil.lockInput(this,true);
      }
      
      private function charSafe($entity:Entity) : void
      {
         SceneUtil.lockInput(this,false);
         if(_safetyInspector.has(Spatial))
         {
            CharUtils.setDirection(_safetyInspector,true);
         }
      }
      
      private function onBalloon2($entity:Entity) : void
      {
         Display(_balloon2.get(Display)).displayObject["balloon"].gotoAndStop(2);
      }
      
      private function onInspectorSign($entity:Entity) : void
      {
         Timeline($entity.get(Timeline)).gotoAndPlay(2);
      }
      
      private function onDangerSign($entity:Entity) : void
      {
         if(MovieClip(Display($entity.get(Display)).displayObject).currentFrame < MovieClip(Display($entity.get(Display)).displayObject).totalFrames)
         {
            Timeline($entity.get(Timeline)).gotoAndStop(Timeline($entity.get(Timeline)).currentIndex + 1);
         }
         else
         {
            Timeline($entity.get(Timeline)).gotoAndStop(0);
         }
      }
      
      private function setupNPCs() : void
      {
         _safetyInspector = this.getEntityById("npc");
         _boy = this.getEntityById("boy");
      }
      
      private function loadPets() : void
      {
         var i:uint = 0;
         _narfCreator = new NarfCreator(this,super.getGroupById("characterGroup") as CharacterGroup,this._hitContainer);
         _narf = new Narf();
         this.player.add(_narf);
         _narf.targetChanged.add(curdLanded);
         _pets = new Vector.<Entity>();
         for(i = 0; i < 12; )
         {
            _narfCreator.create(_boy,narfLoaded);
            i++;
         }
      }
      
      private function narfLoaded(entity:Entity) : void
      {
         _pets.push(entity);
         this._hitContainer.setChildIndex(Display(this.player.get(Display)).displayObject,this._hitContainer.numChildren - 1);
         FSMControl(entity.get(FSMControl)).stateChange = new Signal();
         FSMControl(entity.get(FSMControl)).stateChange.add(petStateChange);
      }
      
      private function petStateChange(type:String, entity:Entity) : void
      {
         if(type == "eat")
         {
            Narf(entity.get(Narf)).petChew.addOnce(petChew);
            for each(var pet:Entity in _pets)
            {
               if(pet != entity)
               {
                  Narf(pet.get(Narf)).targetCurd = false;
               }
            }
         }
      }
      
      private function petChew() : void
      {
         super.removeEntity(_currentCurd);
         for each(var pet:Entity in _pets)
         {
            Narf(pet.get(Narf)).targetCurd = false;
            MotionTarget(pet.get(MotionTarget)).targetSpatial = _boy.get(Spatial);
         }
      }
      
      private function curdLanded(spatial:Spatial, curd:Entity) : void
      {
         _currentCurd = curd;
         var moreNarfs:Boolean = false;
         for each(var entity:Entity in _pets)
         {
            if(spatial != null)
            {
               if(spatial.x < 1600)
               {
                  _narf.targetChanged.removeAll();
                  MotionTarget(entity.get(MotionTarget)).targetSpatial = new Spatial(1256,1328);
                  moreNarfs = true;
               }
               else
               {
                  entity.get(Narf).targetCurd = true;
                  MotionTarget(entity.get(MotionTarget)).targetSpatial = spatial;
               }
            }
            else
            {
               entity.get(Narf).targetCurd = false;
               MotionTarget(entity.get(MotionTarget)).targetSpatial = _boy.get(Spatial);
            }
         }
         if(moreNarfs)
         {
            _cliffZone.entered.removeAll();
            SceneUtil.lockInput(this,true,true);
            CharUtils.lockControls(this.player);
            _petCreation = EntityUtils.createSpatialEntity(this,this._hitContainer["petCreation"],this._hitContainer);
            SceneUtil.addTimedEvent(this,new TimedEvent(0.5,18,narfIntoChasm));
            moveNarfWall();
         }
      }
      
      private function narfIntoChasm() : void
      {
         var group:Group;
         var newNarfCreated:* = function(entity:Entity):void
         {
            MotionTarget(entity.get(MotionTarget)).targetSpatial = new Spatial(-562,1328);
            entity.add(new Id("pet"));
            entity.add(new Talk());
            CharUtils.assignDialog(entity,group,"pet",false,0,1,true);
            Dialog(entity.get(Dialog)).sayCurrent();
         };
         _narfCreator.create(_petCreation,newNarfCreated);
         group = this;
      }
      
      private function moveNarfWall(instant:Boolean = false) : void
      {
         var spatial:Spatial = null;
         var int2:Entity = super.getEntityById("interactive2");
         var narfWall:MovieClip = MovieClip(int2.get(Display).displayObject.getChildByName("wallOfNarfs"));
         var wallEntity:Entity = EntityUtils.createSpatialEntity(this,this.convertToBitmapSprite(narfWall).sprite);
         if(!instant)
         {
            wallEntity.add(new Sleep(false,true));
            spatial = wallEntity.get(Spatial);
            TweenUtils.entityTo(wallEntity,Spatial,12,{
               "y":spatial.y - 180,
               "ease":Quad.easeInOut,
               "onComplete":narfWallFilled
            });
         }
         else
         {
            wallEntity.get(Spatial).y = wallEntity.get(Spatial).y - 180;
            addBlinking();
         }
      }
      
      private function narfWallFilled() : void
      {
         super.shellApi.triggerEvent("narf_wall_complete",true);
         SceneUtil.lockInput(this,false,false);
         CharUtils.lockControls(this.player,false,false);
         petFloor(true);
         Dialog(_boy.get(Dialog)).sayCurrent();
         for each(var narf:Entity in _pets)
         {
            super.removeEntity(narf);
         }
         addBlinking();
      }
      
      private function addBlinking() : void
      {
         var eyesEntity:Entity = null;
         _narfEyes.alpha = 1;
         eyesEntity = TimelineUtils.convertAllClips(_narfEyes,eyesEntity,this,false);
         eyesEntity.add(new Id("narfEyes"));
         eyesEntity.add(new Display(_narfEyes));
         eyesEntity.add(new Spatial());
         EntityUtils.syncSpatial(eyesEntity.get(Spatial),_narfEyes);
         SceneUtil.addTimedEvent(this,new TimedEvent(0.15,0,Command.create(makeNarfBlink,eyesEntity)));
      }
      
      private function makeNarfBlink(entity:Entity) : void
      {
         var randomInt:int = Math.ceil(Math.random() * 18);
         var randomNarf:Entity = EntityUtils.getChildById(entity,"eyes" + randomInt);
         var timeline:Timeline = randomNarf.get(Timeline);
         timeline.gotoAndPlay("blink");
      }
      
      private function petFloor(replace:Boolean = false) : void
      {
         if(replace)
         {
            _petFloor.add(_bitmapHit);
         }
         else
         {
            _petFloor = super.getEntityById("petFloor");
            _bitmapHit = _petFloor.get(BitmapHit);
            _petFloor.remove(BitmapHit);
         }
      }
   }
}

