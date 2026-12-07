Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E7A606A684
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lI3dwGs/;
	dkim=pass (2048-bit key) header.d=monstr-eu.20260707.gappssmtp.com header.i=@monstr-eu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C/kPduVU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+RitRxVfJqF8YwLbv5p+u9UJ5VVbUCCFmFh2UByRTq4=; b=lI3dwGs/mJfjTi7Pc91sjFCsNw
	MZdBRkDPL1OVyj+nYlHxWpSD8lrcsEiQ64HHB/TWkfxQkTv1/8RZbpzd7BET0AK4Y603YRDkIy6uO
	rSw48CS0AGLueo/ikUPrYnAsyU6ocGDTzIIfiGb39kPCCskL1oiMbxnbGndA/DW3FzCk3/wi0BYX2
	6qtB21EUKfSIEq47rCdW0cbJ7v0+jW1/JyfD94WByu8FHdE3GZQgOWWSAiWjbUx6rnPqDgeg6mdiJ
	dZR5aeHJQ/Clew0KqqHzMHrQYm12oWooVvF9GQWX4eZ10LcrLUMgvym1amEmmW7ATzcFk95FMCwk/
	CO2SZWIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaUa-000000068sl-3if2;
	Mon, 07 Dec 2026 15:19:04 +0000
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaUX-000000068s9-2ODu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 15:19:03 +0000
Received: by mail-yx1-xb133.google.com with SMTP id 956f58d0204a3-67be1e468a8so2135592d50.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 07:19:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796656739; cv=none;
        d=google.com; s=arc-20260327;
        b=T8w1vLHDw2gnZqDra/AQHm8FcTHZXNyI2nBIHTlqtfYa2UdgW2cvMkNybzLcC/eeP9
         xopprPQkdPeTA/UfjwxJZ7Uym6YA6dK+Mvcs8xNbjZh/pdAtuzIubVtbviVhtRjpPJbF
         PzXz/buBEVg+hLUgjf4n2k/Eg8Ik/UDUTfwWZ7XVOPUzcTihu4A2e/H7BZ/X/R63yeXn
         oQJFa7V/o7c+pykp7XrmYD9lKHmHb26mo7byCnZq7vmOnhnCZetTCGgRSAUhZ51xxPI/
         lZCCMq0POjNUO408TvZ8+BJU4HSJ8ygCD3y2t1FUqsM53DUdZLNMRlqMGM/rU08h59M6
         ea6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+RitRxVfJqF8YwLbv5p+u9UJ5VVbUCCFmFh2UByRTq4=;
        fh=VLMSxfnLqD1Ttzzew3dqHae1nRVZg6p/Ek48QJLrTSg=;
        b=sXqyyqW1SBgisHC6aGLoa85SxP55E0R8LJU+wMNLGbpK6vYVZAeiPoXYx3N7/inJPo
         93WjyT+zMkZJOqWAAa3/m9XHns9bSN3iKyrJZsW42cBOXDEP8oyzi68G/Ar6R/LEQ3xV
         mHNZtVXu+/6SNZBb7XwpXTYyAMTDXnG6OlYGOz513r2QqHi+gIw26SZKnKTvq75B95e6
         LzjMSqUclkU8f0AtPQUZ7e/fAvaDrcPtKB4h8+gh/2iaaFVdtceK2PkZIttT1rPxGNyz
         J9FKEbufUeAOObtCwNyyXRI+J4lR2CXI0IrEyRsetH/BmhmmEiOXPsdj9UpXQIJ1ewnD
         dDfQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=monstr-eu.20260707.gappssmtp.com; s=20260707; t=1796656739; x=1797261539; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+RitRxVfJqF8YwLbv5p+u9UJ5VVbUCCFmFh2UByRTq4=;
        b=C/kPduVUtuJsrVD8wbLmZe6LbDY5jpjapD4O/ccuro2CxCGf3N5Ra9i9l3kZZlojqy
         iZtWpXXhm68VO+bK/MFxXimd3pUxLtap6M6n4Pqoj6+iicMvy0MIN6Ww8ICusHehbq16
         VYEaEWdS9z3XAT1d1UN3gWBHTTxM+4kyGKbpmrAa0GGB4GzsdAgM2MmMIIz7o6VWB7Bc
         ABSR2RCumd6hvu17ckEwboBxEbbO0mxPtsHT38v4QUEQCV/3oFjhotNNh1agAVSRrvBy
         SCDsLEbAcfHiGPPXxPSJ4PTjCMeaKlYoTnRhAboTmwgTX489VgQK+4m2vtb+Mlla+k6g
         LSag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656739; x=1797261539;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+RitRxVfJqF8YwLbv5p+u9UJ5VVbUCCFmFh2UByRTq4=;
        b=0RCFWyLnWYd5A23lRGAhkfHqWpmUWxM3QqF59RK4Bg1+MUwWx+9k7bdOpOujTQj4Xo
         52qOmbf1dgXSvqErm+1D7NLrvIU6sL8ufc5IuPrS6Os3YiLvqsVjQVm/UcgYbUSPBDaF
         eTKZPM2UXErqB/UBgUg5X+UvLXpMEtfZ23VCRsGOJPbDNDiwWbl1hLdbrIVNBOYh9NFs
         MFQoA3KTt1yPH9QyLpuNhrI2Shl4Nd5+So3CWTPx7nWmr90BPVpBGFHKCCurhCjZYsq6
         skpd0Nn3K0fq4JZaa58Z7AyC74EwKkW1GlidB6rO0gSefU7KYV9GlQkISyQ5QbCXGtey
         pbCg==
