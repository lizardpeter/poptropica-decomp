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
   
   public class GenderGroup extends DisplayGroup
   {
      
      private var assetsToLoad:int = 2;
      
      private var assetLoaded:int = 0;
      
      private var genders:Array = ["male","female"];
      
      private var _clips:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var _buttons:Vector.<Entity> = new Vector.<Entity>();
      
      public var clicked:Signal = new Signal();
      
      private var tween:Tween;
      
      public function GenderGroup(container:DisplayObjectContainer = null)
      {
         super(container);
         this.id = "genderGroup";
         this.groupPrefix = "scenes/start/startScreen/groups/genderGroup/";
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
         this._clips = null;
         this._buttons = null;
         super.destroy();
      }
      
      override public function load() : void
      {
         if(!this.getSystem(WaveMotionSystem))
         {
            this.addSystem(new WaveMotionSystem());
         }
         this.setupGenderText();
         this.loadFiles(["male.swf","female.swf"],false,true,this.assetsLoaded);
      }
      
      private function assetsLoaded() : void
      {
         var i:int = 0;
         for(i = 0; i < 2; )
         {
            this.shellApi.loadFile(this.shellApi.assetPrefix + "scenes/start/startScreen/shared/blueButton.swf",this.buttonLoaded);
            i++;
         }
      }
      
      private function buttonLoaded(clip:MovieClip) : void
      {
         this._clips.push(clip);
         if(this._clips.length == 2)
         {
            this.setupButtons();
         }
      }
      
      private function setupButtons() : void
      {
         var index:int = 0;
         var clip:MovieClip = null;
         var gender:String = null;
         var entity:Entity = null;
         var display:DisplayObjectContainer = null;
         var spatial:Spatial = null;
         var textField:TextField = null;
         var wave:WaveMotion = null;
         var tweenMax:TweenMax = null;
         var length:int = int(this._clips.length);
         for(index = 0; index < length; )
         {
            clip = this._clips[index];
            gender = this.genders[index];
            this.groupContainer.addChild(clip);
            clip.scaleX = clip.scaleY = 1.56;
            clip.y = this.shellApi.viewportHeight;
            entity = ButtonCreator.createButtonEntity(clip,this,onClick,null,null,null,false,true,2);
            entity.add(new SpatialAddition());
            entity.get(Interaction).over.add(onOver);
            entity.get(Button).value = gender;
            display = entity.get(Display).displayObject;
            spatial = entity.get(Spatial);
            textField = new TextField();
            textField.mouseEnabled = false;
            textField.autoSize = "center";
            textField.multiline = true;
            textField.wordWrap = false;
            textField.embedFonts = true;
            textField.antiAliasType = "normal";
            textField.htmlText = this.shellApi.languageManager.get("island.startScreen." + gender);
            textField.x = -textField.width * 0.5;
            textField.y = -textField.height * 0.5;
            clip = this.getAsset(gender + ".swf",true);
            clip.scaleX = clip.scaleY = 0.65;
            display.addChild(clip);
            display.addChild(textField);
            wave = new WaveMotion();
            wave.data.push(new WaveMotionData("y",10,0.05,"sin",index * 0.6));
            entity.add(wave);
            this._buttons.push(entity);
            Alignment.centerAtIndex(spatial,"x",0,300,index,length);
            this.tween = this.getGroupEntityComponent(Tween);
            tweenMax = this.tween.to(spatial,1,{
               "y":50,
               "ease":Elastic.easeOut,
               "easeParams":[0,0.5]
            });
            tweenMax.delay = index * 0.05;
            index++;
         }
         this.loaded();
      }
      
      private function setupGenderText() : void
      {
         var textField:TextField = new TextField();
         textField.mouseEnabled = false;
         textField.autoSize = "center";
         textField.multiline = true;
         textField.wordWrap = false;
         textField.embedFonts = true;
         textField.antiAliasType = "normal";
         textField.htmlText = this.shellApi.languageManager.get("island.startScreen.maleOrFemale","Are you a boy or a girl?");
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
         this.clicked.dispatch(String(entity.get(Button).value));
         this.close();
      }
      
      public function close() : void
      {
         var index:int = 0;
         var entity:Entity = null;
         var object:Object = null;
         var tweenMax:TweenMax = null;
         var length:int = this._buttons.length - 1;
         for(index = 0; index <= length; )
         {
            entity = this._buttons[index];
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

