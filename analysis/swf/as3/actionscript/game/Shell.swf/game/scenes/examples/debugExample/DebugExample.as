package game.scenes.examples.debugExample
{
   import ash.core.Entity;
   import com.greensock.TweenMax;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.components.entity.Dialog;
   import game.creators.ui.ButtonCreator;
   import game.data.animation.entity.character.Think;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.testIsland.drewTest.DrewTest;
   import game.util.CharUtils;
   import org.osflash.signals.Signal;
   
   public class DebugExample extends PlatformerGameScene
   {
      
      private var dialog:Dialog;
      
      private var spatial:Spatial;
      
      private var tween:TweenMax;
      
      public var signal1:Signal = new Signal(Number);
      
      public var signal2:Signal = new Signal(Number);
      
      public var value:Number = 20;
      
      public var text:String = "Looks like you\'re trying to use a breakpoint. Do you need any help with that?";
      
      public function DebugExample()
      {
         super();
      }
      
      override public function destroy() : void
      {
         this.dialog = null;
         this.tween = null;
         this.signal1.removeAll();
         this.signal1 = null;
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/debugExample/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         this.dialog = this.player.get(Dialog);
         this.spatial = this.player.get(Spatial);
         if(this.shellApi.checkEvent("TweenMax"))
         {
            this.shellApi.removeEvent("TweenMax");
            this.dialog.say("So, TweenMax moved me here... from a different Scene! I need an adult...");
         }
         this.setupSignals();
         this.setupButtons();
      }
      
      private function setupSignals() : void
      {
         var i:int = 0;
         for(i = 1; i <= 3; )
         {
            this.signal1.add(this["handler" + i]);
            this.signal2.add(this["handler" + i]);
            i++;
         }
      }
      
      private function setupButtons() : void
      {
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",20,16777215);
         labelFormat.align = "center";
         ButtonCreator.createButtonEntity(this._hitContainer["stack"],this,this.stack);
         ButtonCreator.addLabel(this._hitContainer["stack"],"Crash For\nStack",labelFormat,"centered");
         ButtonCreator.createButtonEntity(this._hitContainer["breakpoint"],this,this.breakpoint);
         ButtonCreator.addLabel(this._hitContainer["breakpoint"],"Stop For\nBreakpoint",labelFormat,"centered");
         ButtonCreator.createButtonEntity(this._hitContainer["variableScope"],this,this.variableScope);
         ButtonCreator.addLabel(this._hitContainer["variableScope"],"Variable/Scope\nBug",labelFormat,"centered");
         ButtonCreator.createButtonEntity(this._hitContainer["signalObject"],this,this.signalObject);
         ButtonCreator.addLabel(this._hitContainer["signalObject"],"Trace Signal\nObject",labelFormat,"centered");
         ButtonCreator.createButtonEntity(this._hitContainer["signalArgs"],this,Command.create(this.signalArgs,5,"A Pretty Sweet String!",new Point()));
         ButtonCreator.addLabel(this._hitContainer["signalArgs"],"Trace Signal\nArgs",labelFormat,"centered");
         ButtonCreator.createButtonEntity(this._hitContainer["tweenMax"],this,this.tweenMax);
         ButtonCreator.addLabel(this._hitContainer["tweenMax"],"TweenMax Bug!",labelFormat,"centered");
      }
      
      private function stack(button:Entity) : void
      {
         var spatial:* = null;
         spatial.x = 1;
      }
      
      private function breakpoint(button:Entity) : void
      {
         this.shellApi.log("Let\'s take a break... point.",this);
         trace("Let\'s take a break... point.");
      }
      
      private function signalObject(object:Object) : void
      {
         this.shellApi.log(object,this);
         trace(object);
         CharUtils.setAnim(this.player,Think);
         this.dialog.say("What is this?! Oh, that\'s right, it\'s an " + object + "!");
         this.dialog.complete.addOnce(endThinking);
      }
      
      private function signalArgs(... args) : void
      {
         this.shellApi.log(args,this);
         trace(args);
         var string:String = args.join(", ");
         CharUtils.setAnim(this.player,Think);
         this.dialog.say("What are all of these?! Let\'s see, we\'ve got... " + string + "!");
         this.dialog.complete.addOnce(endThinking);
      }
      
      private function tweenMax(button:Entity) : void
      {
         var clip:MovieClip = this._hitContainer["house"];
         this.tween = new TweenMax(clip,1.5,{
            "value":clip.x - 200,
            "onComplete":this.breakTheGame
         });
         this.shellApi.completeEvent("TweenMax");
         this.shellApi.loadScene(DrewTest);
      }
      
      private function breakTheGame() : void
      {
         this.player.get(Spatial).x = this.player.get(Spatial).x + 300;
      }
      
      private function variableScope(button:Entity) : void
      {
         var string:String = null;
         CharUtils.setAnim(this.player,Think);
         var actualString:String = "A Pretty Sweet String!";
         trace(string = "!@#$");
         this.shellApi.log(string,this);
         if(false)
         {
            string = actualString;
            trace(string);
         }
         this.dialog.say("Funny thing, \'string\'s value is \'" + string + "\'.");
         this.dialog.complete.addOnce(watchScope);
      }
      
      private function watchScope(data:DialogData) : void
      {
         this.dialog.say("That\'s all fine and wonderful, but... \'String\' hasn\'t been declared in code yet. Watch your variable scope.");
         this.dialog.complete.addOnce(endThinking);
      }
      
      private function endThinking(... args) : void
      {
         CharUtils.stateDrivenOn(this.player);
      }
      
      private function handler1(number:Number) : void
      {
      }
      
      private function handler2(number:Number) : void
      {
      }
      
      private function handler3(number:Number) : void
      {
      }
   }
}

