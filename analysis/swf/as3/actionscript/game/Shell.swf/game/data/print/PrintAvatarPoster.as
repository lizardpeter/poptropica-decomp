package game.data.print
{
   import ash.core.Entity;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.DisplayGroup;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.geom.Rectangle;
   import flash.net.URLRequest;
   import flash.printing.PrintJob;
   import flash.printing.PrintJobOptions;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import game.components.entity.Sleep;
   import game.components.entity.character.animation.AnimationControl;
   import game.components.entity.character.part.eye.Eyes;
   import game.components.timeline.Timeline;
   import game.scene.template.CharacterGroup;
   import game.util.CharUtils;
   import game.util.ClassUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class PrintAvatarPoster
   {
      
      private var shellApi:ShellApi;
      
      private var isSwf:Boolean;
      
      private var group:DisplayGroup;
      
      private var avatar:Entity;
      
      private var container:Sprite;
      
      private var posterHolder:Sprite;
      
      private var poster:Sprite;
      
      private var xPos:Number;
      
      private var yPos:Number;
      
      private var avatarScaleX:Number;
      
      private var avatarScaleY:Number;
      
      private var avatarRotation:Number;
      
      private var avatarPose:String;
      
      private var avatarFrame:int;
      
      private var eyesState:String;
      
      private var eyesRotation:Number;
      
      private var mouthFrame:String;
      
      private var printDelay:Number = 1;
      
      private var testing:Boolean = false;
      
      public function PrintAvatarPoster(param1:ShellApi, param2:String, param3:Number, param4:Number, param5:Number, param6:Number, param7:Number, param8:String = null, param9:uint = 0, param10:* = null, param11:Number = 0, param12:String = null)
      {
         super();
         trace("PrintPoster: path: " + param2);
         this.shellApi = param1;
         xPos = param3;
         yPos = param4;
         avatarScaleX = param5;
         avatarScaleY = param6;
         avatarRotation = param7;
         avatarPose = param8;
         avatarFrame = param9;
         eyesState = param10;
         eyesRotation = param11;
         mouthFrame = param12;
         isSwf = param2.indexOf("swf") != -1;
         var _loc16_:Stage = param1.screenManager.sceneContainer.stage;
         container = Sprite(_loc16_.addChild(new Sprite()));
         posterHolder = Sprite(container.addChild(new Sprite()));
         poster = Sprite(posterHolder.addChild(new Sprite()));
         var _loc13_:Loader = new Loader();
         var _loc15_:URLRequest = new URLRequest(param1.assetPrefix + param2);
         var _loc14_:LoaderContext = new LoaderContext(false,ApplicationDomain.currentDomain,null);
         _loc13_.contentLoaderInfo.addEventListener("complete",onLoadPoster);
         _loc13_.contentLoaderInfo.addEventListener("ioError",ioErrorHandler);
         _loc13_.load(_loc15_,_loc14_);
      }
      
      private function ioErrorHandler(param1:IOErrorEvent) : void
      {
         param1.currentTarget.removeEventListener("complete",onLoadPoster);
         param1.currentTarget.removeEventListener("ioError",ioErrorHandler);
         trace("PrintPoster: load error");
      }
      
      private function onLoadPoster(param1:Event) : void
      {
         var _loc3_:MovieClip = null;
         param1.currentTarget.removeEventListener("complete",onLoadPoster);
         param1.currentTarget.removeEventListener("ioError",ioErrorHandler);
         var _loc2_:Loader = param1.currentTarget.loader;
         trace("PrintPoster: load success : " + _loc2_);
         if(isSwf && shellApi.profileManager.active.avatarFirstName)
         {
            if(MovieClip(_loc2_.content)["firstName"] != null)
            {
               MovieClip(_loc2_.content)["firstName"].text = shellApi.profileManager.active.avatarFirstName;
            }
            if(MovieClip(_loc2_.content)["lastName"] != null)
            {
               MovieClip(_loc2_.content)["lastName"].text = shellApi.profileManager.active.avatarLastName;
            }
         }
         poster.addChild(_loc2_);
         poster.x = -_loc2_.width / 2;
         poster.y = -_loc2_.height / 2;
         if(testing)
         {
            container.x = 480 - xPos / 3;
            container.y = 320 - yPos / 3;
         }
         else
         {
            container.x = -3 * _loc2_.width;
            container.y = -3 * _loc2_.height;
         }
         var _loc4_:CharacterGroup = new CharacterGroup();
         group = new DisplayGroup(MovieClip(_loc2_.content));
         shellApi.sceneManager.currentScene.addChildGroup(group);
         _loc4_.setupGroup(group,MovieClip(_loc2_.content));
         avatar = _loc4_.createNpcPlayer(onLoadAvatar,null,null,"portrait");
         if(_loc2_.content["foreground"])
         {
            trace("PrintPoster: move foreground");
            _loc3_ = avatar.get(Display).displayObject;
            _loc3_.parent.swapChildren(_loc3_,_loc2_.content["foreground"]);
         }
      }
      
      private function onLoadAvatar(param1:Entity) : void
      {
         var _loc3_:Class = null;
         var _loc2_:Timeline = null;
         var _loc4_:Eyes = null;
         trace("PrintPoster: avatar load success: pos: " + xPos + "," + yPos);
         trace("PrintPoster: avatar size: " + avatar.get(Spatial).width + "," + avatar.get(Spatial).height);
         avatar.get(Spatial).x = xPos;
         avatar.get(Spatial).y = yPos;
         avatar.get(Spatial).rotation = avatarRotation;
         avatar.get(Spatial).scaleX = avatarScaleX * 0.36;
         avatar.get(Spatial).scaleY = avatarScaleY * 0.36;
         if(avatarPose)
         {
            trace("PrintPoster: avatar pose: " + avatarPose + " at frame: " + avatarFrame);
            _loc3_ = ClassUtils.getClassByName("game.data.animation.entity.character." + avatarPose);
            CharUtils.setAnim(avatar,_loc3_);
            _loc2_ = CharUtils.getTimeline(avatar);
            _loc2_.gotoAndStop(avatarFrame);
         }
         if(eyesState)
         {
            _loc4_ = SkinUtils.getSkinPartEntity(avatar,"eyes").get(Eyes);
            SkinUtils.setEyeStates(avatar,eyesState,eyesRotation);
            _loc4_.locked = true;
         }
         if(mouthFrame)
         {
            SkinUtils.setSkinPart(avatar,"mouth",mouthFrame,true);
         }
         avatar.get(Sleep).ignoreOffscreenSleep = true;
         avatar.get(Sleep).sleeping = false;
         avatar.get(Display).displayObject.printPoster = true;
         avatar.get(AnimationControl).stop();
         SceneUtil.delay(group,printDelay,sendToPrinter);
      }
      
      private function sendToPrinter() : void
      {
         var _loc1_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc7_:Boolean = false;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc9_:Boolean = false;
         var _loc16_:PrintJobOptions = null;
         var _loc10_:Rectangle = null;
         var _loc12_:Stage = null;
         var _loc13_:PrintJob = new PrintJob();
         trace("PrintPoster: printing printjob: " + _loc13_);
         var _loc5_:Boolean = false;
         try
         {
            _loc13_.start();
            _loc5_ = true;
         }
         catch(e:Error)
         {
            trace("PrintPoster: can\'t start printjob");
         }
         if(_loc5_)
         {
            _loc14_ = Math.max(_loc13_.pageWidth,_loc13_.pageHeight);
            if(container.width > container.height)
            {
               if(_loc13_.orientation == "landscape")
               {
                  _loc7_ = false;
               }
               else
               {
                  _loc7_ = true;
               }
            }
            else if(_loc13_.orientation == "landscape")
            {
               _loc7_ = true;
            }
            else
            {
               _loc7_ = false;
            }
            container.graphics.beginFill(16777215);
            container.graphics.drawRect(-_loc14_,-_loc14_,2 * _loc14_,2 * _loc14_);
            container.graphics.endFill();
            if(_loc7_)
            {
               _loc4_ = poster.height;
               _loc1_ = poster.width;
               posterHolder.rotation = -90;
            }
            else
            {
               _loc4_ = poster.width;
               _loc1_ = poster.height;
            }
            _loc15_ = _loc13_.pageWidth / _loc4_;
            _loc8_ = _loc13_.pageHeight / _loc1_;
            _loc3_ = Math.min(_loc15_,_loc8_);
            posterHolder.scaleX = posterHolder.scaleY = _loc3_;
            _loc6_ = -_loc13_.pageWidth / 2;
            _loc17_ = _loc13_.pageWidth / 2;
            _loc2_ = -_loc13_.pageHeight / 2;
            _loc11_ = _loc13_.pageHeight / 2;
            trace("PrintPoster: orientation: " + _loc13_.orientation);
            trace("PrintPoster: scaling: " + _loc3_);
            trace("PrintPoster: rotate: " + _loc7_);
            trace("PrintPoster: print dimensions: " + _loc13_.pageWidth + "," + _loc13_.pageHeight);
            trace("PrintPoster: image dimensions: " + _loc4_ * _loc3_ + "," + _loc1_ * _loc3_);
            trace("PrintPoster: printing page: " + _loc6_ + "," + _loc17_ + "," + _loc2_ + "," + _loc11_);
            _loc9_ = false;
            _loc16_ = new PrintJobOptions(true);
            _loc10_ = new Rectangle(_loc6_,_loc2_,_loc17_ - _loc6_,_loc11_ - _loc2_);
            try
            {
               _loc13_.addPage(container,_loc10_,_loc16_);
               _loc9_ = true;
            }
            catch(e:Error)
            {
               trace("PrintPoster: error adding page");
            }
            if(_loc9_)
            {
               _loc13_.send();
            }
         }
         trace("PrintPoster: done printing");
         if(!testing)
         {
            shellApi.sceneManager.currentScene.removeGroup(group);
            posterHolder.removeChildAt(0);
            container.removeChildAt(0);
            _loc12_ = shellApi.screenManager.sceneContainer.stage;
            _loc12_.removeChildAt(_loc12_.numChildren - 1);
         }
      }
   }
}

