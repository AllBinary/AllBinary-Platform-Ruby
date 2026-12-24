# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.graphics.opengles

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Opengles

# Sample only consecutive frames from the same driving scene. Times are monotonic milliseconds. 
class FrameQuality
    attr_accessor :scene, :previous, :readyAt, :elapsed, :count, :late, :slowWindows, :averageMs, :latePercent

    def jfields_org_allbinary_graphics_opengles_FrameQuality
        @scene = 0 unless instance_variable_defined?(:@scene)
        @previous = 0 unless instance_variable_defined?(:@previous)
        @readyAt = 0 unless instance_variable_defined?(:@readyAt)
        @elapsed = 0 unless instance_variable_defined?(:@elapsed)
        @count = 0 unless instance_variable_defined?(:@count)
        @late = 0 unless instance_variable_defined?(:@late)
        @slowWindows = 0 unless instance_variable_defined?(:@slowWindows)
        @averageMs = 0 unless instance_variable_defined?(:@averageMs)
        @latePercent = 0 unless instance_variable_defined?(:@latePercent)
    end

    def initialize
        jfields_org_allbinary_graphics_opengles_FrameQuality
    end
    

    def averageMs()
        return @averageMs
    end
    

    def latePercent()
        return @latePercent
    end
    

    def self.name(level)
        return NAMES[level]
    end
    

    def reset()
        @scene = FrameQuality::NONE
        @slowWindows = 0
    end
    

    def sample(now, currentScene, targetMs, level)
        delta = ((jw = (now - @previous)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        @previous = now
        if currentScene != FrameQuality::DEMO || currentScene != @scene || delta <= 0 || delta > 500
            @scene = currentScene
            @readyAt = ((jw = (now + WINDOW_MS)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
            @elapsed = 0
            @count = 0
            @late = 0
            @slowWindows = 0
            return -1
        end
        if now < @readyAt
            return -1
        end
        @elapsed = ((jw = (@elapsed + delta)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        @count = ((((@count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if delta > ((((targetMs + CLOCK_TOLERANCE_MS) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @late = ((((@late + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        if @elapsed < WINDOW_MS
            return -1
        end
        @averageMs = (((((((((jw = (@elapsed + (@count).java_div(2))) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808))).java_div(@count))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @latePercent = (((((@late * 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv(@count)
        slow = @latePercent >= LATE_LIMIT_PERCENT || (@latePercent >= 10 && @averageMs > ((((targetMs + CLOCK_TOLERANCE_MS) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        @elapsed = 0
        @count = 0
        @late = 0
        if !(slow)
            @slowWindows = 0
            return level
        end
        @slowWindows = ((((@slowWindows + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if @slowWindows < 2 && @averageMs < (((((targetMs * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(2)
            return -1
        end
        @slowWindows = 0
        @readyAt = ((jw = (now + 750)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        return [FrameQuality::LEGACY, ((((level - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:LEGACY, 0)
        const_set(:LOW, 1)
        const_set(:MEDIUM, 2)
        const_set(:HIGH, 3)
        const_set(:ULTRA, 4)
        const_set(:NONE, 0)
        const_set(:DEMO, 1)
        const_set(:GAME_START, 2)
        const_set(:WINDOW_MS, 3000)
        const_set(:CLOCK_TOLERANCE_MS, 1)
        const_set(:LATE_LIMIT_PERCENT, 20)
        begin
            const_set(:NAMES, ["Legacy", "Low", "Medium", "High", "Ultra"])
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:LEGACY, :LOW, :MEDIUM, :HIGH, :ULTRA, :NONE, :DEMO, :GAME_START, :NAMES, :WINDOW_MS, :CLOCK_TOLERANCE_MS, :LATE_LIMIT_PERCENT].include?(name)
            FrameQuality.java_static_fields
            return FrameQuality.const_get(name, false) if FrameQuality.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    FrameQuality.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

