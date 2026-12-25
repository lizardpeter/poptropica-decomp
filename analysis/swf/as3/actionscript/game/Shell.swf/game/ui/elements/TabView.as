package game.ui.elements
{
   import ash.core.Entity;
   import engine.group.UIView;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Children;
   import game.components.ui.Button;
   import game.components.ui.TabBar;
   import game.creators.ui.ButtonCreator;
   import game.systems.ui.TabBarSystem;
   import game.util.EntityUtils;
   import org.osflash.signals.Signal;
   
   public class TabView extends UIView
   {
      
      private var _assetPath:String;
      
      private var _tabBarEntity:Entity;
      
      private var _tabs:Vector.<TabElement>;
      
      private var _currentTab:TabElement;
      
      private var _nextTab:TabElement;
      
      public var tabSelected:Signal;
      
      public var tabOpened:Signal;
      
      public function TabView(param1:DisplayObjectContainer = null)
      {
         super(param1);
         super.init(param1);
         tabSelected = new Signal();
         tabOpened = new Signal();
      }
      
      override public function destroy() : void
      {
         tabSelected.removeAll();
         tabOpened.removeAll();
         super.destroy();
      }
      
      public function create(param1:String, param2:Vector.<TabElement>) : void
      {
         _assetPath = param1;
         _tabs = param2;
         _tabBarEntity = new Entity();
         _tabBarEntity.add(new TabBar());
         _tabBarEntity.add(new Children());
         this.addEntity(_tabBarEntity);
         loadTab(0);
      }
      
      public function getTabById(param1:String, param2:Boolean = false) : TabElement
      {
         for each(var _loc3_:TabElement in _tabs)
         {
            if(_loc3_.id == param1)
            {
               if(param2)
               {
                  setActive(_loc3_);
               }
               return _loc3_;
            }
         }
         return null;
      }
      
      public function getTabByIndex(param1:uint, param2:Boolean = false) : TabElement
      {
         if(_tabs)
         {
            if(param2)
            {
               setActive(_tabs[param1]);
            }
            return _tabs[param1];
         }
         return null;
      }
      
      public function setActive(param1:TabElement) : void
      {
         var _loc2_:TabBar = _tabBarEntity.get(TabBar);
         if(!_loc2_.inTransition)
         {
            if(!_currentTab)
            {
               _nextTab = param1;
               _nextTab.open(onTransitionComplete);
            }
            else if(_currentTab.id != param1.id)
            {
               tabSelected.dispatch(param1.id);
               _currentTab.close();
               _nextTab = param1;
               _nextTab.open(onTransitionComplete);
               _loc2_.inTransition = true;
            }
         }
      }
      
      public function position(param1:Number, param2:Number) : void
      {
         super.groupContainer.x = param1;
         super.groupContainer.y = param2;
      }
      
      private function loadTab(param1:uint) : void
      {
         super.shellApi.loadFile(super.shellApi.assetPrefix + _assetPath,onTabLoaded,param1);
      }
      
      private function onTabLoaded(param1:DisplayObjectContainer, param2:uint) : void
      {
         var _loc3_:TabElement = _tabs[param2];
         _loc3_.index = param2;
         _loc3_.displayObject = MovieClip(param1).content;
         _loc3_.init();
         _loc3_.buttonEntity = ButtonCreator.createButtonEntity(_loc3_.displayObject,this,Command.create(tabHandler,_loc3_),super.groupContainer);
         Button(_loc3_.buttonEntity.get(Button)).isAnimate = true;
         _loc3_.setOpened(false);
         EntityUtils.addParentChild(_loc3_.buttonEntity,_tabBarEntity);
         param2++;
         if(param2 != _tabs.length)
         {
            loadTab(param2);
         }
         else
         {
            reposition();
            super.addSystem(new TabBarSystem());
            super.loaded();
         }
      }
      
      private function tabHandler(param1:Entity, param2:TabElement) : void
      {
         setActive(param2);
      }
      
      private function onTransitionComplete() : void
      {
         _currentTab = _nextTab;
         tabOpened.dispatch(_currentTab.id);
         _nextTab = null;
         var _loc1_:TabBar = _tabBarEntity.get(TabBar);
         _loc1_.inTransition = false;
         reposition();
      }
      
      private function reposition() : void
      {
         var _loc2_:int = 0;
         var _loc1_:DisplayObject = null;
         _loc2_ = 1;
         while(_loc2_ < _tabs.length)
         {
            _loc1_ = _tabs[_loc2_ - 1].displayObject;
            _tabs[_loc2_].displayObject.x = _loc1_.x + _loc1_.width;
            _loc2_++;
         }
      }
   }
}

