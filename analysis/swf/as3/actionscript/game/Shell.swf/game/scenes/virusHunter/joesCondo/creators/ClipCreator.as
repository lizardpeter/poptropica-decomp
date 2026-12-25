package game.scenes.virusHunter.joesCondo.creators
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Sleep;
   import game.components.hit.Zone;
   import game.components.scene.SceneInteraction;
   import game.creators.ui.ToolTipCreator;
   import game.scenes.virusHunter.heart.components.AngleHit;
   import game.scenes.virusHunter.joesCondo.components.ActionClick;
   import game.systems.actionChain.ActionCommand;
   import game.util.EntityUtils;
   
   public class ClipCreator
   {
      
      private var group:Group;
      
      public function ClipCreator(engineAdder:Group)
      {
         super();
         this.group = engineAdder;
      }
      
      public static function makeAngleHit(angle:Number, height:Number, thickness:Number) : AngleHit
      {
         var angleHit:AngleHit = new AngleHit();
         angleHit.thickness = thickness / 2;
         angleHit.height = height / 2;
         angleHit.rebound = 1;
         angleHit.useSpatialAngle = false;
         angleHit.cos = Math.cos(angle * 3.141592653589793 / 180);
         angleHit.sin = Math.sin(angle * 3.141592653589793 / 180);
         return angleHit;
      }
      
      public static function addAngleHit(e:Entity, rebound:Number = 1, widthPct:Number = 1) : void
      {
         var clip:MovieClip = (e.get(Display) as Display).displayObject as MovieClip;
         var spatial:Spatial = e.get(Spatial) as Spatial;
         spatial.rotation = clip.rotation;
         clip.rotation = 0;
         var angleHit:AngleHit = new AngleHit();
         angleHit.thickness = widthPct * clip.height / 2;
         angleHit.height = clip.width / 2;
         angleHit.rebound = rebound;
         clip.rotation = spatial.rotation;
         if(e.get(Sleep) == null)
         {
            e.add(new Sleep(),Sleep);
         }
         e.add(angleHit,AngleHit);
      }
      
      public function createZoneEntity(clip:DisplayObjectContainer, enterZoneFunc:Function = null, inZoneFunc:Function = null, leaveZoneFunc:Function = null) : Entity
      {
         var z:Zone = new Zone();
         var d:Display = new Display(clip);
         d.alpha = 0;
         var e:Entity = new Entity().add(new Spatial(clip.x,clip.y)).add(z).add(new Id(clip.name)).add(new Sleep()).add(d);
         group.addEntity(e);
         if(enterZoneFunc != null)
         {
            z.entered.add(enterZoneFunc);
         }
         if(inZoneFunc != null)
         {
            z.inside.add(inZoneFunc);
         }
         if(leaveZoneFunc != null)
         {
            z.exitted.add(leaveZoneFunc);
         }
         return e;
      }
      
      public function createAngleHit(clip:DisplayObjectContainer) : Entity
      {
         var angleHit:AngleHit = new AngleHit();
         var spatial:Spatial = new Spatial(clip.x,clip.y);
         spatial.height = clip.height;
         spatial.width = clip.width;
         spatial.rotation = clip.rotation;
         clip.rotation = 0;
         angleHit.thickness = clip.height / 2;
         angleHit.height = clip.width / 2;
         clip.parent.removeChild(clip);
         var e:Entity = new Entity().add(new Id(clip.name)).add(angleHit,AngleHit).add(spatial,Spatial).add(new Sleep(),Sleep);
         group.addEntity(e);
         return e;
      }
      
      public function createSpatialDisplay(clip:DisplayObjectContainer) : Entity
      {
         var d:Display = new Display(clip);
         d.alpha = clip.alpha;
         var e:Entity = new Entity().add(new Spatial()).add(new Id(clip.name)).add(d);
         group.addEntity(e);
         return e;
      }
      
      public function createActionClick(clip:DisplayObjectContainer, action:ActionCommand, finalCallback:Function = null, makeClickArrow:Boolean = true) : Entity
      {
         var tip:Entity = null;
         var d:Display = new Display(clip);
         d.alpha = clip.alpha;
         var e:Entity = new Entity().add(new Spatial()).add(new Id(clip.name)).add(d).add(new ActionClick(group,action,null,finalCallback));
         if(makeClickArrow)
         {
            tip = ToolTipCreator.create("click",clip.x,clip.y);
            EntityUtils.addParentChild(tip,e);
            this.group.addEntity(tip);
         }
         group.addEntity(e);
         return e;
      }
      
      public function createClickable(clip:DisplayObjectContainer, clickFunc:Function = null, rollOverFunc:Function = null, rollOutFunc:Function = null) : Entity
      {
         var d:Display = new Display(clip);
         d.interactive = true;
         d.alpha = clip.alpha;
         var e:Entity = new Entity().add(d).add(new Id(clip.name)).add(new Spatial(clip.x,clip.y));
         var list:Array = [];
         if(Boolean(clickFunc))
         {
            list.push("click");
         }
         if(Boolean(rollOverFunc))
         {
            list.push("over");
         }
         if(Boolean(rollOutFunc))
         {
            list.push("out");
         }
         var interaction:Interaction = InteractionCreator.addToEntity(e,list,clip);
         group.addEntity(e);
         if(Boolean(clickFunc))
         {
            interaction.click.add(clickFunc);
         }
         if(Boolean(rollOverFunc))
         {
            interaction.over.add(rollOverFunc);
         }
         if(Boolean(rollOutFunc))
         {
            interaction.out.add(rollOutFunc);
         }
         return e;
      }
      
      public function createSceneInteractor(clip:DisplayObjectContainer, arriveFunc:Function) : Entity
      {
         var d:Display = new Display();
         d.alpha = clip.alpha;
         var e:Entity = new Entity().add(d).add(new Id(clip.name)).add(new Spatial(clip.x,clip.y));
         InteractionCreator.addToEntity(e,["click"],clip);
         group.addEntity(e);
         var s:SceneInteraction = new SceneInteraction();
         s.offsetX = 30;
         e.add(s);
         s.reached.add(arriveFunc);
         return e;
      }
   }
}

