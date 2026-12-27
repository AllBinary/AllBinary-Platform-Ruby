#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.animation

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/util/event/handler/BasicEventHandler"

module ::Org; module Allbinary; module Animation

class AnimationEventHandler < ::Org::Allbinary::Logic::Util::Event::Handler::BasicEventHandler
    

    def initialize()
        super()
    end
    

    def self.getInstance()
        (CLASS_LOCK_OBJECT).java_monitor.synchronize do
            return @@jfields_org_allbinary_animation_AnimationEventHandler_eventHandler
        end
    end

    def self.eventHandler()
        AnimationEventHandler.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_animation_AnimationEventHandler_eventHandler) ? @@jfields_org_allbinary_animation_AnimationEventHandler_eventHandler : nil
    end

    def self.eventHandler=(value)
        AnimationEventHandler.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_animation_AnimationEventHandler_eventHandler = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:CLASS_LOCK_OBJECT, ::Org::Allbinary::ThreadPackage::SynchObject.new())
            @@jfields_org_allbinary_animation_AnimationEventHandler_eventHandler = AnimationEventHandler.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:CLASS_LOCK_OBJECT].include?(name)
            AnimationEventHandler.java_static_fields
            return AnimationEventHandler.const_get(name, false) if AnimationEventHandler.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module ThreadPackage; autoload :SynchObject, "org/allbinary/thread/SynchObject" unless const_defined?(:SynchObject, false); end; end; end

begin
    AnimationEventHandler.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

