# Generated Code Do Not Modify
# frozen_string_literal: false
# package java.util

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Java; module Util

#J2SE to J2ME compatibility
class Objects
    

    def self.requireNonNull_j1(value)
        if value == nil
            raise ::Java::Lang::NullPointerException.new()
        else
            return value
        end
    end
    

    def self.requireNonNull_j2(value, message)
        if value == nil
            raise ::Java::Lang::NullPointerException.new(message)
        else
            return value
        end
    end

    def self.requireNonNull(*java_overload_args)
        return requireNonNull_j1(*java_overload_args) if java_overload_args.length == 1
        return requireNonNull_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method requireNonNull takes #{java_overload_args.length} arguments"
    end
end

end; end

