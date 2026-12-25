package game.comicViewer.components
{
   import ash.core.Component;
   import engine.group.DisplayGroup;
   import flash.display.DisplayObject;
   import flash.utils.Dictionary;
   import game.util.DataUtils;
   import org.osflash.signals.Signal;
   
   public class ComicData extends Component
   {
      
      public var comicId:String;
      
      public var title:String;
      
      public var iconAsset:String;
      
      public var headerAsset:String;
      
      public var headerUrl:String;
      
      public var bgPath:String;
      
      public var frameAsset:String;
      
      private var pageCount:uint;
      
      public var pagePaths:Vector.<String> = new Vector.<String>();
      
      public var comicPage:int = 0;
      
      private var comicXml:XMLList;
      
      private var pagePath:String;
      
      private var pageName:String;
      
      private var _group:DisplayGroup;
      
      public var bufferReady:Boolean = false;
      
      public var bufferLoaded:Signal = new Signal();
      
      private var pageBuffer:Dictionary = new Dictionary();
      
      private var bufferAges:Array = [];
      
      private const bufferSizeLimit:int = 3;
      
      public function ComicData(group:DisplayGroup, xml:XML = null)
      {
         super();
         this._group = group;
         if(xml)
         {
            parseXML(xml);
         }
      }
      
      public function parseXML(xml:XML) : void
      {
         var name:String = null;
         var i:int = 0;
         comicId = xml.attribute("id");
         title = DataUtils.getString(xml.title);
         iconAsset = DataUtils.getString(xml.folderPath) + "/" + DataUtils.getString(xml.pageId) + "_Icon.jpg";
         headerAsset = DataUtils.getString(xml.headerPath);
         headerUrl = DataUtils.getString(xml.headerUrl);
         pageCount = DataUtils.getUint(xml.pageCount);
         pagePath = DataUtils.getString(xml.folderPath);
         pageName = DataUtils.getString(xml.pageId);
         pageCount = DataUtils.getUint(xml.pageCount);
         bgPath = DataUtils.getString(xml.bgPath);
         pagePaths = new Vector.<String>();
         for(i = 0; i < pageCount; )
         {
            name = pagePath + pageName + (i + 1) + DataUtils.getString(xml.ext);
            pagePaths.push(name);
            i++;
         }
         loadPageBuffer(_group);
      }
      
      public function loadPageBuffer(group:DisplayGroup = null) : void
      {
         for each(var key:int in pageBuffer)
         {
            if(pageBuffer[key])
            {
               if(pageBuffer[key].parent)
               {
                  pageBuffer[key].parent.removeChild(pageBuffer[key]);
               }
               removeFromBuffer(key);
            }
         }
         pageBuffer = new Dictionary();
         if(!this._group != group)
         {
            this._group = group;
         }
         if(comicPage <= 0)
         {
            comicPage = 0;
            _group.loadFiles(toArray(pagePaths.slice(comicPage,comicPage + 2)),false,true,firstPageLoaded);
         }
         else if(comicPage >= pagePaths.length - 1)
         {
            comicPage = pagePaths.length - 1;
            _group.loadFiles(toArray(pagePaths.slice(comicPage - 1,comicPage + 1)),false,true,lastPageLoaded);
         }
         else
         {
            _group.loadFiles(toArray(pagePaths.slice(comicPage - 1,comicPage + 2)),false,true,centerPageLoaded);
         }
      }
      
      private function toArray(vector:Vector.<String>) : Array
      {
         var i:int = 0;
         var array:Array = [];
         for(i = 0; i < vector.length; )
         {
            array.push(vector[i]);
            i++;
         }
         return array;
      }
      
      private function firstPageLoaded() : void
      {
         var asset:DisplayObject = null;
         asset = _group.getAsset(pagePaths[comicPage],true);
         addToBuffer(comicPage,asset);
         asset = _group.getAsset(pagePaths[comicPage + 1],true);
         addToBuffer(comicPage + 1,asset);
         bufferReady = true;
         bufferLoaded.dispatch();
      }
      
      private function centerPageLoaded(assetPath:String) : void
      {
         var asset:DisplayObject = null;
         asset = _group.getAsset(pagePaths[comicPage - 1],true);
         addToBuffer(comicPage - 1,asset);
         asset = _group.getAsset(pagePaths[comicPage],true);
         addToBuffer(comicPage,asset);
         asset = _group.getAsset(pagePaths[comicPage + 1],true);
         addToBuffer(comicPage + 1,asset);
         bufferReady = true;
         bufferLoaded.dispatch();
      }
      
      private function lastPageLoaded(assetPath:String) : void
      {
         var asset:DisplayObject = null;
         asset = _group.getAsset(pagePaths[comicPage - 1],true);
         addToBuffer(comicPage - 1,asset);
         asset = _group.getAsset(pagePaths[comicPage],true);
         addToBuffer(comicPage,asset);
         bufferReady = true;
         bufferLoaded.dispatch();
      }
      
      public function getBufferedPage(callBack:Function = null) : DisplayObject
      {
         var asset:DisplayObject = null;
         limitBuffer(3);
         asset = pageBuffer[comicPage];
         if(!asset)
         {
            _group.loadFile(pagePaths[comicPage],bufferedPageLoaded,callBack,comicPage);
            loadNext(comicPage);
         }
         else
         {
            if(Boolean(callBack))
            {
               callBack(asset);
            }
            loadNext(comicPage);
         }
         return asset;
      }
      
      private function loadNext(page:int) : void
      {
         if(page < pagePaths.length - 1 && !pageBuffer[comicPage + 1])
         {
            _group.loadFile(pagePaths[comicPage + 1],bufferedPageLoaded,null,comicPage + 1);
         }
         if(page > 0 && !pageBuffer[comicPage - 1])
         {
            _group.loadFile(pagePaths[comicPage - 1],bufferedPageLoaded,null,comicPage - 1);
         }
      }
      
      private function bufferedPageLoaded(asset:DisplayObject, callBack:Function = null, page:int = 0) : void
      {
         addToBuffer(page,asset);
         if(Boolean(callBack))
         {
            callBack(asset);
         }
      }
      
      private function limitBuffer(buffLimit:int) : void
      {
         var deadKey:int = 0;
         while(bufferAges.length > buffLimit)
         {
            deadKey = bufferAges.shift();
            if(deadKey)
            {
               removeFromBuffer(deadKey);
            }
         }
      }
      
      private function addToBuffer(key:int, value:DisplayObject) : void
      {
         pageBuffer[key] = value;
         bufferAges.length++;
         bufferAges.push(key);
      }
      
      private function removeFromBuffer(key:int) : void
      {
         if(pageBuffer[key])
         {
            if(pageBuffer[key].parent)
            {
               pageBuffer[key].parent.removeChild(pageBuffer[key]);
            }
            delete pageBuffer[key];
            bufferAges.splice(bufferAges.indexOf(key),1);
         }
      }
      
      override public function destroy() : void
      {
         for each(var key:int in pageBuffer)
         {
            if(pageBuffer[key])
            {
               if(pageBuffer[key].parent)
               {
                  pageBuffer[key].parent.removeChild(pageBuffer[key]);
               }
               removeFromBuffer(key);
            }
         }
         pageBuffer = null;
         bufferAges.splice(0,bufferAges.length);
         bufferAges = null;
         pagePaths.splice(0,pagePaths.length);
         pagePaths = null;
         super.destroy();
      }
   }
}

