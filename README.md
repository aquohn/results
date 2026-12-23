# Results in and around quantum information

These results were generated and verified using a variety of LLMs, but the summaries on this page are written by hand. Further exposition pending the author's digestion of the papers is hoped for.

## 19 December 2026

| Paper                                                                             | Description |
| ---                                                                               | ---         |
| [oracle_compilation](pdf/20261219/oracle_compilation.pdf)                         | A general framework for simulating access to an oracle `f(x)` from output states `\|x>\|f(x)>`, where the simulated oracle returns consistent values (i.e. multiple queries to `f(x)` return the same value for a given `x`) and maintains structural properties (e.g. the hidden shift property `f(x) = f(x+s)`) even for queries (values of `x`) it has not seen before.           |
| [hsp_simulation](pdf/20261219/hsp_simulation.pdf)                                 | An application of this framework: simulation of the HSP oracle given the coset states for arbitrary finite groups, and an extension of the simulation result in some cases to simulating a faulty oracle using faulty coset states (crucially including the dihedral group). |
| [local_subgroup_complexity](pdf/20261219/local_subgroup_complexity.pdf)           | A classification programme for the computational complexity of HSPs, identifying poly-time quantum algorithms for large classes of groups and structural algebraic reasons why certain HSPs are easy to solve while others seem hard. In particular, we hypothesise the dihedral group as the site of a hardness transition, and show that several families of groups are dihedral-hard. |
| [classical_witness_problems_hsp](pdf/20261219/classical_witness_problems_hsp.pdf) | A generalisation of the connection between subset sum and the dihedral HSP: the identification of analogous problems that have quantum reductions to and from the HSP for other groups. For example, non-Abelian hidden shift can be solved via representation inclusion, i.e. given a target irrep and a list of input irreps, for the set S of tensor products of the input irreps which contain the target irrep, prepare a superposition with multiplicity over the irreps of S. |
| [commutator_cancellation](pdf/20261219/commutator_cancellation.pdf)         | Quantum algorithmic techniques for efficiently cancelling phases of certain structured nonlinear forms, including phases involving unknown hidden-subgroup parameters. A useful general tool for HSP algorithm design. |

The initial results found for the [priority post](https://www.linkedin.com/feed/update/urn:li:activity:7537490088142872576/) of 12 December were:

- A poly-time quantum algorithm for the HSP in finite groups of bounded nilpotency class.
- The DHSP to DCP reduction, which ruled out the possibility of superpolynomial advantage for the DCP by making adaptive queries to the HSP oracle, instead of computing on the DCP states.
- A density-preserving reduction from average-case random modular subset sum to the DCP (i.e. subset sum with m variables can be solved by a solver for DCP with m samples).

However, partway through, I found that a bounded nilpotency class algorithm, albeit of a different architecture, had already [been developed](https://github.com/Jaspersands/qsearch/tree/main/docs/papers/rees-hsp) by Jasper Sands' [Q-Search](https://github.com/Jaspersands/qsearch/tree/main) program, which uses an agentic pipeline to search for quantum algorithms. Sands and Muhammad Imran also posted yet another [bounded nilpotency class algorithm](https://arxiv.org/abs/2612.21838) on arXiv on 14 December. I also realised that the subset sum reduction was already in Chailloux and Hermouet's [Oct 2025 preprint](https://arxiv.org/abs/2510.06097). Nevertheless, we arrived at those same results independently, and our technical contributions beyond these are novel.
