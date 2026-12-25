package game.managers.islandSetupCommands.browser
{
   import engine.ShellApi;
   import engine.command.CommandStep;
   import flash.net.SharedObject;
   import game.proxy.ITrackingManager;
   import game.proxy.TrackingManager;
   import game.util.ProxyUtils;
   
   public class CheckRegistration extends CommandStep
   {
      
      private var _shellApi:ShellApi;
      
      private var __nextIsland:String;
      
      public function CheckRegistration(shellApi:ShellApi, nextIsland:String)
      {
         super();
         _shellApi = shellApi;
         __nextIsland = nextIsland;
      }
      
      override public function execute() : void
      {
         var trackingManager:TrackingManager = null;
         var charLSO:SharedObject = null;
         var lso:SharedObject = SharedObject.getLocal("TransitToken","/");
         lso.objectEncoding = 0;
         if(lso.data && lso.data.hasOwnProperty("didRegister"))
         {
            trackingManager = _shellApi.getManager(ITrackingManager) as TrackingManager;
            if(trackingManager)
            {
               trackingManager.trackEvent("Registration Completed",{
                  "cluster":__nextIsland,
                  "choice":"Yes"
               });
            }
            delete lso.data.didRegister;
            lso.flush();
            charLSO = ProxyUtils.as2lso;
            charLSO.data.login = lso.data.login;
            charLSO.data.Registred = !lso.data.isGuest;
            charLSO.data.password = lso.data.pass_hash;
            charLSO.flush();
         }
         super.complete();
      }
   }
}

