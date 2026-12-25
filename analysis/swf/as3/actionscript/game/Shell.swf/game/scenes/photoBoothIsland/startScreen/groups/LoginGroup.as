package game.scenes.photoBoothIsland.startScreen.groups
{
   import ash.core.Entity;
   import com.greensock.TweenMax;
   import com.greensock.easing.Elastic;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.group.DisplayGroup;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextFormat;
   import game.components.entity.Sleep;
   import game.components.motion.WaveMotion;
   import game.components.ui.TextDisplay;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.TextDisplayCreator;
   import game.data.WaveMotionData;
   import game.systems.motion.WaveMotionSystem;
   import game.ui.keyboard.KeyboardPopup;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import org.osflash.signals.Signal;
   
   public class LoginGroup extends DisplayGroup
   {
      
      private var display:DisplayObjectContainer;
      
      private var newUser:Boolean;
      
      private var keyboard:KeyboardPopup;
      
      private var login:Entity;
      
      private var currentTextDisplay:TextDisplay;
      
      public var clicked:Signal = new Signal();
      
      private var tween:Tween;
      
      public function LoginGroup(container:DisplayObjectContainer = null, newUser:Boolean = true)
      {
         super(container);
         this.id = "loginGroup";
         this.groupPrefix = "scenes/home/shared/groups/loginGroup/";
         this.newUser = newUser;
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         this.load();
      }
      
      override public function destroy() : void
      {
         this.container.removeChild(this.display);
         super.destroy();
      }
      
      override public function load() : void
      {
         this.loadFiles(["login.swf"]);
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         if(!this.getSystem(WaveMotionSystem))
         {
            this.addSystem(new WaveMotionSystem());
         }
         this.display = this.getAsset("login.swf",true);
         this.container.addChild(this.display);
         this.display.y += 50;
         this.tween = this.getGroupEntityComponent(Tween);
         this.setupKeyboard();
         this.setupLoginBox();
      }
      
      private function setupKeyboard() : void
      {
         this.keyboard = new KeyboardPopup(this.container.parent);
         this.keyboard.groupPrefix = "ui/keyboard/";
         this.keyboard.keyboardType = "text";
         this.keyboard.pauseParent = false;
         this.keyboard.autoRemove = false;
         this.keyboard.keyInput.add(keyPressed);
         this.keyboard.ready.addOnce(keyboardReady);
         this.keyboard.closeClicked.add(keyboardRemoved);
         this.addChildGroup(this.keyboard);
      }
      
      private function setupLoginBox() : void
      {
         var entity:Entity = null;
         var interaction:Interaction = null;
         var textDisplay:TextDisplay = null;
         var clip:MovieClip = this.display["login"];
         clip.y = this.shellApi.viewportHeight;
         DisplayUtils.convertToBitmap(clip["background"]);
         var textFormat:TextFormat = new TextFormat("Billy Serif",30,0);
         entity = TextDisplayCreator.createInputText(this,clip,"Enter Username",textFormat,-160,-90);
         textDisplay = entity.get(TextDisplay);
         textDisplay.tf.width = 323;
         textDisplay.lineMax = 1;
         textDisplay.lineCharMax = 30;
         textDisplay.lineScroll = false;
         this.currentTextDisplay = textDisplay;
         interaction = InteractionCreator.addToEntity(entity,["down"]);
         interaction.down.add(textBoxClicked);
         entity = TextDisplayCreator.createInputText(this,clip,"Enter Password",textFormat,-160,-30);
         textDisplay = entity.get(TextDisplay);
         textDisplay.tf.width = 323;
         textDisplay.lineMax = 1;
         textDisplay.lineCharMax = 30;
         textDisplay.lineScroll = false;
         interaction = InteractionCreator.addToEntity(entity,["down"]);
         interaction.down.add(textBoxClicked);
         this.login = EntityUtils.createSpatialEntity(this,clip);
         this.login.add(new Sleep(false,true));
         var tweenMax:TweenMax = this.tween.to(this.login.get(Spatial),1,{
            "y":0,
            "ease":Elastic.easeOut,
            "easeParams":[0,0.5]
         });
         entity = ButtonCreator.createButtonEntity(clip["submitButton"],this,onSubmit);
         entity = ButtonCreator.createButtonEntity(clip["cancelButton"],this,onCancel);
      }
      
      private function keyboardReady(keyboard:KeyboardPopup) : void
      {
         keyboard.screen.y += 200;
      }
      
      private function keyboardRemoved(keyboard:KeyboardPopup) : void
      {
         this.keyboard.groupContainer.visible = false;
      }
      
      private function keyPressed(key:String) : void
      {
         if(key == "delete")
         {
            this.currentTextDisplay.deleteLine();
         }
         else
         {
            this.currentTextDisplay.queue += key;
         }
      }
      
      private function textBoxClicked(entity:Entity) : void
      {
         if(!this.keyboard.groupContainer.visible)
         {
            this.keyboard.groupContainer.visible = true;
         }
         this.currentTextDisplay = entity.get(TextDisplay);
      }
      
      private function onSubmit(button:Entity) : void
      {
         trace(this," :: onSubmit");
      }
      
      private function onCancel(button:Entity) : void
      {
         trace(this," :: onCancel");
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

