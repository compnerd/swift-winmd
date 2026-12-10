SELECT
  i.Class,
  r.TypeName,
  r.TypeNamespace,
  r.ResolutionScope_Module AS localScope,
  NULL AS definition
FROM InterfaceImpl i
JOIN TypeRef r ON r.Id = i.Interface_TypeRef
UNION
SELECT i.Class, d.TypeName, d.TypeNamespace, NULL, d.Id
FROM InterfaceImpl i
JOIN TypeDef d ON d.Id = i.Interface_TypeDef