X-Forwarded-Encrypted: i=1; AL+hErGE/eTIOpO9J9CziSP0G0kBRPdGzzcrB64OxEVoi7Ds8/pgAeIfaNflq0pg8DafyS3ofiNHY3Au6toFZL7YuUtg@lists.infradead.org
X-Gm-Message-State: AB4q+uGlNJUaFDMKJeiWG1gMywxQ6/0mGfyakgepX3onWbKxD6D2NTXa
	eFANoxpWUpYpepjBQBzbVFc1EU92uQPzSHOJmfWZ/AIdi9F4XRdClIES09peSprRcev+r/CJ577
	vUAq8RAB5rtOA0tEitYJDHjRD9Jbn+VgEzHG1QbmT2wg4VboOqAoWLLnPqKs=
X-Gm-Gg: AZFdTZeCW5rjEkPm0i0x/nahBe8vuNarQXm87TXBys+EmlX51C5/7Uc+htVEgwuR1qV
	j9MmdNaAWvosTuIY1z95du/4xox7xClmVp8bH+OY/WfRJAjlXFFc+/dCImXEl7YED38Pu3hQq6l
	rcryBK+61fPcdMB+wG1mniEF92UI7M/JvpYh+bfLStpxUbs2K1jzlkV3Hpt10KeYzLNuRiUVtL+
	ALJIGhVIsd64cOkRleBcBG8DiwoMTSbK0tUFNszNYTviNKStBJFrGD+XO7rMXHTUAoWmEv4TZdg
	XFGyKyQ4Wdv669egYJ7FnZc9G2yi3vtj5BwnExqw1W+zYvXnmj7oI5zxwmFUuVrmR/+mMisy7BU
	5vEth1d3iQseIrgdXn1MXGOtPHKVGhYjwrNudRI5iL2LDnlmr96ai7MA7dYF3ufOjScrNxuuwEc
	9JXUTFyMwuU1wh32rFmvLc69Gg1nJlPQ==
X-Received: by 2002:a05:690e:11cc:b0:67d:a253:ec51 with SMTP id
 956f58d0204a3-67f6ec4b410mr4766129d50.31.1796656739526; Mon, 07 Dec 2026
 07:18:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Michal Simek <monstr@monstr.eu>
