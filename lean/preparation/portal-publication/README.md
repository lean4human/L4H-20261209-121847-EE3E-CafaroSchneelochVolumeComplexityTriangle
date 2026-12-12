# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Triangle inequality for Cafaro–Schneeloch qubit volume complexity in the regular Bloch chart

## Original statement

    Consider a single pure-qubit Schrödinger evolution satisfying the assumptions below. For each segment $[u,v]$, the instantaneous accessed area at $t$ is the Fubini–Study area of the coordinate rectangle with opposite corners $(\theta(u),\phi(u))$ and $(\theta(t),\phi(t))$. The area density is $\sqrt{\sin^2\theta/16}$ in these coordinates. Let
    
    $$
    \overline V(u,v)=\frac{1}{v-u}\int_u^v V_u(t)\,dt,\qquad
    C(u,v)=\frac{V_{\max}(u,v)-\overline V(u,v)}{V_{\max}(u,v)},
    $$
    
    where $V_u(t)$ is that instantaneous area and $V_{\max}(u,v)$ is the area of the rectangle given by the separate ranges of $\theta$ and $\phi$ over $[u,v]$. The Lean target uses the infimum and supremum of each range for the bounds, which give the paper's minima and maxima when attained.
    
    For every such evolution and every admissible triple $a<b<c$, does
    
    $$
    C(a,c)\le C(a,b)+C(b,c)
    $$
    
    hold, with each of the three complexities evaluated using its own start time and normalization rectangle?

## Source or original work

    Carlo Cafaro and James Schneeloch, Invariance Properties of an Information Geometry-Based Complexity Measure in Qubit Dynamics, arXiv:2612.02111v1, 2026. Page twenty-three, the second example of section five B, equation one hundred fifteen and the paragraph after it. The definitions are on pages two through four in section two, equations one, three, and six through thirteen.

## Definitions and assumptions

    The state $\psi\colon\mathbb R\to\mathbb C^2$ is $C^1$ and normalized at every time. One continuous, pointwise Hermitian Hamiltonian $H\colon\mathbb R\to M_2(\mathbb C)$ satisfies $i\psi'(t)=H(t)\psi(t)$ for all $t$, in units $\hbar=1$. In the fixed computational basis, use $\theta(t)=2\arctan(|\psi_1(t)|/|\psi_0(t)|)$ and $\phi(t)=\arg\psi_1(t)-\arg\psi_0(t)$ from equation (3), with $0<\theta(t)<\pi$ and $0\le\phi(t)<2\pi$ for all $t$.
    
    The rays at $a,b,c$ are pairwise distinct, where two normalized vectors represent the same ray if they differ by a scalar of modulus $1$. Both coordinates vary on each of $[a,b]$, $[b,c]$, and $[a,c]$, and $V_{\max}$ is positive on each of those segments.

## Source attribution

Authors: Carlo Cafaro, James Schneeloch

Location: Page twenty-three, the second example of section five B, equation one hundred fifteen and the paragraph immediately following it. 第二十三页，第五节乙部分的第二个例子，式一百一十五及紧随其后的一段。

Carlo Cafaro and James Schneeloch compute four instances for one trajectory in equation one hundred fifteen, then raise the question of general validity and the conditions for validity. Trureturing records a formal counterexample in the regular chart.

Previous manuscript commit: `9267fc354916ce448ccca977f3d352032c58f6da`

## 中文题面

考虑同一条满足下列假设的纯态量子比特薛定谔演化。对区间 $[u,v]$，时刻 $t$ 的瞬时访问面积是以 $(\theta(u),\phi(u))$ 与 $(\theta(t),\phi(t))$ 为对角顶点的坐标矩形的富比尼–施图迪面积。该坐标下的面积密度为 $\sqrt{\sin^2\theta/16}$。令

$$
\overline V(u,v)=\frac{1}{v-u}\int_u^v V_u(t)\,dt,\qquad
C(u,v)=\frac{V_{\max}(u,v)-\overline V(u,v)}{V_{\max}(u,v)}.
$$

其中 $V_u(t)$ 是上述瞬时面积，$V_{\max}(u,v)$ 是分别取 $\theta$ 与 $\phi$ 在 $[u,v]$ 上的取值范围所围成的矩形的面积。Lean 目标用各取值范围的下确界与上确界作边界。边界值能够取到时，它们就是论文中的最小值与最大值。

对于每条这样的演化和每组满足条件的 $a<b<c$，

$$
C(a,c)\le C(a,b)+C(b,c)
$$

是否成立？计算三项复杂度时，每个区间各用自己的起始时刻和归一化矩形。

## 中文来源说明

Carlo Cafaro、James Schneeloch，《Invariance Properties of an Information Geometry-Based Complexity Measure in Qubit Dynamics》，arXiv:2612.02111v1，二〇二六年。见第二十三页第五节乙部分的第二个例子，式一百一十五及其后的一段。定义见第二至四页第二节的式一、式三和式六至十三。
