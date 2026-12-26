#import "SoundStreamPlugin.h"
#if __has_include(<sound_stream/sound_stream-Swift.h>)
#import <sound_stream/sound_stream-Swift.h>
#else
#import "sound_stream-Swift.h"
#endif

@implementation SoundStreamPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  [SwiftSoundStreamPlugin registerWithRegistrar:registrar];
}
@end
