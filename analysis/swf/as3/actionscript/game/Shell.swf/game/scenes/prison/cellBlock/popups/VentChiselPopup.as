package game.scenes.prison.cellBlock.popups
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.components.motion.SpatialToMouse;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.scenes.prison.PrisonEvents;
   import game.scenes.prison.shared.particles.ChiselBlast;
   import game.systems.motion.SpatialToMouseSystem;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.SceneUtil;
   import game.util.TweenUtils;
   
   public class VentChiselPopup extends Popup
   {
      
      private const NUM_CLICK_SPOTS:int = 12;
      
      private var _numSpotsEmpty:int = 0;
      
      private var _dictionary:Dictionary;
      
      private var _chiseled:Array;
      
      private var _prisonEvents:PrisonEvents = new PrisonEvents();
      
      private var _clickCount:int = 0;
      
      private var _oneClick:Boolean;
      
      private var _guardTimer:GuardUITimer;
      
      private var _fadeBackInTimer:TimedEvent;
      
      private var _spoonEntity:Entity;
      
      public var caught:Boolean = false;
      
      public function VentChiselPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         this.groupPrefix = "scenes/prison/cellBlock/popups/";
         this.pauseParent = true;
         this.darkenBackground = true;
         this.autoOpen = true;
         load();
      }
      
      override public function destroy() : void
      {
         if(_guardTimer && _guardTimer.completed)
         {
            _guardTimer.completed.remove(timerDone);
         }
         super.destroy();
      }
      
      override public function load() : void
      {
         _chiseled = DataUtils.getArray(shellApi.getUserField("prisonChisels",shellApi.island));
         this.loadFiles(["ventPopup.swf"],false,true,loaded);
      }
      
      override public function loaded() : void
      {
         var prisonEvents:* = null;
         var spoonClip:MovieClip = null;
         this._defaultCursor = "arrow";
         this.screen = getAsset("ventPopup.swf",true) as MovieClip;
         this.letterbox(screen.content,new Rectangle(40,10,860,540),false);
         setupChiselSpots();
         loadCloseButton();
         super.loaded();
         if(!shellApi.checkHasItem("sharpened_spoon"))
         {
            screen.content.removeChild(screen.content["spoon_sharpened"]);
            if(!shellApi.checkHasItem("spoon"))
            {
               screen.content.removeChild(screen.content["spoon"]);
               SceneUtil.lockInput(this,true);
               SceneUtil.delay(this,2,close);
               return;
            }
            spoonClip = screen.content["spoon"];
            _oneClick = true;
         }
         else
         {
            spoonClip = screen.content["spoon_sharpened"];
         }
         if(spoonClip)
         {
            spoonClip.mouseChildren = false;
            spoonClip.mouseEnabled = false;
            _spoonEntity = EntityUtils.createSpatialEntity(this,spoonClip);
            _spoonEntity.add(new SpatialToMouse(screen.content));
            _spoonEntity.add(new SpatialAddition());
            this.addSystem(new SpatialToMouseSystem());
         }
         _guardTimer = this.parent.getGroupById("guardUI_group") as GuardUITimer;
         if(_guardTimer)
         {
            _guardTimer.completed.addOnce(timerDone);
         }
         else
         {
            SceneUtil.lockInput(this,true);
            SceneUtil.delay(this,1,close);
         }
      }
      
      private function setupChiselSpots() : void
      {
         var i:int = 0;
         var id:String = null;
         var clickClip:MovieClip = null;
         var click:Entity = null;
         var interaction:Interaction = null;
         var chiselSpot:Entity = null;
         _numSpotsEmpty = 0;
         _dictionary = new Dictionary();
         for(i = 0; i < 12; )
         {
            id = "click" + i;
            clickClip = screen.content[id];
            click = EntityUtils.createSpatialEntity(this,clickClip);
            click.add(new Id(id));
            interaction = InteractionCreator.addToEntity(click,["click"]);
            interaction.click.add(spotClicked);
            ToolTipCreator.addToEntity(click);
            _dictionary[id] = [];
            for each(var child:MovieClip in clickClip)
            {
               if(child.name.indexOf("chisel") != -1)
               {
                  if(_chiseled.indexOf(child.name) == -1)
                  {
                     chiselSpot = EntityUtils.createSpatialEntity(this,child);
                     chiselSpot.add(new Id(child.name));
                     _dictionary[id].push(chiselSpot);
                  }
                  else
                  {
                     clickClip.removeChild(child);
                  }
               }
            }
            if(_dictionary[id].length == 0)
            {
               _numSpotsEmpty++;
            }
            i++;
         }
      }
      
      private function spotClicked(clickSpot:Entity) : void
      {
         var clickId:String = null;
         var array:Array = null;
         var chiselPart:Entity = null;
         _spoonEntity.get(Spatial).y = _spoonEntity.get(Spatial).y + 30;
         _clickCount++;
         var point:Point = new Point(screen.content.mouseX,screen.content.mouseY);
         var chiselBlast:ChiselBlast = new ChiselBlast();
         chiselBlast.init(3,7,2,13161663);
         EmitterCreator.create(this,screen.content,chiselBlast,point.x,point.y);
         var soundFile:String = !_oneClick ? "break_block_0" + GeomUtils.randomInt(1,3) + ".mp3" : "metal_impact_11.mp3";
         AudioUtils.play(this,"effects/" + soundFile);
         CharUtils.lockControls(shellApi.player,true);
         TweenUtils.entityTo(_spoonEntity,SpatialAddition,0.1,{
            "y":-15,
            "onComplete":tweenBack
         });
         if(_guardTimer)
         {
            _guardTimer.fadeOut();
            if(_fadeBackInTimer)
            {
               _fadeBackInTimer.stop();
               _fadeBackInTimer = null;
            }
            _fadeBackInTimer = new TimedEvent(1.25,1,_guardTimer.fadeIn);
            SceneUtil.addTimedEvent(this,_fadeBackInTimer);
         }
         if(_clickCount % 2 == 0)
         {
            if(_oneClick)
            {
               close();
               return;
            }
            clickId = clickSpot.get(Id).id;
            array = _dictionary[clickId];
            if(array)
            {
               chiselPart = findClosest(DisplayUtils.localToLocalPoint(point,screen.content,clickSpot.get(Display).displayObject),array);
               _chiseled.push(chiselPart.get(Id).id);
               array.splice(array.indexOf(chiselPart),1);
               removeEntity(chiselPart);
               if(array.length == 0)
               {
                  clickSpot.get(Interaction).click.removeAll();
                  removeEntity(clickSpot);
                  _dictionary[clickId] = null;
                  _numSpotsEmpty++;
               }
            }
            if(_numSpotsEmpty == 12)
            {
               shellApi.completeEvent("cell_grate_open",shellApi.island);
               close();
            }
         }
      }
      
      private function tweenBack() : void
      {
         TweenUtils.entityTo(_spoonEntity,SpatialAddition,0.1,{"y":0});
         CharUtils.lockControls(shellApi.player,false,false);
      }
      
      private function findClosest(point:Point, array:Array) : Entity
      {
         var chiselSpatial:Spatial = null;
         var dist:Number = NaN;
         var closest:Entity = null;
         var closerDist:Number = -1;
         for each(var chisel:Entity in array)
         {
            chiselSpatial = chisel.get(Spatial);
            dist = GeomUtils.distSquared(chiselSpatial.x,chiselSpatial.y,point.x,point.y);
            if(closest == null || dist < closerDist)
            {
               closest = chisel;
               closerDist = dist;
            }
         }
         return closest;
      }
      
      private function timerDone() : void
      {
         caught = true;
         SceneUtil.lockInput(this,true);
         SceneUtil.delay(this,1,close);
      }
      
      override public function close(removeOnClose:Boolean = true, onClosedHandler:Function = null) : void
      {
         if(_guardTimer)
         {
            _guardTimer.showFull();
         }
         SceneUtil.lockInput(this,false,false);
         shellApi.setUserField("prisonChisels",_chiseled.join(","),shellApi.island);
         super.close(removeOnClose,onClosedHandler);
      }
   }
}

