Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AF8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 04:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t/W17SDZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzB+COG6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nsXr4g2o5oS/vIEopqsT/sGCPYcKYM22WdHGkJF/Ji4=; b=t/W17SDZCU967G1fsIuYlYivl0
	/DLPZVU11kKo4r+6IHuLTqEnf6amy7lTJVWiUC+08kAOXFEMpsJCXNDmuxsAP2+Aka0EfVSIvBY62
	g00Sl9Zj5FSoOT9cjtKFjjuG3m0ImKS1P03jKpmG1D0fz8u251VNWat8Vd4jh+SA12+8pyz/I6sig
	IDqvMVWW5WSed4AqtUEYsR7d2/mEufNdBzcNFbzVeS5bWbcGpr3i8rlQrnvxLrckaf0t+lC3Bik8S
	vw5tOZBIYgyR6wWVj4fkSHes2vAPKxhKQarbWcbJRDpJkZZWbcBQq+dJftRCfeaKYBd6pC1YuQwOK
	ylto4B6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQJN-00000004b1F-3Khg;
	Mon, 07 Dec 2026 04:26:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQJM-00000004b0u-2Uwn;
	Mon, 07 Dec 2026 04:26:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A23706004E;
	Mon,  7 Dec 2026 04:26:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796617607;
	b=WshrUg0viwV6/GaY3c28h+/zg6RZWnOviGgmhGDN67Ro6IjBO89rCYbrwU3h3FVTlg49
	 MS3yctCx/csAhkUZtHLRdBxcbo/6xvScxTyliIzw01LzyJfc2vciFXZZ7WMqWNLzeuDlM
	 QGPKtfLcJICqx7PXdb/ZyxyBjK3u+V1Zc78lt6LvULW4TNeo4uLmXSYGzv7g10MuTyG7R
	 qHdUUjV9B9kknmLjFB45TsRRbQ4V2WezulUd6PPjWeSnikJqFgbrKhuvQDO4nW1gJQ8N/
	 1kblF69MtwUQJyPtoK/V79eu8+NlZbSexBjNiRlkBjh7ZxDe21KITyseY6L0PxlRn0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796617607;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=nsXr4g2o5oS/vIEopqsT/sGCPYcKYM22WdHGkJF/Ji4=;
	b=kzGAw8jDSt6h5ifqEJMTgtMXO6PCrghYpoLegfWIsv4f1wmh493hW2rj+9KCsdlw5lwA
	 53XgauY25FAGkRO1yy62m38HqKAdEv8KySK/SfBfQEl0MO5Dkh70b8AjkcHTBBc7Uvx2/
	 C3t4aAiuJRp7hCLvAgXTpRl5afIJ1r+X/+dL0A6v1fmC+qoaid7jYEPy3ytanDOracDHT
	 LcFgkXSfr+JdVsGAybYQfxOy9V442fgLCsZZp5ONeshLAfM6C7oq39c+XY1X2LhWYhipw
	 pXLVv1Gq+kZqGduCih06W3dB6oFTLoJaT30oSCCVyZFR+xKpC+QySlKE56+SknNTipg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA1091F00A07;
	Mon,  7 Dec 2026 04:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617607;
	bh=nsXr4g2o5oS/vIEopqsT/sGCPYcKYM22WdHGkJF/Ji4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PzB+COG6+x1Sz7R4Tv77k3fAtuQHslKmQo6Wbl2B/1weV8jNGQb8bDzqpdDE2axsX
	 50ROrV/7wBnosfvBOIM5yeTTJ4lmo8mqNwE30tMfAtGslvVSLXVohA7xSa/ue8hSwH
	 b7B2aWktWkNPB2zS+7MZkgCthQ28e/vEKqIYX5FaHVl3frB8bZtsCJveHVQo2rOmNL
	 tUnsO2U28uLs+AsXpjl73Vq2O3NFZAU0JfLWMM4bDX4rBpTGwesty6U4KsVKYzNgSN
	 y6OVTQGDOt8qrIJ+ahjYyavn0qA+Moh9/1Je03e2jKvxmdksIwUy/NuEyEhpQ3BNFW
	 lNHJcdBZWkEDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E39050AD9;
	Mon,  7 Dec 2026 04:26:46 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 07 Dec 2026 04:26:45 +0000
Subject: [PATCH] arm64: dts: rockchip: Describe the Ethernet PHY on ROCK64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-b4-rock64-gmac-phy-v1-1-cabf0c1852e1@iav.lv>
X-B4-Tracking: v=1; b=H4sIAIQ1FmsC/x3MQQqAIBBA0avErBsoC62uEi3MxhwiDYUoorsnL
 d/i/wcSRaYEQ/FApJMTB59RlwUYp/1KyEs2iErIWlQK5xZjMJtscd21wcPdqPulsbYTUnYKcnh
 Esnz903F63w8WYFh1ZAAAAA==
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1957; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=ijE5GBzmPuh5zvKuhO7xF+yK8D2ze6awflx4jD1BG2c=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNlipq3bwo24NvQfjd7qP9P/5tlfLc1HFpzfbqTz6tgfC
 Yk5wlNvdZSyMIhxMciKKbJMOKRxK2PJ1b/+HuYPYOawMoEMYeDiFICJpK9i+O/ksO2ZlO7/6KNm
 h1LF46/K/AuOad/owvE+Q1o/Ni19636Gf0o5O1WlXZUyOtzZVn2tkzzqqtJRukr5StXHFxrdQYu
 UOQA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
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
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

The ROCK64 GMAC node has no mdio subnode and no phy-handle, so stmmac
scans the whole MDIO bus. The RTL8211F answers at address 1 and at the
Realtek broadcast address 0, so two phy_devices are created for one
chip, and the netdev attaches to the one at address 0.

On system suspend mdio_bus_phy_suspend() leaves the attached PHY to the
MAC (mac_managed_pm) but suspends the unattached one, which writes
BMCR_PDOWN into the same chip. With s2idle and a MAC Wake-on-LAN magic
packet, none of 6 cycles woke on the packet; after an RTC alarm woke
the board, the link came up but passed no traffic.

Describe the PHY at address 1 and point phy-handle at it, so only one
phy_device is created. With that, 20 of 20 s2idle cycles woke on a
magic packet sent 15 s into sleep.

Fixes: 955bebde057e ("arm64: dts: rockchip: add rk3328-rock64 board")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 arch/arm64/boot/dts/rockchip/rk3328-rock64.dts | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3328-rock64.dts b/arch/arm64/boot/dts/rockchip/rk3328-rock64.dts
index 592fd8ca21df..7742d53dc1b5 100644
--- a/arch/arm64/boot/dts/rockchip/rk3328-rock64.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3328-rock64.dts
@@ -142,6 +142,7 @@ &gmac2io {
 	clock_in_out = "input";
 	phy-supply = <&vcc_io>;
 	phy-mode = "rgmii";
+	phy-handle = <&rgmii_phy>;
 	pinctrl-names = "default";
 	pinctrl-0 = <&rgmiim1_pins>;
 	snps,reset-gpio = <&gpio1 RK_PC2 GPIO_ACTIVE_LOW>;
@@ -150,6 +151,16 @@ &gmac2io {
 	tx_delay = <0x24>;
 	rx_delay = <0x18>;
 	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		rgmii_phy: ethernet-phy@1 {
+			reg = <1>;
+		};
+	};
 };
 
 &gpu {

---
base-commit: ef6427a0fcc86af4f434bc92b9d01fdc5c094e5c
change-id: 20261207-b4-rock64-gmac-phy-a9d3ff826687

Best regards,
-- 
Igor Velkov <iav@iav.lv>



