package game.data
{
   import engine.ShellApi;
   import engine.group.DisplayGroup;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import game.data.character.ExpressionData;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.character.LookParser;
   import game.data.character.PlayerLook;
   import game.ui.photo.CharacterPoseData;
   import game.util.BitmapUtils;
   import game.util.DataUtils;
   
   public class PhotoBoothData
   {
      
      private static const TEMPLATE_PREFIX:String = "limited/_photobooth/templates/";
      
      public var assets:Array;
      
      public var poses:Array;
      
      public var expressions:Vector.<ExpressionData>;
      
      public var items:Vector.<LookData>;
      
      public var bgs:Vector.<StickerSheet>;
      
      public var stickers:Vector.<StickerSheet>;
      
      public var npcs:Vector.<StickerSheet>;
      
      public var templates:Vector.<StickerSheet>;
      
      public var fonts:Vector.<String>;
      
      public var sizes:Vector.<Number>;
      
      public var colors:Vector.<Number>;
      
      public var templateDatas:Dictionary;
      
      public var startingTemplate:String;
      
      public var theme:*;
      
      public var instructionsColor:Number = 10009020;
      
      public var music:String;
      
      public var headerData:HeaderData;
      
      public var submitPopup:DialogBoxData;
      
      public var promo:HeaderData;
      
      public var adCardEntered:String;
      
      public var adCardSaved:String;
      
      public function PhotoBoothData(xml:XML, shellApi:ShellApi)
      {
         var data:StickerAssetData = null;
         var sheet:StickerSheet = null;
         super();
         assets = [];
         fonts = new Vector.<String>();
         sizes = new Vector.<Number>();
         colors = new Vector.<Number>();
         npcs = new Vector.<StickerSheet>();
         var lookConverter:LookConverter = new LookConverter();
         var playerLook:PlayerLook = shellApi.profileManager.active.look;
         if(playerLook != null)
         {
            data = new StickerAssetData();
            data.id = "player";
            data.index = 0;
            data.tab = "npcs";
            data.pose = 0;
            data.look = lookConverter.lookDataFromPlayerLook(playerLook);
            sheet = new StickerSheet();
            sheet.title = shellApi.profileManager.active.avatarName;
            sheet.stickers.push(data);
            npcs.push(sheet);
         }
         parse(xml);
      }
      
      public function parse(xml:XML) : void
      {
         if(xml == null)
         {
            return;
         }
         theme = 0;
         if(xml.hasOwnProperty("@theme"))
         {
            theme = DataUtils.getNumber(xml.attribute("theme")[0]);
            if(isNaN(theme))
            {
               theme = DataUtils.getString(xml.attribute("theme")[0]);
            }
         }
         if(xml.hasOwnProperty("@instructionsColor"))
         {
            instructionsColor = DataUtils.getNumber(xml.attribute("instructionsColor")[0]);
         }
         if(xml.hasOwnProperty("adCardEntered"))
         {
            adCardEntered = DataUtils.getString(xml.child("adCardEntered")[0]);
            if(adCardEntered.indexOf("item") != 0)
            {
               adCardEntered = "item" + adCardEntered;
            }
         }
         if(xml.hasOwnProperty("adCardSaved"))
         {
            adCardSaved = DataUtils.getString(xml.child("adCardSaved")[0]);
            if(adCardSaved.indexOf("item") != 0)
            {
               adCardSaved = "item" + adCardSaved;
            }
         }
         if(xml.hasOwnProperty("music"))
         {
            music = DataUtils.getString(xml.child("music")[0]);
         }
         if(xml.hasOwnProperty("submitPopup"))
         {
            submitPopup = new DialogBoxData(xml.child("submitPopup")[0]);
         }
         if(xml.hasOwnProperty("startingTemplate"))
         {
            startingTemplate = DataUtils.getString(xml.child("startingTemplate")[0]);
         }
         if(xml.hasOwnProperty("promo"))
         {
            promo = new HeaderData(xml.child("promo")[0]);
         }
         if(xml.hasOwnProperty("header"))
         {
            headerData = new HeaderData(xml.child("header")[0]);
         }
         poses = parseAssetList(xml,"poses",poses);
         var sheets:Array = ["bgs","npcs","stickers","templates"];
         for each(var property:String in sheets)
         {
            this[property] = parseStickerSheet(xml.child(property)[0],property,this[property]);
         }
         var looksXML:XML = xml.child("looks")[0];
         expressions = parseExpressions(looksXML.child("facial"),"look",expressions);
         items = parseLookList(looksXML.child("item"),"look",items);
         var properties:Array = ["fonts","sizes","colors"];
         for each(property in properties)
         {
            if(xml.hasOwnProperty(property))
            {
               parsePropertyList(xml.child(property)[0].child(property.substr(0,property.length - 1)),this[property]);
            }
         }
      }
      
      private function parsePropertyList(xmlList:XMLList, vector:*) : void
      {
         var i:int = 0;
         if(xmlList != null)
         {
            for(i = 0; i < xmlList.length(); )
            {
               vector.push(xmlList[i]);
               i++;
            }
         }
      }
      
      private function parseExpressions(xmlList:XMLList, listName:String, facials:Vector.<ExpressionData>) : Vector.<ExpressionData>
      {
         var i:int = 0;
         if(facials == null)
         {
            facials = new Vector.<ExpressionData>();
         }
         if(xmlList != null)
         {
            for(i = 0; i < xmlList.length(); )
            {
               facials.push(new ExpressionData(xmlList[i].child(listName)[0]));
               i++;
            }
         }
         return facials;
      }
      
      private function parseStickerSheet(xml:XML, tab:String, sheets:Vector.<StickerSheet> = null) : Vector.<StickerSheet>
      {
         var sheet:StickerSheet = null;
         var i:int = 0;
         var assetUrl:String = null;
         if(sheets == null)
         {
            sheets = new Vector.<StickerSheet>();
         }
         if(xml == null)
         {
            return sheets;
         }
         i = 0;
         while(i < xml.children().length())
         {
            sheet = new StickerSheet(xml.children()[i]);
            for each(var sticker:StickerAssetData in sheet.stickers)
            {
               sticker.tab = tab;
               sheets.length;
               if(sticker.asset != null)
               {
                  assets.push(sticker.asset);
               }
               if(tab == "templates")
               {
                  assetUrl = "limited/_photobooth/templates/" + sticker.id;
                  if(assetUrl.indexOf(".xml") == -1)
                  {
                     assetUrl += ".xml";
                  }
                  assets.push(assetUrl);
               }
            }
            sheets.push(sheet);
            i++;
         }
         return sheets;
      }
      
      private function parseLookList(xmlList:XMLList, listName:String, looks:Vector.<LookData> = null) : Vector.<LookData>
      {
         var i:int = 0;
         if(looks == null)
         {
            looks = new Vector.<LookData>();
         }
         if(xmlList != null)
         {
            for(i = 0; i < xmlList.length(); )
            {
               looks.push(LookParser.parseChar(xmlList[i].child(listName)[0]));
               i++;
            }
         }
         return looks;
      }
      
      private function parseAssetList(xml:XML, listName:String, assets:Array = null) : Array
      {
         var i:int = 0;
         if(assets == null)
         {
            assets = [];
         }
         var assetList:XMLList = xml.child(listName)[0].child("asset");
         if(assetList != null)
         {
            for(i = 0; i < assetList.length(); )
            {
               assets.push(assetList[i]);
               i++;
            }
         }
         return assets;
      }
      
      public function setUpAssets(group:DisplayGroup) : void
      {
         templateDatas = new Dictionary();
         var sheets:Array = ["bgs","stickers","templates"];
         for each(var property:String in sheets)
         {
            setUpStickerSheets(group,this[property]);
         }
      }
      
      public function setUpPrelimAssets(group:DisplayGroup) : void
      {
         var i:int = 0;
         if(isNaN(theme))
         {
            theme = group.getAsset(theme,true,true);
            if(theme is Bitmap)
            {
               theme = Bitmap(theme).bitmapData;
            }
            else
            {
               theme = BitmapUtils.createBitmapData(theme);
            }
         }
         setUpAssetList(group,poses);
         for(i = 0; i < poses.length; )
         {
            poses[i] = new CharacterPoseData(poses[i]["pose"],false);
            i++;
         }
         if(headerData != null)
         {
            headerData.asset = group.getAsset(headerData.asset,true,true).getChildAt(0);
         }
         if(promo != null)
         {
            promo.asset = group.getAsset(promo.asset,true,true).getChildAt(0);
         }
      }
      
      private function setUpStickerSheets(group:DisplayGroup, sheets:Vector.<StickerSheet>) : void
      {
         var sheet:StickerSheet = null;
         var stickerData:StickerAssetData = null;
         var i:int = 0;
         var j:int = 0;
         var asset:Bitmap = null;
         var clip:MovieClip = null;
         for(i = 0; i < sheets.length; )
         {
            sheet = sheets[i];
            for(j = 0; j < sheet.stickers.length; )
            {
               stickerData = sheet.stickers[j];
               if(stickerData.asset != null)
               {
                  stickerData.asset = group.getAsset(stickerData.asset,true,true);
               }
               if(stickerData.tab == "templates")
               {
                  if(stickerData.asset is Bitmap)
                  {
                     asset = stickerData.asset as Bitmap;
                     asset.x = asset.x - asset.width / 2;
                     asset.y -= asset.height / 2;
                     clip = new MovieClip();
                     clip.addChild(asset);
                     stickerData.asset = clip;
                  }
                  templateDatas[stickerData.id] = new PhotoBoothSceneData(group.getData("limited/_photobooth/templates/" + stickerData.id + ".xml",true,true));
               }
               j++;
            }
            i++;
         }
      }
      
      private function setUpAssetList(group:DisplayGroup, array:Array) : void
      {
         var i:int = 0;
         for(i = 0; i < array.length; )
         {
            array[i] = group.getAsset(array[i],true,true);
            i++;
         }
      }
      
      public function getStickerAssetData(id:String, tab:String) : StickerAssetData
      {
         var assetData:StickerAssetData = null;
         if(["bgs","stickers","npcs"].indexOf(tab) == -1)
         {
            trace("ERROR:: " + tab + " is not a valid tab.");
            return null;
         }
         var stickers:Vector.<StickerSheet> = this[tab];
         for each(var sheet:StickerSheet in stickers)
         {
            assetData = sheet.getStickerById(id);
            if(assetData != null)
            {
               break;
            }
         }
         return assetData;
      }
      
      public function destroy() : void
      {
         assets = null;
         poses = null;
         expressions = null;
         items = null;
         while(bgs.length > 0)
         {
            bgs.pop().destroy();
         }
         while(stickers.length > 0)
         {
            stickers.pop().destroy();
         }
         while(npcs.length > 0)
         {
            npcs.pop().destroy();
         }
         while(templates.length > 0)
         {
            templates.pop().destroy();
         }
         bgs = null;
         stickers = null;
         npcs = null;
         templates = null;
         fonts = null;
         sizes = null;
         colors = null;
         templateDatas = null;
      }
   }
}

