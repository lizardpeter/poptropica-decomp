package game.scenes.photoBoothIsland.startScreen.groups
{
   import ash.core.Entity;
   import com.greensock.TweenMax;
   import com.greensock.easing.Elastic;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.group.DisplayGroup;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.motion.WaveMotion;
   import game.components.ui.Button;
   import game.creators.ui.ButtonCreator;
   import game.data.WaveMotionData;
   import game.scenes.start.startScreen.components.AgeDial;
   import game.scenes.start.startScreen.systems.AgeDialSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.util.AudioUtils;
   import game.util.EntityUtils;
   import game.util.TextUtils;
   import org.osflash.signals.Signal;
   
   public class DialGroup extends DisplayGroup
   {
      
      private var display:DisplayObjectContainer;
      
      private var buttons:Array = ["buttonLeftUp","buttonLeftDown","buttonRightUp","buttonRightDown","buttonOk"];
      
      public var clicked:Signal = new Signal();
      
      private var tween:Tween;
      
      private var dialLeft:Entity;
      
      private var dialRight:Entity;
      
      private var error:Entity;
      
      public function DialGroup(container:DisplayObjectContainer = null)
      {
         super(container);
         this.id = "dialGroup";
         this.groupPrefix = "scenes/start/startScreen/groups/dialGroup/";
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
         this.display = null;
         this.buttons = null;
         this.dialLeft = null;
         this.dialRight = null;
         this.error = null;
         super.destroy();
      }
      
      override public function load() : void
      {
         this.loadFiles(["dial.swf"],false,true,this.loaded);
      }
      
      override public function loaded() : void
      {
         var clip:MovieClip = null;
         var parent:Entity = null;
         var child:Entity = null;
         var button:Button = null;
         var interaction:Interaction = null;
         var tweenMax:TweenMax = null;
         var i:int = 0;
         super.loaded();
         if(!this.getSystem(WaveMotionSystem))
         {
            this.addSystem(new WaveMotionSystem());
         }
         this.addSystem(new AgeDialSystem());
         this.display = this.getAsset("dial.swf",true);
         this.groupContainer.addChild(this.display);
         this.disableClicks(this.display);
         this.display.y += 50;
         this.setupAgeError();
         this.tween = this.getGroupEntityComponent(Tween);
         clip = this.display["dial"];
         clip.y = this.shellApi.viewportHeight;
         this.convertToBitmap(clip["back"]);
         parent = EntityUtils.createSpatialEntity(this,clip);
         parent.add(new Id("dial"));
         this.addWaveMotion(parent,0);
         tweenMax = this.tween.to(parent.get(Spatial),1,{
            "y":0,
            "ease":Elastic.easeOut,
            "easeParams":[0,0.5]
         });
         tweenMax.delay = 0;
         var buttons:Array = ["LeftUp","LeftDown","RightUp","RightDown"];
         for each(var name:String in buttons)
         {
            clip = this.display["dial"]["button" + name];
            child = ButtonCreator.createButtonEntity(clip,this,onClick,null,null,null,true,true,2);
            button = child.get(Button);
            button.value = name.toLowerCase();
            interaction = child.get(Interaction);
            interaction.over.add(onOver);
            EntityUtils.addParentChild(child,parent);
         }
         this.dialLeft = EntityUtils.createDisplayEntity(this,display["dial"]);
         this.dialLeft.add(new AgeDial("left"));
         this.dialLeft.add(new Tween());
         EntityUtils.addParentChild(this.dialLeft,parent);
         this.dialRight = EntityUtils.createDisplayEntity(this,display["dial"]);
         this.dialRight.add(new AgeDial("right"));
         this.dialRight.add(new Tween());
         EntityUtils.addParentChild(this.dialRight,parent);
         for(i = 0; i < 2; )
         {
            TextUtils.refreshText(this.display["dial"]["left" + i]);
            TextUtils.refreshText(this.display["dial"]["right" + i]);
            i++;
         }
         clip = this.display["buttonOk"];
         clip.y = this.shellApi.viewportHeight;
         this.convertToBitmapSprite(clip["top"],null,true,2);
         parent = EntityUtils.createSpatialEntity(this,clip);
         parent.add(new Id(clip.name));
         this.addWaveMotion(parent,1);
         tweenMax = this.tween.to(parent.get(Spatial),1,{
            "y":0,
            "ease":Elastic.easeOut,
            "easeParams":[0,0.5]
         });
         tweenMax.delay = 0.05;
         child = ButtonCreator.createButtonEntity(clip["button"],this,onClick,null,null,null,true,true,2);
         child.add(new Id(clip.name));
         button = child.get(Button);
         button.value = "ok";
         interaction = child.get(Interaction);
         interaction.over.add(onOver);
         EntityUtils.addParentChild(child,parent);
      }
      
      private function setupAgeError() : void
      {
         var clip:MovieClip = this.display["error"];
         clip.y = -1000;
         this.error = EntityUtils.createDisplayEntity(this,clip);
         this.error.get(Display).visible = false;
         var entity:Entity = ButtonCreator.createButtonEntity(clip["close"],this,closeError,null,null,null,true,true,2);
         var interaction:Interaction = entity.get(Interaction);
         interaction.over.add(onOver);
      }
      
      private function closeError(entity:Entity) : void
      {
         AudioUtils.play(this,"effects/ui_button_click.mp3",1,false,"effects");
         var display:Display = this.error.get(Display);
         display.displayObject.y = -1000;
         display.visible = false;
      }
      
      private function onOver(entity:Entity) : void
      {
         AudioUtils.play(this,"effects/ui_roll_over.mp3",1,false,"effects");
      }
      
      private function onClick(entity:Entity) : void
      {
         var left:AgeDial = null;
         var right:AgeDial = null;
         var age:int = 0;
         var display:Display = null;
         AudioUtils.play(this,"effects/ui_button_click.mp3",1,false,"effects");
         var button:Button = entity.get(Button);
         if(button.value == "leftup")
         {
            AgeDial(this.dialLeft.get(AgeDial)).up = true;
         }
         else if(button.value == "leftdown")
         {
            AgeDial(this.dialLeft.get(AgeDial)).down = true;
         }
         else if(button.value == "rightup")
         {
            AgeDial(this.dialRight.get(AgeDial)).up = true;
         }
         else if(button.value == "rightdown")
         {
            AgeDial(this.dialRight.get(AgeDial)).down = true;
         }
         else if(button.value == "ok")
         {
            left = this.dialLeft.get(AgeDial);
            right = this.dialRight.get(AgeDial);
            age = int(left.current.text + right.current.text);
            if(age == 0)
            {
               display = this.error.get(Display);
               display.displayObject.y = 0;
               display.visible = true;
            }
            else
            {
               this.clicked.dispatch(age);
               Interaction(entity.get(Interaction)).lock = true;
               this.close();
            }
         }
      }
      
      public function close() : void
      {
         var tweenMax:TweenMax = null;
         var entity:Entity = null;
         entity = this.getEntityById("dial");
         tweenMax = this.tween.to(entity.get(Spatial),0.7,{
            "y":this.shellApi.viewportHeight,
            "ease":Elastic.easeIn,
            "easeParams":[0,0.5]
         });
         tweenMax.delay = 0;
         entity = this.getEntityById("buttonOk");
         tweenMax = this.tween.to(entity.get(Spatial),0.7,{
            "y":this.shellApi.viewportHeight,
            "ease":Elastic.easeIn,
            "easeParams":[0,0.5],
            "onComplete":this.parent.removeGroup,
            "onCompleteParams":[this]
         });
         tweenMax.delay = 0.05;
      }
      
      private function addWaveMotion(entity:Entity, i:int) : void
      {
         entity.add(new SpatialAddition());
         var wave:WaveMotion = new WaveMotion();
         entity.add(wave);
         wave.data.push(new WaveMotionData("y",10,0.05,"sin",i * 0.6));
      }
      
      private function disableClicks(container:DisplayObjectContainer) : void
      {
         var i:int = 0;
         var child:DisplayObject = null;
         container.mouseEnabled = false;
         for(i = 0; i < container.numChildren; )
         {
            child = container.getChildAt(i);
            if(child is DisplayObjectContainer)
            {
               disableClicks(child as DisplayObjectContainer);
            }
            i++;
         }
      }
   }
}

