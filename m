Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E047A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 17:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ARRng40R;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=FufaiPJi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=31wr4M8S9EPirSzONkwfq8CjVbLC9VD8zDW5fFQ8DGo=; b=ARRng40RQGO5oi
	IByvo8Yq4khiKE1tYmk/FKPx/cs+2AhA6qdXwjLUp0J11WmE1dkjUoM00s/hGTToCPGgKkQQqBM87
	WPo4MN4d3Y0JaHgphojg/lqk5rEaBQG9s7liFmkSx2M4+g7YQSNoavtyCmHn+CKto1sm3Ix3pbaQI
	oxnF/mpSAR5DtELpdSBIUx2qoTjHl+W/SVdBpm9CBM7TMoTrAX1QwhLrZWR7Lvsqvx0EFuAOOuDnv
	xtXnX1HRUBePmnE3YU9dn5UzhQFzVXf8QrAaf3kqQzjBMDc0fvpt+X+RTpAJ6/k5X9VO5UehIwmN9
	awuCbrHFFuMZGoLcFwSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ8K-0000000Dv3P-2iJh;
	Wed, 23 Dec 2026 17:28:12 +0000
Received: from out162-62-63-194.mail.qq.com ([162.62.63.194])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ87-0000000DurE-26Pq;
	Wed, 23 Dec 2026 17:28:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798046875;
	bh=31wr4M8S9EPirSzONkwfq8CjVbLC9VD8zDW5fFQ8DGo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FufaiPJiVHyLsPjtbUPcVoyipF1s/BosUUfIu8E+vrWOPdDd3D4GXdkGFEK18S+K6
	 1AKAc3+d45NyMihWo6kwaGsLRAZD87kccoJO5BgoaEUfHDdZXX0yXuAmW/WsaxIhFq
	 EyHc91KYm07H9QSO6dvROe60Tf555TeY3p+cJziQ=
Received: from localhost ([122.4.67.128])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 6F49A670; Thu, 24 Dec 2026 01:27:52 +0800
X-QQ-mid: xmsmtpt1798046872tvnk6uxo3
Message-ID: <tencent_B70D1FDD098FC1AE779ECD1BB858641D880A@qq.com>
X-QQ-XMAILINFO: ODQfruXGvXmaqYwrnfxprZ63umfWvOyEKJPVn1XoQnLwJRT7EW4A0yh/nVAcNS
	 meN/3Be7x8ymeV/L9lJXp4NKrGN9vnhaQaqnOrwhp2b1EZGtAVxj2tRPqbJHRNPs2A9tEYGXgKe6
	 EA8jU6kCv6/iMfbbNPG6xkspQgQQCjhOBBSQ9Fr4DCdV8Ev25jYtlOa6CsacXahvOd2ai3MKWo9V
	 MYb1MCGTJzD8xDmvODFDTy+5B7xDokGJxH5U7ldYNLonoqFTQ3vIviPf4jeNWUFOYfUtfdhE1b2W
	 NC7JY3eay8awVjokOeiVTkzMn3PH8bVZRa7WKllner5X8lH3Lqpfml70kArCMbDNME5Ke7dCSY44
	 EBzX3LEJ8cZQkAFKdPS/+QHUXXduwo2p24nEYa3jMLZbbGSH1o58hqCQii2mz3VZC4h12rln6qxz
	 p5ugeYrcP1BzS4C7OHdgbGA7eBkca6v7vEEReh1ip1uM7reYBgkJcxIIe+63ZJXshBEkXkTVgcHL
	 fsZdhEuZVk2AohGK7P8eBwEuCVcTE2l4vTIEXj0wrsofTCmJPXAbFFnOoOU1m/NoCkjVwLVSubUU
	 WbpyswBHxVhS9MP+YJS9cVBM4TZUphJdHtQckzIkja5Lqq5W/RUoin6bo6hSotVRteS7mz/ioajS
	 mx2bZZHrOkFz1EXb9KQvkhigYlXQLSNY9n6cJ/BwYJQwrMmDQyunkL7i7xaMmMxm4+3DOkqBK7L1
	 s4GvamZMLy51nHBYhpghy4r8znwqhDBVnibCEYj/PG/gOAu1MWuu0Dwe+S/Y4/vsdvrE4JIIQ1pD
	 ZeBB34moPT2XUudQFrE3+yEM9JSWLHh73/l5PpjHjBzTjdWl9l+vmZy0Y5IqM2lpvHBqUH5WqTut
	 SD33M8ACEUdLrlJ17uLvR+z2DEMBDjJ34XRQkePOlyd/uOlaSZy3vS2dRoA4bw957lHP8zQqbN1P
	 UgRVq9/mtJk5D6urLGYodWtMNZo8+igZgfBbUVxH6kdWIEIEvt5BVZ9viO+l6LwWzw6KphAZqr1V
	 pvGtg1NPpac5VgMkrXhlgjachTwZ+7cU4C9zagQ35R/r06pxnU1nFFEMEPdViy2fTt2fii99KiZu
	 G/THcI1HG3bRSGOePdoUX6eN7KBtpPsqFsRjPsbcyriBNgKt6xXHh0z6tALQ==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-USESPAMBG: true
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>,
	Ruiqi Liu <Pnut@vip.qq.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 5/5] arm64: dts: rockchip: Enable the NPU on Cool Pi CM5
