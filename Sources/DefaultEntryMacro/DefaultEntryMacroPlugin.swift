//
//  DefaultEntryMacroPlugin.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/7/26.
//

import Foundation
import SwiftCompilerPlugin
import SwiftSyntaxMacros

@main
struct DefaultEntryMacroPlugin: CompilerPlugin {
    let providingMacros: [Macro.Type] = [
        DefaultEntryMacro.self,
    ]
}

