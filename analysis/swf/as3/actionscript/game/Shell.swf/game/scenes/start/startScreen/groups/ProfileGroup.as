package game.scenes.start.startScreen.groups
{
   import ash.core.Entity;
   import com.greensock.TweenMax;
   import com.greensock.easing.Elastic;
   import com.poptropica.Assert;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.group.DisplayGroup;
   import engine.util.Command;
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.motion.WaveMotion;
   import game.components.ui.Button;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.character.PlayerLook;
   import game.data.profile.ProfileData;
   import game.scene.template.CharacterGroup;
   import game.systems.motion.WaveMotionSystem;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import org.osflash.signals.Signal;
   
   public class ProfileGroup extends DisplayGroup
   {
      
      private var bitmaps:Vector.<Bitmap> = new Vector.<Bitmap>();
      
      private var deleteProfile:Boolean;
      
      private var display:DisplayObjectContainer;
      
      private var PROFILE_OFFSET_X:int = 157;
      
      private var converter:LookConverter = new LookConverter();
      
      private var dummy:Entity;
      
      private var warning:Entity;
      
      private var warningButton:Entity;
      
      private var profiles:Array = [];
      
      private var profileCount:int = 0;
      
      public var clicked:Signal = new Signal(ProfileData);
      
      private var tween:Tween;
      
      public function ProfileGroup(container:DisplayObjectContainer = null, deleteProfile:Boolean = false)
      {
         super(container);
         this.id = "profileGroup";
         this.groupPrefix = "scenes/start/startScreen/groups/profileGroup/";
         this.deleteProfile = deleteProfile;
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         this.load();
      }
      
      override public function destroy() : void
      {
         this.container.removeChild(this.display);
         for each(var bitmap:Bitmap in this.bitmaps)
         {
            bitmap.bitmapData.dispose();
            bitmap.bitmapData = null;
         }
         this.bitmaps = null;
         super.destroy();
      }
      
      override public function load() : void
      {
         this.loadFiles(["profile.swf"],false,true,this.loaded);
      }
      
      override public function loaded() : void
      {
         super.loaded();
         if(!this.getSystem(WaveMotionSystem))
         {
            this.addSystem(new WaveMotionSystem());
         }
         this.display = this.getAsset("profile.swf",true);
         this.container.addChild(this.display);
         this.display.y += 50;
         this.tween = this.getGroupEntityComponent(Tween);
         this.setupOverwriteWarning();
         this.setupProfiles();
      }
      
      private function setupOverwriteWarning() : void
      {
         var interaction:Interaction = null;
         var clip:MovieClip = this.display["warning"];
         if(this.deleteProfile)
         {
            this.warning = EntityUtils.createSpatialEntity(this,clip);
            this.warningButton = ButtonCreator.createButtonEntity(clip["close"],this,closeWarning,null,null,null,true,true,2);
            interaction = this.warningButton.get(Interaction);
            interaction.over.add(onOver);
            interaction.lock = true;
         }
         else
         {
            this.display.removeChild(clip);
         }
      }
      
      private function closeWarning(entity:Entity) : void
      {
         this.shellApi.track("UserProfileDeleted");
         AudioUtils.play(this,"effects/ui_button_click.mp3",1,false,"effects");
         this.removeEntity(entity);
         this.removeEntity(this.warning);
         var i:int = this.profiles.length - 1;
         i;
         while(i > -1)
         {
            entity = this.getEntityById("profile" + i);
            entity.get(Interaction).lock = false;
            i--;
         }
      }
      
      private function setupProfiles() : void
      {
         var step:String = null;
         var characterGroup:CharacterGroup = null;
         for each(var profileData:ProfileData in this.shellApi.profileManager.profiles)
         {
            if(profileData.profileComplete)
            {
               this.profiles.push(profileData);
            }
         }
         PROFILE_OFFSET_X = 300 - 143 * ((this.profiles.length - 1) / 5);
         if(this.profiles.length == 1)
         {
            this.clicked.dispatch(this.profiles[0]);
            this.parent.removeGroup(this);
         }
         else
         {
            step = "sortProfiles";
            try
            {
               this.profiles.sort(this.sortProfiles);
               step = "setupCharacterGroup";
               characterGroup = this.getGroupById("characterGroup") as CharacterGroup;
               if(!characterGroup)
               {
                  characterGroup = new CharacterGroup();
                  characterGroup.setupGroup(this);
               }
               step = "createDummy";
               this.dummy = characterGroup.createDummy("dummy",new LookData(),"right","",this.display,this,dummyLoaded,true,0.72,"portrait");
               this.dummy.get(Display).alpha = 0;
            }
            catch(e:Error)
            {
               Assert.error("ProfileSelectionApplyLookError",step);
            }
         }
      }
      
      private function sortProfiles(data1:ProfileData, data2:ProfileData) : int
      {
         var index1:int = int(data1.login.replace("default",""));
         var index2:int = int(data2.login.replace("default",""));
         return index1 < index2 ? -1 : 1;
      }
      
      private function dummyLoaded(dummy:Entity) : void
      {
         this.dummy.get(Spatial).y = -30;
         this.createProfileButton();
      }
      
      private function createProfileButton() : void
      {
         this.loadFile("profileButton.swf",this.buttonLoaded);
      }
      
      private function buttonLoaded(clip:MovieClip) : void
      {
         var profileData:ProfileData = null;
         var textField:TextField = null;
         var entity:Entity = null;
         var offsetX:Number = NaN;
         var numProfiles:int = 0;
         var spatial:Spatial = null;
         var tweenMax:TweenMax = null;
         var interaction:Interaction = null;
         var step:String = "getProfileData";
         try
         {
            profileData = this.profiles[this.profileCount];
            step = "addButton";
            clip.y = this.shellApi.viewportHeight;
            this.display.addChildAt(clip,0);
            step = "addNameLabel";
            textField = new TextField();
            textField.text = profileData.avatarFirstName + "\n" + profileData.avatarLastName;
            textField.setTextFormat(new TextFormat("CreativeBlock BB",30,16777215,null,null,null,null,null,"center"));
            textField.x = -140;
            textField.y = 100;
            textField.width = 280;
            textField.embedFonts = true;
            clip.addChild(textField);
            clip.scaleX = clip.scaleY = 1 - 0.4 * ((this.profiles.length - 1) / 5);
            step = "createButton";
            entity = ButtonCreator.createButtonEntity(clip,this,onClick,null,null,null,false,false);
            entity.get(Button).value = this.profiles[this.profileCount];
            entity.add(new Id("profile" + this.profileCount));
            clip.mouseChildren = true;
            clip.mouseEnabled = false;
            addWaveMotion(entity,this.profileCount);
            step = "addTween";
            offsetX = 0;
            numProfiles = int(this.profiles.length);
            if(numProfiles % 2)
            {
               numProfiles--;
            }
            else
            {
               offsetX = PROFILE_OFFSET_X / 2;
            }
            spatial = entity.get(Spatial);
            spatial.x = (this.profileCount - numProfiles / 2) * PROFILE_OFFSET_X + offsetX;
            tweenMax = this.tween.to(spatial,1,{
               "y":0,
               "ease":Elastic.easeOut,
               "easeParams":[0,0.5]
            });
            tweenMax.delay = this.profileCount * 0.05;
            step = "addInteraction";
            interaction = entity.get(Interaction);
            interaction.over.add(onOver);
            if(this.deleteProfile)
            {
               interaction.lock = true;
            }
            if(++this.profileCount < this.profiles.length)
            {
               step = "createProfileButton";
               this.createProfileButton();
            }
            else
            {
               if(this.deleteProfile)
               {
                  step = "showWarning";
                  this.warningButton.get(Interaction).lock = false;
               }
               this.profileCount = 0;
               addAvatars();
            }
         }
         catch(e:Error)
         {
            Assert.error("ProfileSelectionApplyLookError",step);
         }
      }
      
      private function addAvatars() : void
      {
         var entity:Entity = null;
         if(this.profileCount < this.profiles.length)
         {
            entity = super.getEntityById("profile" + this.profileCount);
            addAvatar(entity,this.profiles[this.profileCount]);
            this.profileCount++;
         }
         else
         {
            this.removeEntity(this.dummy);
            this.dummy = null;
            this.converter = null;
         }
      }
      
      private function addAvatar(buttonEntity:Entity, profileData:ProfileData) : void
      {
         var step:String = null;
         var lookData:LookData = null;
         try
         {
            if(!profileData.look)
            {
               profileData.look = new PlayerLook();
            }
            step = "convertLook";
            lookData = this.converter.lookDataFromPlayerLook(profileData.look);
            lookData.fillWithEmpty();
            step = "applyLook";
            SkinUtils.applyLook(this.dummy,lookData,true,Command.create(this.waitForPartUpdate,buttonEntity));
         }
         catch(e:Error)
         {
            Assert.error("ProfileSelectionAddAvatarError",step);
         }
      }
      
      private function waitForPartUpdate(dummy:Entity, buttonEntity:Entity) : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(0.1,1,Command.create(lookLoaded,dummy,buttonEntity)));
      }
      
      private function lookLoaded(dummy:Entity, buttonEntity:Entity) : void
      {
         var buttonDisplay:Display = null;
         var clip:MovieClip = null;
         var display:Display = null;
         var bitmap:Bitmap = null;
         var step:String = "setEyes";
         try
         {
            buttonDisplay = buttonEntity.get(Display);
            clip = buttonDisplay.displayObject;
            SkinUtils.setEyeStates(this.dummy,SkinUtils.getSkinPart(dummy,"eyeState").permanent + "_still");
            step = "createBitmap";
            display = this.dummy.get(Display);
            bitmap = BitmapUtils.createBitmap(display.displayObject,2);
            DisplayObjectContainer(clip["empty"]).addChild(bitmap);
            this.bitmaps.push(bitmap);
            bitmap.alpha = 0;
            this.tween.to(bitmap,0.5,{"alpha":1});
            addAvatars();
         }
         catch(e:Error)
         {
            Assert.error("ProfileSelectionSetupLookButtonError",step);
         }
      }
      
      private function onOver(entity:Entity) : void
      {
         AudioUtils.play(this,"effects/ui_roll_over.mp3",1,false,"effects");
      }
      
      private function onClick(entity:Entity) : void
      {
         AudioUtils.play(this,"effects/ui_button_click.mp3",1,false,"effects");
         var profile:ProfileData = entity.get(Button).value;
         this.clicked.dispatch(profile);
         this.close(entity);
      }
      
      public function close(entity:Entity) : void
      {
         var tweenMax:TweenMax = null;
         var i:int = 0;
         var profileEntity:Entity = null;
         var object:Object = {
            "y":this.shellApi.viewportHeight,
            "ease":Elastic.easeIn,
            "easeParams":[0,0.5]
         };
         var delay:int = 0;
         for(i = 0; i < this.profileCount; )
         {
            profileEntity = this.getEntityById("profile" + i);
            if(!entity || profileEntity != entity)
            {
               tweenMax = this.tween.to(profileEntity.get(Spatial),0.7,object);
               tweenMax.delay = delay++ * 0.05;
            }
            i++;
         }
         SceneUtil.addTimedEvent(this,new TimedEvent(0.7,1,Command.create(this.parent.removeGroup,this)));
      }
      
      private function addWaveMotion(entity:Entity, i:int) : void
      {
         entity.add(new SpatialAddition());
         var wave:WaveMotion = new WaveMotion();
         entity.add(wave);
         wave.data.push(new WaveMotionData("y",10,0.05,"sin",i * 1));
      }
   }
}

