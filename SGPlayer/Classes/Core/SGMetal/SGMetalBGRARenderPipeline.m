//
//  SGMetalBGRARenderPipeline.m
//  MetalTest
//
//  Created by Single on 2019/6/26.
//  Copyright © 2019 Single. All rights reserved.
//

#import "SGMetalBGRARenderPipeline.h"

@implementation SGMetalBGRARenderPipeline

- (instancetype)initWithDevice:(id<MTLDevice>)device library:(id<MTLLibrary>)library
{
    if (self = [super initWithDevice:device library:library]) {
        id<MTLFunction> vertexFunction = [self.library newFunctionWithName:@"vertexShader"];
        id<MTLFunction> fragmentFunction = [self.library newFunctionWithName:@"fragmentShaderBGRA"];
        if (vertexFunction == nil || fragmentFunction == nil) {
            return nil;
        }
        self.descriptor = [[MTLRenderPipelineDescriptor alloc] init];
        self.descriptor.vertexFunction = vertexFunction;
        self.descriptor.fragmentFunction = fragmentFunction;
        self.descriptor.colorAttachments[0].pixelFormat = MTLPixelFormatBGRA8Unorm;
        self.state = [self.device newRenderPipelineStateWithDescriptor:self.descriptor error:nil];
        if (self.state == nil) {
            return nil;
        }
    }
    return self;
}

@end
