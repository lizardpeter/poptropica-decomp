package game.ui.costumizer
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.character.part.SkinPart;
   import game.components.ui.Button;
   import game.creators.ui.ButtonCreator;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.managers.ads.AdManager;
   import game.ui.login.LoginData;
   import game.ui.login.LoginPanel;
   
   public class CostumizerPop extends Costumizer
   {
      
      public function CostumizerPop(container:DisplayObjectContainer = null, lookData:LookData = null, ownedLook:Boolean = false, skipNPCCheck:Boolean = false)
      {
         super(container,lookData,ownedLook,skipNPCCheck);
      }
      
      override protected function onNpcPartClicked(partEntity:Entity) : void
      {
         var skinPart:SkinPart = partEntity.get(SkinPart);
         addPart(skinPart.id,skinPart.value);
         var partButton:Entity = getPartButtonById(skinPart.id);
         if(partButton)
         {
            Button(partButton.get(Button)).isSelected = true;
         }
         onNPCPartSelected.dispatch(partEntity);
         checkCampaignPartTrack(skinPart);
      }
      
      private function checkCampaignPartTrack(skinPart:SkinPart) : void
      {
         if(!_ownedLook && skinPart.value.indexOf("limited") != -1)
         {
            AdManager(super.shellApi.adManager).trackCampaign("CostumizedFromNPC",skinPart.id,skinPart.value.substr("limited".length + 1));
         }
      }
      
      override public function loaded() : void
      {
         loadLoginButton();
      }
      
      private function loadLoginButton() : void
      {
         if(super.shellApi.networkAvailable())
         {
            super.loadFileDeluxe("ui/login/getLookButton.swf",true,true,setupLoginButton);
         }
      }
      
      private function setupLoginButton(clip:MovieClip) : void
      {
         super.pinToEdge(clip,"rightCenter");
         super.groupContainer.addChild(clip);
         ButtonCreator.createButtonEntity(clip,this,displayLogin,null,null,null,true,true);
         super.loaded();
      }
      
      private function displayLogin(button:Entity) : void
      {
         var group:LoginPanel = null;
         if(super.getGroupById(LoginPanel.GROUP_ID,this) == null)
         {
            group = new LoginPanel(super.groupContainer) as LoginPanel;
            group.loggedIn.add(handleLogin);
            super.addChildGroup(group);
         }
      }
      
      private function handleLogin(loginData:LoginData) : void
      {
         var lookConverter:LookConverter = new LookConverter();
         var lookData:LookData = lookConverter.lookDataFromLookString(loginData.look);
         loginClose();
      }
      
      private function loginClose() : void
      {
         var group:LoginPanel = super.getGroupById(LoginPanel.GROUP_ID,this) as LoginPanel;
         if(group)
         {
            super.removeGroup(group,true);
         }
      }
   }
}

