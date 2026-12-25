package game.scenes.mocktropica.basement
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.OwningGroup;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.motion.FollowTarget;
   import game.components.timeline.Timeline;
   import game.components.ui.ToolTip;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.ui.TransitionData;
   import game.scenes.mocktropica.MocktropicaEvents;
   import game.scenes.mocktropica.basement.components.SnapSlot;
   import game.ui.popup.Popup;
   import game.util.EntityUtils;
   import game.util.TimelineUtils;
   
   public class DesignComputerPopup extends Popup
   {
      
      public static const MOCK_LAYOUT:String = "mock_layout";
      
      public var correctOrder:Vector.<String>;
      
      public var currentOrder:Vector.<String>;
      
      public var snapToPoints:Vector.<Entity>;
      
      public var hardware:Entity;
      
      public var locust:Entity;
      
      public var blimp:Entity;
      
      public var truck:Entity;
      
      public var popHQ:Entity;
      
      private var _events:MocktropicaEvents;
      
      public function DesignComputerPopup(container:DisplayObjectContainer = null)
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
         super.groupPrefix = "scenes/mocktropica/basement/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(["designComputerPopup.swf"]);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("designComputerPopup.swf",true) as MovieClip;
         _events = shellApi.sceneManager.currentScene.events as MocktropicaEvents;
         super.loadCloseButton();
         setupRenderWarning();
         setupDragDrop();
         setupSnapPoints();
         var _temp_3:* = Vector.<String>;
         "car";
         "hardwareStore";
         "statue";
         correctOrder = _temp_3["blueLocust"];
         currentOrder = getBuildingOrder();
         setupPositions();
         setupMenuButtons();
         setupCrate();
         super.loaded();
      }
      
      private function setupCrate() : void
      {
         var interact:Interaction = null;
         var utilPole:MovieClip = screen.content["phonePole"];
         var crate:Entity = EntityUtils.createSpatialEntity(this,screen.content["crate"]);
         crate = TimelineUtils.convertClip(screen.content["crate"],this,crate,null,false);
         crate.add(new Id("crate"));
         if(shellApi.checkEvent("smashed_crate"))
         {
            Timeline(crate.get(Timeline)).gotoAndStop("broken");
            utilPole.alpha = 0;
         }
         else if(shellApi.checkEvent("focus_has_crate"))
         {
            interact = InteractionCreator.addToEntity(crate,["down","up","releaseOutside"]);
            interact.down.addOnce(grabCrate);
            interact.up.addOnce(dropCrate);
            interact.releaseOutside.addOnce(dropCrate);
            ToolTipCreator.addToEntity(crate);
            utilPole.alpha = 0;
         }
         else
         {
            EntityUtils.getDisplay(crate).visible = false;
            utilPole.alpha = 100;
         }
      }
      
      private function grabCrate(grabbed:Entity) : void
      {
         var follow:FollowTarget = new FollowTarget(shellApi.inputEntity.get(Spatial),0.9,false);
         follow.properties = new Vector.<String>();
         follow.properties.push("y");
         grabbed.add(follow);
         shellApi.triggerEvent("grab");
      }
      
      private function dropCrate(dropped:Entity) : void
      {
         dropped.remove(FollowTarget);
         var targX:Number = Number(screen.content["snap5"].x);
         var targY:Number = Number(screen.content["snap5"].y);
         var tween:Tween = new Tween();
         tween.to(dropped.get(Spatial),0.3,{
            "x":targX,
            "y":targY,
            "onComplete":explodeCrate
         });
         dropped.add(tween);
         shellApi.triggerEvent("drop");
      }
      
      private function explodeCrate(... p) : void
      {
         var crate:Entity = getEntityById("crate");
         Timeline(crate.get(Timeline)).gotoAndStop("broken");
         crate.remove(Interaction);
         crate.remove(ToolTip);
         shellApi.triggerEvent("smashed_crate",true);
      }
      
      private function setupRenderWarning() : void
      {
         var warning:Entity = EntityUtils.createSpatialEntity(this,screen.content.alert);
         warning.add(new Id("warning"));
         var yesButton:Entity = ButtonCreator.createButtonEntity(screen.content.alert["yesButton"],this,Command.create(menuClicked,"yes"));
         yesButton.add(new Id("warningYes"));
         var noButton:Entity = ButtonCreator.createButtonEntity(screen.content.alert["noButton"],this,Command.create(menuClicked,"no"));
         noButton.add(new Id("warningNo"));
         if(shellApi.checkEvent("used_des_computer"))
         {
            EntityUtils.getDisplay(warning).visible = false;
         }
         else
         {
            shellApi.triggerEvent("alert");
         }
      }
      
      private function menuClicked(button:Entity, id:String = "yes") : void
      {
         var warning:Entity = getEntityById("warning");
         if(id == "yes")
         {
            EntityUtils.getDisplay(warning).visible = false;
         }
         else if(id == "no")
         {
            close();
         }
      }
      
      private function setupMenuButtons() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var button:Entity = null;
         for(i = 0; i < 5; )
         {
            clip = MovieClip(super.screen.content["button" + i]);
            button = ButtonCreator.createButtonEntity(clip,this,Command.create(activateButton,i));
            Timeline(button.get(Timeline)).gotoAndStop("up");
            i++;
         }
      }
      
      private function activateButton(ent:Entity, index:int) : void
      {
         shellApi.triggerEvent("click1");
         switch(index)
         {
            case 0:
               save();
               break;
            case 1:
               resetPositions();
               break;
            case 2:
               randomizePositions();
               break;
            case 3:
               showHelp();
               break;
            case 4:
               layerLocked();
         }
      }
      
      private function layerLocked() : void
      {
      }
      
      private function showHelp() : void
      {
      }
      
      private function randomizePositions() : void
      {
         var rand:Vector.<String> = new Vector.<String>();
         while(currentOrder.length > 0)
         {
            rand.push(currentOrder.splice(Math.round(Math.random() * (currentOrder.length - 1)),1)[0]);
         }
         currentOrder = rand;
         setupPositions();
      }
      
      private function resetPositions() : void
      {
         currentOrder = new <String>["hardwareStore","blueLocust","car","popStatue"];
         setupPositions();
      }
      
      private function getBuildingOrder() : Vector.<String>
      {
         var vect:Array = null;
         var order:String = shellApi.getUserField("mock_layout",shellApi.island);
         if(order)
         {
            vect = order.split(",");
            return Vector.<String>(vect);
         }
         if(!vect)
         {
            vect = ["hardwareStore","blueLocust","car","popStatue"];
            return Vector.<String>(vect);
         }
         return null;
      }
      
      private function save() : void
      {
         var i:int = 0;
         var cur:String = null;
         var saveStr:String = "";
         for(i = 0; i < snapToPoints.length; )
         {
            cur = snapToPoints[i].get(SnapSlot).snappedEnt.get(Id).id;
            saveStr += cur;
            if(i != snapToPoints.length - 1)
            {
               saveStr += ",";
            }
            i++;
         }
         shellApi.setUserField("mock_layout",saveStr,shellApi.island,true);
         shellApi.triggerEvent("used_des_computer",true);
         this.close();
      }
      
      private function setupSnapPoints() : void
      {
         var i:int = 0;
         snapToPoints = new Vector.<Entity>();
         for(i = 0; i < 4; )
         {
            snapToPoints.push(EntityUtils.createSpatialEntity(this,screen.content["snap" + i]).add(new Id("snap" + i)).add(new SnapSlot()));
            i++;
         }
      }
      
      private function setupPositions() : void
      {
         var i:int = 0;
         var bID:String = null;
         var building:Entity = null;
         var buildingSpatial:Spatial = null;
         var buildingSnap:SnapSlot = null;
         var snap:Entity = null;
         var snapSpatial:Spatial = null;
         var snapComp:SnapSlot = null;
         for(i = 0; i < currentOrder.length; )
         {
            bID = currentOrder[i];
            building = getEntityById(bID);
            buildingSpatial = building.get(Spatial);
            buildingSnap = building.get(SnapSlot);
            snap = snapToPoints[i];
            snapSpatial = snap.get(Spatial);
            snapComp = snap.get(SnapSlot);
            EntityUtils.positionByEntity(building,snap);
            buildingSnap.snappedEnt = snap;
            buildingSnap.occupied = true;
            snapComp.snappedEnt = building;
            snapComp.occupied = true;
            i++;
         }
      }
      
      private function updateSnapPositions() : void
      {
         var i:int = 0;
         var ID:String = null;
         var building:Entity = null;
         var buildingSpatial:Spatial = null;
         var buildingSnap:SnapSlot = null;
         var j:int = 0;
         var snap:Entity = null;
         var snapSpatial:Spatial = null;
         var snapComp:SnapSlot = null;
         for(i = 0; i < currentOrder.length; )
         {
            ID = currentOrder[i];
            building = getEntityById(ID);
            buildingSpatial = building.get(Spatial);
            buildingSnap = building.get(SnapSlot);
            for(j = 0; j < snapToPoints.length; )
            {
               snap = snapToPoints[j];
               snapSpatial = snap.get(Spatial);
               snapComp = snap.get(SnapSlot);
               if(EntityUtils.getDisplayObject(snap).hitTestPoint(buildingSpatial.x,buildingSpatial.y))
               {
                  handleSnap(snap,building,snapComp,buildingSnap);
               }
               j++;
            }
            i++;
         }
      }
      
      private function handleSnap(snap:Entity, building:Entity, snapComp:SnapSlot, buildingSnap:SnapSlot) : void
      {
         var tempBuilding:Entity = null;
         var tempSnap:Entity = null;
         var tempSnapComp:SnapSlot = null;
         var tempBuildingComp:SnapSlot = null;
         EntityUtils.positionByEntity(building,snap);
         if(snapComp.snappedEnt != building && buildingSnap.snappedEnt != snap)
         {
            tempBuilding = snapComp.snappedEnt;
            tempSnap = buildingSnap.snappedEnt;
            tempSnapComp = new SnapSlot();
            tempBuildingComp = new SnapSlot();
            snapComp.snappedEnt = building;
            buildingSnap.snappedEnt = snap;
            EntityUtils.positionByEntity(tempBuilding,tempSnap);
            tempSnapComp.snappedEnt = tempBuilding;
            tempBuildingComp.snappedEnt = tempSnap;
            tempBuilding.add(tempBuildingComp);
            tempSnap.add(tempSnapComp);
         }
      }
      
      public function setupDragDrop() : void
      {
         makeDraggableEntity(hardware,"hardwareStore");
         makeDraggableEntity(blimp,"popStatue");
         makeDraggableEntity(truck,"car");
         makeDraggableEntity(locust,"blueLocust");
      }
      
      public function makeDraggableEntity(entity:Entity, clipName:String) : void
      {
         entity = new Entity();
         entity.add(new Id(clipName));
         entity.add(new Display(screen.content[clipName]));
         entity.add(new Spatial(screen.content[clipName].x,screen.content[clipName].y));
         entity.add(new OwningGroup(this));
         entity.add(new SnapSlot());
         var interact:Interaction = InteractionCreator.addToEntity(entity,["down","up","releaseOutside"]);
         interact.down.add(grab);
         interact.up.add(drop);
         interact.releaseOutside.add(dropOut);
         ToolTipCreator.addToEntity(entity,"click");
         addEntity(entity);
      }
      
      private function grab(grabbed:Entity) : void
      {
         var follow:FollowTarget = new FollowTarget(shellApi.inputEntity.get(Spatial),0.99,false);
         grabbed.add(follow);
         shellApi.triggerEvent("grab");
      }
      
      private function drop(grabbed:Entity) : void
      {
         grabbed.remove(FollowTarget);
         updateSnapPositions();
         shellApi.triggerEvent("drop");
      }
      
      private function dropOut(grabbed:Entity) : void
      {
         grabbed.remove(FollowTarget);
         updateSnapPositions();
         shellApi.triggerEvent("drop");
      }
   }
}

