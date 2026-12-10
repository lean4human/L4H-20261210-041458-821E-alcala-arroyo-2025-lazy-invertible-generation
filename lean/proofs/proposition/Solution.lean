-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.StatisticalMechanics.CellularAutomata.LazyInvertibleGeneration

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.StatisticalMechanics.CellularAutomata.LazyInvertibleGeneration.result
  intro G groupInstance A _finiteAlphabet nontrivialAlphabet T hT
  exact @h G groupInstance A nontrivialAlphabet T hT
