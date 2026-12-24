# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.graphics.opengles

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Opengles

class RenderQualityStrings
    attr_accessor :JOGL, :DETAIL, :CAMERA_BACK, :CAR_GLOW, :SAMPLER, :LIGHT_POSITION, :LIGHT_COLOR, :CAMERA_POSITION, :DIMENSION_SEPARATOR, :BEGIN_METHOD, :LINKED_PROGRAM, :SHADER_LABEL, :CREATE_METHOD, :LINK_FAILURE, :ES3_REQUIRED, :LEGACY_CACHED, :AUTOMATIC_METHOD

    def jfields_org_allbinary_graphics_opengles_RenderQualityStrings
        @JOGL = "JOGL"
        @DETAIL = "detail"
        @CAMERA_BACK = "cameraBack"
        @CAR_GLOW = "carGlow"
        @SAMPLER = "myTexture"
        @LIGHT_POSITION = "lightPos"
        @LIGHT_COLOR = "lightColor"
        @CAMERA_POSITION = "cameraPos"
        @DIMENSION_SEPARATOR = "x"
        @BEGIN_METHOD = "begin"
        @LINKED_PROGRAM = " linked=true program="
        @SHADER_LABEL = " shader="
        @CREATE_METHOD = "create"
        @LINK_FAILURE = "Failed to link "
        @ES3_REQUIRED = "Expected an ES 3 context, got major version "
        @LEGACY_CACHED = " quality=Legacy cached=true"
        @AUTOMATIC_METHOD = "automatic"
    end
    

    def initialize()
        jfields_org_allbinary_graphics_opengles_RenderQualityStrings
    end
    

    def self.getInstance()
        return INSTANCE
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:INSTANCE, RenderQualityStrings.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:INSTANCE].include?(name)
            RenderQualityStrings.java_static_fields
            return RenderQualityStrings.const_get(name, false) if RenderQualityStrings.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    RenderQualityStrings.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

