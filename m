Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7092606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 17:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vQtNM8AW;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=EotGRPsQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V6WOuBtZAN8Xqd84GYhqzNMLF76LL7LQ53RYpNQ1eAM=; b=vQtNM8AWOHYml2
	gsPzMA1XEzzT5QDo9XTuFR+3VD2f2psZCLwS/VoCm0EiuYAcFCxnT8LDPBwGEpX95UL+V9eW5UiIt
	pzjhDZHW9MxuFt9vXlWKYYQBgspjIz8fciND2PbrpAYegmaC/CXCIPCrxt8mxp57MWhSlSeRivLba
	gK1nkDZhccFomKQesgNDHYJMD+NILF7pxnUqMgcC9oxFzWlerchdT9tTKtvnEP8gNN9RWkV+NG9s4
	keWVhUiN49qWNv+83wjRLFpy60wG5LdITGyiI1ttxn5PoAYyjpMBf/2ixVBDYefAmS3on2Q5Ve/l8
	4VxLCvCnZfidxe0ne+xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ8c-0000000DvHa-1DZh;
	Wed, 23 Dec 2026 17:28:30 +0000
Received: from out162-62-58-211.mail.qq.com ([162.62.58.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ8F-0000000DuvA-31yf;
	Wed, 23 Dec 2026 17:28:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798046883;
	bh=V6WOuBtZAN8Xqd84GYhqzNMLF76LL7LQ53RYpNQ1eAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EotGRPsQ19Ot4vYblnFXZ8KdGdJmRnPNRO50bl2mvYW1xdbm/cV00vZdvC2kFJV/K
	 fVRAHRDw/GeCWsinm1CeRHc9opYtthqUMvLuYHcA3juBB+IS6dRIl4LO1R9GCmGA72
	 IalVTml+OC1xvkh2/sXIu6wSb7oUjgOplnqqjy6A=
Received: from localhost ([122.4.67.128])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 7011269A; Thu, 24 Dec 2026 01:28:01 +0800
X-QQ-mid: xmsmtpt1798046881twynqlqmw
Message-ID: <tencent_BE3BE1E6255C34B25CC4068FEC855B60F709@qq.com>
X-QQ-XMAILINFO: NSsGettRmsDmzMevVdrP4s7MURSGn4TuFOpQwsY/JD8CFTI/61namtm6XmaVrF
	 lAG4Ii6L84uTC2hEkLEEzZEQ3NvyQTNoBB/fauzU3ehev+/OLhcCT+xsy9GgmFSsF3JVPi2GjkZu
	 DVKUGu6q4OjpXh4/lsLGn7uC9LrIdoUNsu0nilN1Kf3UJ+Y1Q8pfxmfxKH8Zer2qEYPXPGgbCxRg
	 ztb4Ak2mXEiDUzFVp7tBNJiaPAgaES9cy2EBZomuX3ynbLNJcpQBrRRycpBf0j0ZSgHvPzEKIUNT
	 13GarxRCgl/5QGaBAw91O0WX92nSEEkFyQ96G/lULk6kbxPaXBMAX3Prteb0+EniDq91QYULDGEf
	 SWedUdeqH4ssVnHJXcnqN28X4Gp9D7GAr1/7/MmijKIPUnr7OT4lvbbVT0LP+NEgiSxLfmBffE+T
	 FR97alEJLWVrvqcHKWEf/2YXGeDsQRa8v/KnUsQ3pAakiPaGw8DJtwKsNijKxh+EHccjVFSA2/BD
	 6MPyYl4OnZl0QsEOzySX+T00wHTRnBbCnTwFYbJkKPHPscIkbzl1Xshk4qKZdNVwAmQJis1Kac7x
	 tL1JNiqpwBanqy2cbtxa7WH/8cHU1f/f4l2tGyph/wEq2aY8P2dnBCt8melzPoTNeUWVIWOHlWhR
	 EMAFcUA83PNWB3KgC85QQTHTbweHA0pK6fRADmJu8RcLRVaMokvfAhvccw6FSw7j81f73WAhd2ou
	 dW0b8ESOx0a5NjW8kKWXyFlN3vMEIwWVyHAPY5soudMzzOyuwfR2tr6/CyjUBJkdToJrFdBRspuT
	 G0QWlOhXzuNhaXlm4y91HQjTO1oeAoqZWiP9b/inDZZeKksFUR07MRf/E7tPbHB2S4j3Ka2XA1I/
	 socGqfWdySofGfuYKkgTFNjmtS/sPmFR39FC0/I3FKu8LMn9fAM5/DZqA0BWVTPoi9yt944xmOsD
	 AuwzDRgWM/bIePI9kJ65NGhnoIQWK151PnpyyFmyRSqsku2Jwg8yonp4HuJ+yS+kMclvYVZd5Amb
	 yxdGFDIw5WfBgmJwvQnbW/v4LRD7rhYuAI+0TL7F8fl0AK08CpUG4Sfy2/XxtnoOs30sYkRClucP
	 +AmeeDGzAb/W8wVEiQhkiMARLhzauxyGG6YdVGYmeMCA2RWXNgWkH6EG/8og6mZ80tIdHc
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ruiqi Liu <Pnut@vip.qq.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 2/2] arm64: dts: rockchip: add PMU0 GRF and reboot-mode for RK3588
Date: Thu, 24 Dec 2026 01:27:59 +0800
X-OQ-MSGID: <20261223172759.41482-2-Pnut@vip.qq.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223172759.41482-1-Pnut@vip.qq.com>
References: <20261223172759.41482-1-Pnut@vip.qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_092808_339306_1405DC89 
X-CRM114-Status: GOOD (  10.15  )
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

Describe the RK3588 PMU0 GRF syscon (0xfd588000, size 0x2000) and its
syscon-reboot-mode child at offset 0x80 (0xfd588080, PMU0_GRF_OS_REG0)
in rk3588-base.dtsi.

The 0xfd588080 register is fixed in RK3588/RK3588S silicon and used by
all RK3588 boards in upstream U-Boot
(CONFIG_ROCKCHIP_BOOT_MODE_REG=0xfd588080).  Placing reboot-mode in the
SoC base dtsi follows existing Rockchip SoCs (px30, rk3308, rk3328,
rk3368, rk3562).  Mode mappings follow px30.dtsi and rk3308.dtsi with
mode-ums added for BOOT_UMS (0x5242c30c).

Testing:
- Static checks: make ARCH=arm64 W=1 CHECK_DTBS=y and explicit
  dt-validate -m pass with 0 new warnings on
  rk3588-coolpi-cm5-genbook.dtb and rk3588-coolpi-cm5-evb.dtb.
- Hardware verification (Cool Pi CM5 GenBook RK3588, Armbian
  7.3.10-edge-rockchip64 with equivalent DT overlay + SPI NOR mainline
  U-Boot v2025.04):
  * syscon-reboot-mode bound cleanly to fd588000.syscon:reboot-mode.
  * "systemctl --reboot-argument=ums reboot" wrote BOOT_UMS (0x5242c30c)
    to 0xfd588080 and triggered U-Boot setup_boot_mode() UMS entry on
    both USB-C cable orientations (normal and reverse; reverse
    enumerated 0x2207:0x0010 62.5 GB eMMC on host in 24 s, with clean
    auto-return to Linux upon host eject; note stock U-Boot v2025.04
    requires CONFIG_USE_PREBOOT=y to execute preboot automatically).
- Scope note: Cool Pi CM5 EVB and full mainline DTB boot were validated
  statically only (physical test used equivalent overlay on 7.3.10).

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Hardware investigation (with human physical cable testing), patch
  drafting, and static dtbs_check/checkpatch validation: Antigravity
  CLI.
- Independent cross-vendor audit: completed via OpenAI Codex
  (gpt-6.3-astra, medium; static & privacy review PASS, 2026-12-23).

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index aa69fd3793fd..4d4b926a1701 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -11,6 +11,7 @@
 #include <dt-bindings/reset/rockchip,rk3588-cru.h>
 #include <dt-bindings/phy/phy.h>
 #include <dt-bindings/ata/ahci.h>
+#include <dt-bindings/soc/rockchip,boot-mode.h>
 #include <dt-bindings/thermal/thermal.h>
 
 / {
@@ -574,6 +575,22 @@ mmu600_php: iommu@fcb00000 {
 		status = "disabled";
 	};
 
+	pmu0_grf: syscon@fd588000 {
+		compatible = "rockchip,rk3588-pmu0-grf", "syscon", "simple-mfd";
+		reg = <0x0 0xfd588000 0x0 0x2000>;
+
+		reboot_mode: reboot-mode {
+			compatible = "syscon-reboot-mode";
+			offset = <0x80>;
+			mode-bootloader = <BOOT_BL_DOWNLOAD>;
+			mode-fastboot = <BOOT_FASTBOOT>;
+			mode-loader = <BOOT_BL_DOWNLOAD>;
+			mode-normal = <BOOT_NORMAL>;
+			mode-recovery = <BOOT_RECOVERY>;
+			mode-ums = <BOOT_UMS>;
+		};
+	};
+
 	pmu1grf: syscon@fd58a000 {
 		compatible = "rockchip,rk3588-pmugrf", "syscon", "simple-mfd";
 		reg = <0x0 0xfd58a000 0x0 0x10000>;

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.47.0


