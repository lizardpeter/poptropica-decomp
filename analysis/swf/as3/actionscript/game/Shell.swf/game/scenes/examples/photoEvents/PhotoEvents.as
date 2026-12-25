package game.scenes.examples.photoEvents
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PhotoGroup;
   import game.scene.template.PlatformerGameScene;
   import game.ui.popup.Popup;
   
   public class PhotoEvents extends PlatformerGameScene
   {
      
      public static const PHOTO_ID_0:String = "test0";
      
      public static const PHOTO_ID_1:String = "test1";
      
      public static const PHOTO_ID_2:String = "test2";
      
      public static const DO_PHOTO:String = "doPhoto";
      
      public static const NPC_PHOTO:String = "npc_photo";
      
      public function PhotoEvents()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         groupPrefix = "scenes/examples/photoEvents/";
         super.init(container);
      }
      
      override public function load() : void
      {
         shellApi.removeEvent("hasItem_crowbar");
         shellApi.removeEvent("gotItem_crowbar");
         shellApi.removePhoto("test0");
         shellApi.removePhoto("test1");
         shellApi.removePhoto("test2");
         super.load();
      }
      
      override public function loaded() : void
      {
         shellApi.eventTriggered.add(handleEventTriggered);
         super.loaded();
      }
      
      private function handleEventTriggered(eventName:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var _loc5_:String = eventName;
         if("doPhoto" !== _loc5_)
         {
            trace("did not handle",eventName);
         }
         else
         {
            demoPhotoEvent();
         }
      }
      
      private function demoPhotoEvent() : void
      {
         shellApi.takePhotoByEvent("npc_photo",doTheNextThing);
      }
      
      private function extraCheck() : void
      {
         var popup:Popup = null;
         var photoGroup:PhotoGroup = getGroupById("photoGroup") as PhotoGroup;
         if(photoGroup && photoGroup.shouldTakePhoto("12650"))
         {
            popup = getGroupById("somePopup") as Popup;
            popup.removed.addOnce(takePhoto);
            popup.close();
         }
         else
         {
            doTheNextThing();
         }
      }
      
      private function takePhoto() : void
      {
         shellApi.takePhoto("12650",doTheNextThing);
      }
      
      private function doTheNextThing() : void
      {
         trace("you might want to load a new scene or something, now that the photo notification is complete");
      }
   }
}

