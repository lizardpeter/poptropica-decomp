package game.scenes.map.map.groups
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.SpatialAddition;
   import engine.creators.InteractionCreator;
   import engine.creators.ObjectCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.utils.getDefinitionByName;
   import game.components.entity.Sleep;
   import game.components.ui.Book;
   import game.components.ui.Button;
   import game.creators.ui.ButtonCreator;
   import game.managers.ads.AdManager;
   import game.scenes.map.map.swipe.Swipe;
   import game.scenes.map.map.swipe.SwipeSystem;
   import game.systems.timeline.BitmapSequenceSystem;
   import game.systems.ui.BookSystem;
   import game.ui.popup.Popup;
   import game.util.Alignment;
   import game.util.ClassUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.TextUtils;
   
   public class IslandPopup extends Popup
   {
      
      private const MIN_SWIPE_DISTANCE:int = 50;
      
      public var islandXML:XML;
      
      public var autoFlipPage:int = -1;
      
      private var _book:Entity;
      
      private var _arrowLeft:Entity;
      
      private var _arrowRight:Entity;
      
      public function IslandPopup(container:DisplayObjectContainer = null)
      {
         super(container);
         this.id = "IslandPopup";
         this.groupPrefix = "scenes/map/map/";
         this.screenAsset = "islandPopup.swf";
         this.pauseParent = true;
         this.darkenBackground = true;
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         this.load();
      }
      
      override public function destroy() : void
      {
         var islandParts:Array = null;
         var island:String = null;
         if(PlatformUtils.isMobileOS)
         {
            islandParts = String(this.islandXML.islandFolder).split("/");
            island = islandParts[islandParts.length - 2];
            if(islandParts[0] == "limited")
            {
               island = islandParts[islandParts.length - 3];
            }
            super.shellApi.fileManager.stopLoad([island]);
         }
         super.destroy();
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         var entity:Entity = this.loadCloseButton("topRight",40,35);
         entity.add(new Sleep());
         this.addSystem(new SwipeSystem());
         this.addSystem(new BookSystem());
         this.addSystem(new BitmapSequenceSystem());
         this.resizePopup();
         this.setupPages();
         this.shellApi.loadFile(this.shellApi.assetPrefix + this.islandXML.islandFolder + "icon.swf",this.islandIconLoaded);
      }
      
      private function resizePopup() : void
      {
         var clip:MovieClip = null;
         var width:Number = this.shellApi.viewportWidth;
         var height:Number = this.shellApi.viewportHeight;
         clip = this.screen["header"];
         clip.width = width;
         clip = this.screen["pageContainer"];
         clip.x = width * 0.5 - 418;
         clip.y *= height / 640;
         clip = this.screen["fadeLeft"];
         clip.x = 0;
         clip.y = height * 0.5;
         clip = this.screen["fadeRight"];
         clip.x = width;
         clip.y = height * 0.5;
         clip = this.screen["arrowLeft"];
         clip.x = 15;
         clip.y *= height / 640;
         clip = this.screen["arrowRight"];
         clip.x = width - 15;
         clip.y *= height / 640;
         clip = this.screen["background"];
         clip.width = width;
         clip.height = height;
      }
      
      private function islandIconLoaded(clip:MovieClip) : void
      {
         if(clip)
         {
            clip.width = 45;
            clip.height = 45;
            this.screen["iconContainer"].addChild(clip);
         }
      }
      
      private function setupPages() : void
      {
         var arr:Array = null;
         var campaignName:String = null;
         var i:int = 0;
         var pageXML:XML = null;
         var pageClass:Class = null;
         var page:IslandPopupPage = null;
         var islandName:TextField = TextUtils.refreshText(this.screen["island"]);
         islandName.text = this.islandXML.name;
         var islandFolder:String = this.islandXML.islandFolder;
         var pagesXML:XMLList = this.islandXML.pages.children();
         var numPages:int = pagesXML.length();
         if(islandFolder.indexOf("limited") != -1)
         {
            arr = islandFolder.split("/");
            campaignName = arr[1];
            AdManager(super.shellApi.adManager).track(campaignName,"MapPopupImpression","Slide 1");
         }
         this.setupPageButtons(numPages);
         for(i = numPages - 1; i >= 0; )
         {
            pageXML = pagesXML[i];
            pageClass = ClassUtils.getClassByName(pageXML.attribute("class"));
            if(pageClass)
            {
               page = new pageClass(this.screen["pageContainer"]);
               page.page = i + 1;
               page.islandFolder = this.islandXML.islandFolder;
               ObjectCreator.parsePropertiesXML(pageXML,page);
               this.addChildGroup(page);
            }
            else
            {
               trace("IslandPopup ::",pageXML.attribute("class"),"is an invalid Class definition. Not creating the page.");
            }
            i--;
         }
      }
      
      private function setupPageButtons(numPages:int) : void
      {
         var index:int = 0;
         for(index = 0; index < numPages; )
         {
            this.shellApi.loadFile(this.shellApi.assetPrefix + "scenes/map/map/shared/buttonPage.swf",this.onPageButtonLoaded,index,numPages);
            index++;
         }
      }
      
      private function onPageButtonLoaded(clip:MovieClip, page:int, numPages:int) : void
      {
         var index:int = 0;
         this.screen.addChild(clip);
         Alignment.centerAtIndex(clip,"x",this.shellApi.viewportWidth * 0.5,30,page,numPages);
         clip.y = this.shellApi.viewportHeight - 15;
         var entity:Entity = ButtonCreator.createButtonEntity(clip,this,this.onPageButtonClicked,null,null,null,true,true);
         entity.get(Button).value = ++page;
         entity.add(new Id("pageButton" + page));
         for(index = 0; index < numPages; )
         {
            if(!this.getEntityById("pageButton" + (index + 1)))
            {
               return;
            }
            index++;
         }
         this.setupBook(numPages);
      }
      
      private function setupBook(numPages:int) : void
      {
         if(numPages == 1)
         {
            this.screen.removeChild(this.screen["arrowLeft"]);
            this.screen.removeChild(this.screen["arrowRight"]);
            this.invalidateButton(1,true);
            return;
         }
         this._arrowLeft = ButtonCreator.createButtonEntity(this.screen["arrowLeft"],this,this.onPageArrowClicked,null,null,null,true,true);
         this._arrowLeft.get(Button).value = -1;
         this._arrowRight = ButtonCreator.createButtonEntity(this.screen["arrowRight"],this,this.onPageArrowClicked,null,null,null,true,true);
         this._arrowRight.get(Button).value = 1;
         this._book = EntityUtils.createSpatialEntity(this,this.screen["pageContainer"]);
         this._book.add(new Id("swipeEntity"));
         this._book.add(new SpatialAddition());
         var page:int = 1;
         if(this.autoFlipPage > 0 && this.autoFlipPage <= numPages)
         {
            page = this.autoFlipPage;
         }
         var book:Book = new Book(page,numPages,836 + 30,512);
         book.rate = 4;
         book.section = 0;
         this._book.add(book);
         this._arrowLeft.get(Display).visible = book.page == 1 ? false : true;
         this._arrowRight.get(Display).visible = book.page == book.numPages ? false : true;
         InteractionCreator.addToEntity(this._book,["down","up","out"]);
         var swipe:Swipe = new Swipe();
         swipe.stop.add(this.onSwipe);
         this._book.add(swipe);
         this.turnToPage(page);
      }
      
      private function onPageButtonClicked(pageButton:Entity) : void
      {
         this.turnToPage(pageButton.get(Button).value);
      }
      
      private function turnToPage(page:int) : void
      {
         if(!this._book)
         {
            return;
         }
         var book:Book = this._book.get(Book);
         this.invalidateButton(book.page,false);
         book.page = page;
         this.invalidateButton(book.page,true);
         this._arrowLeft.get(Display).visible = book.page == 1 ? false : true;
         this._arrowRight.get(Display).visible = book.page == book.numPages ? false : true;
      }
      
      private function onPageArrowClicked(entity:Entity) : void
      {
         this.turnPage(entity.get(Button).value);
      }
      
      private function turnPage(direction:int) : void
      {
         var book:Book = this._book.get(Book);
         switch(direction - -1)
         {
            case 0:
               if(book.page - 1 >= 1)
               {
                  this.invalidateButton(book.page,false);
                  this.invalidateButton(book.page - 1,true);
                  book.page--;
               }
               break;
            case 2:
               if(book.page + 1 <= book.numPages)
               {
                  this.invalidateButton(book.page,false);
                  this.invalidateButton(book.page + 1,true);
                  book.page++;
               }
         }
         this._arrowLeft.get(Display).visible = book.page == 1 ? false : true;
         this._arrowRight.get(Display).visible = book.page == book.numPages ? false : true;
      }
      
      private function invalidateButton(page:int, isSelected:Boolean) : void
      {
         var button:Button = this.getEntityById("pageButton" + page).get(Button);
         button.isSelected = isSelected;
         button.invalidate = true;
         isSelected ? button.downHandler() : button.outHandler();
      }
      
      private function onSwipe(entity:Entity) : void
      {
         var swipe:Swipe = entity.get(Swipe);
         var book:Book = entity.get(Book);
         var distanceX:Number = swipe.stopX - swipe.startX;
         if(Math.abs(distanceX) < 50)
         {
            return;
         }
         this.turnPage(distanceX < 0 ? 1 : -1);
         var island:String = this.islandXML.islandFolder;
         if(island.indexOf("limited") != -1)
         {
            super.shellApi.adManager.track(island,"SwipeOnMapPopup");
         }
      }
   }
}

