package game.scenes.prison.messHall.popups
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
   import game.scenes.prison.shared.particles.ChiselBlast;
   import game.systems.motion.SpatialToMouseSystem;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.SceneUtil;
   import game.util.TweenUtils;
   
   public class PotatoSculptPopup extends Popup
   {
      
      public var completed:Boolean = false;
      
      private const NUM_CHISEL_SPOTS:Number = 32;
      
      private var _arraysFinished:int = 0;
      
      private var _dictionary:Dictionary;
      
      private var _numClicks:int;
      
      private var _spoonEntity:Entity;
      
      public function PotatoSculptPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         this.groupPrefix = "scenes/prison/messHall/popups/";
         this.pauseParent = true;
         this.darkenBackground = true;
         this.darkenAlpha = 0.75;
         load();
      }
      
      override public function load() : void
      {
         this.loadFiles(["potatoSculptPopup.swf"],false,true,loaded);
      }
      
      override public function loaded() : void
      {
         this.screen = getAsset("potatoSculptPopup.swf",true) as MovieClip;
         this.letterbox(screen.content,new Rectangle(0,0,860,560),false);
         setupChiselSpots();
         super.loadCloseButton();
         super.loaded();
         var spoonClip:MovieClip = screen.content["spoon_sharpened"];
         spoonClip.mouseChildren = false;
         spoonClip.mouseEnabled = false;
         _spoonEntity = EntityUtils.createSpatialEntity(this,spoonClip);
         _spoonEntity.add(new SpatialToMouse(screen.content));
         _spoonEntity.add(new SpatialAddition());
         this.addSystem(new SpatialToMouseSystem());
      }
      
      private function setupChiselSpots() : void
      {
         var newChiselSpot:Entity = null;
         var clickSpot:Entity = null;
         var interaction:Interaction = null;
         _dictionary = new Dictionary();
         _dictionary["click0"] = [];
         _dictionary["click1"] = [];
         _dictionary["click2"] = [];
         _dictionary["click3"] = [];
         for each(var child:MovieClip in screen.content)
         {
            if(child.name.indexOf("chisel") != -1)
            {
               newChiselSpot = EntityUtils.createSpatialEntity(this,child);
               if(child.name.indexOf("_0") != -1)
               {
                  _dictionary["click0"].push(newChiselSpot);
               }
               if(child.name.indexOf("_1") != -1)
               {
                  _dictionary["click1"].push(newChiselSpot);
               }
               if(child.name.indexOf("_2") != -1)
               {
                  _dictionary["click2"].push(newChiselSpot);
               }
               if(child.name.indexOf("_3") != -1)
               {
                  _dictionary["click3"].push(newChiselSpot);
               }
            }
            else if(child.name.indexOf("click") != -1)
            {
               clickSpot = EntityUtils.createSpatialEntity(this,child);
               clickSpot.add(new Id(child.name));
               clickSpot.get(Display).alpha = 0;
               interaction = InteractionCreator.addToEntity(clickSpot,["click"]);
               interaction.click.add(spotClicked);
               ToolTipCreator.addToEntity(clickSpot);
            }
         }
      }
      
      private function spotClicked(clickPart:Entity) : void
      {
         var id:String = null;
         var array:Array = null;
         var chiselPart:Entity = null;
         _numClicks++;
         var point:Point = new Point(screen.content.mouseX,screen.content.mouseY);
         var chiselBlast:ChiselBlast = new ChiselBlast();
         chiselBlast.init(6,10,3,15131332);
         EmitterCreator.create(this,screen.content,chiselBlast,point.x,point.y);
         AudioUtils.play(this,"effects/dirt_break_0" + GeomUtils.randomInt(1,4) + ".mp3");
         CharUtils.lockControls(shellApi.player,true);
         TweenUtils.entityTo(_spoonEntity,SpatialAddition,0.1,{
            "y":-15,
            "onComplete":tweenBack
         });
         if(_numClicks % 2 == 0)
         {
            id = clickPart.get(Id).id;
            array = _dictionary[id];
            if(array)
            {
               chiselPart = findClosest(point,array);
               removeFromAllDict(chiselPart);
               removeEntity(chiselPart);
               if(array.length == 0)
               {
                  clickPart.get(Interaction).click.removeAll();
                  removeEntity(clickPart);
                  _dictionary[id] = null;
                  _arraysFinished++;
                  if(_arraysFinished == 4)
                  {
                     SceneUtil.lockInput(this,true);
                     completed = true;
                     SceneUtil.delay(this,1,close);
                  }
               }
            }
         }
      }
      
      private function tweenBack() : void
      {
         TweenUtils.entityTo(_spoonEntity,SpatialAddition,0.1,{"y":0});
         CharUtils.lockControls(shellApi.player,false,false);
      }
      
      private function removeFromAllDict(entity:Entity) : void
      {
         var index:int = 0;
         for each(var array:Array in _dictionary)
         {
            if(array)
            {
               index = array.indexOf(entity);
               if(index != -1)
               {
                  array.splice(index,1);
               }
            }
         }
      }
      
      private function findClosest(mousePoint:Point, array:Array) : Entity
      {
         var spatial:Spatial = null;
         var dist:Number = NaN;
         var closest:Entity = null;
         var closerNum:Number = -1;
         for each(var entity:Entity in array)
         {
            spatial = entity.get(Spatial);
            dist = GeomUtils.distSquared(spatial.x,spatial.y,mousePoint.x,mousePoint.y);
            if(closest == null || dist < closerNum)
            {
               closerNum = dist;
               closest = entity;
            }
         }
         return closest;
      }
      
      override public function close(removeOnClose:Boolean = true, onClosedHandler:Function = null) : void
      {
         SceneUtil.lockInput(this,false,false);
         super.close(removeOnClose,onClosedHandler);
      }
   }
}

