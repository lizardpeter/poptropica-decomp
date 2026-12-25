class Scene
{
   var _base;
   var _container;
   var _lso;
   var _sceneContainer;
   function Scene(container, base)
   {
      this._base = base;
      this._container = container;
      this._lso = SharedObject.getLocal("Char","/");
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      this._base = null;
      this._container = null;
      this._sceneContainer = null;
   }
   function track(campaign, event, choice, subChoice)
   {
      this._base.trackCampaign(campaign,event,choice,subChoice);
   }
   function get base()
   {
      return this._base;
   }
   function get container()
   {
      return this._container;
   }
   function get sceneContainer()
   {
      return this._sceneContainer;
   }
   function set sceneContainer(clip)
   {
      this._sceneContainer = clip;
   }
   function get lso()
   {
      return this._lso;
   }
}
