package game.scene.template.ads
{
   import ash.core.Entity;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import engine.group.Scene;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.adparts.creators.AdVideoCreator;
   import game.adparts.parts.AdVideo;
   import game.adparts.systems.AdVideoSystem;
   import game.utils.AdUtils;
   
   public class AdVideoGroup extends DisplayGroup
   {
      
      private var _adVideoCreator:AdVideoCreator;
      
      private var _group:Group;
      
      public var adVideoArray:Vector.<Entity> = new Vector.<Entity>(0);
      
      public function AdVideoGroup(container:DisplayObjectContainer = null)
      {
         super(container);
         this.id = "AdVideoGroup";
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
      }
      
      override public function destroy() : void
      {
         super.groupContainer = null;
         super.destroy();
         _adVideoCreator = null;
         adVideoArray = null;
      }
      
      public function setupAdScene(group:Scene, hitContainer:DisplayObjectContainer, adData:Object, hotSpotsData:Object, trackingData:Object) : void
      {
         var vData:Object = null;
         var vVideoData:Object = null;
         var vAdVideo:Entity = null;
         _group = group;
         this.groupPrefix = group.groupPrefix;
         this.container = group.container;
         this.groupContainer = hitContainer;
         var vHasVideo:Boolean = false;
         for(var vID:String in hotSpotsData)
         {
            vData = hotSpotsData[vID];
            if(vData.type == "video")
            {
               if(hitContainer[vID] != null)
               {
                  if(!vHasVideo)
                  {
                     group.addChildGroup(this);
                     group.addSystem(new AdVideoSystem(),114);
                     vHasVideo = true;
                  }
                  if(_adVideoCreator == null)
                  {
                     _adVideoCreator = new AdVideoCreator();
                  }
                  vVideoData = {};
                  vVideoData.campaign_name = adData.campaign_name;
                  vVideoData.width = vData.width;
                  vVideoData.height = vData.height;
                  vVideoData.showLikeButton = vData.showLikeButton;
                  vVideoData.endScreensText = vData.endScreensText;
                  if(trackingData[vID])
                  {
                     vVideoData.choice = trackingData[vID].choice;
                     vVideoData.subchoice = trackingData[vID].subchoice;
                  }
                  if(vData.play)
                  {
                     vVideoData.videoFile = AdUtils.getCampaignValue(adData,vData.play);
                  }
                  if(vData.openUrlOnClick)
                  {
                     vVideoData.clickURL = AdUtils.getCampaignValue(adData,vData.openUrlOnClick);
                  }
                  if(vData.impressionOnClick)
                  {
                     vVideoData.impressionURL = AdUtils.getCampaignValue(adData,vData.impressionOnClick);
                  }
                  vVideoData.giveItemMale = vData.giveItemMale;
                  vVideoData.giveItemFemale = vData.giveItemFemale;
                  vAdVideo = _adVideoCreator.create(group,hitContainer[vID],vVideoData);
                  adVideoArray.push(vAdVideo);
               }
               else
               {
                  trace("Error :: AdVideoGroup :: can\'t find video with id " + vID);
               }
            }
         }
      }
      
      public function setupAutoCardVideo(group:Group, video:MovieClip, container:DisplayObjectContainer, videoData:Object) : Entity
      {
         _group = group;
         this.groupContainer = container;
         group.addChildGroup(this);
         group.addSystem(new AdVideoSystem(),114);
         if(_adVideoCreator == null)
         {
            _adVideoCreator = new AdVideoCreator();
         }
         var vAdVideo:Entity = _adVideoCreator.create(group,video,videoData);
         adVideoArray.push(vAdVideo);
         return vAdVideo;
      }
      
      override public function pause(pauseChildGroups:Boolean = false, waitForUpdateComplete:Boolean = true) : void
      {
         for each(var vVideo:Entity in adVideoArray)
         {
            if(vVideo.get(AdVideo))
            {
               vVideo.get(AdVideo).fnPause();
            }
         }
      }
      
      override public function unpause(unpauseChildGroups:Boolean = false, waitForUpdateComplete:Boolean = true) : void
      {
         for each(var vVideo:Entity in adVideoArray)
         {
            if(vVideo.get(AdVideo))
            {
               vVideo.get(AdVideo).fnUnpause();
            }
         }
      }
      
      public function removeAll() : void
      {
         for each(var vVideo:Entity in adVideoArray)
         {
            _group.removeEntity(vVideo);
         }
         new Vector.<Entity>(0);
      }
      
      public function removeVideo(vEntity:Entity) : void
      {
         var pos:int = adVideoArray.indexOf(vEntity);
         if(pos != -1)
         {
            _group.removeEntity(vEntity);
            adVideoArray.splice(pos,1);
            return;
         }
      }
   }
}

