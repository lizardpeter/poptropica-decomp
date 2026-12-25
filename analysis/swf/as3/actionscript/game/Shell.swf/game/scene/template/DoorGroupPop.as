package game.scene.template
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import com.poptropica.AppConfig;
   import engine.components.Spatial;
   import engine.group.Scene;
   import game.data.scene.DoorData;
   import game.managers.ads.AdManager;
   import game.nodes.scene.DoorNode;
   import game.systems.scene.DoorSystemPop;
   import game.systems.scene.browser.DoorSystemBrowser;
   import game.util.PlatformUtils;
   import game.util.ProxyUtils;
   
   public class DoorGroupPop extends DoorGroup
   {
      
      public function DoorGroupPop()
      {
         super();
      }
      
      override protected function addSystems(scene:Scene) : void
      {
         if(PlatformUtils.inBrowser)
         {
            scene.addSystem(new DoorSystemBrowser(),114);
         }
         else
         {
            scene.addSystem(new DoorSystemPop(),114);
         }
      }
      
      override public function removeConnectingSceneDoors() : void
      {
         var node:DoorNode = null;
         var doorData:DoorData = null;
         var connectingDoorData:DoorData = null;
         var deadEndDoor:Entity = null;
         var skipScene:Boolean = false;
         var adType:String = null;
         var nodes:NodeList = systemManager.getNodeList(DoorNode);
         var hasBillboard:Boolean = false;
         var hasMainStreetBillboard:Boolean = false;
         var hasMainStreetAd:Boolean = false;
         var adManager:AdManager = super.shellApi.adManager as AdManager;
         if(AppConfig.adsActive)
         {
            if(!adManager.isInterior)
            {
               hasBillboard = adManager.hasBillboard();
               hasMainStreetBillboard = adManager.hasMainStreetBillboard();
               hasMainStreetAd = adManager.hasMainStreetAd();
               trace("DoorGroupPop :: check connecting doors: hasBillboard: " + hasBillboard + ", hasMainStreetBillboard: " + hasMainStreetBillboard + ", hasMainStreetAd: " + hasMainStreetAd);
               deadEndDoor = super.shellApi.sceneManager.currentScene.getEntityById("doorDeadEnd");
               if(!hasBillboard && deadEndDoor)
               {
                  trace("DoorGroupPop :: remove dead end billboard door");
                  deadEndDoor.get(Spatial).y = deadEndDoor.get(Spatial).y + 10000;
               }
            }
         }
         node = nodes.head;
         while(node)
         {
            doorData = node.hit.data;
            if(doorData.connectingSceneDoors)
            {
               for each(connectingDoorData in doorData.connectingSceneDoors)
               {
                  if(connectingDoorData.destinationScene != ProxyUtils.convertSceneToStorageFormat(super.parent))
                  {
                     skipScene = true;
                     if(AppConfig.adsActive)
                     {
                        if(adManager.forceMainStreetAdInBillboardScene)
                        {
                           trace("DoorGroupPop :: force main street ad on billboard");
                           if(hasMainStreetAd)
                           {
                              skipScene = false;
                           }
                        }
                        else if(doorData.destinationScene.indexOf(".AdMixed") != -1)
                        {
                           if(hasMainStreetAd || hasMainStreetBillboard)
                           {
                              skipScene = false;
                           }
                        }
                        else if(doorData.destinationScene.indexOf(".Ad") != -1)
                        {
                           if(hasBillboard)
                           {
                              skipScene = false;
                           }
                        }
                     }
                     if(skipScene)
                     {
                        trace("DoorGroupPop :: Skip Ad Scene: " + doorData.destinationScene);
                        if(doorData.destinationScene.indexOf(".AdMixed") != -1)
                        {
                           if(AppConfig.mobile)
                           {
                              adType = "Mobile Main Street";
                           }
                           else
                           {
                              adType = "Main Street";
                           }
                        }
                        else if(AppConfig.mobile)
                        {
                           adType = "Mobile Billboard";
                        }
                        else
                        {
                           adType = "Billboard";
                        }
                        doorData.skipAdType = adType + " Swappable";
                        doorData.destinationSceneOld = doorData.destinationScene;
                        doorData.destinationSceneXOld = doorData.destinationSceneX;
                        doorData.destinationSceneYOld = doorData.destinationSceneY;
                        doorData.destinationSceneDirectionOld = doorData.destinationSceneDirection;
                        doorData.destinationScene = connectingDoorData.destinationScene;
                        doorData.destinationSceneX = connectingDoorData.destinationSceneX;
                        doorData.destinationSceneY = connectingDoorData.destinationSceneY;
                        doorData.destinationSceneDirection = connectingDoorData.destinationSceneDirection;
                     }
                  }
               }
            }
            node = node.next;
         }
      }
   }
}

