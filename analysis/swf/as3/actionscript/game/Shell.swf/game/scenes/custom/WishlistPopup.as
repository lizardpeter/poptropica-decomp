package game.scenes.custom
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.external.ExternalInterface;
   import flash.geom.Rectangle;
   import flash.net.SharedObject;
   import flash.printing.PrintJob;
   import flash.printing.PrintJobOptions;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.data.ParamData;
   import game.managers.ads.AdManager;
   import game.ui.elements.ConfirmationDialogBox;
   import game.ui.popup.Popup;
   import game.util.ColorUtil;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.utils.AdUtils;
   
   public class WishlistPopup extends Popup
   {
      
      private var _useLSO:Boolean = _trackToggleButtons = false;
      
      private var _wishlistLSO:SharedObject;
      
      private var _trackToggleButtons:Boolean;
      
      private var _sponsorURL:String;
      
      private var _wishlist:MovieClip;
      
      public function WishlistPopup()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = true;
         super.groupPrefix = "limited/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array(super.data.swfPath));
      }
      
      override public function loaded() : void
      {
         var targetProportions:Number = NaN;
         var destProportions:Number = NaN;
         var scale:Number = NaN;
         var shape:Shape = null;
         var urlParam:ParamData = null;
         var j:int = 0;
         var button:MovieClip = null;
         var requestFlush:Boolean = false;
         var buttonNumber:int = 0;
         var id:String = null;
         var clip:MovieClip = null;
         var checked:Boolean = false;
         _wishlist = super.screen = super.getAsset(super.data.swfPath,true) as MovieClip;
         if(_wishlist == null)
         {
            trace("Can\'t find popup: " + super.data.swfPath);
         }
         else
         {
            targetProportions = super.shellApi.viewportWidth / super.shellApi.viewportHeight;
            destProportions = 1.5;
            if(destProportions >= targetProportions)
            {
               scale = super.shellApi.viewportWidth / 960;
            }
            else
            {
               scale = super.shellApi.viewportHeight / 640;
            }
            _wishlist.x = super.shellApi.viewportWidth / 2 - 960 * scale / 2;
            _wishlist.y = super.shellApi.viewportHeight / 2 - 640 * scale / 2;
            _wishlist.scaleX = _wishlist.scaleY = scale;
            shape = new Shape();
            shape.graphics.beginFill(0);
            shape.graphics.drawRect(-960,-640,3 * 960,3 * 640);
            shape.graphics.drawRect(0,0,960,640);
            shape.graphics.endFill();
            _wishlist.addChild(shape);
            if(ExternalInterface.available)
            {
               ExternalInterface.call("hideWrapper");
            }
            if(_wishlist["closeButton"] != null)
            {
               _wishlist.closeButton = null;
            }
            setupButton(_wishlist.btnClose,closePopup,null);
            for(j = 0; j < super.campaignData.clickUrls.length; )
            {
               urlParam = super.campaignData.clickUrls.getParamByIndex(j);
               if(_wishlist[urlParam.id] != null)
               {
                  button = _wishlist[urlParam.id];
                  setupButton(button,Command.create(visitSponsorSite,String(urlParam.value)),null);
               }
               j++;
            }
            if(super.data.saveToggleButtons == null || super.data.saveToggleButtons == true)
            {
               _useLSO = true;
            }
            if(_useLSO)
            {
               _wishlistLSO = SharedObject.getLocal(super.campaignData.campaignId,"/");
               _wishlistLSO.objectEncoding = 0;
            }
            if(super.data.trackToggleButtons == null || super.data.trackToggleButtons == true)
            {
               _trackToggleButtons = true;
            }
            setupButton(_wishlist.btnPrint,printWishlist,null);
            requestFlush = false;
            buttonNumber = 1;
            if(AppConfig.mobile)
            {
               _wishlist = _wishlist.content;
            }
            while(true)
            {
               id = "btnSelector" + buttonNumber;
               clip = _wishlist[id];
               if(!clip)
               {
                  break;
               }
               checked = false;
               if(_useLSO)
               {
                  if(_wishlistLSO.data[id] == undefined)
                  {
                     _wishlistLSO.data[id] = false;
                     requestFlush = true;
                  }
                  if(_wishlistLSO.data[id])
                  {
                     checked = true;
                  }
               }
               setupButton(_wishlist[id],toggleButton,id,checked);
               buttonNumber++;
            }
            if(requestFlush)
            {
               _wishlistLSO.flush();
            }
         }
         SceneUtil.lockInput(super.parent,false);
         super.loaded();
      }
      
      private function toggleButton(button:Entity) : void
      {
         var timeline:Timeline = button.get(Timeline);
         if(timeline.currentIndex == 0)
         {
            timeline.gotoAndStop(1);
         }
         else
         {
            timeline.gotoAndStop(0);
         }
         if(_useLSO)
         {
            saveTogglesToLSO();
         }
      }
      
      private function printWishlist(button:Entity) : void
      {
         var scene:Scene = null;
         var clipRect:Rectangle = null;
         var buttonNumber:int = 0;
         var id:String = null;
         var buttonEntity:Entity = null;
         var timeline:Timeline = null;
         var printJob:PrintJob = null;
         var started:Boolean = false;
         var printableSprite:Sprite = null;
         var xMin:Number = NaN;
         var xMax:Number = NaN;
         var yMin:Number = NaN;
         var yMax:Number = NaN;
         var printRect:Rectangle = null;
         var options:PrintJobOptions = null;
         var pageAdded:Boolean = false;
         trace("WishlistPopup: click print");
         if(_useLSO)
         {
            saveTogglesToLSO();
         }
         if(AppConfig.mobile)
         {
            super.parent.unpause();
            scene = super.shellApi.sceneManager.currentScene;
            SceneUtil.lockInput(scene,true);
            button.get(Display).visible = false;
            ColorUtil.tint(super.shellApi.screenManager.container,0,50);
            clipRect = new Rectangle(0,0,960,640);
            super.shellApi.saveMovieClipToCameraRoll(_wishlist,clipRect,onSaveSuccess,onSaveFailure);
         }
         else
         {
            if(_wishlist.printableList == null)
            {
               return;
            }
            buttonNumber = 1;
            while(true)
            {
               id = "btnSelector" + buttonNumber;
               buttonEntity = super.getEntityById(id);
               if(!buttonEntity)
               {
                  break;
               }
               timeline = buttonEntity.get(Timeline);
               if(timeline)
               {
                  _wishlist.printableList[id].gotoAndStop(timeline.currentIndex + 1);
               }
               buttonNumber++;
            }
            printJob = new PrintJob();
            started = false;
            try
            {
               printJob.start();
               started = true;
            }
            catch(e:Error)
            {
               trace("WishlistPoup: can\'t start printjob");
            }
            if(started)
            {
               printableSprite = Sprite(_wishlist.printableList);
               xMin = 0;
               xMax = printJob.pageWidth;
               yMin = 0;
               yMax = printJob.pageHeight;
               printRect = new Rectangle(xMin,yMin,xMax - xMin,yMax - yMin);
               options = new PrintJobOptions(false);
               pageAdded = false;
               try
               {
                  printJob.addPage(printableSprite,printRect,options);
                  pageAdded = true;
               }
               catch(e:Error)
               {
                  trace("WishlistPoup: can\'t add page to PrintJob");
               }
               if(pageAdded)
               {
                  printJob.send();
                  super.shellApi.adManager.track(super.campaignData.campaignId,"PrintedWishList");
                  buttonNumber = 1;
                  while(true)
                  {
                     id = "btnSelector" + buttonNumber;
                     buttonEntity = super.getEntityById(id);
                     if(!buttonEntity)
                     {
                        break;
                     }
                     timeline = buttonEntity.get(Timeline);
                     if(timeline)
                     {
                        if(_trackToggleButtons && timeline.currentIndex == 1)
                        {
                           super.shellApi.adManager.track(super.campaignData.campaignId,"WishListOptionSelected","Option " + buttonNumber);
                        }
                     }
                     buttonNumber++;
                  }
               }
            }
         }
      }
      
      private function onSaveSuccess() : void
      {
         onSave("Your wishlist has been added to your camera roll.");
      }
      
      private function onSaveFailure() : void
      {
         onSave("Your wishlist failed to save to your camera roll.");
      }
      
      private function onSave(message:String) : void
      {
         var scene:Scene = super.shellApi.sceneManager.currentScene;
         SceneUtil.lockInput(scene,false);
         closePopup();
         ColorUtil.tint(super.shellApi.screenManager.container,16777215,0);
         var dialogBox:ConfirmationDialogBox = new ConfirmationDialogBox(1,message);
         dialogBox.id = "Wishlist";
         dialogBox = ConfirmationDialogBox(scene.addChildGroup(dialogBox));
         dialogBox.darkenBackground = true;
         dialogBox.pauseParent = false;
         dialogBox.init(Scene(scene).overlayContainer);
      }
      
      private function closePopup(button:Entity = null) : void
      {
         if(_useLSO)
         {
            saveTogglesToLSO();
         }
         if(ExternalInterface.available)
         {
            ExternalInterface.call("unhideWrapper");
         }
         super.close();
      }
      
      private function saveTogglesToLSO() : void
      {
         var id:String = null;
         var buttonEntity:Entity = null;
         var timeline:Timeline = null;
         var buttonNumber:int = 1;
         while(true)
         {
            id = "btnSelector" + buttonNumber;
            buttonEntity = super.getEntityById(id);
            if(!buttonEntity)
            {
               break;
            }
            timeline = buttonEntity.get(Timeline);
            if(timeline)
            {
               if(timeline.currentIndex == 0)
               {
                  _wishlistLSO.data[id] = false;
               }
               else
               {
                  _wishlistLSO.data[id] = true;
               }
            }
            buttonNumber++;
         }
         _wishlistLSO.flush();
      }
      
      private function setupButton(button:MovieClip, action:Function, id:String, checked:Boolean = false) : void
      {
         var buttonEntity:Entity = null;
         if(button.totalFrames == 2)
         {
            buttonEntity = TimelineUtils.convertClip(button,this);
            if(checked)
            {
               buttonEntity.get(Timeline).gotoAndStop(1);
            }
            else
            {
               buttonEntity.get(Timeline).gotoAndStop(0);
            }
         }
         else
         {
            buttonEntity = new Entity();
            super.addEntity(buttonEntity);
         }
         buttonEntity.add(new Spatial(button.x,button.y));
         buttonEntity.add(new Display(button));
         if(id)
         {
            buttonEntity.add(new Id(id));
         }
         ToolTipCreator.addToEntity(buttonEntity);
         var interaction:Interaction = InteractionCreator.addToEntity(buttonEntity,["click"],button);
         interaction.click.add(action);
      }
      
      private function visitSponsorSite(button:Entity, url:String) : void
      {
         _sponsorURL = url;
         if(_sponsorURL)
         {
            AdManager.visitSponsorSite(super.shellApi,super.campaignData.campaignId,triggerSponsorSite);
         }
      }
      
      private function triggerSponsorSite() : void
      {
         super.shellApi.adManager.track(super.campaignData.campaignId,"ClickToSponsor","WishlistPopup");
         AdUtils.openSponsorURL(super.shellApi,_sponsorURL);
      }
   }
}

