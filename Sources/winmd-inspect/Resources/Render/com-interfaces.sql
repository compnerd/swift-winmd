SELECT Id, TypeNamespace, TypeName
FROM TypeDef
WHERE BITAND(Flags, 32) = 32
