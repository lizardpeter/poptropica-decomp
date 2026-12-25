package com.poptropica.shellSteps.shared
{
   import ash.tick.FrameTickProvider;
   import engine.managers.FileManager;
   import engine.managers.SoundManager;
   import engine.util.DevTools;
   import game.data.character.VariantLibrary;
   import game.data.ui.ToolTipParser;
   import game.managers.GameEventManager;
   import game.managers.IslandManager;
   import game.managers.ItemManager;
   import game.managers.LanguageManager;
   import game.managers.LayoutManager;
   import game.managers.SceneManager;
   import game.managers.ScreenManager;
   import game.managers.SpecialAbilityManager;
   import game.managers.TextManager;
   import game.managers.interfaces.IIslandManager;
   import game.managers.interfaces.IItemManager;
   import game.scene.template.DoorGroup;
   import game.scene.template.ui.CardGroup;
   import game.ui.hud.Hud;
   
   public class CreateGame extends ShellStep
   {
      
      protected const MAX_FRAME_TIME:Number = 1;
      
      public function CreateGame()
      {
         super();
      }
      
      override protected function build() : void
      {
         addManagers();
         createDevTools();
         built();
      }
      
      protected function addManagers() : void
      {
         var _loc10_:ItemManager = null;
         var _loc1_:IslandManager = null;
         var _loc3_:FileManager = shellApi.fileManager;
         var _loc2_:ScreenManager = shellApi.screenManager;
         var _loc8_:SceneManager = shellApi.sceneManager;
         var _loc4_:LayoutManager = this.shellApi.addManager(new LayoutManager()) as LayoutManager;
         shellApi.injector.map(LayoutManager).toValue(_loc4_);
         var _loc5_:ToolTipParser = new ToolTipParser();
         _loc8_.toolTipData = _loc5_.parse(_loc3_.getFile(_loc3_.dataPrefix + "ui/toolTip.xml"));
         shellApi.injector.map(SceneManager).toValue(_loc8_);
         var _loc6_:SoundManager = this.shellApi.addManager(new SoundManager()) as SoundManager;
         shellApi.injector.map(SoundManager).toValue(_loc6_);
         var _loc7_:TextManager = new TextManager();
         _loc7_.parse(_loc3_.getFile(_loc3_.contentPrefix + "style/styles.xml"));
         this.shellApi.addManager(_loc7_);
         this.shellApi.addManager(new LanguageManager());
         this.shellApi.addManager(new GameEventManager());
         this.shell._tickProvider = new FrameTickProvider(_loc2_.container,1);
         this.shell._tickProvider.add(shellApi.groupManager.systemManager.update);
         var _loc9_:VariantLibrary = this.shellApi.addManager(new VariantLibrary()) as VariantLibrary;
         shellApi.injector.map(VariantLibrary).toValue(_loc9_);
         shellApi.addManager(new SpecialAbilityManager());
         if(super.shellApi.getManager(IItemManager) == null)
         {
            _loc10_ = new ItemManager();
            _loc10_.cardGroupClass = CardGroup;
            this.shellApi.addManager(_loc10_,IItemManager);
         }
         if(super.shellApi.getManager(IIslandManager) == null)
         {
            _loc1_ = this.shellApi.addManager(new IslandManager(),IIslandManager) as IslandManager;
            _loc1_.gameData = shellApi.sceneManager.gameData;
            _loc1_.hudGroupClass = Hud;
            _loc1_.doorGroupClass = DoorGroup;
         }
         this.shellApi.gameEventManager.restore(this.shellApi.profileManager.active.events);
         this.shellApi.itemManager.restoreSets(this.shellApi.profileManager.active.items);
      }
      
      protected function createDevTools() : void
      {
         var _loc1_:DevTools = new DevTools(shellApi.screenManager.devToolsContainer);
         shellApi.devTools = _loc1_;
         shellApi.injector.injectInto(_loc1_);
         _loc1_.init();
      }
   }
}

