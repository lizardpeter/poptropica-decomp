package com.poptropica.shells.browser.steps
{
   import com.poptropica.AppConfig;
   import com.poptropica.shellSteps.shared.SetActiveProfile;
   import flash.net.SharedObject;
   import game.data.profile.ProfileData;
   import game.managers.ProfileManager;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.util.ProxyUtils;
   
   public class BrowserStepSetActiveProfile extends SetActiveProfile
   {
      
      public function BrowserStepSetActiveProfile()
      {
         super();
         stepDescription = "Setting up active profile";
      }
      
      override protected function build() : void
      {
         var transitToken:SharedObject = null;
         var as2lso:SharedObject = null;
         var overrideScene:String = null;
         var properAccess:Boolean = false;
         var oldLogin:String = null;
         var profile:ProfileData = null;
         var profileManager:ProfileManager = ProfileManager(this.shellApi.getManager(ProfileManager));
         var login:String = "default1";
         var clearProfile:Boolean = false;
         if(shellApi.networkAvailable() && AppConfig.retrieveFromExternal)
         {
            trace("BrowserShell :: BrowserStepSetActiveProfile :: network available, begin sync with as2LSO.");
            transitToken = ProxyUtils.getAS2LSO("TransitToken");
            as2lso = ProxyUtils.as2lso;
            overrideScene = ProxyUtils.getQueryStringData(shell.root.loaderInfo,"overrideScene") as String;
            properAccess = false;
            if(overrideScene)
            {
               properAccess = true;
            }
            if(transitToken.data.punched)
            {
               properAccess = true;
               delete transitToken.data.punched;
               transitToken.flush();
            }
            if(!properAccess)
            {
               trace("ZOMG! improper access! cheeze it!");
               (shellApi.siteProxy as DataStoreProxyPopBrowser).navigateToPopHome();
               return;
            }
            if(transitToken.data.login != null)
            {
               login = transitToken.data.login;
            }
            if(!as2lso.data.firstAs3Load)
            {
               as2lso.data.firstAs3Load = true;
               as2lso.flush();
               clearProfile = true;
               trace("BrowserShell :: BrowserStepSetActiveProfile :: restoreProfile : do reset on first load.");
            }
            if(transitToken)
            {
               if(transitToken.data.oldLogin)
               {
                  if(transitToken.data.oldLogin != transitToken.data.login)
                  {
                     profileManager.cloneProfile(transitToken.data.oldLogin,login,true);
                     profileManager.clear(transitToken.data.oldLogin);
                  }
                  delete transitToken.data.oldLogin;
                  transitToken.flush();
               }
               if(transitToken.data.deleteLogin)
               {
                  oldLogin = transitToken.data.deleteLogin;
                  profile = profileManager.getProfile(oldLogin);
                  if(profile)
                  {
                     profileManager.cloneProfile(oldLogin,login,true);
                     profile.isGuest = false;
                     profile.password = transitToken.data.pass_hash;
                  }
               }
            }
         }
         else
         {
            trace("BrowserShell :: BrowserStepSetActiveProfile :: network NOT available, skipping sync with as2LSO.");
         }
         super.determineActiveProfile(login,clearProfile);
         built();
      }
   }
}

