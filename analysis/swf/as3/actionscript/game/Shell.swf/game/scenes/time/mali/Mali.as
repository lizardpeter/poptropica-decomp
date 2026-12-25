package game.scenes.time.mali
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.TransportGroup;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.ColorTransform;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.timeline.Timeline;
   import game.data.animation.Animation;
   import game.data.animation.entity.character.Score;
   import game.data.animation.entity.character.Stand;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.mali.components.SnakeLunge;
   import game.scenes.time.mali.systems.SnakeLungeSystem;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   
   public class Mali extends PlatformerGameScene
   {
      
      public var _events:TimeEvents;
      
      private var timeButton:Entity;
      
      private var _returnedBool:Boolean = false;
      
      public function Mali()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/mali/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var char:Entity = null;
         var _transportGroup:TransportGroup = null;
         super.loaded();
         placeTimeDeviceButton();
         _events = super.events as TimeEvents;
         super.addSystem(new SnakeLungeSystem(),10);
         var snakeSystem:SnakeLungeSystem = super.getSystem(SnakeLungeSystem) as SnakeLungeSystem;
         setUpSnakes();
         setupWindowNpcs();
         super.shellApi.eventTriggered.add(eventTriggers);
         if(super.shellApi.checkItemUsedUp("saltRocks"))
         {
            _returnedBool = true;
            char = getEntityById("dirtmonger");
            SkinUtils.setSkinPart(char,"item","bag",true);
            SkinUtils.setSkinPart(char,"mouth","5",true);
         }
         if(super.shellApi.checkEvent("teleport"))
         {
            _transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
            _transportGroup.transportIn(player,true,0.1);
         }
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var char:Entity = null;
         if(event == "gotItem_" + "saltRocks")
         {
            if(!shellApi.checkHasItem("saltRocks") && !_returnedBool)
            {
               shellApi.triggerEvent("item_returned_sound");
               if(timeButton)
               {
                  timeButton.get(TimeDeviceButton).flashButton();
               }
               _returnedBool = true;
               char = super.getEntityById("dirtmonger");
               CharUtils.setAnim(char,Score,false,0,0,true);
               RigAnimation(CharUtils.getRigAnim(char)).ended.add(onCelebrateEnd);
            }
         }
      }
      
      private function onCelebrateEnd(anim:Animation = null) : void
      {
         var char:Entity = getEntityById("dirtmonger");
         SkinUtils.setSkinPart(char,"item","bag",true);
         SkinUtils.setSkinPart(char,"mouth","5",true);
         CharUtils.setAnim(char,Stand,false,0,0,true);
      }
      
      private function setUpSnakes() : void
      {
         var snakeLunge:SnakeLunge = null;
         var display:* = null;
         var snake:Entity = null;
         var hit:Entity = null;
         var n:int = 0;
         var clip:MovieClip = null;
         var total:int = 2;
         for(n = 0; n < total; )
         {
            clip = _hitContainer["snake" + (n + 1)]["hit"];
            snake = TimelineUtils.convertClip(clip,this);
            snake.add(new Id("snake" + (n + 1)));
            Timeline(snake.get(Timeline)).gotoAndPlay("bob");
            hit = super.getEntityById("snakeHit" + (n + 1));
            snakeLunge = new SnakeLunge();
            snakeLunge.strikeSpace = hit.get(Spatial);
            snakeLunge.snakeHit = hit;
            snake.add(snakeLunge);
            n++;
         }
      }
      
      private function setupWindowNpcs() : void
      {
         var i:int = 0;
         var window:Entity = null;
         var c:int = 0;
         var char:Entity = null;
         var display:MovieClip = null;
         var brown:ColorTransform = null;
         for(i = 0; i < 5; )
         {
            window = EntityUtils.createDisplayEntity(this,_hitContainer["window_light" + i]);
            DisplayUtils.moveToTop(EntityUtils.getDisplayObject(window));
            i++;
         }
         var hex:Number = 8280374;
         for(c = 4; c < 8; )
         {
            char = getEntityById("char" + c);
            EntityUtils.removeInteraction(char);
            display = EntityUtils.getDisplayObject(char) as MovieClip;
            brown = new ColorTransform(1,1,1,0,0,0);
            brown.color = hex;
            display.transform.colorTransform = brown;
            display.mouseEnabled = false;
            display.mouseChildren = false;
            c++;
         }
         DisplayUtils.moveToTop(EntityUtils.getDisplayObject(getEntityById("snake1")));
         DisplayUtils.moveToTop(EntityUtils.getDisplayObject(getEntityById("snake2")));
         DisplayUtils.moveToTop(EntityUtils.getDisplayObject(getEntityById("char3")));
         DisplayUtils.moveToTop(EntityUtils.getDisplayObject(player));
      }
      
      private function placeTimeDeviceButton() : void
      {
         if(shellApi.checkHasItem("timeDevice"))
         {
            timeButton = new Entity();
            timeButton.add(new TimeDeviceButton());
            TimeDeviceButton(timeButton.get(TimeDeviceButton)).placeButton(timeButton,this);
         }
      }
   }
}

