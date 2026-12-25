package game.scenes.photoBoothIsland.startScreen.groups
{
   import ash.core.Entity;
   import com.greensock.TweenMax;
   import com.greensock.easing.Elastic;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.group.DisplayGroup;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import game.components.motion.WaveMotion;
   import game.components.ui.Button;
   import game.creators.ui.ButtonCreator;
   import game.data.WaveMotionData;
   import game.systems.motion.WaveMotionSystem;
   import game.util.Alignment;
   import game.util.AudioUtils;
   import org.osflash.signals.Signal;
   
   public class AgeGroup extends DisplayGroup
   {
      
      private var ages:Array = ["five","six","seven","eight","nine","ten","eleven","twelve","thirteen","plus"];
      
      private var values:Array = [5,6,7,8,9,10,11,12,13,-1];
      
      private var clips:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var buttons:Vector.<Entity> = new Vector.<Entity>();
      
      public var clicked:Signal = new Signal();
      
      private var tween:Tween;
      
      public function AgeGroup(container:DisplayObjectContainer = null)
      {
         super(container);
         this.id = "ageGroup";
         this.groupPrefix = "scenes/start/startScreen/groups/ageGroup/";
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
         this.clips = null;
         this.buttons = null;
         super.destroy();
      }
      
      override public function load() : void
      {
         var i:int = 0;
         if(!this.getSystem(WaveMotionSystem))
         {
            this.addSystem(new WaveMotionSystem());
         }
         this.setupAgeText();
         for(i = 0; i < 10; )
         {
            this.shellApi.loadFile(this.shellApi.assetPrefix + "scenes/start/startScreen/shared/blueButton.swf",this.buttonLoaded);
            i++;
         }
      }
      
      private function buttonLoaded(clip:MovieClip) : void
      {
         this.clips.push(clip);
         if(this.clips.length == 10)
         {
            this.setupButtons();
         }
      }
      
      private function setupButtons() : void
      {
         var index:int = 0;
         var clip:MovieClip = null;
         var age:String = null;
         var entity:Entity = null;
         var display:DisplayObjectContainer = null;
         var spatial:Spatial = null;
         var textField:TextField = null;
         var wave:WaveMotion = null;
         var tweenMax:TweenMax = null;
         var length:int = int(this.clips.length);
         var y:int = -155;
         for(index = 0; index < length; )
         {
            clip = this.clips[index];
            age = this.ages[index];
            if(index % 5 == 0)
            {
               y += 155;
            }
            this.groupContainer.addChild(clip);
            clip.scaleX = clip.scaleY = 1.2;
            clip.y = this.shellApi.viewportHeight;
            entity = ButtonCreator.createButtonEntity(clip,this,onClick,null,null,null,false,true,2);
            entity.add(new SpatialAddition());
            entity.get(Interaction).over.add(onOver);
            entity.get(Button).value = this.values[index];
            display = entity.get(Display).displayObject;
            spatial = entity.get(Spatial);
            textField = new TextField();
            textField.mouseEnabled = false;
            textField.autoSize = "center";
            textField.multiline = true;
            textField.wordWrap = false;
            textField.embedFonts = true;
            textField.antiAliasType = "normal";
            textField.htmlText = this.shellApi.languageManager.get("island.startScreen." + age);
            textField.x = -textField.width * 0.5;
            textField.y = -textField.height * 0.5;
            display.addChild(textField);
            wave = new WaveMotion();
            wave.data.push(new WaveMotionData("y",10,0.05,"sin",index % 5 * 0.6));
            entity.add(wave);
            this.buttons.push(entity);
            Alignment.centerAtIndex(spatial,"x",0,160,index % 5,5);
            this.tween = this.getGroupEntityComponent(Tween);
            tweenMax = this.tween.to(spatial,1,{
               "y":y,
               "ease":Elastic.easeOut,
               "easeParams":[0,0.5]
            });
            tweenMax.delay = index * 0.05;
            index++;
         }
         this.loaded();
      }
      
      private function setupAgeText() : void
      {
         var textField:TextField = new TextField();
         textField.mouseEnabled = false;
         textField.autoSize = "center";
         textField.multiline = true;
         textField.wordWrap = false;
         textField.embedFonts = true;
         textField.antiAliasType = "normal";
         textField.htmlText = this.shellApi.languageManager.get("island.startScreen.age","How old are you?");
         textField.x = -textField.width * 0.5;
         textField.y = -110 - textField.height * 0.5;
         this.groupContainer.addChild(textField);
      }
      
      private function onOver(entity:Entity) : void
      {
         AudioUtils.play(this,"effects/ui_roll_over.mp3",1,false,"effects");
      }
      
      private function onClick(entity:Entity) : void
      {
         AudioUtils.play(this,"effects/ui_button_click.mp3",1,false,"effects");
         this.clicked.dispatch(int(entity.get(Button).value));
         this.close();
      }
      
      public function close() : void
      {
         var index:int = 0;
         var entity:Entity = null;
         var object:Object = null;
         var tweenMax:TweenMax = null;
         var length:int = this.buttons.length - 1;
         for(index = 0; index <= length; )
         {
            entity = this.buttons[index];
            entity.get(Interaction).lock = true;
            object = {
               "y":this.shellApi.viewportHeight,
               "ease":Elastic.easeIn,
               "easeParams":[0,0.5]
            };
            if(index == length)
            {
               object.onComplete = this.parent.removeGroup;
               object.onCompleteParams = [this];
            }
            tweenMax = this.tween.to(entity.get(Spatial),0.7,object);
            tweenMax.delay = index * 0.05;
            index++;
         }
      }
   }
}

