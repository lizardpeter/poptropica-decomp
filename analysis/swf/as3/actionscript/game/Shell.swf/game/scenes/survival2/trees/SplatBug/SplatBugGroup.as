package game.scenes.survival2.trees.SplatBug
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Interaction;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.util.EntityUtils;
   import game.util.TimelineUtils;
   
   public class SplatBugGroup extends Group
   {
      
      private const INSECT_SOUND:String = "small_insect_movement_01_loop.mp3";
      
      private const SQUISH_SOUND:String = "squish_02.mp3";
      
      public function SplatBugGroup(scene:Group, container:DisplayObjectContainer, bugs:int)
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var splatBug:Entity = null;
         var interaction:Interaction = null;
         super();
         var range:AudioRange = new AudioRange(500,0,1,Quad.easeIn);
         scene.addSystem(new SplatBugSystem());
         for(i = 0; i <= bugs; )
         {
            clip = container["splatBug" + i];
            if(clip != null)
            {
               splatBug = EntityUtils.createSpatialEntity(scene,clip,container);
               TimelineUtils.convertClip(clip,scene,splatBug,null,false);
               splatBug.add(new SplatBug(clip)).add(new Audio()).add(range);
               interaction = InteractionCreator.addToEntity(splatBug,["click"],clip);
               interaction.click.add(splat);
               ToolTipCreator.addToEntity(splatBug);
               Audio(splatBug.get(Audio)).play("effects/" + "small_insect_movement_01_loop.mp3",true,"position");
            }
            i++;
         }
      }
      
      private function splat(bug:Entity) : void
      {
         Timeline(bug.get(Timeline)).gotoAndStop(1);
         bug.remove(SplatBug);
         ToolTipCreator.removeFromEntity(bug);
         Audio(bug.get(Audio)).play("effects/" + "squish_02.mp3",false,"position");
         Audio(bug.get(Audio)).stop("effects/" + "small_insect_movement_01_loop.mp3","effects");
      }
   }
}

