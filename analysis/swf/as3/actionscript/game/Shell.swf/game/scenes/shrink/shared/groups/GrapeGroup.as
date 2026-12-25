package game.scenes.shrink.shared.groups
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Dialog;
   import game.scenes.shrink.ShrinkEvents;
   import game.scenes.shrink.shared.Systems.CarrySystem.Carry;
   import game.util.DataUtils;
   import game.util.MotionUtils;
   import org.osflash.signals.Signal;
   
   public class GrapeGroup extends Group
   {
      
      private const GRAPE_URL:String = "scenes/shrink/shared/grape.swf";
      
      private const START_SCENE:String = "KitchenShrunk02";
      
      private var _events:ShrinkEvents;
      
      private var player:Entity;
      
      private var container:DisplayObjectContainer;
      
      private var scene:Scene;
      
      private var grape:Entity;
      
      private var motion:Motion;
      
      private var startPoint:Point = new Point();
      
      private var clip:MovieClip;
      
      public var grapeSetUp:Signal;
      
      public var pickUpDropGrape:Signal;
      
      private var _carryGroup:CarryGroup;
      
      public function GrapeGroup(container:DisplayObjectContainer, scene:Scene, point:Point = null)
      {
         super();
         _carryGroup = scene.getGroupById("carryGroup") as CarryGroup;
         grapeSetUp = new Signal(Entity);
         pickUpDropGrape = new Signal(Boolean);
         this.container = container;
         this.scene = scene;
         shellApi = this.scene.shellApi;
         player = shellApi.player;
         if(!shellApi.checkEvent("grape_dropped") && shellApi.sceneName != "KitchenShrunk02")
         {
            grapeSetUp.dispatch(null);
            return;
         }
         findStartPoint(point);
      }
      
      public function get holdingGrape() : Boolean
      {
         return grape != null ? Carry(grape.get(Carry)).holding : false;
      }
      
      private function findStartPoint(point:Point) : void
      {
         if(shellApi.checkEvent("has_grape"))
         {
            point = new Point(player.get(Spatial).x,player.get(Spatial).y);
            loadGrape(null,point);
            return;
         }
         if(!shellApi.checkEvent("grape_dropped") && shellApi.sceneName == "KitchenShrunk02")
         {
            loadGrape(null,point);
            return;
         }
         shellApi.getUserField("grape",shellApi.island,Command.create(loadGrape,point),true);
      }
      
      private function loadGrape(saveString:String = null, point:Point = null) : void
      {
         var grapeInfo:Array = null;
         if(!DataUtils.validString(saveString) && point == null)
         {
            return;
         }
         if(DataUtils.validString(saveString))
         {
            grapeInfo = saveString.split(",");
            if(grapeInfo[0] != shellApi.sceneName)
            {
               return;
            }
            startPoint = new Point(grapeInfo[1],grapeInfo[2]);
         }
         else
         {
            startPoint = point;
         }
         if(clip == null)
         {
            shellApi.loadFiles([shellApi.assetPrefix + "scenes/shrink/shared/grape.swf"],onGrapeLoaded);
         }
         else
         {
            setUpGrape();
         }
      }
      
      public function onGrapeLoaded() : void
      {
         clip = shellApi.getFile(shellApi.assetPrefix + "scenes/shrink/shared/grape.swf")["content"];
         setUpGrape();
      }
      
      private function setUpGrape() : void
      {
         clip.x = startPoint.x;
         clip.y = startPoint.y;
         var grapeEdge:Rectangle = clip.getRect(clip);
         grape = _carryGroup.createCarryEntity(scene,clip,container).add(new Id("grape"));
         Carry(grape.get(Carry)).pickUpDropItem.add(pickUpDropItem);
         motion = grape.get(Motion);
         motion.friction = new Point(100,0);
         if(shellApi.checkEvent("grape_dropped"))
         {
            motion.acceleration = new Point(0,MotionUtils.GRAVITY);
         }
         if(shellApi.checkEvent("has_grape"))
         {
            _carryGroup.pickUpItem(player,grape);
         }
         grapeSetUp.dispatch(grape);
      }
      
      private function pickUpDropItem(grape:Entity, bool:Boolean) : void
      {
         var grapeSaveString:String = null;
         if(grape != this.grape)
         {
            return;
         }
         if(bool)
         {
            shellApi.completeEvent("has_grape");
            pickUpDropGrape.dispatch(true);
            Dialog(player.get(Dialog)).sayById("heavy");
         }
         else
         {
            shellApi.removeEvent("has_grape");
            grapeSaveString = shellApi.sceneName + "," + grape.get(Spatial).x + "," + grape.get(Spatial).y;
            shellApi.setUserField("grape",grapeSaveString,shellApi.island,true);
            pickUpDropGrape.dispatch(false);
         }
      }
      
      public function dropGrape() : void
      {
         _carryGroup.dropItem(grape,player);
      }
   }
}

