package game.adparts.creators
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.geom.Point;
   import game.adparts.parts.AdVideo;
   import game.components.timeline.Timeline;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.util.EntityUtils;
   import game.util.TimelineUtils;
   
   public class AdVideoCreator
   {
      
      private var _adVideo:AdVideo;
      
      public function AdVideoCreator()
      {
         super();
      }
      
      public function create(group:Group, container:MovieClip, videoData:Object) : Entity
      {
         var vTimeline:Entity = null;
         var i:int = 0;
         var clip:DisplayObject = null;
         var name:String = null;
         var buttonEntity:Entity = null;
         var entity:Entity = null;
         var offset:Point = null;
         var interaction:Interaction = null;
         if(container.totalFrames != 1)
         {
            vTimeline = TimelineUtils.convertClip(container,group);
            vTimeline.get(Timeline).gotoAndStop(0);
         }
         _adVideo = new AdVideo(vTimeline,container,videoData,group);
         var containerEntity:Entity = new Entity().add(_adVideo);
         var display:Display = new Display(container);
         display.isStatic = true;
         containerEntity.add(new Spatial(container.x,container.y));
         containerEntity.add(display);
         containerEntity.add(new Id(container.name));
         group.addEntity(containerEntity);
         if(vTimeline == null)
         {
            container.mouseChildren = true;
            for(i = container.numChildren - 1; i != -1; )
            {
               clip = container.getChildAt(i);
               if(!(clip is SimpleButton))
               {
                  name = clip.name;
                  if(name.indexOf("clickURLButton") != -1 || name.indexOf("playButton") != -1)
                  {
                     buttonEntity = ButtonCreator.createButtonEntity(DisplayObjectContainer(clip),group,_adVideo.clickButton,container);
                     if(name.indexOf("clickURLButton") != -1 || name.indexOf("replayButton") != -1)
                     {
                        buttonEntity.get(Display).visible = false;
                     }
                  }
                  else if(name == "nextButton")
                  {
                     buttonEntity = ButtonCreator.createButtonEntity(DisplayObjectContainer(clip),group,_adVideo.fnPlay,container);
                     buttonEntity.get(Display).visible = false;
                     _adVideo.setSequentialVideos();
                  }
                  else if(name.indexOf("endScreen") != -1)
                  {
                     entity = EntityUtils.createDisplayEntity(group,clip,container);
                     entity.get(Display).visible = false;
                     entity.add(new Id(name));
                     clip.visible = false;
                  }
               }
               i--;
            }
         }
         else
         {
            offset = new Point(container.width / 2,container.height / 2);
            ToolTipCreator.addToEntity(containerEntity,"click",null,offset);
            interaction = InteractionCreator.addToEntity(containerEntity,["click"],container);
            interaction.click.add(fnHandleClicked);
         }
         return containerEntity;
      }
      
      private function fnHandleClicked(clickedEntity:Entity) : void
      {
         _adVideo.fnClick();
      }
   }
}

