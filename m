Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78711606A696
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 15:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xmZf/7Ij;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b=hFmh+NEH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uRc8DywraIwTdakKDoy+JPUFCtwJHdsEwahpcdhMbJM=; b=xmZf/7IjOEtntb70pzpuFRerwt
	pNQ8SU7dvhTuVSvAYFRosOWIBJFeQCj4KH+ECGR+lJjO3cW7v5vmsZahTWENeWFiDbOfXbuQi8oWX
	7zkF7h+sckIgT9HrCWb6KOPulPxmF4fgCwNiU3dvbb/Zt0SWDzUgod2q+vA1ZrH0b5jy5JFRF+6oP
	SbRIdttir/Km7brr8agKhgvRRej1RePgji3gX1pZpBtMXx9tQb2I8c7Q2ZU9IlfS/rLeNrge8FoGx
	WmnbG+Mrjp5JKxzO4NqvQ/1gJBQukb8Nii9e39WGk0ThkXqtAvivalBkN6c+QkARsvnLltD3ZpYhL
	0pZJaPeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkPe-0000000FKT1-1Ifq;
	Thu, 24 Dec 2026 15:07:26 +0000
Received: from nyl.ro ([81.180.250.69])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkPc-0000000FKRz-041K
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 15:07:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nyl.ro;
	s=default; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=uRc8DywraIwTdakKDoy+JPUFCtwJHdsEwahpcdhMbJM=; b=hFmh+NEHj/JYZay4oJ29hKlx9i
	Z/6sc+4JxSAw23A8I6deKl3rahJ8TVZWKqQaKdzyytSG3uwVh8TRDyA6xgWVnbkC2ZdCUb466u6V8
	BUDelVq26BanDfQudAv8LbDWlIy0YmhcrABEdEYVmpnwBuWyN5JJpTEzP0pJbdNKg7oByKFpSth5P
	+vD/YyyA1SA5GD+fNdRJygMJDrtHlQZZp3cHT8TUq8N3x25INNFMJ00Bl9W1bElUZnVFbgE7Z7a/s
	wxVNZgtPgbySQH1EhWO5uppxo/0kMC6DGyMI3jAcICXfDZvjvM+/AJpQPHeTmfCU/de+MYQRkH/WQ
	Phi6Tiyg==;
Received: from [82.76.49.101] (port=54990 helo=arch-legion)
	by srv.nyl.ro with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <me@nyl.ro>)
	id 1xgkPa-0000000C5PV-3PiQ;
	Thu, 24 Dec 2026 17:07:21 +0200
