package game.ui.elements
{
   import ash.core.Entity;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.creators.ui.ButtonCreator;
   import game.ui.popup.Popup;
   import game.util.DataUtils;
   import game.util.DisplayPositionUtils;
   import game.util.ScreenEffects;
   import game.util.TextUtils;
   import org.osflash.signals.Signal;
   
   public class ConfirmationDialogBox extends Popup
   {
      
      public var confirmClicked:Signal;
      
      public var cancelClicked:Signal;
      
      public var dialogText:String;
      
      public var confirmText:String = "OK";
      
      public var cancelText:String = "Cancel";
      
      private var _numVisibleBtns:uint;
      
      private var _createCloseButton:Boolean;
      
      private var _confirmHandler:Function;
      
      private var _cancelHandler:Function;
      
      public var modal:Boolean = false;
      
      public function ConfirmationDialogBox(param1:uint = 2, param2:String = "", param3:Function = null, param4:Function = null, param5:Boolean = false, param6:Boolean = false)
      {
         super();
         this.dialogText = param2;
         _confirmHandler = param3;
         _cancelHandler = param4;
         _createCloseButton = param5;
         _numVisibleBtns = param1;
         if(_numVisibleBtns > 0)
         {
            confirmClicked = new Signal();
         }
         if(_numVisibleBtns > 1)
         {
            cancelClicked = new Signal();
         }
         this.modal = param6;
         configData("dialogBox.swf","ui/elements/");
      }
      
      override public function destroy() : void
      {
         if(confirmClicked)
         {
            confirmClicked.removeAll();
         }
         if(cancelClicked)
         {
            cancelClicked.removeAll();
         }
         super.destroy();
      }
      
      public function configData(param1:String = null, param2:String = null, param3:String = null, param4:String = null) : void
      {
         if(param2 != null)
         {
            super.groupPrefix = param2;
         }
         if(param1 != null)
         {
            super.screenAsset = param1;
         }
         if(param3 != null)
         {
            this.confirmText = param3;
         }
         if(param4 != null)
         {
            this.cancelText = param4;
         }
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.init(param1);
         super.load();
      }
      
      override public function loaded() : void
      {
         var _loc3_:ScreenEffects = null;
         var _loc1_:DisplayObject = null;
         var _loc2_:TextField = null;
         var _loc4_:TextFormat = null;
         var _loc6_:Entity = null;
         var _loc5_:Entity = null;
         if(!this._isRemoved)
         {
            if(this.modal)
            {
               _loc3_ = new ScreenEffects();
               _loc1_ = super.groupContainer.addChild(_loc3_.createBox(super.shellApi.viewportWidth,super.shellApi.viewportHeight,0));
               _loc1_.alpha = 0.4;
            }
            super.preparePopup();
            if(_createCloseButton)
            {
               super.loadCloseButton("",10,10,false);
            }
            _loc2_ = TextUtils.refreshText(super.screen["tf"],"CreativeBlock BB");
            if(DataUtils.validString(dialogText))
            {
               _loc2_.htmlText = dialogText;
            }
            DisplayPositionUtils.centerWithinArea(super.screen,super.shellApi.viewportWidth,super.shellApi.viewportHeight);
            _loc4_ = new TextFormat("CreativeBlock BB",24,16777215);
            if(_numVisibleBtns == 0)
            {
               if(MovieClip(super.screen).hasOwnProperty("cancelButton"))
               {
                  super.screen.cancelButton.visible = false;
               }
               if(MovieClip(super.screen).hasOwnProperty("okButton"))
               {
                  super.screen.okButton.visible = false;
               }
            }
            else if(_numVisibleBtns == 1)
            {
               if(MovieClip(super.screen).hasOwnProperty("cancelButton"))
               {
                  super.screen.cancelButton.visible = false;
               }
               super.screen.okButton.x = (super.screen.width - super.screen.okButton.width) / 2;
               _loc6_ = ButtonCreator.createButtonEntity(super.screen.okButton,this,this.onConfirmClick);
               ButtonCreator.addLabel(super.screen.okButton,confirmText,_loc4_);
            }
            else if(_numVisibleBtns == 2)
            {
               _loc6_ = ButtonCreator.createButtonEntity(super.screen.okButton,this,this.onConfirmClick);
               ButtonCreator.addLabel(super.screen.okButton,confirmText,_loc4_);
               _loc5_ = ButtonCreator.createButtonEntity(super.screen.cancelButton,this,this.onCancelClick);
               ButtonCreator.addLabel(super.screen.cancelButton,cancelText,_loc4_);
            }
            this.groupReady();
         }
      }
      
      private function onConfirmClick(param1:Entity = null) : void
      {
         super.playClick();
         if(_confirmHandler != null)
         {
            _confirmHandler();
         }
         confirmClicked.dispatch();
         super.close();
      }
      
      private function onCancelClick(param1:Entity = null) : void
      {
         super.playCancel();
         if(_cancelHandler != null)
         {
            _cancelHandler();
         }
         cancelClicked.dispatch();
         super.close();
      }
      
      public function set confirmHandler(param1:Function) : void
      {
         _confirmHandler = param1;
      }
      
      public function set cancelHandler(param1:Function) : void
      {
         _cancelHandler = param1;
      }
   }
}

