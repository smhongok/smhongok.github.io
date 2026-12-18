---
# Feel free to add content and custom Front Matter to this file.
# To modify the layout, see https://jekyllrb.com/docs/themes/#overriding-theme-defaults

layout: default
permalink: /aslu.html
---

## <center>From Decoder Backward to Encoder Forward: Antisymmetric Latent Updates for Diffusion Inverse Solvers</center>

#### <center><strong>Seongmin Hong</strong>, <a href="https://sites.google.com/view/jcy132">Chanyong Jung</a>, <a href="https://liyueshen.engin.umich.edu/">Liyue Shen</a>, <a href="https://icl.snu.ac.kr/pi">Se Young Chun</a></center>

### <center><strong>ICLR 2027</strong></center>

#### <center>[<a href="https://openreview.net/forum?id=6kwgPuiq8R">Paper</a>] [Code coming soon] [<a href="./files/hong2027aslu/aslu_overview.svg" download="aslu_overview.svg">Infographic (SVG)</a>] [<a href="./files/hong2027aslu/aslu_overview.png" download="aslu_overview.png">Infographic (PNG)</a>] [<a href="#bibtex">bibTeX</a>]</center>

<br>

<br>

## <center>Main Idea: Three Ways to Lift a Pixel Correction</center>

<p align="center">
  <a href="./files/hong2027aslu/aslu_overview.svg" download="aslu_overview.svg">
    <img src="./files/hong2027aslu/aslu_overview.png" alt="Infographic comparing decoder-backward guidance, one-sided encoder difference, and Antisymmetric Latent Update" style="max-width:100%; height:auto;">
  </a>
</p>

<center>Click the infographic to download the vector SVG, ready to reuse in a poster or presentation.</center>

<br><br><br>

## <center>Main Contribution</center>

Latent diffusion inverse solvers receive measurement corrections in pixel space, while their generative prior evolves in latent space. ASLU converts a correction Δx into a latent update using two ordinary encoder forward passes:

<p align="center"><strong>Δz = ρ/2 [ E(x + αΔx) − E(x − αΔx) ]</strong></p>

ASLU has three useful properties:

- **Zero correction, zero update:** Δx = 0 gives Δz = 0, preventing a latent drift from accumulating across sampling steps.
- **Exact odd symmetry:** reversing the pixel correction reverses the latent update, Δz(−Δx) = −Δz(Δx).
- **Second-order bias cancellation:** the central difference removes the encoder-curvature term retained by a one-sided difference, while preserving its first-order response.

Unlike decoder-backward guidance, ASLU never backpropagates through the decoder. It can use corrections from different data-consistency mechanisms because it only needs Δx.

<br><br><br>

## <center>Results</center>

- **High-resolution image reconstruction:** FlowDPS experiments reduce peak memory by up to **64%** versus decoder-backward guidance, with comparable reconstruction quality.
- **High-dimensional video reconstruction:** STeP black-hole experiments reduce peak memory by up to **76%** at comparable quality.
- **Sparse-view CT:** on the independent DM4CT benchmark, ASLU reaches a competitive quality, memory, and runtime region not reached by the evaluated latent-DIS baselines.

<br>

### <center>Image Reconstruction</center>

<table align="center" style="width:100%; text-align:center;">
  <tr>
    <td><img src="./files/hong2027aslu/image/ground-truth.jpg" alt="Ground truth" style="width:100%; height:220px; object-fit:contain;"></td>
    <td><img src="./files/hong2027aslu/image/measurement.jpg" alt="Motion-blurred measurement" style="width:100%; height:220px; object-fit:contain;"></td>
    <td><img src="./files/hong2027aslu/image/decoder-backward.jpg" alt="FlowDPS decoder-backward reconstruction" style="width:100%; height:220px; object-fit:contain;"></td>
    <td><img src="./files/hong2027aslu/image/aslu.jpg" alt="FlowDPS with ASLU reconstruction" style="width:100%; height:220px; object-fit:contain;"></td>
  </tr>
  <tr><td>Ground truth</td><td>Measurement</td><td>FlowDPS</td><td>FlowDPS + ASLU</td></tr>
</table>

<center>FFHQ 1024 × 1024, motion deblurring with a 61 × 61 kernel.</center>

<br><br>

### <center>Black-Hole Video Reconstruction</center>

ASLU also works inside STeP's high-dimensional scientific video inverse solver. Each row shows a frame, an x–t slice, and optical flow.

