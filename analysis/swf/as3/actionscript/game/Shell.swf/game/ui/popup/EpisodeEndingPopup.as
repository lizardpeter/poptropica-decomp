package game.ui.popup
{
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import game.data.island.IslandEvents;
   import game.data.scene.DoorData;
   import game.data.scene.DoorParser;
   import game.scenes.map.map.Map;
   import game.ui.elements.DialogPicturePopup;
   
   public class EpisodeEndingPopup extends DialogPicturePopup
   {
      
      protected var _currentIslandXML:XML;
      
      protected var _nextIslandXML:XML;
      
      public const PLAY_NEXT_EPISODE_TEXT:String = "NEXT EPISODE";
      
      public const PLAY_ANOTHER_ISLAND_TEXT:String = "BACK TO MAP";
      
      public const TO_BE_CONTINUED_TEXT:String = "To be continued!";
      
      public function EpisodeEndingPopup(container:DisplayObjectContainer = null)
      {
         super(container,false,true);
         updateText(null,"To be continued!","BACK TO MAP");
      }
      
      override public function loaded() : void
      {
         var _loc1_:IslandEvents = null;
         super.loaded();
         if(this.shellApi.islandEvents.nextEpisodeEvents)
         {
            _loc1_ = new this.shellApi.islandEvents.nextEpisodeEvents();
            if(_loc1_.accessible)
            {
               if(_loc1_.earlyAccess)
               {
                  if(this.shellApi.profileManager.active.isMember)
                  {
                     this.updateText(null,"NEXT EPISODE");
                  }
                  else
                  {
                     this.updateText(null,"To be continued!");
                  }
               }
               else
               {
                  this.updateText(null,"NEXT EPISODE");
               }
            }
            else
            {
               this.updateText(null,"To be continued!");
            }
         }
         else
         {
            this._button2.get(Spatial).x = this.screen.content.width / 2;
            this._button2.get(Display).displayObject.x = this.screen.content.width / 2;
            this.removeEntity(this._button1);
         }
      }
      
      override public function transitionComplete() : void
      {
         var _loc1_:IslandEvents = null;
         if(this._confirmed)
         {
            _loc1_ = new this.shellApi.islandEvents.nextEpisodeEvents();
            if(_loc1_.accessible)
            {
               if(_loc1_.earlyAccess)
               {
                  if(this.shellApi.profileManager.active.isMember)
                  {
                     this.shellApi.loadFile(this.shellApi.dataPrefix + "scenes/" + _loc1_.island + "/island.xml",this.nextIslandXMLLoaded);
                  }
                  else
                  {
                     this.shellApi.loadScene(Map);
                  }
               }
               else
               {
                  this.shellApi.loadFile(this.shellApi.dataPrefix + "scenes/" + _loc1_.island + "/island.xml",this.nextIslandXMLLoaded);
               }
            }
            else
            {
               this.shellApi.loadScene(Map);
            }
         }
         else
         {
            this.shellApi.loadScene(Map);
         }
      }
      
      private function nextIslandXMLLoaded(xml:XML) : void
      {
         var _loc3_:DoorParser = new DoorParser();
         var _loc2_:DoorData = _loc3_.parseDoor(xml.firstScene);
         this.shellApi.loadScene(_loc2_);
      }
   }
}

