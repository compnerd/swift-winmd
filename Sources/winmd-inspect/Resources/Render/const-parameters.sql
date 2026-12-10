SELECT c.Parent_Param
FROM CustomAttribute c
JOIN MemberRef r ON c.Type_MemberRef = r.Id
JOIN TypeRef t ON r.Class_TypeRef = t.Id
WHERE c.Parent_Param IS NOT NULL
  AND t.TypeNamespace = 'Windows.Win32.Foundation.Metadata'
  AND t.TypeName = 'ConstAttribute'
UNION
SELECT c.Parent_Param
FROM CustomAttribute c
JOIN MethodDef m ON c.Type_MethodDef = m.Id
JOIN TypeDef t ON m.TypeDef = t.Id
WHERE c.Parent_Param IS NOT NULL
  AND t.TypeNamespace = 'Windows.Win32.Foundation.Metadata'
  AND t.TypeName = 'ConstAttribute'
UNION
SELECT c.Parent_Param
FROM CustomAttribute c
JOIN MemberRef r ON c.Type_MemberRef = r.Id
JOIN TypeDef t ON r.Class_TypeDef = t.Id
WHERE c.Parent_Param IS NOT NULL
  AND t.TypeNamespace = 'Windows.Win32.Foundation.Metadata'
  AND t.TypeName = 'ConstAttribute'
