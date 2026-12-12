# The induced cover graph on a permutation slice

## Original statement

For every outcome of the nested permutation construction and every level-$j$ slice $K$, the subgraph of the final permutation cover graph induced on $K$ is the cover graph of the level-$j$ gadget, under the increasing enumeration of the positions of $K$.

## Source or original work

István Tomon, Box-Delaunay graphs of large chromatic number, September 2026, first arXiv edition. Section 2, page 4, induced slice cover graph before Figure 2.

## Definitions and assumptions

The parameters are those of the paper, with a positive even number of levels and independent binary labels determining the gadgets. Within the position block, the slice consists of positions whose previous rank equals the slice label. Local adjacency uses the ranks after this refinement and looks for intermediate points only inside the slice.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Box-Delaunay graphs of large chromatic number

https://arxiv.org/pdf/2609.01439v1

File SHA-256: 2f71a41348e37191a6a6d6c2fa227c2aa94f1bd3d7e3cb8ae43cdce0dc8a53b2

Section 2, page 4, induced slice cover graph before Figure 2

the subgraph of $G$ induced on $K$ is isomorphic to the Hasse diagram of $\beta^{(j)}_{a,s}$.
