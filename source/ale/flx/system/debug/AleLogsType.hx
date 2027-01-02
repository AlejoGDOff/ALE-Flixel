package ale.flx.system.debug;

enum abstract AleLogsType(String) from String to String
{
    var TRACE = 'trace';
    var ERROR = 'error';
    var WARNING = 'warning';
    var MISSING_FILE = 'missing_file';
    var MISSING_FOLDER = 'missing_folder';
    var DEPRECATED = 'deprecated';
}