Date: Thu, 24 Dec 2026 01:27:47 +0800
X-OQ-MSGID: <20261223172747.41301-5-Pnut@vip.qq.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223172747.41301-1-Pnut@vip.qq.com>
References: <20261223172747.41301-1-Pnut@vip.qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_092800_139820_60C8D05F 
X-CRM114-Status: GOOD (  11.26  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the three RK3588 RKNN NPU cores and their corresponding IOMMUs
on the Cool Pi CM5 SoM, and wire the existing vdd_npu_s0 regulator
(RK8602 at i2c2 0x42) as domain-supply on pd_npu and as both npu-supply
and sram-supply on rknn_core_0/1/2.

The vendor devicetree shows that the single RK8602 buck regulator on
i2c2 feeds both NPU logic (vdd_npu_s0) and NPU SRAM (vdd_npu_mem_s0),
and this rail lives on the CM5 SoM shared by Cool Pi CM5 GenBook and
CM5 EVB.  Because hardware testing used a DT overlay (which cannot
remove properties from the base DTB), regulator-always-on is left
unchanged on vdd_npu_s0 for now rather than removing it untested.

Testing (depends on companion upstream driver-core 2-patch series for
clean 0x180 fw_devlink logs; workload and 6.18 gates remain separate):
- Static checks: make ARCH=arm64 W=1 CHECK_DTBS=y passes with zero
  new warnings on rk3588-coolpi-cm5-genbook.dtb and
  rk3588-coolpi-cm5-evb.dtb.
- Companion driver-core 2-patch series & direct 7.3.10-edge HIL proof
  (Cool Pi CM5 GenBook via equivalent Rocket + lid DT overlays; 6-boot
  controlled HIL independently audited PASS):
  * Wiring domain-supply on pd_npu triggers 2 proxy SYNC_STATE_ONLY
    fw_devlink (0x180) attempts on power-domain@8 -> 2-0042 (in
    addition to stock 1x power-domain@12 -> spi2.0).  Previously,
    single-variable Rocket withdrawal on stock 7.3.10 cleared the 2x
    @8 errors (err_count 6 -> 4).
  * The companion 2-patch driver-core series (distinguishing
    intentional SYNC_STATE_ONLY skips from real errors in
    drivers/base/core.c; offline 40-boot ARM64 QEMU KUnit verified)
    was built on 7.3.10-edge (333 Armbian rockchip64-7.3 patches,
    zero test fixture) and tested across 6 controlled boots:
    - Boot 1 (dl-base) and Boot 2 (dl-pm01): 3 Failed (0x180) errors
      (2x @8, 1x @12).
    - Boot 3 (dl-full, log_buf_len=4M core.dyndbg=+p): 0 Failed
      errors and exact 3-for-3 Skipped device link (0x180) dev_dbg
      hits (2x power-domain@8 -> 2-0042 at 1.520174 s / 1.631861 s,
      1x power-domain@12 -> spi2.0 at 1.620178 s).
    - Boots 4-5 (dl-full, clean warm reboots without dyndbg): 0
      Failed errors, all 3 Rocket cores (1179210309), /dev/accel/accel0
      (261:0), vdd_npu_s0 enabled at 700 mV (users=2), devices_deferred
      empty, 0 Oops/BUG/panic.
    - Boot 6 (stock 7.3.10-edge-rockchip64, Rocket overlay removed):
      stock 1x @12 Failed (0x180) reappears.
- Prior stock-kernel probe observations (Cool Pi CM5 GenBook via DT
  overlay; probe and supply references only):
  * Armbian 6.18.70-current-rockchip64 (1 Rocket-only boot, stock
    unpatched core.c): 3 cores probe (1179210309), rk_iommu groups
    8/9/10, /dev/accel/accel0, NPU domains off-0, vdd_npu_s0 800 mV
    (use=1 open=2), devices_deferred empty on independent check;
    +2 @8 0x180 errors and -517 retries 4-6 -> 10.
  * Armbian 7.3.10-edge-rockchip64 (1 Rocket-only + 4 combined
    lid+Rocket stock boots): 3 cores probe (1179210309), accel0,
    shared 200-1000 MHz OPP table at 200 MHz idle, 0 -517 errors,
    +2 @8 0x180 errors on stock unpatched core.c.
- Remaining separate / untested scope:
  * Companion driver-core 2-patch series is not yet merged upstream;
    stock unpatched kernels still log 2x @8 0x180 errors until it
    lands.
  * 6.18.70-current HIL with the driver-core patches (plus 6.18.70
    multi-reboot soak and single-variable rollback) remains separate
    and untested.
  * Active Rocket NPU inference/DMA/IOMMU workloads and OPP scaling
    under load remain untested (probe and 200 MHz idle only).
  * Separate power-domain@13 (pd_vcodec) unnamed regulator fallback
    to vdd_npu_s0 is orthogonal to fw_devlink; load isolation is
    untested.
  * Cool Pi CM5 EVB hardware (statically checked only), S3
    suspend/resume, and full rebuilt DTB / dropping regulator-always-on
    remain untested.

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Phase 1 (DTS/DTBO drafting, static checks, initial 6.18.70 and
  7.3.10 Rocket-only boots, independent reviews): Antigravity CLI
  (gemini-4-neon, high effort) and OpenAI Codex (GPT-6).
- Interim period (4 combined 7.3.10 lid+Rocket boots, v1 draft):
  Claude Code (claude-opus-5-6) and Antigravity CLI (gemini-4-neon).
- v2/v3 revisions and text audit: OpenAI Codex (GPT-6 and
  gpt-6.3-astra) and Antigravity CLI (gemini-4-neon).
- Companion driver-core 2-patch series (offline 40-boot KUnit,
  6-boot 7.3.10-edge HIL, v4/v5 packaging): Antigravity CLI
  (Gemini Neon) for implementation/verification; OpenAI Codex
  (gpt-6.3-astra) completed independent v4 plan, KUnit, HIL, and
  patch audits, plus final v5 cross-vendor static and privacy
  review (PASS, 2026-12-23).

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi | 34 ++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
index 1791de3..3c7aadd 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
@@ -284,6 +284,10 @@
 	domain-supply = <&vdd_gpu_s0>;
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu_s0>;
+};
+
 &pinctrl {
 	hym8563 {
 		hym8563_int: hym8563-int {
@@ -304,6 +308,36 @@
 	};
 };
 
+&rknn_core_0 {
+	npu-supply = <&vdd_npu_s0>;
+	sram-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_core_1 {
+	npu-supply = <&vdd_npu_s0>;
+	sram-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_core_2 {
+	npu-supply = <&vdd_npu_s0>;
+	sram-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
+&rknn_mmu_1 {
+	status = "okay";
+};
+
+&rknn_mmu_2 {
+	status = "okay";
+};
+
 &saradc {
 	vref-supply = <&vcc_1v8_s0>;
 	status = "okay";

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.47.0


