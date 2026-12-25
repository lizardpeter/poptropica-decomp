package game.scenes.arab3.bazaar.tradePopup
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import game.components.entity.Dialog;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.BitmapSequence;
   import game.components.ui.GridControlScrollable;
   import game.components.ui.ScrollBox;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.GridScrollableCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.character.LookData;
   import game.data.display.BitmapWrapper;
   import game.data.scene.characterDialog.DialogParser;
   import game.scene.template.CharacterDialogGroup;
   import game.scene.template.CharacterGroup;
   import game.scene.template.ItemGroup;
   import game.systems.ui.ScrollBoxSystem;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.ColorUtil;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TextUtils;
   import game.util.TweenUtils;
   
   public class TradePopup extends Popup
   {
      
      public const SLIDE_CRYSTAL_SOUND:String = "effects/concrete_drag_01.mp3";
      
      public const SLIDE_OIL_SOUND:String = "effects/small_splash_01.mp3";
      
      public const SLIDE_BURLAP_SOUND:String = "effects/smooth_surface_drag_02.mp3";
      
      public const SLIDE_BONE_SOUND:String = "effects/pick_up_wrapper_01.mp3";
      
      public const SLIDE_MOON_SOUND:String = "effects/grinding_stone_02.mp3";
      
      public const MAKE_TRADE_SOUND:String = "effects/purchase_01.mp3";
      
      public const REJECT_TRADE_SOUND:String = "effects/miss_points_01.mp3";
      
      private const OFFSET_X:Number = 500;
      
      private var itemAssetPrefix:String;
      
      private var items:Array;
      
      private var itemGroup:ItemGroup;
      
      private var content:MovieClip;
      
      private var shopNumber:uint;
      
      private var _itemBgWrapper:BitmapWrapper;
      
      private var inventory:MovieClip;
      
      private var itemsLoaded:uint;
      
      private var gridCreator:GridScrollableCreator;
      
      private var tradeGrid:Entity;
      
      private var inventoryBounds:Rectangle;
      
      private var playerItem:MovieClip;
      
      private var traderItem:MovieClip;
      
      private var npcPosition:MovieClip;
      
      private var tradingItem:Entity;
      
      private var tradeForItem:Entity;
      
      private var confirm:Entity;
      
      private var cancel:Entity;
      
      private var showingButtons:Boolean = false;
      
      private const SET_UP_TRADER:String = "setUpTrader";
      
      private const ASSET:String = "Asset";
      
      private const CONTAINER:String = "container";
      
      private const TRADE:String = "_trade";
      
      private const CONFIRM:String = "confirm";
      
      private const CANCEL:String = "cancel";
      
      private const TEXT_FONT:String = "CreativeBlock BB";
      
      public const BURLAP_SACK:String = "burlap_sack";
      
      public const CRYSTALS:String = "crystals";
      
      public const MOONSTONE:String = "moonstone";
      
      public const SESAME_OIL:String = "sesame_oil";
      
      public const WISHBONE:String = "wishbone";
      
      private var buttonText:Dictionary;
      
      private var noItems:Boolean = false;
      
      private const ALL_ITEMS:Vector.<String> = new <String>["burlap_sack","crystals","moonstone","sesame_oil","wishbone"];
      
      private var trader:Dictionary;
      
      private var npc:Entity;
      
      public function TradePopup(container:DisplayObjectContainer = null, shopNumber:uint = 1, traderLook:LookData = null)
      {
         super(container);
         this.shopNumber = shopNumber;
         itemsLoaded = 0;
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         this.pauseParent = true;
         this.darkenBackground = true;
         this.autoOpen = true;
         this.groupPrefix = "scenes/arab3/bazaar/tradePopup/";
         this.load();
      }
      
      override public function load() : void
      {
         super.loadFiles(["npcs.xml","dialog.xml","tradePopup.swf"],false,true,loaded);
      }
      
      override public function destroy() : void
      {
         trader = null;
         items = null;
         gridCreator = null;
         if(!noItems)
         {
            _itemBgWrapper.destroy();
         }
         super.destroy();
      }
      
      override public function loaded() : void
      {
         preparePopup();
         addSystem(new ScrollBoxSystem());
         super.screen = super.getAsset("tradePopup.swf",true) as MovieClip;
         DisplayObject(super.screen).visible = false;
         content = screen.content;
         this.letterbox(content,new Rectangle(0,0,960,640));
         this.bitmapAssets();
         npcPosition = content.npc;
         setupCharacters();
         super.loadCloseButton();
         super.loaded();
      }
      
      private function bitmapAssets() : void
      {
         var clip:MovieClip = null;
         this.convertToBitmap(content["wall1"]);
         this.convertToBitmap(content["wall2"]);
         this.convertToBitmap(content["backdrop"]);
         this.convertToBitmap(content["inventoryBackground"]);
         clip = content["background"];
         clip.gotoAndStop(shopNumber);
         this.convertToBitmap(clip);
         clip = content["table"];
         clip.gotoAndStop(shopNumber);
         this.convertToBitmap(clip);
      }
      
      public function setupCharacters() : void
      {
         var characterGroup:CharacterGroup = new CharacterGroup();
         var characterDialogGroup:CharacterDialogGroup = new CharacterDialogGroup();
         characterGroup.setupGroup(this,npcPosition,super.getData("npcs.xml"),allCharactersLoaded);
         characterDialogGroup.setupGroup(this,super.getData("dialog.xml"),npcPosition);
      }
      
      protected function allCharactersLoaded() : void
      {
         trader = new Dictionary();
         switch(int(shopNumber) - 1)
         {
            case 0:
               setUpTrader1();
               break;
            case 1:
               setUpTrader2();
               break;
            case 2:
               setUpTrader3();
         }
         var dialog:Dialog = npc.get(Dialog);
         dialog.dialogPositionPercents = new Point(-1.55,0.56);
         dialog.faceSpeaker = false;
         dialog.container = npcPosition;
         DisplayUtils.moveToTop(npc.get(Display).displayObject);
         npc.remove(SceneInteraction);
         npc.remove(Interaction);
         ToolTipCreator.removeFromEntity(npc);
         itemGroup = getGroupById("itemGroup") as ItemGroup;
         setUpContent();
         createButtons();
      }
      
      private function createButtons() : void
      {
         var i:int = 0;
         var label:String = null;
         var clip:MovieClip = null;
         buttonText = new Dictionary();
         buttonText["cancel"] = "no, thanks";
         buttonText["confirm"] = "deal!";
         var buttons:Array = ["cancel","confirm"];
         for(i = 0; i < buttons.length; )
         {
            label = buttons[i];
            clip = content[label];
            DisplayUtils.moveToTop(clip);
            formatText(clip.base.tf,buttonText[label]);
            if(label == "confirm")
            {
               ColorUtil.colorize(clip.base.color,2250618);
            }
            this[label] = ButtonCreator.createButtonEntity(clip,this,Command.create(clickButton,label));
            i++;
         }
         showButtons(false,true);
      }
      
      private function showButtons(show:Boolean, force:Boolean = false) : void
      {
         if(show && !showingButtons)
         {
            ToolTipCreator.addUIRollover(confirm);
            ToolTipCreator.addUIRollover(cancel);
         }
         else
         {
            ToolTipCreator.removeFromEntity(confirm);
            ToolTipCreator.removeFromEntity(cancel);
         }
         var alpha:Number = 0;
         if(show)
         {
            alpha = 1;
         }
         if(force)
         {
            Display(confirm.get(Display)).alpha = alpha;
            Display(cancel.get(Display)).alpha = alpha;
         }
         else
         {
            TweenUtils.entityTo(cancel,Display,1,{"alpha":alpha});
            TweenUtils.entityTo(confirm,Display,1,{"alpha":alpha});
         }
         showingButtons = show;
      }
      
      private function formatText(tf:TextField, text:String) : void
      {
         tf = TextUtils.refreshText(tf,"CreativeBlock BB");
         var format:TextFormat = new TextFormat("CreativeBlock BB",24,16777215);
         tf.setTextFormat(format);
         tf.defaultTextFormat = format;
         tf.text = text;
      }
      
      private function clickButton(button:Entity, label:String) : void
      {
         var dialog:Dialog = null;
         if(!showingButtons)
         {
            return;
         }
         var itemId:String = tradingItem.get(Id).id;
         itemId = itemId.substring(0,itemId.length - "_trade".length);
         var tradeId:String = tradeForItem.get(Id).id;
         tradeId = tradeId.substr(0,tradeId.length - "_trade".length);
         if(label == "confirm")
         {
            removed.addOnce(Command.create(tradeComplete,itemId,tradeId));
            AudioUtils.play(this,"effects/purchase_01.mp3",1);
            dialog = npc.get(Dialog);
            dialog.say("a wise trade my friend.");
            dialog.complete.addOnce(completeTrade);
            SceneUtil.lockInput(this);
         }
         else
         {
            AudioUtils.play(this,"effects/miss_points_01.mp3",1);
            clickItem(getEntityById(itemId));
         }
         showButtons(false,PlatformUtils.isMobileOS);
      }
      
      private function completeTrade(... args) : void
      {
         super.close();
         SceneUtil.lockInput(this,false);
      }
      
      private function tradeComplete(group:Group, itemId:String, tradeId:String) : void
      {
         if(itemId != "crystals")
         {
            shellApi.removeItem(itemId);
         }
         shellApi.getItem(tradeId,null,true);
      }
      
      private function traderSetup(data:*) : void
      {
         DisplayUtils.moveToOverUnder(EntityUtils.getDisplayObject(npc),npcPosition,false);
         CharUtils.assignDialog(npc,this,"",false,-1.5,0.5);
         var dialog:Dialog = npc.get(Dialog);
         dialog.allDialog = DialogParser(new DialogParser(this)).parse(data).trader;
         dialog.container = content;
         if(noItems)
         {
            Dialog(npc.get(Dialog)).sayById("comeback");
         }
         if(itemsLoaded >= ALL_ITEMS.length || noItems)
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(4,1,allItemsLoaded)).countByUpdate = true;
         }
      }
      
      private function setUpTrader1() : void
      {
         npc = getEntityById("trade_trader1");
         removeEntity(getEntityById("trade_trader2"));
         removeEntity(getEntityById("trade_trader3"));
         trader["crystals"] = "burlap_sack";
         trader["burlap_sack"] = "crystals";
         trader["sesame_oil"] = "wishbone";
         trader["wishbone"] = "sesame_oil";
      }
      
      private function setUpTrader2() : void
      {
         npc = getEntityById("trade_trader2");
         removeEntity(getEntityById("trade_trader1"));
         removeEntity(getEntityById("trade_trader3"));
         trader["burlap_sack"] = "sesame_oil";
         trader["sesame_oil"] = "burlap_sack";
         trader["wishbone"] = "moonstone";
         trader["moonstone"] = "wishbone";
      }
      
      private function setUpTrader3() : void
      {
         npc = getEntityById("trade_trader3");
         removeEntity(getEntityById("trade_trader1"));
         removeEntity(getEntityById("trade_trader2"));
         trader["crystals"] = "sesame_oil";
         trader["sesame_oil"] = "crystals";
         trader["burlap_sack"] = "moonstone";
         trader["moonstone"] = "burlap_sack";
      }
      
      private function setUpContent() : void
      {
         var item:String = null;
         var j:int = 0;
         var i:int = 0;
         inventory = content.inventory;
         itemsLoaded = 0;
         itemAssetPrefix = shellApi.assetPrefix + "items/arab3/";
         items = [];
         for(j = 0; j < ALL_ITEMS.length; )
         {
            item = ALL_ITEMS[j];
            if(shellApi.checkHasItem(item))
            {
               items.push(item);
            }
            j++;
         }
         if(items.length == 0)
         {
            noItems = true;
         }
         var clip:MovieClip = inventory.itemUIBackground;
         _itemBgWrapper = super.convertToBitmapSprite(clip,clip.parent,false);
         inventory.removeChild(clip);
         playerItem = content.playerItem;
         traderItem = content.traderItem;
         var ref:MovieClip = content["bundleFrame_ref"];
         inventoryBounds = ref.getBounds(content);
         inventoryBounds.x = inventoryBounds.y = 0;
         inventory.mask = ref;
         gridCreator = new GridScrollableCreator();
         tradeGrid = gridCreator.create(inventoryBounds,_itemBgWrapper.sprite.getBounds(_itemBgWrapper.sprite),1,0,this,10,false);
         tradeGrid.add(new ScrollBox(inventory,inventoryBounds,100,10,false,60));
         GridControlScrollable(tradeGrid.get(GridControlScrollable)).createSlots(items.length,0,1);
         for(i = 0; i < ALL_ITEMS.length; i++)
         {
            item = ALL_ITEMS[i];
            if(item != "crystals")
            {
               if(!shellApi.checkHasItem(item) && !canTradeForItem(item))
               {
                  trace("TradePopup :: don\'t bother loading " + item);
                  itemsLoaded++;
                  continue;
               }
            }
            shellApi.loadFile(itemAssetPrefix + item + ".swf",Command.create(createItem,item));
         }
         if(items.length == 0)
         {
            noItems = true;
         }
         _itemBgWrapper.sprite.visible = false;
      }
      
      private function canTradeForItem(item:String) : Boolean
      {
         var i:int = 0;
         for(i = 0; i < items.length; )
         {
            if(trader[items[i]] == item)
            {
               return true;
            }
            i++;
         }
         return false;
      }
      
      private function createItem(asset:MovieClip, itemId:String) : void
      {
         var assetSprite:Sprite = null;
         var assetEntity:Entity = null;
         var clip:MovieClip = null;
         ++itemsLoaded;
         trace(itemId);
         if(itemId == "crystals")
         {
            clip = asset["crystals"];
            clip.gotoAndStop("gem, stop()");
            assetSprite = BitmapUtils.createBitmapSprite(clip);
            assetEntity = EntityUtils.createSpatialEntity(this,assetSprite,traderItem);
            clip.gotoAndStop("pile, stop()");
         }
         else
         {
            assetSprite = BitmapUtils.createBitmapSprite(asset);
            assetEntity = EntityUtils.createSpatialEntity(this,assetSprite,traderItem);
         }
         if(itemId == "sesame_oil")
         {
            Spatial(assetEntity.get(Spatial)).y = Spatial(assetEntity.get(Spatial)).y - 45;
         }
         assetEntity.add(new Id(itemId + "_trade"));
         EntityUtils.visible(assetEntity,false,true);
         if(items.indexOf(itemId) == -1)
         {
            if(itemsLoaded >= ALL_ITEMS.length && npc != null)
            {
               allItemsLoaded();
            }
            return;
         }
         var wrapper:BitmapWrapper = _itemBgWrapper.duplicate();
         var assetContainer:Sprite = new Sprite();
         assetContainer.name = "container";
         assetContainer.scaleX = assetContainer.scaleY = 0.5;
         wrapper.sprite.addChild(assetContainer);
         assetSprite = BitmapUtils.createBitmapSprite(asset);
         assetEntity = EntityUtils.createSpatialEntity(this,assetSprite,assetContainer);
         assetEntity.add(new Id(itemId + "Asset"));
         var bundleEntity:Entity = EntityUtils.createMovingEntity(this,wrapper.sprite,inventory);
         var interaction:Interaction = InteractionCreator.addToEntity(bundleEntity,["click"],wrapper.sprite);
         interaction.click.add(clickItem);
         ToolTipCreator.addUIRollover(bundleEntity);
         gridCreator.addSlotEntity(tradeGrid,bundleEntity,inventoryBounds);
         bundleEntity.add(new Id(itemId));
         if(itemId == "sesame_oil")
         {
            Spatial(assetEntity.get(Spatial)).y = Spatial(assetEntity.get(Spatial)).y - 17;
         }
         if(itemsLoaded >= ALL_ITEMS.length && npc != null)
         {
            allItemsLoaded();
         }
      }
      
      private function allItemsLoaded() : void
      {
         if(!noItems)
         {
            GridControlScrollable(tradeGrid.get(GridControlScrollable)).refreshPositions = true;
         }
         DisplayObject(super.screen).visible = true;
         super.groupReady();
      }
      
      private function clickItem(item:Entity) : void
      {
         var itemId:String = null;
         var asset:Entity = null;
         var tense:String = null;
         var dialog:Dialog = null;
         if(tradingItem != null)
         {
            itemId = Id(tradingItem.get(Id)).id;
            itemId = itemId.substring(0,itemId.length - "_trade".length);
            asset = getEntityById(itemId + "Asset");
            Display(asset.get(Display)).alpha = 1;
            EntityUtils.visible(tradingItem,false);
         }
         if(tradeForItem != null)
         {
            EntityUtils.visible(tradeForItem,false);
            tradeForItem = null;
         }
         itemId = Id(item.get(Id)).id;
         asset = getEntityById(itemId + "_trade");
         if(tradingItem == asset)
         {
            tradingItem = null;
            showButtons(false,PlatformUtils.isMobileOS);
            return;
         }
         playItemSound(itemId);
         tradingItem = asset;
         EntityUtils.visible(tradingItem);
         Display(tradingItem.get(Display)).setContainer(playerItem);
         if(!PlatformUtils.isMobileOS)
         {
            Spatial(tradingItem.get(Spatial)).x = -500;
            TweenUtils.entityTo(tradingItem,Spatial,1,{"x":0});
         }
         asset = getEntityById(itemId + "Asset");
         Display(asset.get(Display)).alpha = 0.5;
         var tradeItemId:String = trader[itemId];
         EntityUtils.removeAllWordBalloons(this,npc);
         if(tradeItemId == null)
         {
            tense = toProperName(itemId);
            if(tense == "crystals")
            {
               itemId = itemId.substr(0,itemId.length - 1);
            }
            dialog = Dialog(npc.get(Dialog));
            dialog.replaceKeyword("ITEM_N",toProperName(itemId));
            dialog.sayById("nothing");
            showButtons(false);
            return;
         }
         showButtons(true,PlatformUtils.isMobileOS);
         agreeToTrade(itemId,tradeItemId);
         tradeForItem = getEntityById(tradeItemId + "_trade");
         Display(tradeForItem.get(Display)).setContainer(traderItem);
         EntityUtils.visible(tradeForItem);
         if(!PlatformUtils.isMobileOS)
         {
            Spatial(tradeForItem.get(Spatial)).x = 500;
            TweenUtils.entityTo(tradeForItem,Spatial,1,{"x":0});
         }
      }
      
      private function playItemSound(tradeItemId:String) : void
      {
         switch(tradeItemId)
         {
            case "crystals":
               AudioUtils.play(this,"effects/concrete_drag_01.mp3",1.2);
               break;
            case "sesame_oil":
               AudioUtils.play(this,"effects/small_splash_01.mp3",1.2);
               break;
            case "burlap_sack":
               AudioUtils.play(this,"effects/smooth_surface_drag_02.mp3",1.2);
               break;
            case "wishbone":
               AudioUtils.play(this,"effects/pick_up_wrapper_01.mp3",1.2);
               break;
            case "moonstone":
               AudioUtils.play(this,"effects/grinding_stone_02.mp3",1.2);
         }
      }
      
      private function agreeToTrade(itemId:String, tradeItemId:String) : void
      {
         var tense:String = null;
         var dialog:Dialog = npc.get(Dialog);
         switch(tradeItemId)
         {
            case "burlap_sack":
               dialog.sayById("burlap");
               break;
            case "sesame_oil":
               dialog.sayById("sesame");
               break;
            case "moonstone":
               dialog.sayById("moon");
               break;
            case "wishbone":
               dialog.sayById("bone");
               break;
            default:
               tense = toProperName(tradeItemId);
               if(tense == "crystals")
               {
                  tradeItemId = tradeItemId.substr(0,tradeItemId.length - 1);
               }
               dialog.replaceKeyword("ITEM_Y",toProperName(itemId));
               dialog.replaceKeyword("TRADEI",toProperName(tradeItemId));
               dialog.sayById("other");
         }
      }
      
      private function toProperName(name:String) : String
      {
         var before:String = null;
         var after:String = null;
         var index:int = name.indexOf("_");
         if(index > -1)
         {
            before = name.substr(0,index);
            after = name.substr(index + 1);
            name = before + " " + after;
         }
         return name;
      }
      
      private function makeEntity(clip:MovieClip, play:Boolean = true, sequence:BitmapSequence = null) : Entity
      {
         var target:Entity = null;
         var wrapper:BitmapWrapper = null;
         if(sequence)
         {
            target = EntityUtils.createMovingTimelineEntity(this,clip,null,play);
            target = BitmapTimelineCreator.convertToBitmapTimeline(target,clip,true,sequence,3);
         }
         else
         {
            wrapper = super.convertToBitmapSprite(clip,null,true,3);
            target = EntityUtils.createSpatialEntity(this,wrapper.sprite);
         }
         target.add(new Id(clip.name));
         return target;
      }
   }
}

