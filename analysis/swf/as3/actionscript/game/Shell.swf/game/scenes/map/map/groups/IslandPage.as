package game.scenes.map.map.groups
{
   import ash.core.Entity;
   import com.greensock.easing.Back;
   import com.greensock.easing.Linear;
   import com.greensock.easing.Quad;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.util.Command;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Point;
   import flash.net.SharedObject;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import flash.text.TextField;
   import game.components.Emitter;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ButtonCreator;
   import game.data.PlayerLocation;
   import game.data.comm.PopResponse;
   import game.data.profile.ProfileData;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.scene.template.ContentRetrievalGroup;
   import game.scenes.map.map.IslandProgressLoader;
   import game.ui.elements.ConfirmationDialogBox;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.ProxyUtils;
   import game.util.StringUtil;
   import game.util.TextUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Blast;
   import org.flintparticles.common.displayObjects.PolyStar;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.Rotate;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.RotateVelocity;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.DiscZone;
   
   public class IslandPage extends IslandPopupPage
   {
      
      private var progress:Number = 0;
      
      protected var _contentType:String = "Island";
      
      protected var _contentRetrievalGroup:ContentRetrievalGroup;
      
      public function IslandPage(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override protected function allXMLAssetsLoaded() : void
      {
         this.setupTitle();
         this.setupDescription();
         this.setupMedallion();
         this.setupCompletions();
         this.setupDifficulty();
         this.setupProgress();
         this.setupRestartButton();
         this.setupPlayButton();
      }
      
      private function setupTitle() : void
      {
         var title:TextField = this.pageContainer.getChildByName("title") as TextField;
         title = TextUtils.refreshText(title);
         title.text = String(this.pageXML.title);
      }
      
      private function setupDescription() : void
      {
         var description:TextField = this.pageContainer.getChildByName("description") as TextField;
         description = TextUtils.refreshText(description);
         description.text = String(this.pageXML.description);
      }
      
      private function setupPlayButton() : void
      {
         var contentId:String = null;
         var packagedFileState:String = null;
         var clip:MovieClip = this.pageContainer.getChildByName("button_play") as MovieClip;
         var entity:Entity = ButtonCreator.createButtonEntity(clip,this);
         var display:DisplayObjectContainer = Display(entity.get(Display)).displayObject;
         var interaction:Interaction = entity.get(Interaction);
         var textfield:TextField = TextUtils.refreshText(display.getChildByName("description") as TextField);
         textfield.autoSize = "center";
         _contentRetrievalGroup = new ContentRetrievalGroup();
         _contentRetrievalGroup.setupGroup(this,true,this.groupContainer.parent.parent);
         if(this.pageXML.status == "coming_soon")
         {
            textfield.text = "Coming Soon";
         }
         else if(!PlatformUtils.isMobileOS || super.shellApi.dlcManager == null || AppConfig.ignoreDLC)
         {
            textfield.text = "Play";
            interaction.click.add(playClicked);
         }
         else
         {
            contentId = DataUtils.getString(this.pageXML.island);
            packagedFileState = super.shellApi.dlcManager.getPackagedFileState(contentId);
            trace("IslandPage : packaged file state for " + this.pageXML.island + " : " + packagedFileState);
            if(packagedFileState != null)
            {
               if(packagedFileState == "uncompressed" || super.shellApi.dlcManager.isInstalled(contentId))
               {
                  textfield.text = "Play";
                  interaction.click.add(playClicked);
               }
               else if(!super.shellApi.dlcManager.isFree(this.pageXML.island) && !super.shellApi.dlcManager.isPurchased(contentId))
               {
                  textfield.text = "Buy";
                  interaction.click.add(purchaseClicked);
               }
               else if(packagedFileState == "remoteCompressed")
               {
                  textfield.text = "Download & Play";
                  interaction.click.add(downloadClicked);
               }
               else
               {
                  textfield.text = "Play";
                  interaction.click.add(downloadClicked);
               }
            }
         }
      }
      
      private function setupRestartButton() : void
      {
         var clip:MovieClip = this.pageContainer.getChildByName("button_restart") as MovieClip;
         if(clip)
         {
            ButtonCreator.createButtonEntity(clip,this,restartClicked);
         }
      }
      
      private function restartClicked(button:Entity) : void
      {
         var popup:ConfirmationDialogBox = new ConfirmationDialogBox(2,"Are you sure you want to reset your progress and restart the island?",restartIsland);
         popup.pauseParent = true;
         popup.darkenBackground = true;
         this.parent.addChildGroup(popup);
         popup.init(IslandPopup(this.parent).groupContainer);
      }
      
      private function restartIsland(... args) : void
      {
         var island:String = String(this.pageXML.island);
         this.progress = 0;
         var vars:URLVariables = new URLVariables();
         vars.context = "reset_button:1;island_reset:" + island;
         vars.dimensions = {};
         vars.dimensions["reset_button"] = 1;
         vars.dimensions["island_reset"] = island;
         this.shellApi.track("MapIslandReset",null,null,null,null,null,null,vars);
         this.shellApi.triggerEvent("reset_progress_" + island);
         var entity:Entity = this.getEntityById("progress");
         var display:DisplayObjectContainer = Display(entity.get(Display)).displayObject;
         var bar:DisplayObject = display.getChildByName("bar");
         var background:DisplayObject = display.getChildByName("background");
         var tween:Tween = entity.get(Tween);
         if(!tween)
         {
            tween = new Tween();
            entity.add(tween);
         }
         tween.to(bar,bar.width / background.width * 1.5,{
            "width":0,
            "ease":Quad.easeInOut
         });
         this.shellApi.loadFile(this.shellApi.dataPrefix + "scenes/" + island + "/island.xml",islandResetXMLLoaded);
      }
      
      private function islandResetXMLLoaded(xml:XML) : void
      {
         var as2Format:Boolean = false;
         var island:String = null;
         if(xml)
         {
            as2Format = String(xml.gameVersion) == "AS2";
            island = String(xml.island);
            trace(this,island,"is of format",String(xml.gameVersion));
            this.shellApi.resetIsland(island,Command.create(onIslandResetResponse,xml),as2Format);
         }
      }
      
      private function onIslandResetResponse(response:PopResponse, xml:XML) : void
      {
         var as2Format:Boolean = false;
         var island:String = null;
         var lso:SharedObject = null;
         if(response.succeeded)
         {
            as2Format = String(xml.gameVersion) == "AS2";
            island = String(xml.island);
            island = StringUtil.toUpperCamelCase(island);
            if(!as2Format)
            {
               island += "_as3";
            }
            lso = ProxyUtils.as2lso;
            if(lso)
            {
               if(lso.data)
               {
                  if(lso.data.inventory)
                  {
                     lso.data.inventory[island] = null;
                  }
                  if(lso.data.completedEvents)
                  {
                     lso.data.completedEvents[island] = null;
                  }
               }
            }
            lso.flush();
            if(lso)
            {
               if(lso.data)
               {
                  if(!lso.data.inventory)
                  {
                  }
                  if(!lso.data.completedEvents)
                  {
                  }
               }
            }
         }
      }
      
      private function traceLSO(object:Object, indent:String = "") : void
      {
         var value:* = undefined;
         for(var key in object)
         {
            value = object[key];
            trace(indent + key + " = " + value);
            if(typeof value != "string")
            {
               traceLSO(value,"  ");
            }
         }
      }
      
      private function setupDifficulty() : void
      {
         var entity:Entity = null;
         var tween:Tween = null;
         var difficulty:int = 0;
         var index:int = 0;
         var skull:DisplayObject = null;
         var scaleX:Number = NaN;
         var scaleY:Number = NaN;
         var display:DisplayObjectContainer = this.pageContainer.getChildByName("difficulty") as DisplayObjectContainer;
         if(display)
         {
            entity = EntityUtils.createSpatialEntity(this,display);
            entity.add(new Id("difficulty"));
            tween = new Tween();
            entity.add(tween);
            difficulty = int(this.pageXML.difficulty);
            for(index = 1; index <= 3; )
            {
               skull = display.getChildByName("skull" + index);
               if(skull)
               {
                  scaleX = skull.scaleX;
                  scaleY = skull.scaleY;
                  skull.scaleX = 0;
                  skull.scaleY = 0;
                  if(index <= difficulty)
                  {
                     tween.to(skull,0.5,{
                        "delay":index * 0.25,
                        "scaleX":scaleX,
                        "scaleY":scaleY,
                        "ease":Back.easeOut
                     });
                  }
                  else
                  {
                     skull.visible = false;
                  }
               }
               index++;
            }
         }
      }
      
      private function setupProgress() : void
      {
         var islandProgressLoader:IslandProgressLoader = new IslandProgressLoader(this.shellApi,String(this.pageXML.island));
         islandProgressLoader.loaded.add(progressLoaded);
         islandProgressLoader.load();
      }
      
      private function progressLoaded(islandProgressLoader:IslandProgressLoader) : void
      {
         var entity:Entity = null;
         var background:DisplayObject = null;
         var bar:DisplayObject = null;
         var width:Number = NaN;
         var tween:Tween = null;
         this.progress = islandProgressLoader.progresses[0];
         var display:DisplayObjectContainer = this.pageContainer.getChildByName("progress") as DisplayObjectContainer;
         if(display)
         {
            entity = EntityUtils.createSpatialEntity(this,display);
            entity.add(new Id("progress"));
            background = display.getChildByName("background");
            bar = display.getChildByName("bar");
            bar.width = 0;
            width = background.width * islandProgressLoader.progresses[0];
            tween = new Tween();
            tween.to(bar,width / background.width * 1.5,{
               "width":width,
               "ease":Linear.easeNone
            });
            entity.add(tween);
         }
         islandProgressLoader.destroy();
      }
      
      private function setupMedallion() : void
      {
         var numCompletions:int = 0;
         var display:Display = null;
         var spatial:Spatial = null;
         var clip:MovieClip = null;
         var episode:int = 0;
         var r:Number = NaN;
         var g:Number = NaN;
         var b:Number = NaN;
         var sprite:Sprite = null;
         var scaleX:Number = NaN;
         var scaleY:Number = NaN;
         var tween:Tween = null;
         var emitter2D:Emitter2D = null;
         var emitterEntity:Entity = null;
         var emitterSpatial:Spatial = null;
         var medallion:Entity = this.getEntityById("medallion");
         if(medallion != null)
         {
            numCompletions = int(this.shellApi.profileManager.active.islandCompletes[String(this.pageXML.island)]);
            display = medallion.get(Display);
            spatial = medallion.get(Spatial);
            clip = display.displayObject;
            episode = int(this.pageXML.episode);
            if(episode > 0)
            {
               clip.gotoAndStop(episode);
            }
            if(numCompletions <= 0)
            {
               r = 0.3;
               g = 0.59;
               b = 0.11;
               clip.filters = [new ColorMatrixFilter([r,g,b,0,0,r,g,b,0,0,r,g,b,0,0,0,0,0,1,0])];
            }
            sprite = this.createBitmapSprite(clip);
            Bitmap(sprite.getChildAt(0)).smoothing = true;
            display.displayObject = sprite;
            spatial.x = sprite.x;
            spatial.y = sprite.y;
            spatial.scaleX = sprite.scaleX;
            spatial.scaleY = sprite.scaleY;
            if(numCompletions > 0)
            {
               scaleX = spatial.scaleX;
               scaleY = spatial.scaleY;
               sprite.scaleX += 1;
               sprite.scaleY += 1;
               spatial.scaleX += 1;
               spatial.scaleY += 1;
               tween = new Tween();
               tween.to(spatial,0.5,{
                  "scaleX":scaleX,
                  "scaleY":scaleY,
                  "ease":Back.easeOut
               });
               medallion.add(tween);
               emitter2D = new Emitter2D();
               emitter2D.counter = new Blast(10);
               emitter2D.addInitializer(new ImageClass(PolyStar,[14,8,5,16242231]));
               emitter2D.addInitializer(new Velocity(new DiscZone(new Point(),80,80)));
               emitter2D.addInitializer(new RotateVelocity(-5,5));
               emitter2D.addInitializer(new Lifetime(0.5,1));
               emitter2D.addAction(new Age());
               emitter2D.addAction(new Rotate());
               emitter2D.addAction(new Move());
               emitter2D.addAction(new ScaleImage(1,0.5));
               emitterEntity = EmitterCreator.create(this,sprite.parent,emitter2D);
               emitterSpatial = emitterEntity.get(Spatial);
               emitterSpatial.x = sprite.x;
               emitterSpatial.y = sprite.y;
               Emitter(emitterEntity.get(Emitter)).remove = true;
            }
         }
      }
      
      private function setupCompletions() : void
      {
         var numCompletions:int = 0;
         var entity:Entity = null;
         var complete:TextField = null;
         var bubble:DisplayObject = null;
         var display:DisplayObjectContainer = this.pageContainer.getChildByName("completions") as DisplayObjectContainer;
         if(display)
         {
            numCompletions = int(this.shellApi.profileManager.active.islandCompletes[String(this.pageXML.island)]);
            entity = EntityUtils.createSpatialEntity(this,display);
            entity.add(new Id("completions"));
            complete = TextUtils.refreshText(display.getChildByName("completions") as TextField);
            complete.text = String(numCompletions);
            complete.autoSize = "left";
            bubble = display.getChildByName("bubble");
            bubble.width = complete.width + complete.x * 2;
         }
      }
      
      protected function purchaseClicked(button:Entity = null) : void
      {
         var contentId:String = DataUtils.getString(this.pageXML.island);
         _contentRetrievalGroup.processComplete.addOnce(retrievalResponse);
         _contentRetrievalGroup.purchaseContent(contentId,_contentType,true);
      }
      
      protected function downloadClicked(button:Entity) : void
      {
         var contentId:String = DataUtils.getString(this.pageXML.island);
         _contentRetrievalGroup.processComplete.addOnce(retrievalResponse);
         _contentRetrievalGroup.downloadContent(contentId,_contentType);
      }
      
      protected function retrievalResponse(success:Boolean = false, content:String = "") : void
      {
         if(success)
         {
            this.returnToIslandAndScene();
         }
      }
      
      private function playClicked(entity:Entity) : void
      {
         (entity.get(Interaction) as Interaction).lock = true;
         this.returnToIslandAndScene();
      }
      
      private function returnToIslandAndScene() : void
      {
         var lastLocation:PlayerLocation = null;
         var island:String = "";
         if(this.pageXML && this.pageXML.island)
         {
            island = String(this.pageXML.island);
         }
         var vars:URLVariables = new URLVariables();
         vars.context = "episode_selected:" + island + ";" + "episode_selected_percentage:" + int(this.progress * 100);
         vars.dimensions = {};
         vars.dimensions["episode_selected"] = island;
         vars.dimensions["episode_selected_percentage"] = int(this.progress * 100);
         this.shellApi.track("MapIslandPlayed",null,null,null,null,null,null,vars);
         var lastLoc:* = this.shellApi.profileManager.active.lastScene[island];
         if(lastLoc is PlayerLocation)
         {
            lastLocation = lastLoc;
            this.loadSceneAS3OrAS2(island,lastLocation.scene,lastLocation.locX,lastLocation.locY,lastLocation.direction == "L" ? "left" : "right");
         }
         else
         {
            this.shellApi.loadFile(super.shellApi.dataPrefix + "scenes/" + island + "/island.xml",this.islandXMLLoaded);
         }
      }
      
      private function islandXMLLoaded(xml:XML) : void
      {
         if(!xml)
         {
            return;
         }
         var island:String = String(xml.island);
         var firstScene:XML = XML(xml.firstScene);
         var scene:String = String(firstScene.scene);
         var x:Number = Number(firstScene.x);
         var y:Number = Number(firstScene.y);
         var direction:String = String(firstScene.direction);
         this.loadSceneAS3OrAS2(island,scene,x,y,direction);
      }
      
      private function loadSceneAS3OrAS2(island:String, scene:String, x:Number, y:Number, direction:String) : void
      {
         var sceneClass:Class = null;
         var charLSO:SharedObject = null;
         trace(this,"loadSceneAS3OrAS2()","island=",island,"scene=",scene,"x=",x,"y=",y,"direction=",direction);
         if(scene.indexOf(".") > -1)
         {
            sceneClass = ClassUtils.getClassByName(scene);
            this.shellApi.loadScene(sceneClass,x,y,direction,null,null,onIslandLoadFailure);
         }
         else if(PlatformUtils.inBrowser)
         {
            charLSO = ProxyUtils.as2lso;
            charLSO.data.enteringNewIsland = true;
            charLSO.flush();
            preVisit(island,scene,x,y,direction);
            island = ProxyUtils.convertIslandToAS2Format(island);
            (shellApi.siteProxy as DataStoreProxyPopBrowser).loadAS2Section("gameplay",island,scene,x + "," + y);
         }
      }
      
      private function onIslandLoadFailure() : void
      {
         if(_contentRetrievalGroup)
         {
            _contentRetrievalGroup.processComplete.removeAll();
            _contentRetrievalGroup.closePopup();
         }
      }
      
      private function preVisit(islandName:String, sceneName:String, playerX:Number, playerY:Number, playerDirection:String) : void
      {
         islandName = islandName.charAt(0).toUpperCase() + islandName.substring(1);
         var profile:ProfileData = shellApi.profileManager.active;
         if(profile.isGuest)
         {
            return;
         }
         var postVars:URLVariables = new URLVariables();
         postVars.login = profile.login;
         postVars.pass_hash = profile.pass_hash;
         postVars.dbid = profile.dbid;
         postVars.island = islandName;
         postVars.lastRoom = sceneName;
         postVars.lastx = playerX;
         postVars.lasty = playerY;
         var req:URLRequest = new URLRequest(shellApi.siteProxy.secureHost + "/visit_scene.php");
         req.method = "POST";
         req.data = postVars;
         var loader:URLLoader = new URLLoader(req);
      }
   }
}

