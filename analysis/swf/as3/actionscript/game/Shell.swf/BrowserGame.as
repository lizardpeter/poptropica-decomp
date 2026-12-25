package
{
   import com.poptropica.DebugConfig;
   import com.poptropica.PopAppBase;
   import com.poptropica.shells.browser.BrowserShell;
   import game.manifest.browser.ClassManifestBrowser;
   
   [SWF(width="500",height="375",backgroundColor="#000000",frameRate="60")]
   public class BrowserGame extends PopAppBase
   {
      
      public function BrowserGame()
      {
         super();
         new ClassManifestBrowser();
         DebugConfig.setFlags(DebugConfig.MODE_BROWSER);
         preBuild();
         var shell:BrowserShell = new BrowserShell();
         shell.complete.addOnce(postBuild);
         addChildAt(shell,0);
      }
   }
}

