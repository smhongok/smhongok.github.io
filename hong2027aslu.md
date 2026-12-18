---
layout: default
permalink: /aslu.html
title: "From Decoder Backward to Encoder Forward: Antisymmetric Latent Updates for Diffusion Inverse Solvers"
---

<style>
.aslu-page { max-width: 1050px; margin: 0 auto; color: #263238; line-height: 1.65; }
.aslu-hero { text-align: center; padding: 20px 12px 12px; }
.aslu-hero h1 { font-size: clamp(1.8rem, 4vw, 2.55rem); line-height: 1.2; margin-bottom: 14px; }
.aslu-authors, .aslu-affil, .aslu-venue { margin: 5px 0; }
.aslu-venue { font-weight: 700; color: #455a64; }
.aslu-links { margin: 18px 0 12px; display: flex; flex-wrap: wrap; justify-content: center; gap: 10px; }
.aslu-links a, .aslu-coming-soon { display: inline-block; padding: 7px 15px; border: 1px solid #b0bec5; border-radius: 20px; text-decoration: none; font-weight: 600; }
.aslu-coming-soon { color: #607d8b; background: #f4f7f9; }
.aslu-page h2 { margin-top: 42px; padding-bottom: 7px; border-bottom: 1px solid #e0e0e0; }
.aslu-equation { margin: 22px auto; padding: 18px 12px; max-width: 850px; text-align: center; background: #f4f7f9; border-radius: 8px; font-family: Georgia, serif; font-size: clamp(1.1rem, 2.8vw, 1.7rem); overflow-wrap: anywhere; }
.aslu-cards { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 14px; margin: 20px 0; }
.aslu-card { padding: 16px; border: 1px solid #e1e7eb; border-radius: 8px; background: #fff; }
.aslu-card h3 { margin-top: 0; font-size: 1.05rem; }
.aslu-results { width: 100%; border-collapse: collapse; margin: 18px 0; }
.aslu-results th, .aslu-results td { border: 1px solid #dfe5e8; padding: 10px 12px; text-align: left; vertical-align: top; }
.aslu-results th { background: #f4f7f9; }
.aslu-gallery { display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 12px; margin: 18px 0; align-items: start; }
.aslu-gallery figure { margin: 0; text-align: center; font-size: .9rem; }
.aslu-gallery img { display: block; width: 100%; height: auto; border-radius: 4px; border: 1px solid #e0e0e0; }
.aslu-video-gallery { display: grid; grid-template-columns: minmax(84px, .7fr) repeat(3, minmax(0, 1fr)); gap: 8px; align-items: center; }
.aslu-video-gallery strong { text-align: center; font-size: .86rem; }
.aslu-video-gallery img { width: 100%; height: auto; border: 1px solid #e0e0e0; }
.aslu-caption { color: #607d8b; font-size: .92rem; text-align: center; }
.aslu-page pre { overflow-x: auto; padding: 14px; background: #f5f5f5; border-radius: 6px; }
@media (max-width: 620px) { .aslu-video-gallery { grid-template-columns: minmax(60px, .7fr) repeat(3, minmax(0, 1fr)); gap: 5px; } .aslu-video-gallery strong { font-size: .72rem; } .aslu-results th, .aslu-results td { padding: 7px; font-size: .9rem; } }
</style>

<div class="aslu-page">
  <header class="aslu-hero">
    <h1>From Decoder Backward to Encoder Forward:<br>Antisymmetric Latent Updates for Diffusion Inverse Solvers</h1>
    <p class="aslu-authors"><strong>Seongmin Hong</strong>, Chanyong Jung, Liyue Shen, Se Young Chun</p>
    <p class="aslu-venue">International Conference on Learning Representations (ICLR), 2027</p>
    <nav class="aslu-links" aria-label="Project links">
      <a href="https://openreview.net/forum?id=6kwgPuiq8R">Paper</a>
      <span class="aslu-coming-soon">Code coming soon</span>
      <a href="#poster-material">Figures and results</a>
      <a href="#bibtex">BibTeX</a>
    </nav>
  </header>

  <h2>Overview</h2>
  <p>Latent diffusion inverse solvers enforce measurement consistency in pixel space while their generative prior evolves in latent space. Each sampling step must therefore turn a pixel-space correction into a latent update. The usual decoder-backward route is expensive at high resolution and long sequence lengths; simpler forward-only alternatives can distort the latent trajectory. We introduce <strong>Antisymmetric Latent Update (ASLU)</strong>, a symmetric difference of two encoder forward passes. ASLU is zero when the correction is zero, cancels second-order encoder-curvature bias, and preserves the first-order response without backpropagating through the decoder. Across high-resolution image reconstruction, black-hole video reconstruction, and sparse-view CT, ASLU provides a practical low-memory alternative to decoder-backward guidance.</p>

  <h2>The pixel-to-latent gap</h2>
  <p>Measurements produce corrections in image or physical space, but latent diffusion and flow models update a compressed representation. Decoder-backward guidance transports the correction through the decoder Jacobian, which retains a large activation graph. A one-sided encoder difference avoids that graph but still carries a second-order curvature error, especially when the correction is large.</p>

  <div class="aslu-equation" aria-label="ASLU update equation">
    Δz = ρ/2 [ E(x + αΔx) − E(x − αΔx) ]
  </div>
  <p>Here, <strong>Δx</strong> is the pixel-space data-consistency correction, <strong>E</strong> is the VAE encoder, <strong>α</strong> sets the probe radius, and <strong>ρ</strong> scales the latent update. The two encoder evaluations make the update odd in Δx: reversing the correction reverses the update, and Δx = 0 gives Δz = 0.</p>

  <div class="aslu-cards">
    <div class="aslu-card">
      <h3>Decoder-backward guidance</h3>
      <p>Accurate, but backpropagates through the decoder and stores its activations.</p>
    </div>
    <div class="aslu-card">
      <h3>One-sided encoder difference</h3>
      <p>Uses forward passes only, but retains a second-order curvature bias that grows with the correction.</p>
    </div>
    <div class="aslu-card">
      <h3>ASLU</h3>
      <p>Uses two ordinary encoder passes, is exactly zero for a zero correction, and cancels the second-order term.</p>
    </div>
  </div>

  <h2 id="poster-material">Results at a glance</h2>
  <table class="aslu-results">
    <thead><tr><th>Setting</th><th>Integration</th><th>Finding</th></tr></thead>
    <tbody>
      <tr><td>High-resolution images</td><td>FlowDPS, up to 2K RGB</td><td>Peak memory reduced by up to <strong>64%</strong> versus decoder-backward guidance, with comparable reconstruction quality.</td></tr>
      <tr><td>Long scientific videos</td><td>STeP black-hole reconstruction</td><td>Peak memory reduced by up to <strong>76%</strong> at comparable quality.</td></tr>
      <tr><td>Sparse-view CT</td><td>DM4CT independent benchmark</td><td>Competitive reconstruction quality in a low-memory, short-runtime region not reached by the evaluated latent-DIS baselines.</td></tr>
    </tbody>
  </table>

  <h2>Image reconstruction</h2>
  <p>On a motion-deblurring example, ASLU replaces decoder-backward guidance while preserving the measurement-consistent reconstruction. The panels below are the source images used in the paper.</p>
  <div class="aslu-gallery">
    <figure><img src="/files/hong2027aslu/image/ground-truth.jpg" alt="Ground-truth image"><figcaption>Ground truth</figcaption></figure>
    <figure><img src="/files/hong2027aslu/image/measurement.jpg" alt="Blurred measurement"><figcaption>Measurement</figcaption></figure>
    <figure><img src="/files/hong2027aslu/image/decoder-backward.jpg" alt="Decoder-backward FlowDPS reconstruction"><figcaption>FlowDPS</figcaption></figure>
    <figure><img src="/files/hong2027aslu/image/aslu.jpg" alt="ASLU FlowDPS reconstruction"><figcaption>FlowDPS + ASLU</figcaption></figure>
  </div>
  <p class="aslu-caption">FFHQ 1024 × 1024, motion deblurring with a 61 × 61 kernel.</p>

  <h2>One-sided difference versus ASLU</h2>
  <p>The latent-update ablation compares the same input and correction across methods. ASLU is on par with the one-sided update for small corrections and performs better as corrections become larger or noisier.</p>
  <div class="aslu-gallery">
    <figure><img src="/files/hong2027aslu/lifting/gt.jpg" alt="Ground truth for latent-update ablation"><figcaption>Ground truth</figcaption></figure>
    <figure><img src="/files/hong2027aslu/lifting/meas.jpg" alt="Measurement for latent-update ablation"><figcaption>Measurement</figcaption></figure>
    <figure><img src="/files/hong2027aslu/lifting/flowdps.jpg" alt="Decoder-backward baseline"><figcaption>Decoder-backward</figcaption></figure>
    <figure><img src="/files/hong2027aslu/lifting/resample.jpg" alt="ReSample reconstruction"><figcaption>ReSample</figcaption></figure>
    <figure><img src="/files/hong2027aslu/lifting/gradfree.jpg" alt="Gradient-free decoder inversion"><figcaption>Gradient-free inversion</figcaption></figure>
    <figure><img src="/files/hong2027aslu/lifting/onesided.jpg" alt="One-sided encoder difference"><figcaption>One-sided</figcaption></figure>
    <figure><img src="/files/hong2027aslu/lifting/aslu.jpg" alt="ASLU reconstruction"><figcaption>ASLU</figcaption></figure>
  </div>

  <h2>Black-hole video reconstruction</h2>
  <p>ASLU also works inside STeP's high-dimensional video inverse solver. Each row shows a representative frame, an x–t slice, and optical flow.</p>
  <div class="aslu-video-gallery" aria-label="Black-hole video reconstruction results">
    <strong></strong><strong>First frame</strong><strong>x–t slice</strong><strong>Optical flow</strong>
    <strong>Ground truth</strong><img src="/files/hong2027aslu/video/gt_frame.jpg" alt="Ground-truth frame"><img src="/files/hong2027aslu/video/gt_xt.jpg" alt="Ground-truth x-t slice"><img src="/files/hong2027aslu/video/gt_flow.jpg" alt="Ground-truth optical flow">
    <strong>STeP</strong><img src="/files/hong2027aslu/video/step_frame.jpg" alt="STeP frame"><img src="/files/hong2027aslu/video/step_xt.jpg" alt="STeP x-t slice"><img src="/files/hong2027aslu/video/step_flow.jpg" alt="STeP optical flow">
    <strong>STeP + ASLU</strong><img src="/files/hong2027aslu/video/aslu_frame.jpg" alt="STeP with ASLU frame"><img src="/files/hong2027aslu/video/aslu_xt.jpg" alt="STeP with ASLU x-t slice"><img src="/files/hong2027aslu/video/aslu_flow.jpg" alt="STeP with ASLU optical flow">
  </div>

  <h2>Sparse-view CT reconstruction</h2>
  <p>On the DM4CT benchmark, ASLU is integrated into PSLD and compared with latent-DIS baselines. This example shows the reconstruction from configuration ii, L506 slice 0.</p>
  <div class="aslu-gallery">
    <figure><img src="/files/hong2027aslu/ct/cfgii_L506_000_GT.jpg" alt="CT ground truth"><figcaption>Ground truth</figcaption></figure>
    <figure><img src="/files/hong2027aslu/ct/cfgii_L506_000_psld.jpg" alt="PSLD reconstruction"><figcaption>PSLD</figcaption></figure>
    <figure><img src="/files/hong2027aslu/ct/cfgii_L506_000_aslu_psld.jpg" alt="PSLD with ASLU reconstruction"><figcaption>PSLD + ASLU</figcaption></figure>
    <figure><img src="/files/hong2027aslu/ct/cfgii_L506_000_resample.jpg" alt="ReSample reconstruction"><figcaption>ReSample</figcaption></figure>
    <figure><img src="/files/hong2027aslu/ct/cfgii_L506_000_resample_skip20.jpg" alt="ReSample with skip 20"><figcaption>ReSample, skip 20</figcaption></figure>
    <figure><img src="/files/hong2027aslu/ct/cfgii_L506_000_resample_skip50.jpg" alt="ReSample with skip 50"><figcaption>ReSample, skip 50</figcaption></figure>
    <figure><img src="/files/hong2027aslu/ct/cfgii_L506_000_diffstategrad.jpg" alt="DiffStateGrad reconstruction"><figcaption>DiffStateGrad</figcaption></figure>
  </div>

  <h2>Abstract</h2>
  <p>High-dimensional and high-resolution inverse problems are difficult to solve with latent diffusion inverse solvers because measurement consistency is imposed in pixel space while the generative prior evolves in latent space. Most existing methods bridge these spaces by backpropagating through the decoder, which dominates runtime and memory at scale. Antisymmetric Latent Update (ASLU) converts a pixel-space correction into a latent update through a symmetric difference of two encoder forward passes. Its antisymmetric construction prevents drift at zero correction and cancels second-order encoder-curvature bias while retaining the first-order response. Experiments cover high-resolution image reconstruction, black-hole video reconstruction, and an independent sparse-view CT benchmark.</p>

  <a id="bibtex"></a>
  <h2>BibTeX</h2>
  <pre>@inproceedings{hong2027aslu,
  title     = {From Decoder Backward to Encoder Forward: Antisymmetric Latent Updates for Diffusion Inverse Solvers},
  author    = {Hong, Seongmin and Jung, Chanyong and Shen, Liyue and Chun, Se Young},
  booktitle = {International Conference on Learning Representations},
  year      = {2027},
  url       = {https://openreview.net/forum?id=6kwgPuiq8R}
}</pre>
</div>