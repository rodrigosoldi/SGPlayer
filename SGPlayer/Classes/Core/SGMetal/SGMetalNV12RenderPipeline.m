//
//  SGMetalNV12RenderPipeline.m
//  MetalTest
//
//  Created by Single on 2019/6/26.
//  Copyright © 2019 Single. All rights reserved.
//

#import "SGMetalNV12RenderPipeline.h"

@implementation SGMetalNV12RenderPipeline

- (instancetype)initWithDevice:(id<MTLDevice>)device library:(id<MTLLibrary>)library
{
    if (self = [super initWithDevice:device library:library]) {
        id<MTLFunction> vertexFunction = [self.library newFunctionWithName:@"vertexShader"];
        id<MTLFunction> fragmentFunction = [self.library newFunctionWithName:@"fragmentShaderNV12"];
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
