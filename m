Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E759607B8D7
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 17:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fz39CtSZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9vPt69K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PfF5kcghcNUqcKKNNaZYcX+REvy2OaYE9PSCj81RkZQ=; b=fz39CtSZUyPZ/L
	quAf+r/czikpCUgy5wFm+g+3t+h20bzjWF62f0ZjSW2IO6ptILTKQ6rbs5X08jkW1ZcAUMzzq4Bbc
	QudsCnaS7qv2MaWU3QwMRgXcfcHtn8OMvJnyyZ8pmAgRnoJQCocwTjzAgok1fyS6040tjrZV18rW5
	eAi23aZhfpFvK7w3XhM7wU2jEJ76gfmswZuh/u8dr2OViVg5iOtSCd+ALtr2m7tEy30D0s0HKqCgn
	Etmn5M1cqAblq+eI57vLb3Q2yOIbnS09XKK8q5VSITOPgX9AodGS0jyZ+hDGt/25PujE8uQuhfygz
	wWnoS1B63DKV7fH0ENQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfh3x-00000008fzF-0pBN;
	Mon, 21 Dec 2026 17:20:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfh3v-00000008fyo-45J2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 17:20:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 46974622E3;
	Mon, 21 Dec 2026 17:20:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF3961F000DE;
	Mon, 21 Dec 2026 17:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873639;
	bh=PfF5kcghcNUqcKKNNaZYcX+REvy2OaYE9PSCj81RkZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z9vPt69Kq2pjJ2UNhfoENvpEtZxmGP5ySZv6XRee8rnKZGj0hQKdh5XTojoQG5z3o
	 j0P4fSL70H6UpglkMtgZ4IY5XqpW+7mRrRDS/I2xkNB3cLHvCTpxJsFjhiQQZn6VK5
	 +ftYhxf8nfiTIZBIJ0uYyWkSS62OwbA8Msa5yNgv9Hf+C6UGy8EezVhl0bJ1wMVGo3
	 8bdSjEMjocvq2uxfxH6UPv/2hnxB0vKOtjW7dx8BA3VAnxpnO+G1oBTPyRQdp/zFzq
	 LlGHDq0jRft+3khsla6bMPgtFKjtKMPQBv8H4Q0+3xcUlAlMUJcmie6CjyqImbLOdb
	 mDbZwwAI0tvPg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Golla Nagendra <nagendra.golla@amd.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	michal.simek@xilinx.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] dmaengine: zynqmp_dma: Use of_dma_is_coherent for dma-coherent
Date: Mon, 21 Dec 2026 11:52:35 -0500
Message-ID: <20261221171316.1184659-240-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Golla Nagendra <nagendra.golla@amd.com>

[ Upstream commit bff5f96e79333f129b9ce1e177eb89e9a738a7fc ]

Use of_dma_is_coherent() instead of parsing the common dma-coherent
device-tree property directly.

Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260814045616.1661199-7-nagendra.golla@amd.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `bff5f96e7933` to the checked-out v7.3.6 tree.** When a DMA
controller inherits `dma-coherent` from a parent, the platform DMA layer
treats the device as coherent, but the local ZynqMP driver leaves the
coherent-transfer bits clear in its descriptors. The patch makes both
decisions use the same device-tree lookup. I verified the discrepancy
against a compiled board device tree, checked that the patch applies
independently, and cross-compiled the patched driver for arm64. [Driver
lookup](/home/sasha/linux-cve/drivers/dma/xilinx/zynqmp_dma.c:951) ·
[Platform DMA setup](/home/sasha/linux-cve/drivers/of/device.c:147) ·
[Descriptor programming](/home/sasha/linux-
cve/drivers/dma/xilinx/zynqmp_dma.c:327)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `dmaengine: zynqmp_dma`. Action verb `Use`.
  The stated intent is to use `of_dma_is_coherent()` for the common
  device-tree property.
