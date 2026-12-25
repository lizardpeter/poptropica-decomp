package game.scenes.deepDive3.shared.popups
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.scenes.deepDive3.laboratory.Laboratory;
   import game.scenes.deepDive3.livingQuarters.LivingQuarters;
   import game.scenes.deepDive3.mainDeck.MainDeck;
   import game.ui.popup.Popup;
   import game.util.BitmapUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.TweenUtils;
   
   public class TeleImagesPopup extends Popup
   {
      
      private const TOTAL_IMAGES:int = 6;
      
      private const IMAGE_DURATION:Number = 4.5;
      
      private const FADE_DURATION:Number = 0.5;
      
      private var _imageIndexStart:int = 0;
      
      private var _imageLayer1:Entity;
      
      private var _imageLayer2:Entity;
      
      private var _filterTexture:Entity;
      
      private var _fadeIn:Boolean;
      
      private var _step:int = 0;
      
      public function TeleImagesPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         this.pauseParent = true;
         this.autoOpen = true;
         this.groupPrefix = "scenes/deepDive3/shared/popups/";
         this.screenAsset = "teleImagesPopup.swf";
         if(super.shellApi.currentScene is Laboratory)
         {
            _imageIndexStart = 0;
         }
         else if(super.shellApi.currentScene is MainDeck)
         {
            _imageIndexStart = 2;
         }
         else if(super.shellApi.currentScene is LivingQuarters)
         {
            _imageIndexStart = 4;
         }
         this.load();
      }
      
      override public function loaded() : void
      {
         super.preparePopup();
         setupContent();
         super.groupReady();
         _step = 0;
         _fadeIn = true;
         EntityUtils.visible(_imageLayer1,true);
         if(_imageLayer2)
         {
            EntityUtils.visible(_imageLayer1,true);
         }
         fade();
      }
      
      private function setupContent() : void
      {
         var filterClip:Sprite = null;
         var content:MovieClip = this.screen.content;
         var clip:MovieClip = content["content"] as MovieClip;
         trimImages(clip);
         BitmapUtils.convertContainer(clip,PerformanceUtils.defaultBitmapQuality);
         _imageLayer1 = EntityUtils.createSpatialEntity(this,clip);
         EntityUtils.visible(_imageLayer1,false,true);
         if(PerformanceUtils.qualityLevel >= 100)
         {
            clip = content["content2"] as MovieClip;
            trimImages(clip);
            BitmapUtils.convertContainer(clip,PerformanceUtils.defaultBitmapQuality);
            _imageLayer2 = EntityUtils.createSpatialEntity(this,clip);
            EntityUtils.visible(_imageLayer2,false,true);
            filterClip = content["texture"] as MovieClip;
            clip.mask = filterClip;
            _filterTexture = EntityUtils.createDisplayEntity(this,filterClip);
         }
         else
         {
            content.removeChild(content["content2"]);
            content.removeChild(content["texture"]);
         }
      }
      
      private function trimImages(imageContainer:MovieClip) : void
      {
         var clip:Sprite = imageContainer.getChildAt(_imageIndexStart) as Sprite;
         clip.visible = false;
         DisplayUtils.moveToTop(clip);
         clip = imageContainer.getChildAt(_imageIndexStart) as Sprite;
         DisplayUtils.moveToTop(clip);
         while(imageContainer.numChildren > 2)
         {
            imageContainer.removeChildAt(0);
         }
      }
      
      private function fade() : void
      {
         var completeFunction:Function = null;
         if(_fadeIn)
         {
            _fadeIn = false;
            _step++;
            EntityUtils.getDisplay(_imageLayer1).alpha = 0;
            TweenUtils.entityTo(_imageLayer1,Display,0.5,{"alpha":0.8});
            if(_imageLayer2)
            {
               EntityUtils.getDisplay(_imageLayer2).alpha = 0;
               TweenUtils.entityTo(_imageLayer2,Display,0.5,{"alpha":0.8});
            }
            SceneUtil.delay(this,4.5 + 0.5,fade);
         }
         else
         {
            _fadeIn = true;
            completeFunction = _step < 2 ? nextImage : super.close;
            TweenUtils.entityTo(_imageLayer1,Display,0.5,{
               "alpha":0,
               "onComplete":completeFunction
            });
            if(_imageLayer2)
            {
               TweenUtils.entityTo(_imageLayer2,Display,0.5,{"alpha":0});
            }
         }
      }
      
      private function nextImage() : void
      {
         EntityUtils.getDisplayObject(_imageLayer1).getChildAt(1).visible = false;
         EntityUtils.getDisplayObject(_imageLayer1).getChildAt(0).visible = true;
         if(_imageLayer2)
         {
            EntityUtils.getDisplayObject(_imageLayer2).getChildAt(1).visible = false;
            EntityUtils.getDisplayObject(_imageLayer2).getChildAt(0).visible = true;
         }
         fade();
      }
   }
}

