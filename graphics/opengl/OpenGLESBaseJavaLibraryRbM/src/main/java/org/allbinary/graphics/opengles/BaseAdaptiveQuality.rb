# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.graphics.opengles

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Opengles

class BaseAdaptiveQuality
    attr_accessor :QUALITY, :CACHED, :START_METHOD, :MEASURED, :SCENE, :DEMO, :AVERAGE_MS, :TARGET_MS, :LATE_PERCENT, :STABLE, :NEXT_LAUNCH, :MEASURE_METHOD, :sampler, :source, :tag, :saved, :qualityLevel, :reportedStable, :lastScene, :pendingLegacy

    def jfields_org_allbinary_graphics_opengles_BaseAdaptiveQuality
        @QUALITY = " quality="
        @CACHED = " cached="
        @START_METHOD = "start"
        @MEASURED = " measured="
        @SCENE = " scene="
        @DEMO = "demo"
        @AVERAGE_MS = " averageMs="
        @TARGET_MS = " targetMs="
        @LATE_PERCENT = " latePercent="
        @STABLE = " stable="
        @NEXT_LAUNCH = " nextLaunch="
        @MEASURE_METHOD = "measure"
        @sampler = FrameQuality.new()
        @source = nil unless instance_variable_defined?(:@source)
        @tag = nil unless instance_variable_defined?(:@tag)
        @saved = 0 unless instance_variable_defined?(:@saved)
        @qualityLevel = 0 unless instance_variable_defined?(:@qualityLevel)
        @reportedStable = false unless instance_variable_defined?(:@reportedStable)
        @lastScene = 0 unless instance_variable_defined?(:@lastScene)
        @pendingLegacy = false unless instance_variable_defined?(:@pendingLegacy)
    end
    

    def initialize(source, tag)
        jfields_org_allbinary_graphics_opengles_BaseAdaptiveQuality
        @source = source
        @tag = tag
    end
    

    def restore(saved)
        @saved = saved
        @qualityLevel = (saved >= FrameQuality::LEGACY && saved <= FrameQuality::ULTRA ? saved : FrameQuality::ULTRA)
    end
    

    def save(level)
    end
    

    def qualityLevel()
        return @qualityLevel
    end
    

    def legacy()
        return @qualityLevel == FrameQuality::LEGACY
    end
    

    def start(maximum)
        @qualityLevel = [maximum, @qualityLevel].min
        @sampler.reset()
        @lastScene = FrameQuality::NONE
        @reportedStable = false
        ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance().putF(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(@tag).append(@QUALITY).append(FrameQuality.name(@qualityLevel)).append(@CACHED).appendboolean(@saved == @qualityLevel).to_s, self, @START_METHOD)
    end
    

    def samplingDemo()
        if @source.scene() == FrameQuality::DEMO
            return true
        end
        if @lastScene != FrameQuality::NONE
            @lastScene = FrameQuality::NONE
            @sampler.reset()
            @reportedStable = false
        end
        return false
    end
    

    def measure(now, drewScene, canRestartDemo)
        if self.legacy() || @pendingLegacy
            return false
        end
        scene = (drewScene ? @source.scene() : FrameQuality::NONE)
        if scene != @lastScene
            @lastScene = scene
            @reportedStable = false
            @sampler.reset()
        end
        if scene != FrameQuality::DEMO
            return false
        end
        target = @source.targetMs()
        result = @sampler.sample(now, scene, target, @qualityLevel)
        if result < 0
            return false
        end
        stable = result == @qualityLevel
        if stable && @reportedStable
            return false
        end
        @reportedStable = stable
        @pendingLegacy = result == FrameQuality::LEGACY && !(canRestartDemo)
        ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance().putF(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(@tag).append(@MEASURED).append(FrameQuality.name(@qualityLevel)).append(@SCENE).append(@DEMO).append(@AVERAGE_MS).appendint(((@sampler.averageMs()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })).append(@TARGET_MS).appendint(target).append(@LATE_PERCENT).appendint(((@sampler.latePercent()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })).append(@QUALITY).append(FrameQuality.name(result)).append(@STABLE).appendboolean(stable).append(@NEXT_LAUNCH).appendboolean(@pendingLegacy).to_s, self, @MEASURE_METHOD)
        if result != @saved
            self.save(result)
            @saved = result
        end
        if stable || @pendingLegacy
            return false
        end
        @qualityLevel = result
        return true
    end
    

    def self.scaledSize(size, level)
        if level == FrameQuality::LOW || level == FrameQuality::MEDIUM
            return [1, (((((size * ((level == FrameQuality::MEDIUM ? 3 : 2))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(4)].max
        end
        return size
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
autoload :BaseRenderQualitySource, "org/allbinary/graphics/opengles/BaseRenderQualitySource" unless const_defined?(:BaseRenderQualitySource, false)
autoload :FrameQuality, "org/allbinary/graphics/opengles/FrameQuality" unless const_defined?(:FrameQuality, false)

end; end; end; end

