# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.graphics.opengles

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/graphics/opengles/RenderQualitySource"

module ::Org; module Allbinary; module Graphics; module Opengles

# No demo is active unless the game supplies one. 
class BaseRenderQualitySource
    include RenderQualitySource
    

    def scene()
        return FrameQuality::NONE
    end
    java_overload :scene, 0
    

    def targetMs()
        return 33
    end
    java_overload :targetMs, 0
end

autoload :FrameQuality, "org/allbinary/graphics/opengles/FrameQuality" unless const_defined?(:FrameQuality, false)

end; end; end; end

