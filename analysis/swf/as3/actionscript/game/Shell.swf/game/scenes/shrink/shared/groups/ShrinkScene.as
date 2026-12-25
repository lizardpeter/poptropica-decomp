package game.scenes.shrink.shared.groups
{
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.utils.Dictionary;
   import game.data.item.UseItemData;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.shrink.ShrinkEvents;
   import game.util.TweenUtils;
   
   public class ShrinkScene extends PlatformerGameScene
   {
      
      public var shrink:ShrinkEvents = new ShrinkEvents();
      
      public var useableItems:Dictionary;
      
      public var carGroup:CarGroup;
      
      public var grapeGroup:GrapeGroup;
      
      public var carryGroup:CarryGroup;
      
      public function ShrinkScene()
      {
         super();
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         carryGroup = addChildGroup(new CarryGroup()) as CarryGroup;
         setUpUseData();
         setUpCar();
         setUpGrape();
         super.loaded();
      }
      
      public function setUpGrape() : void
      {
         grapeGroup = addChildGroup(new GrapeGroup(_hitContainer,this)) as GrapeGroup;
      }
      
      public function setUpCar() : void
      {
         carGroup = addChildGroup(new CarGroup(_hitContainer,this)) as CarGroup;
      }
      
      public function onEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var data:UseItemData = useableItems[event];
         if(data != null)
         {
            data.useItem(this);
         }
      }
      
      public function setUpUseData() : void
      {
         shellApi.eventTriggered.add(onEventTriggered);
         useableItems = new Dictionary();
         useableItems["thumb_drive"] = new UseItemData(useThumbDrive,false,"no_point_" + "thumb_drive");
         useableItems["torn_page"] = new UseItemData(useTornPage,false,"no_point_" + "torn_page");
         useableItems["blank_paper"] = new UseItemData(useBlankPaper,false,"no_point_" + "blank_paper");
         useableItems["diary_key"] = new UseItemData(useDiaryKey,false,"no_point_" + "diary_key");
         var useData:UseItemData = new UseItemData(useScrewDriver,false,"no_point_" + "screw_driver","car_has_battery","no_point_" + "screw_driver",false,"car",500);
         useData.minTargetDelta.y = 100;
         useableItems["screw_driver"] = useData;
         useData = new UseItemData(useBattery,false,"no_point_" + "battery",null,null,true,"car",300);
         useData.minTargetDelta.y = 100;
         useableItems["battery"] = useData;
      }
      
      public function useTornPage() : void
      {
      }
      
      public function useThumbDrive() : void
      {
      }
      
      public function useBlankPaper() : void
      {
      }
      
      public function useDiaryKey() : void
      {
      }
      
      public function useScrewDriver() : void
      {
         TweenUtils.entityTo(getEntityById("car_hatch"),Spatial,1,{"rotation":15});
      }
      
      public function useBattery() : void
      {
         Display(getEntityById("car_battery").get(Display)).visible = true;
         shellApi.removeItem("battery");
         shellApi.triggerEvent("place_battery");
         shellApi.completeEvent("car_has_battery");
         TweenUtils.entityTo(getEntityById("car_hatch"),Spatial,1,{"rotation":0});
      }
   }
}

