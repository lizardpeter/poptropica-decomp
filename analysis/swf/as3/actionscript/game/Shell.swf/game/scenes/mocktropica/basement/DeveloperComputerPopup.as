package game.scenes.mocktropica.basement
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.timeline.Timeline;
   import game.components.ui.Button;
   import game.components.ui.ToolTip;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.ui.TransitionData;
   import game.scenes.mocktropica.MocktropicaEvents;
   import game.scenes.mocktropica.basement.components.FunctionHolder;
   import game.ui.popup.Popup;
   import game.util.EntityUtils;
   import game.util.TimelineUtils;
   
   public class DeveloperComputerPopup extends Popup
   {
      
      private var deskButtons:Vector.<String>;
      
      private var timeState:String = "day";
      
      private var weatherState:String = "sunny";
      
      private var moodState:String = "grumpy";
      
      private var _events:MocktropicaEvents = new MocktropicaEvents();
      
      private var poppyState:Point;
      
      public function DeveloperComputerPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         var ent:Entity = null;
         for each(var id:String in deskButtons)
         {
            ent = getEntityById(id);
            removeEntity(ent);
            ent = null;
         }
         deskButtons.splice(0,deskButtons.length);
         deskButtons = null;
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = true;
         super.groupPrefix = "scenes/mocktropica/basement/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(["developerComputerPopup.swf"]);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("developerComputerPopup.swf",true) as MovieClip;
         transitionIn = new TransitionData();
         transitionIn.duration = 0.3;
         transitionIn.startPos = new Point(0,-screen.height);
         transitionOut = super.transitionIn.duplicateSwitch();
         super.loadCloseButton();
         deskButtons = new Vector.<String>();
         setupMenuPopups();
         setupButtons();
         super.loaded();
      }
      
      private function setupMenuPopups() : void
      {
         var i:int = 0;
         makeMenu("IslandError");
         makeMenu("ErrorAlert");
         for(i = 0; i < 4; )
         {
            makeMenu("char" + i);
            i++;
         }
         for(i = 0; i < 3; )
         {
            makeMenu("photo" + i);
            i++;
         }
         makeMenu("PasswordPersonal");
         makeMenu("PasswordEmployee");
         makeMenu("IslandEditor");
         makeMenu("poppyMenu");
      }
      
      private function makeMenu(menuId:String) : void
      {
         var inter:Interaction = null;
         var clip:MovieClip = super.screen.content[menuId] as MovieClip;
         var menu:Entity = EntityUtils.createSpatialEntity(this,clip);
         menu.add(new Id(menuId));
         var display:Display = EntityUtils.getDisplay(menu);
         display.visible = false;
         if(menuId != "IslandEditor")
         {
            inter = InteractionCreator.addToEntity(menu,["click"]);
         }
      }
      
      private function setupButtons() : void
      {
         var i:int = 0;
         makeButton("islandMakerButton",openEditor,true);
         for(i = 0; i < 19; )
         {
            makeButton("misc" + i,Command.create(showPoppy,i),true);
            i++;
         }
         for(i = 0; i < 6; )
         {
            makeButton("island" + i,Command.create(desktopButtons,i,"IslandError"),true);
            i++;
         }
         for(i = 0; i < 5; )
         {
            makeButton("corrupt" + i,Command.create(desktopButtons,i,"ErrorAlert"),true);
            i++;
         }
         for(i = 0; i < 4; )
         {
            makeButton("user" + i,Command.create(desktopButtons,i,"char" + i),true);
            i++;
         }
         for(i = 0; i < 3; )
         {
            makeButton("pic" + i,Command.create(desktopButtons,i,"photo" + i),true);
            i++;
         }
         for(i = 0; i < 3; )
         {
            makeButton("personal" + i,Command.create(personalButtons,i,"PasswordPersonal"),true);
            i++;
         }
         for(i = 0; i < 7; )
         {
            makeButton("pop" + i,Command.create(popButtons,i,"PasswordEmployee"),true);
            i++;
         }
      }
      
      private function makeButton(clipId:String, func:Function, desktop:Boolean = false) : Entity
      {
         var clip:MovieClip = MovieClip(super.screen.content[clipId]);
         var button:Entity = ButtonCreator.createButtonEntity(clip,this,func);
         button.add(new Id(clipId));
         var holder:FunctionHolder = new FunctionHolder();
         holder.func = func;
         button.add(holder);
         button.remove(Button);
         if(desktop)
         {
            deskButtons.push(clipId);
         }
         return button;
      }
      
      private function openEditor(... p) : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var button:Entity = null;
         var inter:Interaction = null;
         shellApi.triggerEvent("click2");
         pauseDesktop();
         var editor:Entity = getEntityById("IslandEditor");
         editor.get(Display).visible = true;
         for(i = 0; i < 5; )
         {
            clip = MovieClip(super.screen.content.IslandEditor["eButton" + i]);
            button = getEntityById("eButton" + i);
            if(!button)
            {
               button = ButtonCreator.createButtonEntity(clip,this);
            }
            button.remove(Button);
            button.add(new Id("eButton" + i));
            inter = button.get(Interaction);
            inter = button.get(Interaction);
            inter.click.add(Command.create(editorButtons,i,editor));
            i++;
         }
         loadEditorState();
      }
      
      private function editorButtons(button:Entity, index:int, editor:Entity) : void
      {
         shellApi.triggerEvent("click1");
         switch(index)
         {
            case 0:
               toggleDayTime(button,editor);
               break;
            case 1:
               toggleWeather(button,editor);
               break;
            case 2:
               toggleMood(button,editor);
               break;
            case 3:
               save(button,editor);
               this.close();
               break;
            case 4:
               loadEditorState();
               closeMenu(editor);
         }
      }
      
      private function toggleDayTime(button:Entity, editor:Entity) : void
      {
         if(timeState == "day")
         {
            timeState = "night";
            Timeline(button.get(Timeline)).gotoAndStop(timeState);
         }
         else
         {
            timeState = "day";
            Timeline(button.get(Timeline)).gotoAndStop(timeState);
         }
      }
      
      private function toggleWeather(button:Entity, editor:Entity) : void
      {
         if(weatherState == "sunny")
         {
            weatherState = "rainy";
            Timeline(button.get(Timeline)).gotoAndStop(weatherState);
         }
         else
         {
            weatherState = "sunny";
            Timeline(button.get(Timeline)).gotoAndStop(weatherState);
         }
      }
      
      private function toggleMood(button:Entity, editor:Entity) : void
      {
         if(moodState == "grumpy")
         {
            moodState = "happy";
            Timeline(button.get(Timeline)).gotoAndStop(moodState);
         }
         else
         {
            moodState = "grumpy";
            Timeline(button.get(Timeline)).gotoAndStop(moodState);
         }
      }
      
      private function save(button:Entity, editor:Entity) : void
      {
         if(timeState == "night")
         {
            shellApi.triggerEvent("set_night",true);
            shellApi.removeEvent("set_day");
         }
         else
         {
            shellApi.triggerEvent("set_day",true);
            shellApi.removeEvent("set_night");
         }
         if(weatherState == "rainy")
         {
            shellApi.triggerEvent("set_rain",true);
            shellApi.removeEvent("set_clear");
         }
         else
         {
            shellApi.triggerEvent("set_clear",true);
            shellApi.removeEvent("set_rain");
         }
         if(moodState == "happy")
         {
            shellApi.triggerEvent("is_happy",true);
         }
         else
         {
            shellApi.removeEvent("is_happy");
         }
         shellApi.triggerEvent("used_dev_computer",true);
         this.close(false);
      }
      
      private function loadEditorState() : void
      {
         if(shellApi.checkEvent("set_night"))
         {
            timeState = "night";
            getEntityById("eButton0").get(Timeline).gotoAndStop(timeState);
         }
         else
         {
            timeState = "day";
            getEntityById("eButton0").get(Timeline).gotoAndStop(timeState);
         }
         if(shellApi.checkEvent("set_rain"))
         {
            weatherState = "rainy";
            getEntityById("eButton1").get(Timeline).gotoAndStop(weatherState);
         }
         else
         {
            weatherState = "sunny";
            getEntityById("eButton1").get(Timeline).gotoAndStop(weatherState);
         }
         if(shellApi.checkEvent("is_happy"))
         {
            moodState = "happy";
            getEntityById("eButton2").get(Timeline).gotoAndStop(moodState);
         }
         else
         {
            moodState = "grumpy";
            getEntityById("eButton2").get(Timeline).gotoAndStop(moodState);
         }
      }
      
      private function showPoppy(icon:Entity, index:int) : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var button:Entity = null;
         var buttonInter:Interaction = null;
         pauseDesktop();
         var poppyMenu:Entity = getEntityById("poppyMenu");
         poppyMenu.get(Display).visible = true;
         poppyState = new Point(0,1);
         trace(poppyState.toString());
         var answers:Entity = getEntityById("answers");
         if(!answers)
         {
            answers = TimelineUtils.convertClip(screen.content.poppyMenu.menu["answers"],this,null,null,false);
            answers.add(new Id("answers"));
         }
         var poppy:Entity = getEntityById("poppy");
         if(!poppy)
         {
            poppy = EntityUtils.createSpatialEntity(this,screen.content.poppyMenu["poppy"]);
            poppy = TimelineUtils.convertClip(screen.content.poppyMenu["poppy"],this,poppy,null,false);
            poppy.add(new Id("poppy"));
         }
         var inter:Interaction = InteractionCreator.addToEntity(poppy,["click"]);
         inter.click.addOnce(Command.create(closePoppy,poppyMenu));
         ToolTipCreator.addUIRollover(poppy,"click");
         var exit:Entity = getEntityById("exit");
         if(!exit)
         {
            exit = EntityUtils.createSpatialEntity(this,screen.content.poppyMenu.menu["answers"]["exit"]);
            exit.add(new Id("exit"));
         }
         var exitInter:Interaction = InteractionCreator.addToEntity(exit,["click"]);
         exitInter.click.addOnce(Command.create(closePoppy,poppyMenu));
         ToolTipCreator.addUIRollover(exit,"click");
         for(i = 0; i < 3; )
         {
            clip = MovieClip(screen.content.poppyMenu.menu["radial" + i]);
            button = getEntityById("radial" + i);
            if(!button)
            {
               button = ButtonCreator.createButtonEntity(clip,this);
            }
            button.remove(Button);
            button.add(new Id("radial" + i));
            buttonInter = button.get(Interaction);
            buttonInter = button.get(Interaction);
            buttonInter.click.add(Command.create(poppyButtons,i,poppyMenu));
            i++;
         }
         shellApi.triggerEvent("click2");
      }
      
      private function poppyButtons(button:Entity, index:int, poppyMenu:Entity) : void
      {
         poppyState.x += 1;
         poppyState.y = index + 1;
         var answers:Entity = getEntityById("answers");
         var poppy:Entity = getEntityById("poppy");
         if(poppyState.x > 2)
         {
            hideEnt("radial0");
            hideEnt("radial1");
            hideEnt("radial2");
         }
         answers.get(Timeline).gotoAndStop("a" + poppyState.x.toString() + poppyState.y.toString());
         poppy.get(Timeline).gotoAndStop("pose" + poppyState.x.toString());
         shellApi.triggerEvent("click1");
      }
      
      private function hideEnt(id:String) : void
      {
         var ent:Entity = getEntityById(id);
         ent.get(Display).visible = false;
         ent.remove(ToolTip);
      }
      
      private function closePoppy(button:Entity, menu:Entity) : void
      {
         var display:Display = menu.get(Display);
         display.visible = false;
         button.remove(ToolTip);
         var inter:Interaction = Interaction(button.get(Interaction));
         if(inter)
         {
            inter.click.removeAll();
         }
         pauseDesktop(false);
         shellApi.triggerEvent("click1");
      }
      
      private function desktopButtons(button:Entity, index:int, menuId:String) : void
      {
         pauseDesktop();
         openMenu(button,menuId);
         shellApi.triggerEvent("click2");
         if(menuId.search("photo") == -1 && menuId.search("char") == -1)
         {
            shellApi.triggerEvent("alert");
         }
      }
      
      private function personalButtons(button:Entity, index:int, menuId:String) : void
      {
         pauseDesktop();
         openMenu(button,menuId);
         shellApi.triggerEvent("click2");
         shellApi.triggerEvent("alert");
      }
      
      private function popButtons(button:Entity, index:int, menuId:String) : void
      {
         pauseDesktop();
         openMenu(button,menuId);
         shellApi.triggerEvent("click2");
         shellApi.triggerEvent("alert");
      }
      
      private function pauseDesktop(paused:Boolean = true) : void
      {
         var i:int = 0;
         var but:Entity = null;
         var inter:Interaction = null;
         for(i = 0; i < deskButtons.length; )
         {
            but = getEntityById(deskButtons[i]);
            inter = Interaction(but.get(Interaction));
            if(paused)
            {
               but.remove(ToolTip);
               inter.click.removeAll();
            }
            else
            {
               ToolTipCreator.addUIRollover(but,"click");
               inter.click.add(but.get(FunctionHolder).func);
            }
            i++;
         }
      }
      
      private function openMenu(button:Entity, menuId:String) : void
      {
         pauseDesktop();
         var menu:Entity = getEntityById(menuId);
         var display:Display = menu.get(Display);
         var inter:Interaction = menu.get(Interaction);
         display.visible = true;
         inter.click.addOnce(Command.create(closeMenu));
         ToolTipCreator.addUIRollover(menu,"click");
      }
      
      private function closeMenu(menu:Entity) : void
      {
         var display:Display = menu.get(Display);
         display.visible = false;
         menu.remove(ToolTip);
         var inter:Interaction = Interaction(menu.get(Interaction));
         if(inter)
         {
            inter.click.removeAll();
         }
         pauseDesktop(false);
         shellApi.triggerEvent("click1");
      }
   }
}

