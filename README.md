# Mont--Carlo-Simulations

**Monte Carlo Area Estimator — Voronoi Region in a Unit Square**

Uses Monte Carlo simulation to estimate the area of an irregularly shaped region S₀ within the square S = [-1,1]×[-1,1]. S₀ is defined as the set of all points closer to the interior point (0.2, 0.4) than to any edge of S — effectively a Voronoi cell of that point with respect to the four boundary lines. Uniformly distributed 2D random samples are generated, classified via distance comparisons, and the area is estimated as 4 × (points in S₀ / total points). Includes a scatter plot of S₀ and a printed area estimate. Accuracy improves with sample count.
