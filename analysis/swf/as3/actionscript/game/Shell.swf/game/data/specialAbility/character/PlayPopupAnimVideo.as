package game.data.specialAbility.character
{
   import ash.core.Entity;
   import flash.display.MovieClip;
   import game.adparts.parts.AdVideo;
   import game.components.timeline.Timeline;
   import game.scene.template.ads.AdVideoGroup;
   import game.util.TimelineUtils;
   
   public class PlayPopupAnimVideo extends PlayPopupAnim
   {
      
      public var _videoPath:String;
      
      public var _videoWidth:Number = 960;
      
      public var _videoHeight:Number = 640;
      
      private var _videoGroup:AdVideoGroup;
      
      private var _videoEntity:Entity;
      
      public function PlayPopupAnimVideo()
      {
         super();
      }
      
      override protected function loadPopupComplete(clip:MovieClip) : void
      {
         super.loadPopupComplete(clip);
         _videoGroup = AdVideoGroup(super.shellApi.sceneManager.currentScene.groupManager.getGroupById("AdVideoGroup"));
         if(_videoGroup == null)
         {
            _videoGroup = new AdVideoGroup();
         }
         var videoData:Object = {};
         videoData.width = _videoWidth;
         videoData.height = _videoHeight;
         videoData.videoFile = _videoPath;
         _videoEntity = _videoGroup.setupAutoCardVideo(this,_popupClip.content.popupVideo,_popupClip.content,videoData);
         TimelineUtils.onLabel(_timeline,"startVideo",_videoEntity.get(AdVideo).fnClick);
      }
      
      public function doneVideo() : void
      {
         _timeline.get(Timeline).play();
         _videoEntity.get(AdVideo).fnDispose();
         _videoGroup.removeEntity(_videoEntity);
      }
   }
}

