module PPON where

import Documento

data PPON
  = TextoPP String
  | IntPP Int
  | ObjetoPP [(String, PPON)]
  deriving (Eq, Show)

pponAtomico :: PPON -> Bool
pponAtomico ppon = case ppon of
                    -- ObjetoPP [(_,_)] falla?
                    ObjetoPP p -> False 
                    _ -> True

pponObjetoSimple :: PPON -> Bool
pponObjetoSimple ppon = case ppon of
                        ObjetoPP p -> foldr (&&) True (map pponAtomico (map snd p)) 
                        _ -> False

intercalar :: Doc -> [Doc] -> Doc
intercalar _ [] = vacio
intercalar doc docs = foldr (\doc' acc -> doc' <+> doc <+> acc) (last(docs)) (init(docs))

entreLlaves :: [Doc] -> Doc
entreLlaves [] = texto "{ }"
entreLlaves ds =
  texto "{"
    <+> indentar
      2
      ( linea
          <+> intercalar (texto "," <+> linea) ds
      )
    <+> linea
    <+> texto "}"

aplanar :: Doc -> Doc
aplanar = foldDoc
              (\s acc -> texto s <+> acc) 
              (\_ acc -> texto " " <+> acc) 
              vacio

pponADoc :: PPON -> Doc
pponADoc ppon = case ppon of
  TextoPP s -> texto (show s)
  IntPP s -> texto (show s)
  --ObjetoPP [] -> texto ""
  --ObjetoPP ((s, p) : rest) -> texto "{ "  <+> (indentar 1 (linea <+> texto (show s) <+> texto ": ")) <+> pponADoc p <+> pponADoc (ObjetoPP rest) <+> linea <+> texto "}"
  --ObjetoPP ((s, p) : rest) -> texto "{" <+> (indentar 1 (linea <+> rec s p rest)) <+> linea <+> texto "}"
  --  where rec s p rest= texto (show s) <+> texto ": " <+> texto (show p) <+> 
  ObjetoPP p -> if pponObjetoSimple (ObjetoPP p) then
                texto "{ " <+> (foldr (\t acc -> (escribir t) <+> texto ", " <+> acc) (escribir (last p)) (init p)) <+> texto " }"
                else texto "{ " <+> (indentar 1 (linea <+> (foldr (\t acc -> (escribir t) <+> texto ", " <+> linea <+> acc) (escribir (last p)) (init p)))) <+> linea <+> texto "}" 
                where
                  escribir t = texto (show (fst t)) <+> texto ": " <+> (pponADoc (snd t))

