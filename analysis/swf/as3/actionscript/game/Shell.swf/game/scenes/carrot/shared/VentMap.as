package game.scenes.carrot.shared
{
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.ui.popup.Popup;
   
   public class VentMap extends Popup
   {
      
      public function VentMap()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = true;
         super.groupPrefix = "scenes/carrot/shared/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array("ventmap.swf"));
      }
      
      override public function loaded() : void
      {
         var playerSpatial:Spatial = null;
         var newX:Number = NaN;
         var newY:Number = NaN;
         super.screen = super.getAsset("ventmap.swf",true) as MovieClip;
         super.screen.content.tfHeader.text = "Vent System Schematic";
         var placeMarker:MovieClip = MovieClip(super.screen.content.placeMarker);
         this.fitToDimensions(this.screen.content);
         loadCloseButton();
         if(super.shellApi.sceneName == "Vent")
         {
            playerSpatial = shellApi.player.get(Spatial);
            trace("[VentMap] playerSpatial.x:" + playerSpatial.x);
            trace("[VentMap] playerSpatial.y:" + playerSpatial.y);
            newX = playerSpatial.x * 0.1485 + 20;
            newY = playerSpatial.y * 0.1485 + 74;
            placeMarker.x = newX;
            placeMarker.y = newY;
         }
         else
         {
            placeMarker.visible = false;
         }
         super.loaded();
      }
   }
}

