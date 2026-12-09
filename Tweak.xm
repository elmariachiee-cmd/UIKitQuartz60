#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>

// iPhone 7's panel is physically limited to 60 Hz.
// This tweak keeps app-created CADisplayLinks requesting 60 FPS;
// it does not overclock the display or guarantee 60 FPS under load.

static NSInteger const UQTargetFPS = 60;

%group DisplayLinkHooks

%hook CADisplayLink

+ (CADisplayLink *)displayLinkWithTarget:(id)target selector:(SEL)sel {
    CADisplayLink *link = %orig;
    if (link) {
        if ([link respondsToSelector:@selector(setPreferredFramesPerSecond:)]) {
            link.preferredFramesPerSecond = UQTargetFPS;
        }
    }
    return link;
}

- (void)setPreferredFramesPerSecond:(NSInteger)fps {
    %orig(UQTargetFPS);
}

- (void)addToRunLoop:(NSRunLoop *)runLoop forMode:(NSRunLoopMode)mode {
    if ([self respondsToSelector:@selector(setPreferredFramesPerSecond:)]) {
        self.preferredFramesPerSecond = UQTargetFPS;
    }
    %orig;
}

%end
%end

%ctor {
    @autoreleasepool {
        %init(DisplayLinkHooks);
    }
}