- **1.2 Record:** The four trailers are `Signed-off-by: Golla Nagendra
  <nagendra.golla@amd.com>`, `Reviewed-by: Frank Li <Frank.Li@nxp.com>`,
  `Link` to the submission below, and `Signed-off-by: Vinod Koul
  <vkoul@kernel.org>`. There is no `Fixes`, `Reported-by`, `Tested-by`,
  `Acked-by`, or stable `Cc` trailer. [Commit’s Link trailer](https://pa
  tch.msgid.link/20260814045616.1661199-7-nagendra.golla@amd.com)
- **1.3 Record:** The body describes the helper substitution. It gives
  no affected version, failing board, observed symptom, reproducer, or
  test result. [Original submission](https://patch.msgid.link/2026081404
  5616.1661199-7-nagendra.golla@amd.com)
- **1.4 Record:** This is a correctness fix behind a cleanup-style
  subject. The two expressions can return different values for the same
  node, and the result controls hardware programming. [OF
  lookup](/home/sasha/linux-cve/drivers/of/address.c:1017) · [Channel
  initialization](/home/sasha/linux-
  cve/drivers/dma/xilinx/zynqmp_dma.c:345)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/dma/xilinx/zynqmp_dma.c`, with two
  additions and one deletion. The only modified function is
  `zynqmp_dma_chan_probe()`.
- **2.2 Record:** The first hunk adds `<linux/of_address.h>`, which
  declares the helper. The second replaces the node-only boolean read
  during normal channel probe. The helper checks the node, walks its DMA
  parents, honors the first explicit coherent or noncoherent setting,
  and falls back to `dma_default_coherent`.
  [Declaration](/home/sasha/linux-cve/include/linux/of_address.h:92) ·
  [Implementation](/home/sasha/linux-cve/drivers/of/address.c:1017)
- **2.3 Record:** The bug is a mismatch between software’s DMA coherency
  decision and the controller’s transaction attributes. With inherited
  coherency, the old driver skips programming the coherent descriptor-
  read and data-cache attributes. It also builds source and destination
  descriptors with `ZYNQMP_DMA_DESC_CTRL_COHRNT` clear. [Register
  writes](/home/sasha/linux-cve/drivers/dma/xilinx/zynqmp_dma.c:353) ·
  [Descriptor construction](/home/sasha/linux-
  cve/drivers/dma/xilinx/zynqmp_dma.c:315)
- **2.4 Record:** The fix is surgical. It reuses the same helper the
  platform DMA layer calls for this device. The main regression
  consideration is firmware accuracy: an inherited coherent declaration
  now affects controller programming. A closer `dma-noncoherent`
  declaration takes precedence, which I also checked in the lookup test.
  [Platform configuration](/home/sasha/linux-
  cve/drivers/base/platform.c:1540) · [OF helper](/home/sasha/linux-
  cve/drivers/of/address.c:1021)

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `b0cc417c1637`, *dmaengine: Add
  Xilinx zynqmp dma engine driver support*. The original driver
  introduced both the direct property read and the flag-controlled
  hardware programming. Ancestry checks place it after v4.7, in v4.8-rc1
  and v4.8, and in local `HEAD`.
- **3.2 Record:** There is no `Fixes` target to follow. I verified the
  introducing commit from blame and its original diff.
- **3.3 Record:** Recent local driver changes include PM rollback
  (`1af5e66d6bb2`), descriptor allocation cleanup (`dd0d85dfcf77`),
  channel probe/remove error handling (`c91df62a47c8`), and redundant-
  label removal (`3ccd8b91a214`). The candidate was submitted in the
  same series as the first three. Its lookup change applies
  independently.
- **3.4 Record:** Golla Nagendra is a repeat contributor to this driver,
  including its runtime-PM and probe fixes. The local `MAINTAINERS`
  entry lists Vinod Koul as DMAengine maintainer and Frank Li as
  reviewer. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:7700)
- **3.5 Record:** There is no missing prerequisite. The declaration and
  GPL-exported implementation exist locally, the driver is GPL-licensed,
  and the patched arm64 object compiled with a reference to
  `of_dma_is_coherent`. [Helper export](/home/sasha/linux-
  cve/drivers/of/address.c:1032) · [Driver license](/home/sasha/linux-
  cve/drivers/dma/xilinx/zynqmp_dma.c:1212)

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the commit by patch ID to v2 patch
  6/8. In the August 6 v1 review, Frank Li spotted the direct property
  read in a whitespace patch and asked for the common helper. Golla made
  it a dedicated patch on August 14, and Frank reviewed it. V2 was the
  latest revision found. An automated reply raised pre-existing resume
  and endianness concerns. I found no objection to the lookup change or
  stable nomination in the retrieved thread. [V1
  review](https://lore.kernel.org/r/anSt9mL_Ttla4Wnn@SMW015318) · [V2
  review](https://lkml.iu.edu/hypermail/linux/kernel/2608.1/13146.html)
- **4.2 Record:** `b4 dig -w` identified Vinod Koul, Frank Li, Michal
  Simek, the DMAengine, Linux ARM, and Linux kernel lists, the author,
  and AMD’s Git address. Frank supplied the review. [Submission
  thread](https://lore-kernel.gnuweeb.org/linux-arm-kernel/178845509608.
  1711546.18424966399852946639.b4-ty%40kernel.org/T/)
- **4.3 Record:** The `Link` identifies a patch submission. Neither the
  author nor the reviewer reports a failing transfer attributable to
  this lookup. There is no verified affected-user count. [Patch and
  review](https://lkml.iu.edu/hypermail/linux/kernel/2608.1/13146.html)
- **4.4 Record:** The cover letter separates this change from allocation
  and probe error handling, kernel-doc, whitespace, zero-length memcpy
  handling, and interrupt-mask cleanup. None is required for the tested
  backport. [Series cover
  letter](https://lkml.iu.edu/hypermail/linux/kernel/2608.1/11874.html)
- **4.5 Record:** I found no stable-specific rationale or objection in
  the material retrieved. Direct stable-archive searches returned HTTP
  403 or 404, so the wider stable-list history is **unverified**.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `zynqmp_dma_chan_probe()` is the sole modified
  function. `zynqmp_dma_init()` and `zynqmp_dma_config_sg_ll_desc()` are
  the two functions that consume the flag. [Driver](/home/sasha/linux-
  cve/drivers/dma/xilinx/zynqmp_dma.c:315)
- **5.2 Record:** The sole direct caller is `zynqmp_dma_probe()`, the
  platform driver’s `.probe` callback. The lookup runs when a matching
  device binds. [Caller](/home/sasha/linux-
  cve/drivers/dma/xilinx/zynqmp_dma.c:1140) · [Platform
  registration](/home/sasha/linux-
  cve/drivers/dma/xilinx/zynqmp_dma.c:1199)
- **5.3 Record:** Channel probe reads the firmware configuration, sets
  the flag, initializes the channel registers, and obtains and requests
  the IRQ. On the transfer path, `zynqmp_dma_prep_memcpy()` calls the
  linked-list descriptor builder. [Probe](/home/sasha/linux-
  cve/drivers/dma/xilinx/zynqmp_dma.c:913) · [Memcpy
  preparation](/home/sasha/linux-
  cve/drivers/dma/xilinx/zynqmp_dma.c:872)
- **5.4 Record:** The driver core configures DMA before invoking driver
  probe. On arm64, that setup records the effective coherency on the
  device. The direct DMA synchronization path gates architecture cache
  maintenance on that device flag. DMAengine clients subsequently reach
  the driver’s registered memcpy callback. This establishes an ordinary
  kernel DMA path. A direct unprivileged userspace trigger was not
  established. [Probe ordering](/home/sasha/linux-
  cve/drivers/base/dd.c:689) · [arm64 DMA setup](/home/sasha/linux-
  cve/arch/arm64/mm/dma-mapping.c:41) · [Cache
  synchronization](/home/sasha/linux-cve/kernel/dma/direct.h:60) ·
  [Memcpy registration](/home/sasha/linux-
  cve/drivers/dma/xilinx/zynqmp_dma.c:1105)
- **5.5 Record:** The nearby AXI DMAC driver also uses
  `of_dma_is_coherent()` in probe when checking hardware coherency
  support. [AXI DMAC](/home/sasha/linux-cve/drivers/dma/dma-axi-
  dmac.c:1286)

### Phase 6 — Local-tree applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The old lookup is present at line 951. The tree
  includes a concrete inheritance example: the Versal NET VNX revA board
  declares `dma-coherent` at its root, and its eight matching ADMA
  children have no local coherency declaration. **All eight are disabled
  in the stock DTB.** [Board root](/home/sasha/linux-
  cve/arch/arm64/boot/dts/xilinx/versal-net-vn-x-b2197-01-revA.dts:17) ·
  [ADMA nodes](/home/sasha/linux-cve/arch/arm64/boot/dts/xilinx/versal-
  net.dtsi:745)
- **6.2 Record:** `git apply --check --index --verbose` passed. The
  second hunk matched with a one-line offset. The unmodified patch then
  applied with zero fuzz to a temporary copy of the local driver and
  compiled under arm64 `defconfig`.
- **6.3 Record:** The local driver still has the original read and no
  equivalent correction. The earlier `e9f92b999905`, *Sync DMA and
  coherent masks*, sets the DMA address width to 44 bits. It does not
  resolve transaction coherency. [Address-mask setup](/home/sasha/linux-
  cve/drivers/dma/xilinx/zynqmp_dma.c:1098)

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, specifically the Xilinx/AMD platform
  DMAengine driver. The changed code is confined to devices matched by
  this driver. [Match table](/home/sasha/linux-
  cve/drivers/dma/xilinx/zynqmp_dma.c:1192)
- **7.2 Record:** The subsystem is active. The last 20 local changes
  under `drivers/dma/xilinx/` include descriptor handling, channel
  teardown, runtime PM, and timeout fixes. Blame establishes that this
  particular lookup predates that recent activity.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is driver- and firmware-specific. It requires
  an enabled matching controller with `CONFIG_XILINX_ZYNQMP_DMA`. The
  arm64 defconfig builds the driver as a module.
  [Kconfig](/home/sasha/linux-cve/drivers/dma/Kconfig:720) · [arm64
  defconfig](/home/sasha/linux-cve/arch/arm64/configs/defconfig:1395)
- **8.2 Record:** The mismatch occurs deterministically when the direct
  read returns false and the effective DMA policy is coherent. In a
  temporary copy of the compiled VNX DTB, enabling one ADMA node
  produced exactly that result. Deployment frequency and unprivileged
  reachability are unverified.
- **8.3 Record:** **HIGH data-integrity risk on affected
  configurations.** Software can omit cache maintenance while the
  controller issues transactions without the required coherency
  attributes. A DMA read can then see stale descriptors or source data,
  or the CPU can see stale destination data. This is a conditional
  consequence of the verified mismatch. I did not observe corruption on
  hardware. AMD documents the descriptor-read bit and distinguishes
  coherent-capable ZynqMP low-power-domain DMA from full-power-domain
  DMA. [AMD register reference](https://docs.amd.com/r/en-
  US/ug1087-zynq-ultrascale-registers/ZDMA_CH_DSCR_ATTR-ZDMA-Register) ·
  [AMD cache-coherency demonstration](https://xilinx-
  wiki.atlassian.net/wiki/spaces/A/pages/18842098/Zynq)
- **8.4 Record:** **High benefit for affected users, low backport
  risk.** The fix aligns hardware programming with the coherency policy
  Linux already uses. The lookup runs at probe, the existing transfer
  code consumes its result, and the local build and lookup checks
  passed.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting is the demonstrated old/new
  discrepancy, its effect on both descriptors and transaction
  attributes, independent subsystem review, clean application, and
  successful arm64 compilation. The limits are the disabled channels in
  the stock example, lack of a field report or hardware transfer test,
  and incomplete stable-list search.
- **9.2 Record:** The six requested criteria against the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:7) are:

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Matches the platform’s helper.
  Patched arm64 object built and five host-side lookup cases passed.
  Hardware validation remains open. |
  | Fixes a real bug affecting users | PASS | An enabled controller
  inheriting coherency gets hardware programming inconsistent with the
  DMA layer. The configuration mismatch was demonstrated. |
  | Important issue | PASS | Coherency controls whether DMA and the CPU
  see one another’s writes. Incorrect settings put transfer integrity at
  risk. |
  | Small and contained | PASS | One driver file, two additions, one
  deletion, one modified function. |
  | No new feature or API | PASS | Reuses an existing exported helper
  and the driver’s existing coherent-transfer support. |
  | Applies to this tree | PASS | Clean apply to v7.3.6 and successful
  arm64 object build. |

- **9.3 Record:** No exception category is needed. This is a driver
  correctness fix.
- **9.4 Record:** The verified difference in controller programming and
  the low risk of the isolated change justify backporting it to this
  checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied subject and blob IDs to `bff5f96e7933`. Read
the full Git message and all four trailers. |
| 2 | Inspected `git show --numstat -p`, both hunks, the OF declaration
and implementation, and every driver reference to `is_dmacoherent`.
Confirmed the count and both hardware consumers. |
| 3 | Ran targeted blame, inspected `b0cc417c1637`, checked ancestry
against v4.7, v4.8-rc1, v4.8 and `HEAD`, and searched file- and author-
scoped history. Checked reviewer roles in `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, then `-a`, `-w`, and `-m` separately because this
b4 version makes those options mutually exclusive. The initial thread
download hit HTTP 503. A retry recovered the 20-message v2 thread. `b4
mbox -c` recovered v1 and the newer revision, including Frank’s original
request. Checked public archive copies. Stable-scoped searches remained
inconclusive. |
| 5 | Semcode was unavailable. Used source searches to trace the
platform bus, OF setup, arm64 DMA setup, driver probe, IRQ setup,
descriptor allocation and construction, memcpy registration, DMA
synchronization, and the sibling AXI DMAC lookup. |
| 6 | Checked `git describe`, `HEAD`, the Makefile version, the actual
source line, file history, the earlier address-mask fix, and clean
application. Cross-compiled the patched driver object under arm64
`defconfig`. `file` confirmed AArch64 and `nm` confirmed the reference
to `of_dma_is_coherent`. The checkout’s driver file was unchanged after
testing. |
| 7 | Read the driver match table, Kconfig, Makefile and arm64
defconfig, and inspected the last 20 local Xilinx DMA changes. |
| 8 | Compiled and inspected the stock VNX DTB. A host harness used the
actual old and patched lookup expressions and the local helper body,
with libfdt supplying properties and ordinary parent links. Results, old
→ patched: inherited coherent **0→1**, explicit noncoherent child
**0→0**, explicit coherent child **1→1**, unmarked with noncoherent
default **0→0**, unmarked with coherent default **0→1**. Checked AMD’s
hardware documentation against the driver’s register writes. |
| 9 | Read the local stable rules and weighed the demonstrated
programming mismatch against the patch scope and test coverage.
**Unverified:** physical DMA transfers, field incidence, direct
unprivileged reachability, and complete stable-list history. |

**YES**

 drivers/dma/xilinx/zynqmp_dma.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
index c703b83f945d5..ccc40730a74c9 100644
--- a/drivers/dma/xilinx/zynqmp_dma.c
+++ b/drivers/dma/xilinx/zynqmp_dma.c
@@ -12,6 +12,7 @@
 #include <linux/io.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/of_address.h>
 #include <linux/of_dma.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
@@ -951,7 +952,7 @@ static int zynqmp_dma_chan_probe(struct zynqmp_dma_device *zdev,
 	if (match_data)
 		chan->irq_offset = match_data->offset;
 
-	chan->is_dmacoherent =  of_property_read_bool(node, "dma-coherent");
+	chan->is_dmacoherent = of_dma_is_coherent(node);
 	zdev->chan = chan;
 	tasklet_setup(&chan->tasklet, zynqmp_dma_do_tasklet);
 	spin_lock_init(&chan->lock);
-- 
2.53.0


