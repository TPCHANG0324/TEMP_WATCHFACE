import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class FIRST_WATCHFACEApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    // onStart() is called on application start up
    function onStart(state as Dictionary?) as Void {
    }

    // onStop() is called when your application is exiting
    function onStop(state as Dictionary?) as Void {
    }

    // Return the initial view of your application here
    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [ new FIRST_WATCHFACEView() ];
    }

}

function getApp() as FIRST_WATCHFACEApp {
    return Application.getApp() as FIRST_WATCHFACEApp;
}