# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Joining leaf-support vertices multiplies domination polynomials

## Original statement

    For a finite simple graph $G$, $\mathcal D(G)=\{S\subseteq V(G):N_G[S]=V(G)\}$ is the set of dominating sets and $D(G,x)=\sum_{S\in\mathcal D(G)}x^{|S|}\in\mathbb Z[x]$. Let $H_1,\dots,H_r$ be finite simple graphs with pairwise disjoint vertex sets, with vertices $v_i,w_i\in V(H_i)$ such that $N_{H_i}(w_i)=\{v_i\}$ (so $w_i$ is a leaf with unique neighbour $v_i$). Let $F$ be any simple graph on $\{1,\dots,r\}$, and let $J_F$ be the disjoint union of the $H_i$ together with the extra edges $v_iv_j$ for every edge $ij$ of $F$. Then $\mathcal D(J_F)=\{S_1\cup\dots\cup S_r:S_i\in\mathcal D(H_i)\}$ and $D(J_F,x)=\prod_{i=1}^rD(H_i,x)$. If every $H_i$ and $F$ are connected, then $J_F$ is connected. (The Lean version allows $r=0$, where the first two statements hold trivially and the connectedness clause is vacuous.)

## Source or original work

    Mathesis: alikhani-griswold-2026-connected-minus-four-family, version 1.
    Original manuscript: https://github.com/mathesis-papers/10.5281-zenodo.23919065-alikhani-griswold-section-4-3-connected-graphs-with-domination-root-4/blob/f542d5644e49aa613bfc75167ff7ca7776519dc0/versions/v1/manuscript/connected-minus-four/note.tex
    Statement location: quote_1: bytes 2774..3044 sha256 90a44f047231d10df12bf259c726e242acf59633da0c04b75b960c814fc8cef5; quote_2: bytes 3080..3250 sha256 92b282780791b882d9d2abdfa4330a2cee6c89ab45865f24cf18f42cf0610200
    Mathesis target: mathesis-papers/10.5281-zenodo.23919065-alikhani-griswold-section-4-3-connected-graphs-with-domination-root-4/direct-74f8f40ddfba4febc1c33c76
    Source SHA-256: b8f11063d09e068e80e8d3744874023ac2f0ea84b14265aeb017d45d7f4b55bf
    Target SHA-256: a6901507e429ffd274a1ca952d7c0a59e4efc4ad55cd9cdf7ba2a13002543145
    Public package SHA-256: 78198a3d6cba2c2df9d4ebfaf9f217b8e6df609f41ebddceec0328c7544b8858

## Definitions and assumptions

    definitions: For a finite simple graph $G$, $\mathcal D(G)=\{S\subseteq V(G): N_G[S]=V(G)\}$ (dominating sets: every vertex is in $S$ or adjacent to a vertex of $S$), and the domination polynomial $D(G,x)=\sum_{S\in\mathcal D(G)}x^{|S|}\in\mathbb Z[x]$. $J_F$ is the disjoint union of $H_1,\dots,H_r$ together with the extra edges $v_iv_j$ for every edge $ij$ of $F$.
    
    domains: $r\in\mathbb N$; for each $i\in\{1,\dots,r\}$ a finite simple graph $H_i$ on a finite vertex set $V_i$ (vertex sets pairwise disjoint), vertices $v_i,w_i\in V_i$; $F$ a simple graph on $\{1,\dots,r\}$; $S\subseteq V(J_F)$.
    
    quantifiers: For all $r$, all $H_1,\dots,H_r$, all $v_i,w_i$ with $N_{H_i}(w_i)=\{v_i\}$, all $F$: (a) for every $S\subseteq V(J_F)$, $S\in\mathcal D(J_F)$ iff there exist $S_i\in\mathcal D(H_i)$ with $S=S_1\cup\dots\cup S_r$; (b) $D(J_F,x)=\prod_iD(H_i,x)$; (c) if all $H_i$ and $F$ connected then $J_F$ connected.
    
    assumptions: $N_{H_i}(w_i)=\{v_i\}$ for each $i$ (so $w_i$ is a leaf whose unique neighbour is $v_i$). For connectedness additionally every $H_i$ and $F$ connected. No other hypothesis.
    
    boundaries: $r=0$ is allowed in the Lean encoding: then $J_F$ is the empty graph, $D=1=$ empty product, and the connectedness clause is vacuous since a graph on an empty vertex set is not connected in Mathlib. $F$ may have no edges (then $J_F$ is just the disjoint union). The source's paper uses $r\ge1$.
    
    nonvacuity: The hypothesis is satisfied by $r$ copies of the base graph $H$ with $v_i,w_i$ the copies of vertices 4 and 5 ($N_H(5)=\{4\}$), used in Theorem 2 with $F=P_r$; also $K_2$ (an endpoint and the other endpoint) and $P_3$ (middle vertex and an endpoint) as in Corollary 3.
    
    prerequisites: Only the definition of domination; the direct restriction/union bijection proof. Related to Kotek et al., Definition 3.9 and Theorem 3.11 (irrelevant edges via domination-covered vertices).
