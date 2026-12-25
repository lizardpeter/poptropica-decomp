package game.scenes.deepDive3.shared.groups
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Display;
   import engine.components.Id;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Sleep;
   import game.components.hit.Radial;
   import game.components.timeline.Timeline;
   import game.scenes.deepDive3.shared.components.TriggerDoor;
   import game.scenes.deepDive3.shared.nodes.TriggerDoorNode;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.TimelineUtils;
   
   public class TriggerDoorGroup extends Group
   {
      
      public static const GROUP_ID:String = "triggerDoorGroup";
      
      private const OPEN:String = "open";
      
      private const CLOSE:String = "close";
      
      private const OPENED:String = "opened";
      
      private const CLOSED:String = "closed";
      
      public function TriggerDoorGroup()
      {
         super();
         this.id = "triggerDoorGroup";
      }
      
      public function setupDoors(group:DisplayGroup, container:DisplayObjectContainer, doorId:String = "tDoor", hitId:String = "tDoorHit", startIndex:int = 1) : void
      {
         var doorEntity:Entity = null;
         var clip:MovieClip = null;
         var hitEntity:Entity = null;
         var bitmapQuality:Number = PerformanceUtils.defaultBitmapQuality;
         var i:int = startIndex;
         while(container[doorId + i] != null)
         {
            clip = container[doorId + i];
            group.convertContainer(clip,bitmapQuality);
            doorEntity = EntityUtils.createSpatialEntity(group,clip);
            TimelineUtils.convertClip(clip,group,doorEntity,null,false);
            Timeline(doorEntity.get(Timeline)).labelReached.add(Command.create(labelReached,doorEntity));
            doorEntity.add(new Sleep(false,true));
            doorEntity.add(new Id(doorId + i));
            hitEntity = group.getEntityById(hitId + i);
            doorEntity.add(new TriggerDoor(Radial,hitEntity,null,doorEntity.get(Radial)));
            Display(doorEntity.get(Display)).moveToFront();
            i++;
         }
      }
      
      public function openDoors(name:String) : void
      {
         var node:TriggerDoorNode = null;
         var nodeList:NodeList = super.systemManager.getNodeList(TriggerDoorNode);
         node = nodeList.head;
         while(node)
         {
            if(node.triggerDoor.doorSets.indexOf(name) != -1)
            {
               if(node.timeline.getLabelIndex("open") != -1)
               {
                  node.timeline.reverse = false;
                  node.timeline.gotoAndPlay("open");
               }
               else
               {
                  node.timeline.gotoAndStop("opened");
               }
            }
            node = node.next;
         }
      }
      
      public function setOpenedSDoors(name:String) : void
      {
         var node:TriggerDoorNode = null;
         var nodeList:NodeList = super.systemManager.getNodeList(TriggerDoorNode);
         node = nodeList.head;
         while(node)
         {
            if(node.triggerDoor.doorSets.indexOf(name) != -1)
            {
               node.timeline.gotoAndStop("opened");
            }
            node = node.next;
         }
      }
      
      public function closeDoors(name:String) : void
      {
         var node:TriggerDoorNode = null;
         var nodeList:NodeList = super.systemManager.getNodeList(TriggerDoorNode);
         node = nodeList.head;
         while(node)
         {
            if(node.triggerDoor.doorSets.indexOf(name) != -1)
            {
               if(node.timeline.getLabelIndex("close") != -1)
               {
                  node.timeline.reverse = false;
                  node.timeline.gotoAndPlay("close");
               }
               else
               {
                  node.timeline.reverse = true;
                  node.timeline.gotoAndPlay("opened");
               }
            }
            node = node.next;
         }
      }
      
      public function setClosedDoors(name:String) : void
      {
         var node:TriggerDoorNode = null;
         var nodeList:NodeList = super.systemManager.getNodeList(TriggerDoorNode);
         node = nodeList.head;
         while(node)
         {
            if(node.triggerDoor.doorSets.indexOf(name) != -1)
            {
               node.timeline.gotoAndStop("closed");
            }
            node = node.next;
         }
      }
      
      private function labelReached(label:String, entity:Entity) : void
      {
         if(label == "opened")
         {
            entity.get(TriggerDoor).hit.remove(entity.get(TriggerDoor).hitClass);
         }
         else if(label == "closed")
         {
            entity.get(TriggerDoor).hit.add(entity.get(TriggerDoor).originalHit);
         }
      }
   }
}