<table align="center" style="width:auto; max-width:720px; margin-left:auto; margin-right:auto; text-align:center;">
  <tr><th></th><th>First frame</th><th>x–t slice</th><th>Optical flow</th></tr>
  <tr>
    <th>Ground truth</th>
    <td><img src="./files/hong2027aslu/video/gt_frame.jpg" alt="Ground-truth frame" style="width:150px; height:150px; object-fit:contain;"></td>
    <td><img src="./files/hong2027aslu/video/gt_xt.jpg" alt="Ground-truth x-t slice" style="width:150px; height:150px; object-fit:contain;"></td>
    <td><img src="./files/hong2027aslu/video/gt_flow.jpg" alt="Ground-truth optical flow" style="width:150px; height:150px; object-fit:contain;"></td>
  </tr>
  <tr>
    <th>STeP</th>
    <td><img src="./files/hong2027aslu/video/step_frame.jpg" alt="STeP frame" style="width:150px; height:150px; object-fit:contain;"></td>
    <td><img src="./files/hong2027aslu/video/step_xt.jpg" alt="STeP x-t slice" style="width:150px; height:150px; object-fit:contain;"></td>
    <td><img src="./files/hong2027aslu/video/step_flow.jpg" alt="STeP optical flow" style="width:150px; height:150px; object-fit:contain;"></td>
  </tr>
  <tr>
    <th>STeP + ASLU</th>
    <td><img src="./files/hong2027aslu/video/aslu_frame.jpg" alt="STeP with ASLU frame" style="width:150px; height:150px; object-fit:contain;"></td>
    <td><img src="./files/hong2027aslu/video/aslu_xt.jpg" alt="STeP with ASLU x-t slice" style="width:150px; height:150px; object-fit:contain;"></td>
    <td><img src="./files/hong2027aslu/video/aslu_flow.jpg" alt="STeP with ASLU optical flow" style="width:150px; height:150px; object-fit:contain;"></td>
  </tr>
</table>

<br><br>

### <center>Sparse-View CT Reconstruction</center>

The example below compares PSLD + ASLU with latent-DIS baselines on configuration ii, L506 slice 0 of DM4CT.

<table align="center" style="width:100%; text-align:center;">
  <tr>
    <td><img src="./files/hong2027aslu/ct/cfgii_L506_000_GT.jpg" alt="CT ground truth" style="width:100%; height:120px; object-fit:contain;"></td>
    <td><img src="./files/hong2027aslu/ct/cfgii_L506_000_psld.jpg" alt="PSLD reconstruction" style="width:100%; height:120px; object-fit:contain;"></td>
    <td><img src="./files/hong2027aslu/ct/cfgii_L506_000_aslu_psld.jpg" alt="PSLD with ASLU reconstruction" style="width:100%; height:120px; object-fit:contain;"></td>
    <td><img src="./files/hong2027aslu/ct/cfgii_L506_000_resample.jpg" alt="ReSample reconstruction" style="width:100%; height:120px; object-fit:contain;"></td>
    <td><img src="./files/hong2027aslu/ct/cfgii_L506_000_resample_skip20.jpg" alt="ReSample with skip 20" style="width:100%; height:120px; object-fit:contain;"></td>
    <td><img src="./files/hong2027aslu/ct/cfgii_L506_000_resample_skip50.jpg" alt="ReSample with skip 50" style="width:100%; height:120px; object-fit:contain;"></td>
    <td><img src="./files/hong2027aslu/ct/cfgii_L506_000_diffstategrad.jpg" alt="DiffStateGrad reconstruction" style="width:100%; height:120px; object-fit:contain;"></td>
  </tr>
  <tr><td>GT</td><td>PSLD</td><td>PSLD + ASLU</td><td>ReSample</td><td>Skip 20</td><td>Skip 50</td><td>DiffStateGrad</td></tr>
</table>

<br><br><br>

## <center>Abstract</center>

High-dimensional and high-resolution inverse problems are difficult to solve with latent diffusion inverse solvers because measurement consistency is imposed in pixel space while the generative prior evolves in latent space. Existing methods commonly backpropagate through the decoder to translate a pixel correction into a latent update, which dominates runtime and memory at scale. We propose Antisymmetric Latent Update (ASLU), a symmetric difference of two encoder forward passes. It is exactly zero when the pixel correction is zero, cancels second-order encoder-curvature bias, and preserves the first-order response without decoder backpropagation. Experiments cover high-resolution image inverse problems, high-dimensional black-hole video reconstruction, and an independent sparse-view CT benchmark.

<br><br>

<a name="bibtex">

## <center>BibTeX</center>

<pre>
@inproceedings{hong2027aslu,
  title     = {From Decoder Backward to Encoder Forward: Antisymmetric Latent Updates for Diffusion Inverse Solvers},
  author    = {Hong, Seongmin and Jung, Chanyong and Shen, Liyue and Chun, Se Young},
  booktitle = {International Conference on Learning Representations},
  year      = {2027},
  url       = {https://openreview.net/forum?id=6kwgPuiq8R}
}
</pre>
