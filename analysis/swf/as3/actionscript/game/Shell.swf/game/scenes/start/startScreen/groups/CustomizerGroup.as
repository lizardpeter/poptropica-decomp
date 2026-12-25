package game.scenes.start.startScreen.groups
{
   import ash.core.Entity;
   import com.greensock.TweenMax;
   import com.greensock.easing.Elastic;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.group.DisplayGroup;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.entity.Sleep;
   import game.components.motion.WaveMotion;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.animation.entity.character.Jump;
   import game.data.animation.entity.character.Pop;
   import game.data.character.CharacterNames;
   import game.data.character.LookAspectData;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.character.PartDefaults;
   import game.data.character.part.PartKeyLibrary;
   import game.proxy.DataStoreProxyPop;
   import game.scene.template.CharacterGroup;
   import game.systems.motion.WaveMotionSystem;
   import game.ui.login.LoginData;
   import game.ui.login.LoginPanel;
   import game.util.ArrayUtils;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.Utils;
   import org.osflash.signals.Signal;
   
   public class CustomizerGroup extends DisplayGroup
   {
      
      private var assetsLoaded:int = 0;
      
      private var partDefaults:PartDefaults = new PartDefaults();
      
      private var names:CharacterNames = new CharacterNames();
      
      private var textField:TextField;
      
      private var firstName:String;
      
      private var lastName:String;
      
      private var island:Entity;
      
      private var buttons:Vector.<Entity> = new Vector.<Entity>(3);
      
      private var tween:Tween;
      
      public var clicked:Signal = new Signal(LookData,String,String);
      
      private var gender:String;
      
      private var character:Entity;
      
      public var newUser:Boolean = true;
      
      public function CustomizerGroup(container:DisplayObjectContainer = null, gender:String = "male")
      {
         super(container);
         this.id = "customizerGroup";
         this.groupPrefix = "scenes/start/startScreen/groups/customizerGroup/";
         this.gender = gender;
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         this.load();
      }
      
      override public function destroy() : void
      {
         this.clicked.removeAll();
         this.clicked = null;
         this.island = null;
         this.buttons = null;
         this.character = null;
         super.destroy();
      }
      
      override public function load() : void
      {
         if(!this.getSystem(WaveMotionSystem))
         {
            this.addSystem(new WaveMotionSystem());
         }
         this.tween = this.getGroupEntityComponent(Tween);
         this.groupContainer.visible = false;
         this.loadFiles(["island.swf","changeAll.swf","changeColors.swf","importLook.swf"],false,true,this.onAssetsLoaded);
      }
      
      private function onAssetsLoaded() : void
      {
         this.setupIsland();
         this.shellApi.loadFile(this.shellApi.assetPrefix + "scenes/start/startScreen/shared/blueButton.swf",this.setupChangeColors);
         this.shellApi.loadFile(this.shellApi.assetPrefix + "scenes/start/startScreen/shared/blueButton.swf",this.setupChangeAll);
         this.shellApi.loadFile(this.shellApi.assetPrefix + "scenes/start/startScreen/shared/blueButton.swf",this.setupImportLook);
         this.shellApi.loadFile(this.shellApi.assetPrefix + "scenes/start/startScreen/shared/greenButton.swf",this.setupDone);
      }
      
      private function checkLimitedParts(lookData:LookData) : void
      {
         for each(var lookAspect:LookAspectData in lookData.lookAspects)
         {
            if(String(lookAspect.value).substr(0,8) == "limited_")
            {
               lookData.removeLookAspect(lookAspect.id,lookAspect.value);
            }
         }
      }
      
      private function handleLogin(loginData:LoginData) : void
      {
         var partKeyLibrary:PartKeyLibrary = null;
         var lookConverter:LookConverter = new LookConverter();
         if(shellApi.siteProxy is DataStoreProxyPop)
         {
            partKeyLibrary = DataStoreProxyPop(shellApi.siteProxy).partKeyLibrary;
         }
         var lookData:LookData = lookConverter.lookDataFromLookString(loginData.look,null,partKeyLibrary,true);
         checkLimitedParts(lookData);
         SkinUtils.applyLook(this.character,lookData,true);
         this.firstName = loginData.firstName;
         this.lastName = loginData.lastName;
         this.textField.text = this.firstName + " " + this.lastName;
         this.newUser = false;
         closeLogin();
      }
      
      private function closeLogin() : void
      {
         var group:LoginPanel = super.getGroupById(LoginPanel.GROUP_ID,this) as LoginPanel;
         if(group)
         {
            super.removeGroup(group,true);
         }
      }
      
      private function setupIsland() : void
      {
         var i:int = 0;
         var rock:Entity = null;
         var wave:WaveMotion = null;
         var clip:MovieClip = this.getAsset("island.swf",true);
         clip.y = 150 + this.shellApi.viewportHeight;
         this.groupContainer.addChild(clip);
         this.island = EntityUtils.createSpatialEntity(this,clip);
         for(i = 1; i <= 2; )
         {
            rock = EntityUtils.createSpatialEntity(this,clip["rock" + i]);
            rock.add(new SpatialAddition());
            wave = new WaveMotion();
            wave.data.push(new WaveMotionData("y",5,0.025,"sin",(i - 1) * 0.6));
            wave.data.push(new WaveMotionData("rotation",20,Utils.randNumInRange(0.01,0.025),"sin",Utils.randNumInRange(0,1)));
            rock.add(wave);
            i++;
         }
         var format:TextFormat = new TextFormat("CreativeBlock BB",22,16777215,null,null,null,null,null,"center");
         this.textField = new TextField();
         this.textField.setTextFormat(format);
         this.textField.defaultTextFormat = format;
         this.textField.mouseEnabled = false;
         this.textField.autoSize = "center";
         this.textField.multiline = true;
         this.textField.wordWrap = false;
         this.textField.embedFonts = true;
         this.textField.antiAliasType = "normal";
         this.randomizeName();
         this.textField.x = -textField.width * 0.5;
         this.textField.y = -45;
         clip.addChild(this.textField);
         var interaction:Interaction = InteractionCreator.addToEntity(this.island,["down"],clip.island.nameText);
         interaction.down.add(randomizeName);
         var characterGroup:CharacterGroup = super.getGroupById("characterGroup") as CharacterGroup;
         if(!characterGroup)
         {
            characterGroup = new CharacterGroup();
            characterGroup.setupGroup(this);
         }
         var lookData:LookData = new LookData();
         this.partDefaults.randomLookData(lookData,gender);
         characterGroup.createDummy("newPlayer",lookData,"right","",clip,this,this.characterLoaded,true,0.72);
      }
      
      private function characterLoaded(entity:Entity) : void
      {
         this.character = entity;
         var spatial:Spatial = this.character.get(Spatial);
         spatial.y = -150;
         var sleep:Sleep = this.character.get(Sleep);
         sleep.sleeping = false;
         sleep.ignoreOffscreenSleep = true;
         this.checkLoading();
      }
      
      private function randomizeName(... args) : void
      {
         this.firstName = ArrayUtils.getRandomElement(this.names.firstNames);
         this.lastName = ArrayUtils.getRandomElement(this.names.lastNames);
         this.textField.text = this.firstName + " " + this.lastName;
      }
      
      private function setupImportLook(clip:MovieClip) : void
      {
         this.groupContainer.addChild(clip);
         clip.scaleX = 1.25;
         clip.scaleY = 1.25;
         clip.x = -300;
         clip.y = 170 + this.shellApi.viewportHeight;
         var entity:Entity = ButtonCreator.createButtonEntity(clip,this,this.onImportLookClicked,null,null,null,false,true,2);
         entity.add(new SpatialAddition());
         entity.get(Interaction).over.add(onOver);
         var wave:WaveMotion = new WaveMotion();
         wave.data.push(new WaveMotionData("y",10,0.05,"sin",1.2));
         entity.add(wave);
         this.buttons[2] = entity;
         var display:DisplayObjectContainer = entity.get(Display).displayObject;
         EntityUtils.syncSpatial(entity.get(Spatial),display);
         var asset:MovieClip = this.getAsset("importLook.swf",true);
         asset.scaleX = 0.7;
         asset.scaleY = 0.7;
         display.addChild(asset);
         var textField:TextField = new TextField();
         textField.mouseEnabled = false;
         textField.autoSize = "center";
         textField.multiline = true;
         textField.wordWrap = false;
         textField.embedFonts = true;
         textField.antiAliasType = "normal";
         textField.htmlText = this.shellApi.languageManager.get("island.startScreen.importLook");
         textField.x = -textField.width * 0.5;
         display.addChild(textField);
         this.checkLoading();
      }
      
      private function onImportLookClicked(entity:Entity) : void
      {
         var group:LoginPanel = null;
         if(super.getGroupById(LoginPanel.GROUP_ID,this) == null)
         {
            group = new LoginPanel(super.container.parent) as LoginPanel;
            group.loggedIn.add(handleLogin);
            super.addChildGroup(group);
         }
      }
      
      private function setupChangeAll(clip:MovieClip) : void
      {
         this.groupContainer.addChild(clip);
         clip.scaleX = 1.25;
         clip.scaleY = 1.25;
         clip.x = -300;
         clip.y = -110 + this.shellApi.viewportHeight;
         var entity:Entity = ButtonCreator.createButtonEntity(clip,this,this.onChangeAllClicked,null,null,null,false,true,2);
         entity.add(new SpatialAddition());
         entity.get(Interaction).over.add(onOver);
         var wave:WaveMotion = new WaveMotion();
         wave.data.push(new WaveMotionData("y",10,0.05,"sin",0));
         entity.add(wave);
         this.buttons[0] = entity;
         var display:DisplayObjectContainer = entity.get(Display).displayObject;
         EntityUtils.syncSpatial(entity.get(Spatial),display);
         var asset:MovieClip = this.getAsset("changeAll.swf",true);
         asset.scaleX = 0.75;
         asset.scaleY = 0.75;
         display.addChild(asset);
         var textField:TextField = new TextField();
         textField.mouseEnabled = false;
         textField.autoSize = "center";
         textField.multiline = true;
         textField.wordWrap = false;
         textField.embedFonts = true;
         textField.antiAliasType = "normal";
         textField.htmlText = this.shellApi.languageManager.get("island.startScreen.changeAll");
         textField.x = -textField.width * 0.5;
         display.addChild(textField);
         this.checkLoading();
      }
      
      private function onChangeAllClicked(entity:Entity) : void
      {
         this.shellApi.track("ChangeCharacterClicked");
         AudioUtils.play(this,"effects/roll_dice_01.mp3",1,false,"effects");
         SkinUtils.setRandomSkin(this.character,this.partDefaults,this.gender);
         CharUtils.setAnim(this.character,Pop);
         this.randomizeName();
      }
      
      private function setupChangeColors(clip:MovieClip) : void
      {
         this.groupContainer.addChild(clip);
         clip.scaleX = 1.25;
         clip.scaleY = 1.25;
         clip.x = -300;
         clip.y = 30 + this.shellApi.viewportHeight;
         var entity:Entity = ButtonCreator.createButtonEntity(clip,this,this.onChangeColorsClicked,null,null,null,false,true,2);
         entity.add(new SpatialAddition());
         entity.get(Interaction).over.add(onOver);
         var wave:WaveMotion = new WaveMotion();
         wave.data.push(new WaveMotionData("y",10,0.05,"sin",0.6));
         entity.add(wave);
         this.buttons[1] = entity;
         var display:DisplayObjectContainer = entity.get(Display).displayObject;
         EntityUtils.syncSpatial(entity.get(Spatial),display);
         var asset:MovieClip = this.getAsset("changeColors.swf",true);
         asset.scaleX = 0.75;
         asset.scaleY = 0.75;
         display.addChild(asset);
         var textField:TextField = new TextField();
         textField.mouseEnabled = false;
         textField.autoSize = "center";
         textField.multiline = true;
         textField.wordWrap = false;
         textField.embedFonts = true;
         textField.antiAliasType = "normal";
         textField.htmlText = this.shellApi.languageManager.get("island.startScreen.changeColors");
         textField.x = -textField.width * 0.5;
         display.addChild(textField);
         this.checkLoading();
      }
      
      private function onChangeColorsClicked(entity:Entity) : void
      {
         AudioUtils.play(this,"effects/change_colors_01.mp3",1,false,"effects");
         SkinUtils.setRandomSkinColors(this.character);
         CharUtils.setAnim(this.character,Pop);
      }
      
      private function setupDone(clip:MovieClip) : void
      {
         this.groupContainer.addChild(clip);
         clip.scaleX = 1.25;
         clip.scaleY = 1.25;
         clip.x = 300;
         clip.y = 30 + this.shellApi.viewportHeight;
         var entity:Entity = ButtonCreator.createButtonEntity(clip,this,this.onDoneClicked,null,null,null,false,true,2);
         entity.add(new SpatialAddition());
         entity.get(Interaction).over.add(onOver);
         var wave:WaveMotion = new WaveMotion();
         wave.data.push(new WaveMotionData("y",10,0.05,"sin",1.7999999999999998));
         entity.add(wave);
         this.buttons[3] = entity;
         var display:DisplayObjectContainer = entity.get(Display).displayObject;
         EntityUtils.syncSpatial(entity.get(Spatial),display);
         var textField:TextField = new TextField();
         textField.mouseEnabled = false;
         textField.autoSize = "center";
         textField.multiline = true;
         textField.wordWrap = false;
         textField.embedFonts = true;
         textField.antiAliasType = "normal";
         textField.htmlText = this.shellApi.languageManager.get("island.startScreen.done");
         textField.x = -textField.width * 0.5;
         textField.y = -textField.height * 0.5;
         display.addChild(textField);
         this.checkLoading();
      }
      
      private function onDoneClicked(entity:Entity) : void
      {
         AudioUtils.play(this,"effects/points_ping_02d.mp3",1,false,"effects");
         this.clicked.dispatch(SkinUtils.getLook(this.character),this.firstName,this.lastName);
         CharUtils.setAnim(this.character,Jump);
         SceneUtil.addTimedEvent(this,new TimedEvent(0.2,1,addMotion));
         for each(entity in this.buttons)
         {
            entity.get(Interaction).lock = true;
         }
      }
      
      private function checkLoading() : void
      {
         var spatial:Spatial = null;
         var tween:TweenMax = null;
         if(++this.assetsLoaded == 5)
         {
            spatial = this.buttons[0].get(Spatial);
            tween = this.tween.to(spatial,1,{
               "y":spatial.y - this.shellApi.viewportHeight,
               "ease":Elastic.easeOut,
               "easeParams":[0,0.5]
            });
            tween.delay = 0;
            spatial = this.buttons[1].get(Spatial);
            tween = this.tween.to(spatial,1,{
               "y":spatial.y - this.shellApi.viewportHeight,
               "ease":Elastic.easeOut,
               "easeParams":[0,0.5]
            });
            tween.delay = 0.05;
            spatial = this.island.get(Spatial);
            tween = this.tween.to(spatial,1,{
               "y":spatial.y - this.shellApi.viewportHeight,
               "ease":Elastic.easeOut,
               "easeParams":[0,0.5]
            });
            tween.delay = 0.1;
            spatial = this.buttons[2].get(Spatial);
            tween = this.tween.to(spatial,1,{
               "y":spatial.y - this.shellApi.viewportHeight,
               "ease":Elastic.easeOut,
               "easeParams":[0,0.5]
            });
            tween.delay = 0.15000000000000002;
            spatial = this.buttons[3].get(Spatial);
            tween = this.tween.to(spatial,1,{
               "y":spatial.y - this.shellApi.viewportHeight,
               "ease":Elastic.easeOut,
               "easeParams":[0,0.5]
            });
            tween.delay = 0.2;
            this.groupContainer.visible = true;
            this.loaded();
         }
      }
      
      private function onOver(entity:Entity) : void
      {
         AudioUtils.play(this,"effects/ui_roll_over.mp3",1,false,"effects");
      }
      
      public function close() : void
      {
         var spatial:Spatial = null;
         var tween:TweenMax = null;
         spatial = this.buttons[0].get(Spatial);
         tween = this.tween.to(spatial,1,{
            "y":spatial.y + this.shellApi.viewportHeight,
            "ease":Elastic.easeIn,
            "easeParams":[0,0.5]
         });
         tween.delay = 0;
         spatial = this.buttons[1].get(Spatial);
         tween = this.tween.to(spatial,1,{
            "y":spatial.y + this.shellApi.viewportHeight,
            "ease":Elastic.easeIn,
            "easeParams":[0,0.5]
         });
         tween.delay = 0.05;
         spatial = this.island.get(Spatial);
         tween = this.tween.to(spatial,1,{
            "y":spatial.y + this.shellApi.viewportHeight,
            "ease":Elastic.easeIn,
            "easeParams":[0,0.5]
         });
         tween.delay = 0.1;
         spatial = this.buttons[2].get(Spatial);
         tween = this.tween.to(spatial,1,{
            "y":spatial.y + this.shellApi.viewportHeight,
            "ease":Elastic.easeIn,
            "easeParams":[0,0.5]
         });
         tween.delay = 0.15000000000000002;
         spatial = this.buttons[3].get(Spatial);
         tween = this.tween.to(spatial,1,{
            "y":spatial.y + this.shellApi.viewportHeight,
            "ease":Elastic.easeIn,
            "easeParams":[0,0.5],
            "onComplete":this.parent.removeGroup,
            "onCompleteParams":[this]
         });
         tween.delay = 0.2;
      }
      
      private function addMotion() : void
      {
         var motion:Motion = new Motion();
         motion.velocity.y = -600;
         motion.acceleration.y = 1700;
         this.character.add(motion);
      }
   }
}