From: Nitescu Ion Laurentiu <me@nyl.ro>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Tomasz Figa <tomasz.figa@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nitescu Ion Laurentiu <me@nyl.ro>
Subject: [PATCH 0/6] arm64: dts: exynos: add initial Exynos2400 and Galaxy S24 (e1s) support
Date: Thu, 24 Dec 2026 17:06:45 +0200
Message-ID: <cover.1798121855.git.me@nyl.ro>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - srv.nyl.ro
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - nyl.ro
X-Get-Message-Sender-Via: srv.nyl.ro: authenticated_id: me@nyl.ro
X-Authenticated-Sender: srv.nyl.ro: me@nyl.ro
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_070724_230952_48EC5711 
X-CRM114-Status: UNSURE (   9.31  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds minimal upstream support for the Samsung Exynos2400 SoC
and the Samsung Galaxy S24 (SM-S921B, e1s).

Patches 1-3 add the device tree binding compatibles for the SoC/board,
PMU, pin controllers and wakeup interrupt controllers. Patch 4 adds the
ten Exynos2400 pin controller bank definitions to pinctrl-samsung (with
only eint_wkup_init registered on the wakeup-only ALIVE, CMGP and
CHUBVTS controllers). Patches 5-6 add the minimal SoC and board device
trees: CPUs, PSCI, GICv3, architectural timer (with clock-frequency as
the stock Samsung bootloader does not configure CNTFRQ_EL0), PMU with
syscon poweroff and reboot, ten pin controllers, memory layout, firmware
reserved-memory regions (including el2_code at 0xc1400000), ramoops,
simple-framebuffer, and gpio-keys (Volume Up and Hall sensor).

Clocks (CMU), USI/UART/I2C/SPI, ACPM/ESCA firmware, DVFS, thermal (TMU),
UFS, USB, display, GPU, audio, Wi-Fi/BT, and modem support are
intentionally deferred to follow-up series.

Validation run against linux-next (next-20261208, 9506959bd8b3):
- yamllint on the four modified YAML bindings: OK
- dt-doc-validate on the four modified YAML bindings: OK
- dt_binding_check on the four modified YAML bindings: OK
- dt-check-style --mode strict on the three DTS files: OK
- make W=1 CHECK_DTBS=y exynos/exynos2400-e1s.dtb: OK
- dt-validate -m on exynos2400-e1s.dtb: OK
- make W=1 pinctrl-exynos-arm64.o pinctrl-samsung.o: OK
- checkpatch.pl --strict (with spdxcheck.py): 0 errors (patches 1-4
  clean; patches 5-6 only report the standard MAINTAINERS reminder for
  new DTS files)

Hardware testing on Samsung Galaxy S24 (SM-S921B):
- Booted this exact tree (chainloaded via U-Boot passing the unmodified
  exynos2400-e1s.dtb built without -@ and without downstream S-Boot
  overlay stubs) with cmdline:
  maxcpus=1 id_aa64mmfr1.vh=0 rdinit=/nonexistent panic=5
  ignore_loglevel loglevel=8 printk.time=1 arm64.nomte
  clk_ignore_unused pd_ignore_unused nowatchdog console=tty0
- The device cleanly reached init, panicked on the missing /nonexistent,
  and rebooted via exynos-pmu / syscon-reboot every ~5-8 seconds as
  timed by arm,armv8-timer.
- Note: secondary CPUs currently require maxcpus=1 on unmodified
  mainline because Samsung EL3 enters secondary CPUs at EL2 with
  SCR_EL3.HXEn=0, causing SYS_HCRX_EL2 writes in el2_setup to trap.

Tool assistance disclosure (per Documentation/process/generated-content.rst):
- Antigravity (Google Gemini AI coding assistant) was used to help carve
  out this minimal Series 1 from the downstream bring-up tree, align
  bindings and DTS files with dt-schema and dt-check-style rules, draft
  commit messages and this cover letter, and run build/validation checks.
- All patches were reviewed and hardware-tested on a Samsung Galaxy S24
  (SM-S921B/DS) by the submitter.

Nitescu Ion Laurentiu (6):
  dt-bindings: arm: samsung: add Exynos2400 and Galaxy S24 (e1s)
  dt-bindings: soc: samsung: exynos-pmu: add Exynos2400 compatible
  dt-bindings: pinctrl: samsung: add Exynos2400 compatible
  pinctrl: samsung: add Exynos2400 pin controller support
  arm64: dts: exynos: add initial support for Exynos2400 SoC
  arm64: dts: exynos: add initial support for Samsung Galaxy S24 (e1s)

 .../bindings/arm/samsung/samsung-boards.yaml  |   6 +
 .../samsung,pinctrl-wakeup-interrupt.yaml     |   1 +
 .../bindings/pinctrl/samsung,pinctrl.yaml     |   1 +
 .../bindings/soc/samsung/exynos-pmu.yaml      |   1 +
 arch/arm64/boot/dts/exynos/Makefile           |   1 +
 arch/arm64/boot/dts/exynos/exynos2400-e1s.dts | 198 +++++
 .../boot/dts/exynos/exynos2400-pinctrl.dtsi   | 735 ++++++++++++++++++
 arch/arm64/boot/dts/exynos/exynos2400.dtsi    | 329 ++++++++
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 179 +++++
 drivers/pinctrl/samsung/pinctrl-samsung.c     |   2 +
 drivers/pinctrl/samsung/pinctrl-samsung.h     |   1 +
 11 files changed, 1454 insertions(+)
 create mode 100644 arch/arm64/boot/dts/exynos/exynos2400-e1s.dts
 create mode 100644 arch/arm64/boot/dts/exynos/exynos2400-pinctrl.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/exynos2400.dtsi

-- 
2.56.1