Date: Mon, 7 Dec 2026 16:18:47 +0100
X-Gm-Features: Aa3M54rEhAdXECUZ7xBoWT5rL3ASLKnkz0Ktc99LkY2Q5_mFdhXnpLpCg20thOM
Message-ID: <CAHTX3d+b3TLG=UaCNC+UJUHYWKirk6mUmsUbo-DxtocoFy7+qQ@mail.gmail.com>
Subject: [GIT PULL] arm: AMD/Xilinx DT changes for v7.5
To: SoC Team <soc@kernel.org>, linux-arm <linux-arm-kernel@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_071901_656108_C135E104 
X-CRM114-Status: GOOD (  14.51  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

please pull these DT changes to your tree. It is arm32 and arm64
together. If you want me to split it to two
pull requests please let me know.

Thanks,
Michal

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/Xilinx/linux-xlnx.git tags/zynqmp-dt-for-7.5

for you to fetch changes up to 3563507bbc77376ac97c7c6a785443e7420e3baa:

  arm64: versal-net: Remove cdns,is-dma property (2026-12-04 10:26:27 +0100)

----------------------------------------------------------------
arm64: Xilinx DT changes for 7.5

Zynq:
- Add description for AX7Z020B
- Setup reset-on-timeout for zc706

ZynqMP:
- Add description for VHIP6 and EdgeBoard FZ3A
- Describe QSPI in Parallella
- Clean #phy-cells properties
- Small DT fixes and alignments
- Fix RTC description

Versal:
- Add missing macros for reset

Versal NET:
- Disable MSI by default
- Add Sysmon and thermal description
- Remove undocumented property

----------------------------------------------------------------
Aleksander Jan Bajkowski (1):
      arm: dts: xilinx: parallella: Enable QSPI and NOR flash

Amit Kumar Mahapatra (2):
      arm64: versal-net: Add SysMon and thermal zone
      arm64: versal-net: Remove cdns,is-dma property

Harini T (1):
      arm64: zynqmp: dts: Add RTC clock nodes for ZynqMP

Jay Buddhabhatti (1):
      arm64: dts: xilinx: versal-net: Remove CPU idle states

Marek Vasut (2):
      dt-bindings: soc: xilinx: Document ifm ZynqMP VHIP6 EvalBoard
      arm64: zynqmp: Add ifm ZynqMP VHIP6 EvalBoard

Michal Simek (4):
      arm64: zynqmp: dts: Fix file descriptions to match actual filename
      arm64: zynqmp: Disable DP for Kria SOM
      arm64: zynqmp: dts: Drop incorrect #phy-cells from eth phy on KD240-revA
      ARM: zynq: zc706: Reset board on watchdog timeout

Pufan Jin (5):
      dt-bindings: vendor-prefixes: Add ALINX vendor prefix
      dt-bindings: soc: xilinx: Add ALINX EdgeBoard FZ3A
      arm64: zynqmp: Add ALINX EdgeBoard FZ3A
      dt-bindings: soc: xilinx: Add ALINX AX7Z020B board
      ARM: dts: zynq: Add ALINX AX7Z020B development board

Radhey Shyam Pandey (1):
      arm64: dts: versal-net: disable GIC ITS by default

Sandeep Reddy Ghanapuram (1):
      arm64: versal: dts: Add PCIe reset IDs

Steffen Trumtrar (1):
      arm64: dts: xilinx: drop unused #phy-cells from the DP83867 nodes

 Documentation/devicetree/bindings/soc/xilinx/xilinx.yaml   |  11 +
 Documentation/devicetree/bindings/vendor-prefixes.yaml     |   2 +
 arch/arm/boot/dts/xilinx/Makefile                          |   1 +
 arch/arm/boot/dts/xilinx/zynq-alinx-ac7z020.dtsi           |  71 ++++
 arch/arm/boot/dts/xilinx/zynq-alinx-ax7z020b.dts           | 146 ++++++++
 arch/arm/boot/dts/xilinx/zynq-parallella.dts               |  33 ++
 arch/arm/boot/dts/xilinx/zynq-zc706.dts                    |   4 +
 arch/arm64/boot/dts/xilinx/Makefile                        |   2 +
 arch/arm64/boot/dts/xilinx/versal-net.dtsi                 |  61 ++--
 arch/arm64/boot/dts/xilinx/xlnx-versal-resets.h            |   2 +
 arch/arm64/boot/dts/xilinx/zynqmp-alinx-edgeboard-fz3a.dts | 360
++++++++++++++++++++
 arch/arm64/boot/dts/xilinx/zynqmp-clk-ccf.dtsi             |  13 +
 arch/arm64/boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso       |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revA.dtso       |   2 -
 arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revB.dtso       |   2 -
 arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso       |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso       |   3 +-
 arch/arm64/boot/dts/xilinx/zynqmp-sm-k26-revA.dts          |   4 -
 arch/arm64/boot/dts/xilinx/zynqmp-vhip6-evalboard.dts      | 300
++++++++++++++++
 arch/arm64/boot/dts/xilinx/zynqmp-zcu102-revA.dts          |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp-zcu102-revB.dts          |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp-zcu104-revA.dts          |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp-zcu104-revC.dts          |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp-zcu106-revA.dts          |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp-zcu111-revA.dts          |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp.dtsi                     |   1 -
 26 files changed, 977 insertions(+), 49 deletions(-)
 create mode 100644 arch/arm/boot/dts/xilinx/zynq-alinx-ac7z020.dtsi
 create mode 100644 arch/arm/boot/dts/xilinx/zynq-alinx-ax7z020b.dts
 create mode 100644 arch/arm64/boot/dts/xilinx/zynqmp-alinx-edgeboard-fz3a.dts
 create mode 100644 arch/arm64/boot/dts/xilinx/zynqmp-vhip6-evalboard.dts


-- 
Michal Simek, Ing. (M.Eng), OpenPGP -> KeyID: FE3D1F91
w: www.monstr.eu p: +42-0-721842854
Maintainer of Linux kernel - Xilinx Microblaze
Maintainer of Linux kernel - Xilinx Zynq ARM and ZynqMP ARM64 SoCs
U-Boot custodian - Xilinx Microblaze/Zynq/ZynqMP/Versal SoCs

