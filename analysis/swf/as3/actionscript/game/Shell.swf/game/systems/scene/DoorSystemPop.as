package game.systems.scene
{
   import ash.core.Entity;
   import game.components.hit.Door;
   import game.managers.ads.AdManager;
   
   public class DoorSystemPop extends DoorSystem
   {
      
      public function DoorSystemPop()
      {
         super();
      }
      
      override protected function doorReached(openingEntity:Entity, doorEntity:Entity) : void
      {
         var door:Door = doorEntity.get(Door);
         door.open = true;
         if(_shellApi.adManager)
         {
            if(door.data.adDoor)
            {
               AdManager(_shellApi.adManager).doorReached(openingEntity,doorEntity);
            }
            if(door.data.skipAdType)
            {
               AdManager(_shellApi.adManager).track("AdInventory","AdSpotPresented",door.data.skipAdType);
               if(door.data.skipAdType.indexOf("Main Street") != -1)
               {
                  AdManager(_shellApi.adManager).track("AdInventory","AdSpotPresented","Wrapper On Main");
               }
            }
         }
      }
   }
}

