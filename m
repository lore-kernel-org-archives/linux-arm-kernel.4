Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BD6606A320
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 04:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qCRLBnWg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMftkDR2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P0XRYMR/5sx6CVNpATpUCg3Bl9tKsbqzza00+MdVeB4=; b=qCRLBnWgXE+YKTuTeVODpCHh5y
	AxUs+YU50HwTzOhPgzjPZM1/dk/wQvdaE3OJb5r4YWfHPCN8ARJD+h9oUzaWChmP20as7zVQrWHmT
	SZee/HiT0ZtTI6s+FnBtQQPFZnn1WW44cbIOFGvSHLxF0OxqA78Epj2wHmkl5o2FfYEOOzfi3EH6t
	WaD2S2HjPODAZvtddjqcKQAAoKDf7dzgZ/7tTepk14XLIb+0T77LI6VfjZBPvcTMVbxStWoU+snvP
	vNtoPm4dQZ9pRE4Qd6CDsFXc4coAq8I5uVztb2JLkaFbzgAGRCisnKAfda2pRgP/ZcbOyTUxo29aO
	k/kwy6Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJpd-0000000H0qe-0fWJ;
	Sat, 26 Dec 2026 04:56:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJpS-0000000H0g3-3uif;
	Sat, 26 Dec 2026 04:56:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1A35042280;
	Sat, 26 Dec 2026 04:56:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798260986;
	b=rK2f23w4O0VCaKYYjdYDk2aKppjpzLs8PH7y4rT3BJasSIrcBUacwe7U8biicVW8ZIGW
	 Kl6ny1Q2qRjfY3Dx8y4DG5kohz7RZ0yCuRRIRJTt4w1d3oxz3uWKrvpJ6bk+v1ihf6lnR
	 n2ZanhhYzZychMwgdidN83YowCXEWgOPT3MdZYRt0+hSxaG3NO7yCBup+/rGJM94dBQoU
	 QNClOiBXOSNJDNSLmSQX6cZ4Gu+M2cMq5l6MGEKxYDD07SUFwRaa02MRkChtIsyV4x/2R
	 SkmFX2U39jWC7A9HdQlcnvV7a2nNzXcwbVZrMOgkWn0Lib15cp9woKb3PH0k/POjMug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798260986;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=P0XRYMR/5sx6CVNpATpUCg3Bl9tKsbqzza00+MdVeB4=;
	b=MDZDatW27VBKHAJK8Z/a0vbfYuQTphqOKJbR7u5I9LOk9vaB5+IGxsTjHqhPqqEK3ULA
	 iisahLo41IEhW8e5XeSNoMOnKvNrLr+MlWTcmElpshHvPOcAhPETffu8dq08kJOhB6RdZ
	 uW1Xp/IWMkCclJl94DdpiF25qLWOc0M+P/kS81guN2DNOq2r4a9MRtSaSMgszXf0IT3hj
	 6HhVoyZx/CbEb0rR5xzlkeQVlxJ4a1X1cPLQ6A2u16qkAHsco3jDUYSbxVAKdgtEVcoPe
	 JTe5rgNqRkk1vqMQLqoTVxaFQJHz+nY+6dVl6ltpuO/16Utq1trA/Wvf0tk4wAJ7Skg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7947F1F000DB;
	Sat, 26 Dec 2026 04:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260985;
	bh=P0XRYMR/5sx6CVNpATpUCg3Bl9tKsbqzza00+MdVeB4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OMftkDR24z3IEkzVSl4ydkDnLIFTWvdkWGqSqHNPrf7wK/K8XOmBkl6TAFNQlF4Ai
	 zQzQRJkrECoGXb3JXCYiReVa4g2e3rtDFpZUPOoCeX8h5G4o3OiY8PMUKfGqr23OOU
	 OVzFZvmzF+enBUrRsZg5YJFfNfjZvCy2C8fp6UwzKodxG86D5UTaH8BEunRcM8V7EP
	 7MNv6ms8bcTMTZ7NADWhxl5giCwwBN1tbKn5Qw2GaRVmq0x5PnubXxpgHcq1VdSE/b
	 j7EUxzdGmCfW0I3ozgMTZd4tg08mwFPaC3+Ps6o6g44aG7ssctcGkRY0ftQO8k6o7F
	 XfMBYHPj+jLuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05E9657B46;
	Sat, 26 Dec 2026 04:56:25 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Sat, 26 Dec 2026 12:56:24 +0800
Subject: [PATCH v3 2/2] arm64: dts: rockchip: Add PMU0 GRF and reboot-mode
 for RK3588
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-b4-rk3588-reboot-mode-v3-2-30ad3125cc6f@vip.qq.com>
References: <20261226-b4-rk3588-reboot-mode-v3-0-30ad3125cc6f@vip.qq.com>
In-Reply-To: <20261226-b4-rk3588-reboot-mode-v3-0-30ad3125cc6f@vip.qq.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798260983; l=1748;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=Fp/Jh7C2eykZ6Y4NXOwteocoBu8/DLm+1P5YfRn5o9s=;
 b=tzyvrAbLABtqy3N+WlYZ6658x6tARqpQxLa3s4w4n9rD9bnwjpwjmqv387bCiEBuCxeCncNjX
 mCnBZ1nNRQyDcQt9qJRricr6bi3H6hlE6L6iPH4s7DfzaWx6rwUvat/
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: Pnut@vip.qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruiqi Liu <Pnut@vip.qq.com>

Add the RK3588 PMU0 GRF syscon (0xfd588000, size 0x2000) and its
syscon-reboot-mode child at offset 0x80 (PMU0_GRF_OS_REG0) in
rk3588-base.dtsi.

The 0xfd588080 scratch register is fixed in RK3588/RK3588S silicon and
shared across RK3588 boards in upstream U-Boot
(CONFIG_ROCKCHIP_BOOT_MODE_REG=0xfd588080).  Placing reboot-mode in the
SoC base dtsi follows existing Rockchip SoCs such as px30 and rk3308.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index aa69fd379..30f8bceb6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -11,6 +11,7 @@
 #include <dt-bindings/reset/rockchip,rk3588-cru.h>
 #include <dt-bindings/phy/phy.h>
 #include <dt-bindings/ata/ahci.h>
+#include <dt-bindings/soc/rockchip,boot-mode.h>
 #include <dt-bindings/thermal/thermal.h>
 
 / {
@@ -574,6 +575,21 @@ mmu600_php: iommu@fcb00000 {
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
+		};
+	};
+
 	pmu1grf: syscon@fd58a000 {
 		compatible = "rockchip,rk3588-pmugrf", "syscon", "simple-mfd";
 		reg = <0x0 0xfd58a000 0x0 0x10000>;

-- 
Git-157)



