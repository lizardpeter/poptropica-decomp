package game.photoBooth
{
   import ash.core.Entity;
   import com.adobe.images.PNGEncoder;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.FileReference;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import game.components.TransformTool;
   import game.components.entity.Children;
   import game.components.entity.Sleep;
   import game.components.entity.character.Skin;
   import game.components.motion.Draggable;
   import game.components.motion.Edge;
   import game.components.motion.FollowTarget;
   import game.components.motion.TargetSpatial;
   import game.components.motion.Threshold;
   import game.components.timeline.BitmapTimeline;
   import game.components.ui.Book;
   import game.components.ui.Button;
   import game.components.ui.Ratio;
   import game.components.ui.Slider;
   import game.creators.ui.ButtonCreator;
   import game.data.HeaderData;
   import game.data.PhotoBoothData;
   import game.data.PhotoBoothSceneData;
   import game.data.StickerAssetData;
   import game.data.StickerData;
   import game.data.StickerSheet;
   import game.data.StickerTextData;
   import game.data.TimedEvent;
   import game.data.character.LookData;
   import game.data.display.BitmapWrapper;
   import game.data.display.SpatialData;
   import game.managers.interfaces.IAdManager;
   import game.proxy.DataStoreRequest;
   import game.scene.template.CharacterGroup;
   import game.scene.template.ItemGroup;
   import game.systems.TransformToolSystem;
   import game.systems.motion.BoundsCheckSystem;
   import game.systems.motion.DraggableSystem;
   import game.systems.motion.ThresholdSystem;
   import game.systems.ui.BookSystem;
   import game.systems.ui.SliderSystem;
   import game.ui.elements.ConfirmationDialogBox;
   import game.ui.popup.Popup;
   import game.ui.screenCapture.CaptionData;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.GridAlignment;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TextUtils;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   
   public class PhotoBooth extends Popup
   {
      
      private var campaign:String = "PhotoBooth";
      
      private const DEV_QUALITY:Number = 0.25;
      
      private var stickers:Vector.<Entity>;
      
      private var dataPath:String;
      
      private var charGroup:CharacterGroup;
      
      private var itemGroup:ItemGroup;
      
      private var boothData:PhotoBoothData;
      
      private var dummy:Entity;
      
      private var content:MovieClip;
      
      private var bg:Entity;
      
      private var toolTab:Entity;
      
      private var stickerTab:Entity;
      
      private var currentSticker:Entity;
      
      private var scene:MovieClip;
      
      private var border:MovieClip;
      
      private var header:MovieClip;
      
      private var promo:MovieClip;
      
      private var tabNumber:int;
      
      private var subTabNumber:int;
      
      private var indexNumbers:Dictionary;
      
      private var transformTool:Entity;
      
      private var follow:FollowTarget;
      
      private var showingTab:Boolean;
      
      private var nameDisplay:TextField;
      
      private var origin:Point;
      
      private var prefabContainer:DisplayObjectContainer;
      
      private const TEMP:String = "tempSaves";
      
      private const TOOLS:Array = ["alphaSlider","layerSlider"];
      
      private const ALPHA:String = "alphaSlider";
      
      private const LAYER:String = "layerSlider";
      
      private const TABS:Array = ["npcs","bgs","stickers","textFields","templates"];
      
      private const NPCS_SUB_TABS:Array = ["expressions","items","poses"];
      
      private const TEXT_FIELDS_SUB_TABS:Array = ["fonts","colors","sizes"];
      
      private const BGS:String = "bgs";
      
      private const STICKERS:String = "stickers";
      
      private const NPCS:String = "npcs";
      
      private const TEMPLATES:String = "templates";
      
      private const TEXT_FIELDS:String = "textFields";
      
      private const EXPRESSIONS:String = "expressions";
      
      private const ITEMS:String = "items";
      
      private const POSES:String = "poses";
      
      private const FONTS:String = "fonts";
      
      private const COLORS:String = "colors";
      
      private const SIZES:String = "sizes";
      
      private const TAB:String = "Tab";
      
      private const OPEN_TAB:String = "air_pump_release_01.mp3";
      
      private const CLOSE_TAB:String = "air_pump_intake_01.mp3";
      
      private const CLICK_EXIT:String = "ui_close_cancel.mp3";
      
      private const CLICK_SAVE:String = "photo_shoot_01.mp3";
      
      private const DRAG_STICKER:String = "majong_single_flip_01.mp3";
      
      private const DROP_STICKER:String = "majong_swap_01.mp3";
      
      private const SELECT_BG:String = "map_scroll.mp3";
      
      private const SELECT_TEMPLATE:String = "fart_04.mp3";
      
      private const DELETE_SCENE:String = "metal_crash_impact_01.mp3";
      
      private const DELETE_STICKER:String = "metal_crash_impact_01.mp3";
      
      private const SCROLL_OPTIONS:String = "bead_curtain_01.mp3";
      
      public var stickerLimit:uint = 50;
      
      private var currentLayout:PhotoBoothSceneData;
      
      private var dragging:Boolean = false;
      
      private var tempsSaved:int = 0;
      
      private const TEMPS_PER_PAGE:int = 3;
      
      private var input:TextField;
      
      private var photoNumber:Number = 0;
      
      private var unique:Boolean;
      
      private var picData:BitmapData;
      
      private var optimize:Boolean;
      
      private var slidingTab:Boolean = false;
      
      private var cardType:String = "custom";
      
      private var loadingTimer:TimedEvent;
      
      public function PhotoBooth(container:DisplayObjectContainer, dataPath:String, campaign:String = null)
      {
         super(container);
         screenAsset = "photo_booth_popup.swf";
         groupPrefix = "photoBooth/";
         configData(dataPath,campaign);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         if(data != null)
         {
            configData(data.path,data.campaign);
         }
         load();
      }
      
      public function configData(dataPath:String, campaign:String = null) : void
      {
         var prefix:String = null;
         var suffix:String = null;
         this.dataPath = dataPath;
         if(campaign != null)
         {
            this.campaign = campaign;
         }
         else
         {
            prefix = "data/limited/";
            suffix = "/photobooth.xml";
            this.campaign = dataPath.substring(prefix.length,dataPath.length - suffix.length);
         }
      }
      
      override public function load() : void
      {
         shellApi.loadFile(dataPath,setUpData);
      }
      
      override public function destroy() : void
      {
         clearPhoto();
         dummy = null;
         content = null;
         bg = null;
         stickerTab = null;
         scene = null;
         border = null;
         currentSticker = null;
         header = null;
         indexNumbers = null;
         transformTool = null;
         input = null;
         if(picData != null)
         {
            picData.dispose();
            picData = null;
         }
         super.destroy();
      }
      
      private function setUpData(xml:XML) : void
      {
         boothData = new PhotoBoothData(xml,shellApi);
         var prelimAssets:Array = boothData.poses.concat(groupPrefix + screenAsset);
         if(boothData.theme != null && isNaN(boothData.theme))
         {
            prelimAssets.push(boothData.theme);
         }
         if(boothData.headerData != null)
         {
            prelimAssets.push(boothData.headerData.asset);
         }
         if(boothData.promo != null)
         {
            prelimAssets.push(boothData.promo.asset);
         }
         loadFiles(prelimAssets,true,true,assetsLoaded);
      }
      
      private function assetsLoaded() : void
      {
         super.screen = super.getAsset(super.screenAsset,true) as MovieClip;
         content = screen.content;
         charGroup = new CharacterGroup();
         charGroup.id = "photoCharGroup";
         charGroup.setupGroup(this,content.tab.npcsTab.container);
         charGroup.createDummy("player",new LookData(),"right","",null,null,dummyLoaded,true,0.55);
         boothData.setUpPrelimAssets(this);
      }
      
      private function dummyLoaded(entity:*) : void
      {
         addSystem(new DraggableSystem());
         addSystem(new SliderSystem());
         addSystem(new TransformToolSystem());
         addSystem(new BookSystem());
         addSystem(new ThresholdSystem());
         optimize = PerformanceUtils.qualityLevel < 100;
         dummy = entity;
         CharUtils.poseCharacter(dummy,boothData.poses[0]);
         addDragToStickerTemplate(dummy);
         loaded();
      }
      
      private function checkHideTab() : void
      {
         if(dragging && !slidingTab)
         {
            showTab(!showingTab);
         }
      }
      
      private function setThreshold() : void
      {
         Threshold(shellApi.inputEntity.get(Threshold)).offset = showingTab ? 320 : 420;
      }
      
      private function addDragToStickerTemplate(entity:Entity) : void
      {
         InteractionCreator.addToEntity(entity,["down","up","releaseOutside"]);
         var draggable:Draggable = new Draggable();
         draggable.drag.add(dragSticker);
         entity.add(draggable);
         entity.remove(Sleep);
      }
      
      private function dragSticker(entity:Entity) : void
      {
         AudioUtils.play(this,"effects/" + "majong_single_flip_01.mp3");
         dragging = true;
         var spatial:Spatial = entity.get(Spatial);
         origin = new Point(spatial.x,spatial.y);
         var disp:DisplayObjectContainer = EntityUtils.getDisplayObject(entity);
         prefabContainer = disp.parent;
         var pos:Point = DisplayUtils.localToLocal(disp,content);
         spatial.x = pos.x;
         spatial.y = pos.y;
         spatial.scale *= prefabContainer.scaleX;
         var draggable:Draggable = entity.get(Draggable);
         draggable.offsetX = draggable.offsetX * prefabContainer.scaleX;
         draggable.offsetY *= prefabContainer.scaleX;
         draggable.drop.addOnce(placeInScene);
         content.addChild(disp);
         if(input != null)
         {
            input.selectable = false;
         }
      }
      
      private function placeInScene(entity:Entity) : void
      {
         dragging = false;
         var display:DisplayObjectContainer = EntityUtils.getDisplayObject(entity);
         var pos:Point = DisplayUtils.localToLocal(display,content);
         var contains:Boolean = border.getBounds(content).contains(pos.x,pos.y);
         if(contains && !showingTab)
         {
            pos = DisplayUtils.localToLocal(display,scene);
            selectOption(entity,pos);
         }
         else
         {
            AudioUtils.play(this,"effects/" + "majong_swap_01.mp3");
         }
         var spatial:Spatial = entity.get(Spatial);
         spatial.x = origin.x;
         spatial.y = origin.y;
         spatial.scale /= prefabContainer.scaleX;
         prefabContainer.addChild(display);
         if(input != null)
         {
            input.selectable = true;
         }
      }
      
      override public function loaded() : void
      {
         var tab:String = null;
         var subTab:String = null;
         var subTabClip:MovieClip = null;
         var tabEntity:Entity = null;
         var buttonClip:MovieClip = null;
         var i:int = 0;
         var subTabs:Array = null;
         var sub:int = 0;
         var entity:Entity = null;
         var toolClip:DisplayObjectContainer = null;
         var interaction:Interaction = null;
         var tool:TransformTool = null;
         unique = false;
         if(boothData.music != null)
         {
            AudioUtils.play(this,"music/" + boothData.music,1,true);
         }
         trace(campaign);
         IAdManager(shellApi.adManager).track(campaign,"PhotoBoothOpened");
         var clip:DisplayObjectContainer = content["scene"];
         content["sideBar"].height = content["bg"].height = content["tab"]["bg"].height = shellApi.viewportHeight;
         content["bg"].width = shellApi.viewportWidth;
         content["buttons"].y = clip.y = shellApi.viewportHeight / 2;
         clip.x = (shellApi.viewportWidth + 100) / 2;
         content["tab"]["down"].y = shellApi.viewportHeight - 30;
         content["instructions"].y = shellApi.viewportHeight - content["instructions"].height;
         var tf:TextField = TextUtils.refreshText(content["instructions"],"Billy Serif");
         tf.textColor = boothData.instructionsColor;
         clip = content["printBtn"];
         pinToEdge(clip,"bottomRight",10,10);
         ButtonCreator.createButtonEntity(clip,this);
         clip.addEventListener("click",savePhoto);
         clip = content["closeBtn"];
         pinToEdge(clip,"topRight",10,10);
         ButtonCreator.createButtonEntity(clip,this,closeButtonClicked);
         clip = content["toolBar"];
         clip.y = shellApi.viewportHeight;
         clip.x = content["scene"].x;
         toolTab = EntityUtils.createSpatialEntity(this,clip);
         setUpSlider(clip["alphaSlider"]);
         setUpSlider(clip["layerSlider"]);
         indexNumbers = new Dictionary();
         stickers = new Vector.<Entity>();
         var tabClip:MovieClip = content["tab"];
         stickerTab = EntityUtils.createSpatialEntity(this,tabClip);
         var threshold:Threshold = new Threshold("x",">",stickerTab,320);
         threshold.entered.add(checkHideTab);
         threshold.exitted.add(checkHideTab);
         shellApi.inputEntity.add(threshold);
         nameDisplay = TextUtils.refreshText(tabClip["nameDisplay"]["text"],"Billy Serif");
         nameDisplay.text = "";
         for(i = 0; i < TABS.length; )
         {
            tab = TABS[i];
            buttonClip = content["buttons"][tab];
            if(buttonClip != null)
            {
               if(optimize)
               {
                  BitmapTimeline(ButtonCreator.createButtonEntity(content["buttons"][tab],this,Command.create(clickTab,i),null,null,null,true,true).add(new Id(tab + "Button")).get(BitmapTimeline)).bitmap.smoothing = true;
               }
               else
               {
                  ButtonCreator.createButtonEntity(content["buttons"][tab],this,Command.create(clickTab,i)).add(new Id(tab + "Button"));
               }
               indexNumbers[tab] = 0;
               subTabClip = tabClip[tab + "Tab"];
               if(subTabClip == null)
               {
                  subTabClip = new MovieClip();
                  subTabClip.name = tab + "Tab";
                  tabClip.addChild(subTabClip);
                  tabClip[tab + "Tab"] = subTabClip;
                  subTabClip.x = 90;
                  DisplayUtils.moveToOverUnder(subTabClip,tabClip["up"],false);
               }
               tabEntity = EntityUtils.createSpatialEntity(this,subTabClip).add(new Id(subTabClip.name));
               EntityUtils.visible(tabEntity,false);
               if(tab == "npcs" || tab == "textFields")
               {
                  subTabs = tab == "npcs" ? NPCS_SUB_TABS : TEXT_FIELDS_SUB_TABS;
                  if(tab == "textFields")
                  {
                     input = TextUtils.refreshText(subTabClip["textField"]["input"],boothData.fonts[0]);
                     input.text = "Enter your text here.";
                     input.autoSize = "left";
                     input.addEventListener("textInput",updateTextCentering);
                     input.addEventListener("keyDown",updateTextCentering);
                     addDragToStickerTemplate(EntityUtils.createSpatialEntity(this,input.parent).add(new Id(input.name)));
                  }
                  for(sub = 0; sub < subTabs.length; )
                  {
                     subTab = subTabs[sub];
                     ButtonCreator.createButtonEntity(subTabClip[subTab],this,Command.create(cycleThroughOptions,1,sub),null,null,null,true,true).add(new Id(subTab));
                     indexNumbers[subTab] = 0;
                     sub++;
                  }
               }
            }
            i++;
         }
         ButtonCreator.createButtonEntity(tabClip["up"],this,Command.create(cycleThroughOptions,-1),null,null,null,true,true);
         ButtonCreator.createButtonEntity(tabClip["down"],this,Command.create(cycleThroughOptions,1),null,null,null,true,true);
         ButtonCreator.createButtonEntity(tabClip["CLOSE"],this,hideTab,null,null,null,true,true);
         if(optimize)
         {
            BitmapTimeline(ButtonCreator.createButtonEntity(content["buttons"]["clearBtn"],this,deletePhoto,null,null,null,true,true).add(new Id("clearButton")).get(BitmapTimeline)).bitmap.smoothing = true;
         }
         else
         {
            ButtonCreator.createButtonEntity(content["buttons"]["clearBtn"],this,deletePhoto).add(new Id("clearButton"));
         }
         scene = content["scene"]["container"];
         border = content["scene"]["border"];
         border.mouseChildren = border.mouseEnabled = false;
         clip = content["scene"]["bg"];
         bg = EntityUtils.createSpatialEntity(this,clip);
         bg.add(new StickerData(new SpatialData(bg.get(Spatial)),new StickerAssetData()));
         follow = new FollowTarget();
         follow.offset = new Point(scene.parent.x,scene.parent.y);
         clip = content["tool"];
         convertContainer(clip);
         clip.mouseEnabled = false;
         clip["ring"].mouseEnabled = clip["ring"].mouseChildren = false;
         transformTool = EntityUtils.createSpatialEntity(this,clip);
         var edge:Edge = new Edge();
         edge.unscaled = clip.getBounds(clip);
         transformTool.add(edge).add(new MotionBounds(new Rectangle(100,0,shellApi.viewportWidth - 100,shellApi.viewportHeight)));
         Display(transformTool.get(Display)).alpha = 0.75;
         var tools:Array = ["rotation","scale"];
         for each(var string:String in tools)
         {
            toolClip = clip[string + "Tool"];
            entity = ButtonCreator.createButtonEntity(toolClip,this);
            interaction = InteractionCreator.addToComponent(toolClip,["releaseOutside"],entity.get(Interaction));
            interaction.up.add(releaseSticker);
            tool = new TransformTool();
            tool.addTransformData(string,string == "scale" ? 0.01 : 1,string == "scale" ? 0.05 : 15);
            tool.transformComplete.add(updateSticker);
            tool.transformStart.add(selectTool);
            entity.add(new Id(toolClip.name)).add(new TargetSpatial(null)).add(tool);
            EntityUtils.addParentChild(entity,transformTool);
         }
         interaction = ButtonCreator.createButtonEntity(clip["erase"],this,deleteSticker).get(Interaction);
         interaction.up.add(releaseSticker);
         interaction = ButtonCreator.createButtonEntity(clip["flipX"],this,Command.create(flip,"scaleX")).get(Interaction);
         interaction.up.add(releaseSticker);
         interaction = InteractionCreator.addToEntity(bg,["click"]);
         interaction.click.add(deselectTool);
         showTab(false);
         deselectTool(null);
         if(boothData.promo != null)
         {
            promo = boothData.promo.asset;
            promo.x = border.parent.x;
            promo.y = border.parent.y;
            content.addChild(promo);
            border.width = promo.width;
            border.height = promo.height;
            convertContainer(promo);
            DisplayUtils.moveToOverUnder(promo,border.parent,false);
            clip = boothData.promo.button == null ? promo : promo[boothData.promo.button];
            if(boothData.promo.type != null)
            {
               if(boothData.promo.popup != null)
               {
                  ButtonCreator.createButtonEntity(clip,this,Command.create(headerClicked,boothData.promo));
               }
               else
               {
                  ButtonCreator.createButtonEntity(clip,this);
                  setUpConfirmButton(clip,boothData.promo);
               }
            }
         }
         if(boothData.headerData != null)
         {
            header = boothData.headerData.asset;
            content.addChild(header);
            DisplayUtils.moveToOverUnder(header,scene.parent);
            header.x = scene.parent.x;
            convertContainer(header);
            clip = boothData.headerData.button == null ? header : header[boothData.headerData.button];
            if(boothData.headerData.type != null)
            {
               if(boothData.headerData.popup != null)
               {
                  ButtonCreator.createButtonEntity(clip,this,Command.create(headerClicked,boothData.headerData));
               }
               else
               {
                  ButtonCreator.createButtonEntity(clip,this);
                  setUpConfirmButton(clip,boothData.headerData);
               }
            }
         }
         addOverlay();
         super.loaded();
         SceneUtil.lockInput(this);
         loadFiles(boothData.assets,true,true,setUpTabScrolling);
      }
      
      private function setUpTabScrolling() : void
      {
         var tab:String = null;
         var tabEntity:Entity = null;
         var i:int = 0;
         boothData.setUpAssets(this);
         for(i = 0; i < TABS.length; )
         {
            tab = TABS[i];
            if(getEntityById(tab + "Button") != null)
            {
               tabEntity = getEntityById(tab + "Tab");
               if(tab != "npcs" && tab != "textFields")
               {
                  setUpBook(tabEntity,tab);
               }
            }
            i++;
         }
         if(boothData.startingTemplate != null)
         {
            recreateTemplate(getEntityById(boothData.startingTemplate));
         }
         else
         {
            SkinUtils.applyLook(dummy,boothData.npcs[0].stickers[0].look,true);
            CharUtils.poseCharacter(dummy,boothData.poses[indexNumbers["poses"]]);
            Id(dummy.get(Id)).id = boothData.npcs[0].stickers[0].id;
         }
         SceneUtil.lockInput(this,false);
         itemGroup = getGroupById("itemGroup") as ItemGroup;
         if(DataUtils.validString(boothData.adCardEntered))
         {
            if(!shellApi.checkHasItem(boothData.adCardEntered,cardType))
            {
               itemGroup.showAndGetItem(boothData.adCardEntered,cardType,null,screen);
            }
         }
      }
      
      private function releaseSticker(entity:Entity) : void
      {
         if(currentSticker != null)
         {
            Draggable(currentSticker.get(Draggable)).onDrop();
         }
      }
      
      protected function updateTextCentering(... args) : void
      {
         input.y = -input.height / 2;
      }
      
      private function closeButtonClicked(entity:Entity) : void
      {
         AudioUtils.play(this,"effects/" + "ui_close_cancel.mp3");
         IAdManager(shellApi.adManager).track(campaign,"PhotoBoothClosed");
         close();
      }
      
      private function recreateScene() : void
      {
         var index:int = 0;
         var look:LookData = null;
         if(currentLayout.stickerNumber == currentLayout.sceneStickers.length)
         {
            if(input != null)
            {
               input.text = "Enter your text here.";
            }
            Skin(dummy.get(Skin)).revertAll();
            index = 0;
            look = boothData.npcs[index].stickers[0].look.duplicate();
            look.fillWithEmpty();
            SkinUtils.applyLook(dummy,look,true);
            CharUtils.poseCharacter(dummy,boothData.poses[index]);
            Id(dummy.get(Id)).id = boothData.npcs[index].stickers[0].id;
            SkinUtils.setEyeStates(dummy,boothData.expressions[0].lookData.getValue("eyeState"),boothData.expressions[0].pupilState);
            currentLayout.stickerNumber = 0;
            indexNumbers["npcs"] = 0;
            currentLayout = null;
            unique = false;
            SceneUtil.lockInput(this,false);
            return;
         }
         if(currentLayout.stickerNumber == 0)
         {
            AudioUtils.play(this,"effects/" + "fart_04.mp3");
            SceneUtil.lockInput(this);
            showTab(false);
            if(currentLayout.bg != null)
            {
               createElementInScene(currentLayout.bg.duplicate());
            }
         }
         var stickerData:StickerData = StickerData(currentLayout.sceneStickers[currentLayout.stickerNumber]).duplicate();
         ++currentLayout.stickerNumber;
         createElementInScene(stickerData);
      }
      
      private function createElementInScene(stickerData:StickerData) : void
      {
         var asset:StickerAssetData = null;
         var lookData:LookData = null;
         if(stickerData.asset.tab == "npcs")
         {
            CharUtils.poseCharacter(dummy,boothData.poses[stickerData.asset.pose]);
            lookData = stickerData.asset.look.duplicate();
            if(lookData.getAspect("item") == null)
            {
               lookData.fill(boothData.items[indexNumbers["items"]]);
            }
            else
            {
               indexNumbers["items"] = 0;
            }
            lookData.emptyAllFill();
            SkinUtils.applyLook(dummy,lookData,true,Command.create(appliedLook,stickerData));
            loadingTimer = SceneUtil.delay(this,1,Command.create(tookTooLongToLoad,stickerData));
            return;
         }
         if(stickerData.asset.tab == "textFields")
         {
            recreateText(stickerData);
            return;
         }
         var stickerSheet:StickerSheet = boothData[stickerData.asset.tab][stickerData.asset.index];
         asset = stickerSheet.getStickerById(stickerData.asset.id);
         if(asset == null)
         {
            asset = boothData.getStickerAssetData(stickerData.asset.id,stickerData.asset.tab);
         }
         var sprite:Sprite = createSprite(asset.asset.getChildAt(0));
         if(stickerData.asset.tab == "bgs")
         {
            createBackground(sprite,stickerData);
            return;
         }
         createSticker(sprite,stickerData);
         recreateScene();
      }
      
      private function tookTooLongToLoad(stickerData:StickerData) : void
      {
         trace("took too long so we are going to skip it");
         loadingTimer = null;
         appliedLook(dummy,stickerData);
      }
      
      private function recreateText(stickerData:StickerData) : void
      {
         var textData:StickerTextData = stickerData.asset.text;
         input.defaultTextFormat = new TextFormat(textData.font,textData.size,textData.color);
         input.text = textData.text;
         updateTextCentering();
         createSticker(createSprite(input.parent),stickerData);
         recreateScene();
      }
      
      private function createSprite(asset:DisplayObject) : Sprite
      {
         var scale:Number = Math.max(shellApi.viewportWidth / asset.width,shellApi.viewportHeight / asset.height) / 5;
         if(PlatformUtils.isMobileOS || scale < 1)
         {
            scale = 1;
         }
         var wrapper:BitmapWrapper = convertToBitmapSprite(asset,null,false,scale);
         wrapper.bitmap.smoothing = true;
         return wrapper.sprite;
      }
      
      private function appliedLook(npc:Entity, stickerData:StickerData) : void
      {
         if(loadingTimer)
         {
            loadingTimer.stop();
            loadingTimer = null;
         }
         if(stickerData.asset.expression != null)
         {
            SkinUtils.setEyeStates(dummy,stickerData.asset.look.getValue("eyeState"),stickerData.asset.expression.pupilState,true);
         }
         TimelineUtils.stopAll(dummy);
         SceneUtil.delay(this,5,Command.create(createNpcSticker,npc,stickerData)).countByUpdate = true;
      }
      
      private function createNpcSticker(npc:Entity, stickerData:StickerData) : void
      {
         var sprite:Sprite = createSprite(EntityUtils.getDisplayObject(npc));
         createSticker(sprite,stickerData);
         recreateScene();
      }
      
      private function createBackground(sprite:Sprite, stickerData:StickerData) : void
      {
         var display:DisplayObjectContainer = EntityUtils.getDisplayObject(bg);
         if(display.numChildren > 0)
         {
            display.removeChildAt(0);
         }
         display.addChild(sprite);
         border.width = sprite.width;
         border.height = sprite.height;
         StickerData(bg.get(StickerData)).asset = stickerData.asset;
         AudioUtils.play(this,"effects/" + "map_scroll.mp3");
         addOverlay();
      }
      
      private function addOverlay() : void
      {
         var overlay:MovieClip = border.parent.getChildAt(border.parent.numChildren - 1) as MovieClip;
         if(overlay == border)
         {
            overlay = new MovieClip();
            border.parent.addChild(overlay);
            overlay.mouseChildren = overlay.mouseEnabled = false;
         }
         var rect:Rectangle = new Rectangle(-border.parent.x,-border.parent.y,shellApi.viewportWidth,shellApi.viewportHeight);
         overlay.graphics.clear();
         if(isNaN(boothData.theme))
         {
            overlay.graphics.beginBitmapFill(boothData.theme);
         }
         else
         {
            overlay.graphics.beginFill(boothData.theme);
         }
         overlay.graphics.drawRect(rect.x,rect.y,rect.width,rect.height);
         rect.copyFrom(border.getBounds(border.parent));
         overlay.graphics.drawRect(rect.x,rect.y,rect.width,rect.height);
         if(header != null)
         {
            header.y = (shellApi.viewportHeight / 2 - rect.height / 2) / 2;
         }
      }
      
      private function createSticker(sprite:Sprite, stickerData:StickerData) : Entity
      {
         var entity:Entity = EntityUtils.createSpatialEntity(this,sprite,scene);
         entity.add(stickerData);
         stickerData.position.positionSpatial(entity.get(Spatial));
         InteractionCreator.addToEntity(entity,["down","up","releaseOutside"]);
         var draggable:Draggable = new Draggable();
         draggable.forward = false;
         draggable.drop.add(updateSticker);
         draggable.drop.add(dropSticker);
         draggable.drag.add(selectSticker);
         entity.add(draggable);
         stickers.push(entity);
         entity.remove(Sleep);
         Display(entity.get(Display)).alpha = stickerData.asset.alpha;
         currentSticker = entity;
         if(currentLayout == null)
         {
            selectSticker(entity);
         }
         return entity;
      }
      
      private function dropSticker(entity:Entity) : void
      {
         AudioUtils.play(this,"effects/" + "majong_swap_01.mp3");
      }
      
      private function setUpBook(entity:Entity, tab:String) : void
      {
         var sprite:Sprite = null;
         var displays:Array = null;
         var asset:* = undefined;
         var sticker:StickerAssetData = null;
         var sheet:StickerSheet = null;
         var clip:MovieClip = null;
         var i:int = 0;
         var j:int = 0;
         var frame:MovieClip = null;
         var book:Book = new Book(1,boothData[tab].length,240,shellApi.viewportHeight);
         book.wrap = true;
         book.rate = 5;
         book.section = 1;
         entity.add(new SpatialAddition()).add(book);
         var sheets:Vector.<StickerSheet> = boothData[tab];
         for(i = 0; i < sheets.length; )
         {
            displays = [];
            sheet = sheets[i];
            sprite = new Sprite();
            sprite.y = i * book.pageHeight;
            for(j = 0; j < sheet.stickers.length; )
            {
               sticker = sheet.stickers[j];
               asset = sticker.asset;
               switch(tab)
               {
                  case "templates":
                     ButtonCreator.createButtonEntity(asset,this,recreateTemplate).add(new Id(sticker.id));
                     break;
                  case "bgs":
                     frame = asset["frame"];
                     clip = new MovieClip();
                     clip.addChild(BitmapUtils.createBitmapSprite(asset.getChildAt(0),1,frame.getBounds(frame)));
                     asset = new MovieClip();
                     ButtonCreator.createButtonEntity(clip,this,selectOption).add(new Id(sticker.id));
                     asset.addChild(clip);
                     sticker.asset = asset;
                     break;
                  default:
                     if(optimize)
                     {
                        addDragToStickerTemplate(EntityUtils.createSpatialEntity(this,convertToBitmapSprite(asset.getChildAt(0),asset).sprite).add(new Id(sticker.id)));
                     }
                     else
                     {
                        addDragToStickerTemplate(EntityUtils.createSpatialEntity(this,asset.getChildAt(0)).add(new Id(sticker.id)));
                     }
               }
               sprite.addChild(asset);
               displays.push(asset);
               j++;
            }
            alignAssets(displays,sheet.columns);
            EntityUtils.createSpatialEntity(this,sprite,EntityUtils.getDisplayObject(entity));
            i++;
         }
      }
      
      private function addTemplateToTab(bitmapData:BitmapData, sceneData:PhotoBoothSceneData) : void
      {
         var sheet:StickerSheet = null;
         var sprite:Sprite = null;
         var i:int = 0;
         var asset:MovieClip = new MovieClip();
         var bitmap:Bitmap = new Bitmap(bitmapData);
         asset.addChild(bitmap);
         bitmap.x = -bitmap.width / 2;
         bitmap.y = -bitmap.height / 2;
         var entity:Entity = getEntityById("templates" + "Tab");
         var book:Book = entity.get(Book);
         var container:DisplayObjectContainer = EntityUtils.getDisplayObject(entity);
         if(tempsSaved % 3 == 0)
         {
            book.numPages++;
            sheet = new StickerSheet();
            sheet.title = "tempSaves";
            boothData.templates.push(sheet);
            sprite = new Sprite();
            sprite.y = container.numChildren * book.pageHeight;
            container.addChild(sprite);
         }
         else
         {
            sprite = container.getChildAt(container.numChildren - 1) as Sprite;
            sheet = boothData.templates[boothData.templates.length - 1];
         }
         sprite.addChild(asset);
         var id:String = "tempSaves" + tempsSaved;
         ButtonCreator.createButtonEntity(asset,this,recreateTemplate,null,null,null,true,true).add(new Id(id));
         var data:StickerAssetData = new StickerAssetData();
         data.id = id;
         data.index = boothData.templates.length;
         data.tab = "templates";
         data.asset = asset;
         sheet.stickers.push(data);
         boothData.templateDatas[id] = sceneData;
         var assets:Array = [];
         for(i = 0; i < sprite.numChildren; )
         {
            assets.push(sprite.getChildAt(i));
            i++;
         }
         alignAssets(assets,1);
         ++tempsSaved;
      }
      
      private function alignAssets(assets:Array, columns:int) : void
      {
         GridAlignment.distributeVerticallyScaled(assets,new Rectangle(20,100,200,shellApi.viewportHeight - 160),columns,20);
      }
      
      private function recreateTemplate(entity:Entity) : void
      {
         var id:String = entity.get(Id).id;
         IAdManager(shellApi.adManager).track(campaign,"TemplateUsed",id);
         currentLayout = boothData.templateDatas[id];
         if(stickers.length > 0)
         {
            deletePhoto(entity,recreateScene);
         }
         else
         {
            recreateScene();
         }
      }
      
      private function setUpSlider(clip:MovieClip) : void
      {
         if(getSystem(BoundsCheckSystem) == null)
         {
            addSystem(new BoundsCheckSystem());
         }
         var slider:MovieClip = clip["slider"];
         var entity:Entity = ButtonCreator.createButtonEntity(slider,this);
         Display(entity.get(Display)).isStatic = false;
         var rect:Rectangle = clip["bar"].getBounds(clip);
         rect.left = rect.left + slider.width / 2;
         rect.right -= slider.width / 2;
         InteractionCreator.addToComponent(slider,["releaseOutside"],entity.get(Interaction));
         var drag:Draggable = new Draggable("x");
         drag.dragging.add(setProperty);
         entity.add(new Slider()).add(new Ratio()).add(drag).add(new MotionBounds(rect)).add(new Id(clip.name));
         trace(entity.getAll());
      }
      
      private function setProperty(entity:Entity) : void
      {
         if(currentSticker == null)
         {
            return;
         }
         var display:Display = currentSticker.get(Display);
         var ratio:Ratio = entity.get(Ratio);
         var currentTool:String = entity.get(Id).id;
         if(currentTool == "alphaSlider")
         {
            setAlpha(display,ratio);
         }
         else
         {
            setLayer(display,ratio);
         }
         unique = true;
      }
      
      private function setAlpha(display:Display, ratio:Ratio, update:Boolean = false) : void
      {
         if(update)
         {
            ratio.decimal = display.alpha;
         }
         else
         {
            display.alpha = ratio.decimal;
            StickerData(currentSticker.get(StickerData)).asset.alpha = display.alpha;
         }
      }
      
      private function setLayer(display:Display, ratio:Ratio, update:Boolean = false) : void
      {
         var index:int = 0;
         if(update)
         {
            ratio.decimal = display.container.getChildIndex(display.displayObject) / (display.container.numChildren - 1);
         }
         else
         {
            index = ratio.decimal * (display.container.numChildren - 1);
            display.container.setChildIndex(display.displayObject,index);
            stickers.splice(stickers.indexOf(currentSticker),1);
            stickers.splice(index,0,currentSticker);
         }
      }
      
      private function updateProperties() : void
      {
         var display:Display = currentSticker.get(Display);
         var ratio:Ratio = getEntityById("alphaSlider").get(Ratio);
         setAlpha(display,ratio,true);
         ratio = getEntityById("layerSlider").get(Ratio);
         setLayer(display,ratio,true);
      }
      
      private function flip(entity:Entity, property:String) : void
      {
         if(currentSticker == null)
         {
            return;
         }
         var _loc3_:String = property;
         var _loc4_:Number = Spatial(currentSticker.get(Spatial))[_loc3_] * -1;
         Spatial(currentSticker.get(Spatial))[_loc3_] = _loc4_;
         updateSticker(entity);
      }
      
      private function selectOption(entity:Entity, position:Point = null) : void
      {
         var popup:ConfirmationDialogBox = null;
         var text:StickerTextData = null;
         var format:TextFormat = null;
         var tab:String = TABS[tabNumber];
         if(tab != "bgs")
         {
            if(stickers.length >= stickerLimit && stickerLimit > 0)
            {
               popup = addChildGroup(new ConfirmationDialogBox(1,"You can not put on any more stickers, delete some before adding more.")) as ConfirmationDialogBox;
               popup.init(content["popupContainer"]);
               return;
            }
         }
         else
         {
            position = new Point();
         }
         var assetData:StickerAssetData = new StickerAssetData();
         assetData.tab = tab;
         assetData.index = indexNumbers[tab];
         assetData.id = entity.get(Id).id;
         var sprite:Sprite = createSprite(EntityUtils.getDisplayObject(entity));
         if(entity.get(Skin))
         {
            assetData.look = SkinUtils.getLook(entity,false);
            assetData.look.fillWithEmpty();
            assetData.pose = indexNumbers["poses"];
            assetData.expression = boothData.expressions[indexNumbers["expressions"]].duplicate();
         }
         if(tab == "textFields")
         {
            text = new StickerTextData();
            format = input.defaultTextFormat;
            text.text = input.text;
            text.font = format.font;
            text.color = format.color as Number;
            text.size = format.size as Number;
            assetData.text = text;
         }
         var spatialData:SpatialData = new SpatialData(entity.get(Spatial));
         sprite.x = spatialData.x = position.x;
         sprite.y = spatialData.y = position.y;
         var info:String = tab == "npcs" ? "pose: " + assetData.pose + " expression: " + indexNumbers["expressions"] + " item: " + indexNumbers["items"] : null;
         var firstLetter:String = tab.substr(0,1).toUpperCase();
         var rest:String = tab.substr(1);
         IAdManager(shellApi.adManager).track(campaign,firstLetter + rest + "StickerPlaced",assetData.id,info);
         if(tab == "bgs")
         {
            createBackground(sprite,new StickerData(spatialData,assetData));
         }
         else
         {
            createSticker(sprite,new StickerData(spatialData,assetData));
         }
         unique = true;
      }
      
      private function updateSticker(entity:Entity) : void
      {
         var rect:Rectangle = null;
         var bounds:Rectangle = null;
         if(entity.get(Button))
         {
            Button(entity.get(Button)).isSelected = false;
         }
         if(currentSticker != null)
         {
            rect = EntityUtils.getDisplayObject(currentSticker).getBounds(scene);
            bounds = border.getBounds(border);
            if(rect.right < bounds.left || rect.left > bounds.right || rect.top > bounds.bottom || rect.bottom < bounds.top)
            {
               deleteSticker(currentSticker);
            }
            else
            {
               StickerData(currentSticker.get(StickerData)).updatePosition(currentSticker.get(Spatial));
            }
            unique = true;
         }
      }
      
      private function selectSticker(sticker:Entity) : void
      {
         AudioUtils.play(this,"effects/" + "majong_single_flip_01.mp3");
         showTab(false);
         currentSticker = clickThroughSticker(sticker);
         if(currentSticker == null)
         {
            deselectTool(null);
            return;
         }
         showTools();
         updateProperties();
         EntityUtils.visible(transformTool);
         var spatial:Spatial = currentSticker.get(Spatial);
         for each(var tool:Entity in transformTool.get(Children).children)
         {
            TargetSpatial(tool.get(TargetSpatial)).target = spatial;
         }
         follow.target = spatial;
         if(transformTool.get(FollowTarget) == null)
         {
            transformTool.add(follow);
         }
      }
      
      private function clickThroughSticker(sticker:Entity) : Entity
      {
         var entity:Entity = null;
         var i:int = 0;
         var bitmap:Bitmap = EntityUtils.getDisplayObject(sticker).getChildAt(0) as Bitmap;
         var alpha:uint = uint(bitmap.bitmapData.getPixel32(int(bitmap.mouseX),int(bitmap.mouseY)) >> 24 & 0xFF);
         var alphaRange:Number = 32;
         if(alpha < alphaRange)
         {
            for(i = stickers.length - 1; i >= 0; )
            {
               entity = stickers[i];
               if(entity != sticker)
               {
                  bitmap = EntityUtils.getDisplayObject(entity).getChildAt(0) as Bitmap;
                  if(bitmap.getRect(bitmap).contains(bitmap.mouseX,bitmap.mouseY))
                  {
                     alpha = uint(bitmap.bitmapData.getPixel32(int(bitmap.mouseX),int(bitmap.mouseY)) >> 24 & 0xFF);
                     if(alpha > alphaRange)
                     {
                        Draggable(entity.get(Draggable)).onDrag();
                        Draggable(sticker.get(Draggable)).onDrop();
                        Interaction(sticker.get(Interaction)).up.addOnce(Draggable(entity.get(Draggable)).onDrop);
                        return entity;
                     }
                  }
               }
               i--;
            }
            Draggable(sticker.get(Draggable)).onDrop();
            return null;
         }
         return sticker;
      }
      
      private function deleteSticker(entity:Entity) : void
      {
         var stickerData:StickerData = null;
         var i:int = 0;
         var bitmap:Bitmap = null;
         if(currentSticker != null)
         {
            AudioUtils.play(this,"effects/" + "metal_crash_impact_01.mp3");
            stickerData = currentSticker.get(StickerData);
            IAdManager(shellApi.adManager).track(campaign,"StickerDeleted",stickerData.asset.tab,stickerData.asset.id);
            i = stickers.indexOf(currentSticker);
            stickers.splice(i,1);
            bitmap = EntityUtils.getDisplayObject(currentSticker).getChildAt(0) as Bitmap;
            bitmap.bitmapData.dispose();
            transformTool.remove(FollowTarget);
            removeEntity(currentSticker);
            deselectTool(null);
            unique = true;
         }
      }
      
      private function deselectTool(entity:Entity) : void
      {
         EntityUtils.visible(transformTool,false);
         currentSticker = null;
         showTools(false);
      }
      
      private function selectTool(entity:Entity) : void
      {
         AudioUtils.play(this,"effects/" + "majong_single_flip_01.mp3");
         Button(entity.get(Button)).isSelected = true;
      }
      
      private function cycleThroughOptions(entity:Entity, direction:int, subTabNumber:int = -1) : void
      {
         var lookData:LookData = null;
         var format:TextFormat = null;
         var tab:String = subTabNumber >= 0 ? entity.get(Id).id : TABS[tabNumber];
         if(tab == "textFields" || boothData[tab].length == 1)
         {
            return;
         }
         AudioUtils.play(this,"effects/" + "bead_curtain_01.mp3");
         var index:int = int(indexNumbers[tab]);
         index += direction;
         if(index >= boothData[tab].length)
         {
            index = 0;
         }
         if(index < 0)
         {
            index = boothData[tab].length - 1;
         }
         indexNumbers[tab] = index;
         if(subTabNumber == -1)
         {
            displayTitle(tab);
         }
         switch(tab)
         {
            case "npcs":
               Id(dummy.get(Id)).id = boothData[tab][index].stickers[0].id;
               Skin(dummy.get(Skin)).revertAll();
               lookData = boothData[tab][index].stickers[0].look.duplicate();
               indexNumbers["expressions"] = 0;
               CharUtils.poseCharacter(dummy,boothData.poses[indexNumbers["poses"]]);
               if(lookData.getAspect("item") == null)
               {
                  lookData.fill(boothData.items[indexNumbers["items"]]);
               }
               else
               {
                  indexNumbers["items"] = 0;
               }
               lookData.emptyAllFill();
               SkinUtils.applyLook(dummy,lookData,true,lookUpdated);
               break;
            case "expressions":
               boothData.expressions[index].applyExpression(dummy);
               break;
            case "items":
               SkinUtils.applyLook(dummy,boothData[tab][index],true);
               break;
            case "poses":
               CharUtils.poseCharacter(dummy,boothData.poses[index]);
               break;
            case "stickers":
            case "bgs":
            case "templates":
               Book(getEntityById(tab + "Tab").get(Book)).page = Book(getEntityById(tab + "Tab").get(Book)).page + direction;
               break;
            case "fonts":
            case "sizes":
            case "colors":
               format = input.getTextFormat();
               format = new TextFormat(boothData.fonts[indexNumbers["fonts"]],boothData.sizes[indexNumbers["sizes"]],boothData.colors[indexNumbers["colors"]]);
               input.defaultTextFormat = format;
               input.setTextFormat(format);
               updateTextCentering();
         }
      }
      
      private function lookUpdated(entity:Entity) : void
      {
         TimelineUtils.stopAll(entity);
      }
      
      private function clickTab(tab:Entity, tabNumber:int, subTab:Boolean = false) : void
      {
         if(this.tabNumber == tabNumber && showingTab && !subTab)
         {
            showTab(false);
            return;
         }
         if(subTab)
         {
            this.subTabNumber = tabNumber;
            return;
         }
         subTab = Boolean(-1);
         this.tabNumber = tabNumber;
         if(showingTab)
         {
            showTab(false,refreshTab);
         }
         else
         {
            refreshTab();
         }
      }
      
      private function refreshTab() : void
      {
         var entity:Entity = null;
         var i:int = 0;
         for(i = 0; i < TABS.length; )
         {
            entity = getEntityById(TABS[i] + "Tab");
            if(entity != null)
            {
               EntityUtils.visible(entity,false);
            }
            i++;
         }
         var tab:String = TABS[tabNumber];
         displayTitle(tab);
         entity = getEntityById(tab + "Tab");
         EntityUtils.visible(entity);
         showTab();
      }
      
      private function displayTitle(tab:String) : void
      {
         if(tab == "textFields")
         {
            nameDisplay.text = "text";
         }
         else if(boothData[tab].length > 0)
         {
            nameDisplay.text = boothData[tab][indexNumbers[tab]].title;
         }
      }
      
      private function showTools(show:Boolean = true) : void
      {
         var y:Number = show ? shellApi.viewportHeight : shellApi.viewportHeight + 100;
         toolTab.remove(Tween);
         TweenUtils.entityTo(toolTab,Spatial,0.25,{"y":y});
      }
      
      private function showTab(show:Boolean = true, onComplete:Function = null) : void
      {
         slidingTab = true;
         var sound:String = show ? "air_pump_release_01.mp3" : "air_pump_intake_01.mp3";
         if(show != showingTab)
         {
            AudioUtils.play(this,"effects/" + sound);
         }
         showingTab = show;
         if(show)
         {
            deselectTool(null);
         }
         setThreshold();
         var x:Number = show ? 0 : -320;
         stickerTab.remove(Tween);
         TweenUtils.entityTo(stickerTab,Spatial,0.25,{
            "x":x,
            "onComplete":Command.create(transitionComplete,onComplete)
         });
      }
      
      private function transitionComplete(onComplete:Function = null) : void
      {
         slidingTab = false;
         if(Boolean(onComplete))
         {
            onComplete();
         }
      }
      
      private function hideTab(entity:Entity) : void
      {
         showTab(false);
      }
      
      private function deletePhoto(entity:Entity, onComplete:Function = null) : void
      {
         var popup:ConfirmationDialogBox = addChildGroup(new ConfirmationDialogBox(2,"Do you want to clear your canvas? You will lose all of your changes if you continue.",Command.create(clearPhoto,onComplete))) as ConfirmationDialogBox;
         popup.init(content["popupContainer"]);
      }
      
      private function clearPhoto(onComplete:Function = null) : void
      {
         var entity:Entity = null;
         var bitmap:Bitmap = null;
         var sprite:Sprite = null;
         var i:int = 0;
         AudioUtils.play(this,"effects/" + "metal_crash_impact_01.mp3");
         if(EntityUtils.getDisplayObject(bg).numChildren > 0)
         {
            sprite = EntityUtils.getDisplayObject(bg).removeChildAt(0) as Sprite;
            bitmap = sprite.getChildAt(0) as Bitmap;
            bitmap.bitmapData.dispose();
            StickerData(bg.get(StickerData)).asset.tab = null;
         }
         for(i = 0; i < stickers.length; )
         {
            entity = stickers[i];
            bitmap = EntityUtils.getDisplayObject(entity).getChildAt(0) as Bitmap;
            bitmap.bitmapData.dispose();
            removeEntity(entity);
            i++;
         }
         stickers = new Vector.<Entity>();
         deselectTool(null);
         if(onComplete != null)
         {
            onComplete();
         }
         unique = false;
      }
      
      private function headerClicked(entity:Entity, headerData:HeaderData) : void
      {
         showTab(false);
         var popup:ConfirmationDialogBox = addChildGroup(new ConfirmationDialogBox(2,boothData.headerData.popup.text)) as ConfirmationDialogBox;
         popup.configData(boothData.headerData.popup.asset,boothData.headerData.popup.prefix,boothData.headerData.popup.confirmText,boothData.headerData.popup.cancelText);
         popup.init(content["popupContainer"]);
         popup.ready.add(Command.create(confirmationReady,boothData.headerData));
      }
      
      private function confirmationReady(popup:ConfirmationDialogBox, headerData:HeaderData) : void
      {
         setUpConfirmButton(popup.screen.okButton,headerData);
      }
      
      private function setUpConfirmButton(clip:DisplayObjectContainer, headerData:HeaderData) : void
      {
         switch(headerData.type)
         {
            case "contest":
               convertSceneToData();
               clip.addEventListener("click",savePicToServer);
               break;
            case "ad":
               clip.addEventListener("click",clickOnAd);
               break;
            case "dev":
               convertSceneToData();
               clip.addEventListener("click",savePicToXML);
         }
      }
      
      private function clickOnAd(e:Event) : void
      {
         shellApi.adManager.visitSponsor(campaign);
      }
      
      private function savePicToServer(e:Event) : void
      {
         if(!unique)
         {
            return;
         }
         IAdManager(shellApi.adManager).track(campaign,"PhotoBoothSubmited");
         var request:DataStoreRequest = DataStoreRequest.gameImageStorageRequest(PNGEncoder.encode(picData),"png",currentLayout.toXML(),campaign);
         shellApi.siteProxy.store(request);
         savedToServer();
      }
      
      private function savePhoto(e:MouseEvent) : void
      {
         var file:FileReference = null;
         showTab(false);
         convertSceneToData();
         AudioUtils.play(this,"effects/" + "photo_shoot_01.mp3");
         if(PlatformUtils.isMobileOS)
         {
            SceneUtil.lockInput(this);
            shellApi.saveBitmapDataToCameraRoll(picData,savedToCameraRoll,Command.create(savedToCameraRoll,false));
         }
         else
         {
            file = new FileReference();
            file.save(PNGEncoder.encode(picData),"PoptropicaPhoto" + ++photoNumber + ".png");
            file.addEventListener("complete",saveComplete);
            if(PlatformUtils.isDesktop && !PlatformUtils.inBrowser && AppConfig.debug)
            {
               file.addEventListener("complete",savePicToXML);
               addTemplateToTab(picData,currentLayout.duplicate());
            }
         }
         IAdManager(shellApi.adManager).track(campaign,"PhotoBoothSaved");
      }
      
      protected function saveComplete(... args) : void
      {
         if(DataUtils.validString(boothData.adCardSaved))
         {
            if(!shellApi.checkHasItem(boothData.adCardSaved,cardType))
            {
               itemGroup.showAndGetItem(boothData.adCardSaved,cardType,null,screen);
            }
         }
      }
      
      private function savedToCameraRoll(success:Boolean = true) : void
      {
         var message:String = success ? "Your photo has been added to your camera roll." : "Your photo failed to save to your camera roll.";
         SceneUtil.lockInput(this,false);
         var popup:ConfirmationDialogBox = addChildGroup(new ConfirmationDialogBox(1,message)) as ConfirmationDialogBox;
         popup.init(content["popupContainer"]);
         popup.removed.add(saveComplete);
      }
      
      private function convertSceneToData() : void
      {
         var stickerData:StickerData = null;
         var rect:Rectangle = border.getBounds(border);
         var caption:CaptionData = new CaptionData("I made this and more at www.poptropica.com","CreativeBlock BB");
         var image:MovieClip = scene.parent as MovieClip;
         image.addChild(caption);
         caption.x = rect.left + rect.width * caption.alignX;
         caption.y = rect.top + rect.height * caption.alignY;
         var quality:Number = 1;
         if(boothData.headerData)
         {
            if(boothData.headerData.type == "dev")
            {
               quality = 0.25;
            }
         }
         else if(PlatformUtils.isDesktop && !PlatformUtils.inBrowser && AppConfig.debug)
         {
            quality = 0.25;
         }
         picData = createBitmapData(image,quality,rect);
         image.removeChild(caption);
         var bgData:StickerData = bg.get(StickerData);
         currentLayout = new PhotoBoothSceneData();
         currentLayout.sceneStickers = new Vector.<StickerData>();
         for each(var sticker:Entity in stickers)
         {
            stickerData = sticker.get(StickerData);
            currentLayout.sceneStickers.push(stickerData.duplicate());
         }
         if(StickerData(bg.get(StickerData)).asset.tab != null)
         {
            stickerData = bg.get(StickerData);
            currentLayout.bg = stickerData.duplicate();
         }
      }
      
      private function savedToServer(... args) : void
      {
         var popup:ConfirmationDialogBox = null;
         unique = false;
         if(boothData.submitPopup != null)
         {
            popup = addChildGroup(new ConfirmationDialogBox(boothData.submitPopup.numBtns,boothData.submitPopup.text)) as ConfirmationDialogBox;
            popup.configData(boothData.submitPopup.asset,boothData.submitPopup.prefix,boothData.submitPopup.confirmText,boothData.submitPopup.cancelText);
            popup.init(content["popupContainer"]);
         }
      }
      
      private function savePicToXML(e:Event) : void
      {
         var byteArray:ByteArray = new ByteArray();
         byteArray.writeUTFBytes(currentLayout.toXML());
         var file:FileReference = new FileReference();
         file.save(byteArray,"PoptropicaPhoto" + photoNumber + ".xml");
      }
   }
}

