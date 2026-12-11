Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EBE606A689
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 06:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=km7w+SxE;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=FXy0eHXm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aR9lg0zdlytMNRoqR1jae+vu0Ubzy5fEq8GcUfOtD20=; b=km7w+SxEty2glZ7XZC8InSDINE
	ZeV8C/0mOh0gK17lqmpaou/bwu7rzA6NxniUyuHRk/MXwDlZtNTShqefbXV2FAThU9HKojPMMLch8
	l90NBBRPxrLXQ7lKGBo/PvHVINOWB2vNsJda8fBgFF0xvX6a16y5bsJeYbvM+/EpQ+1En4TJS1TlI
	TGH8ioyFLlWXeSZUFi0wKe96nXqp27eB1QqIEs6Vvqu8NAhRP2gKgWegRZvzi4HcVrnTf4wFEb2TC
	+JKlJNVoR8LL/kZbSYgMesfOMy3e6rqjiDW1Lyod/QTCe6DARM3bGWW/Gz9B9cdgbvpoYITpp/uJr
	VvNHTndw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtpX-0000000HNsl-0hty;
	Fri, 11 Dec 2026 06:10:07 +0000
Received: from cp2.siel.si ([46.19.12.180])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtpM-0000000HNQY-24o1
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 06:09:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=aR9lg0zdlytMNRoqR1jae+vu0Ubzy5fEq8GcUfOtD20=; b=FXy0eHXmudZg4LsFqYM7YUatc/
	XHioCjzbaWf2N9MO+VApOvxPpAUuYwFtb/7uxrEMJhVM2uyl+W/750gR9DdaccvZJY6Py1BnXJsyC
	78yBSFnJV0ry+aXEOyeLLZI0bwHi9WjEfyBpcBF6VqUygpPVIdnV2Mrgr+aVNxiaNGC986Iv7tigi
	AnBEU5HResMEoT1g5iJJz3lj2sBr229KoiG5ukZcAWtbKq/JBuhYa23sbxbk9pc1aOA/8KTIBrSFP
	eOlXcnfrDOmkBtsQFKBCuxH0WP5qrp7yAOuMCBRTVjwGDkbRQR+exyMNpaI6Lk+8OR1tqbjZMSXkN
	ryFxa/LQ==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:38256 helo=and-HP-Z4..)
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xbtob-00000002eih-2Z03;
	Fri, 11 Dec 2026 07:09:09 +0100
From: Andrej Picej <andrej.picej@norik.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>,
	Teresa Remmet <t.remmet@phytec.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	upstream@lists.phytec.de,
	Andrej Picej <andrej.picej@norik.com>
Subject: [PATCH v3] arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN powered in suspend
Date: Fri, 11 Dec 2026 07:08:57 +0100
Message-Id: <20261211060857.3998466-1-andrej.picej@norik.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_220956_707093_6EFD6C19 
X-CRM114-Status: UNSURE (   6.42  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without cap-power-off-card, brcmfmac keeps the WLAN card powered during
suspend and requests MMC_PM_KEEP_POWER. usdhc1 does not advertise it, so
mmc_sdio_suspend() warns and the card stops responding (-110).

Add keep-power-in-suspend to usdhc1. As the card stays powered, also keep
NVCC_SD1, the I/O supply of the usdhc1 pins and WL_REG_ON, on at 3.3 V in
suspend.

Signed-off-by: Andrej Picej <andrej.picej@norik.com>
---
Changes in v3:
- Set the NVCC_SD1 suspend voltage to 3.3 V, so that LDO1_STBY_VOLT is
  programmed and does not depend on the PMIC OTP default (Sashiko review)
- Link to v2: https://lore.kernel.org/all/20261208123514.1960035-1-andrej.picej@norik.com/

Changes in v2:
- Also keep NVCC_SD1 (reg_nvcc_sd1) on in suspend, it supplies the usdhc1
  pins and WL_REG_ON of the powered card (Sashiko review)
- Link to v1: https://lore.kernel.org/all/20261203130049.2041041-1-andrej.picej@norik.com/
---

 .../boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts   | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
index 6043e7d16306..efbe7a309616 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
@@ -218,6 +218,15 @@ &pcie_phy {
 	status = "okay";
 };
 
+&reg_nvcc_sd1 {
+	regulator-state-mem {
+		/delete-property/ regulator-off-in-suspend;
+		regulator-on-in-suspend;
+		regulator-suspend-max-microvolt = <3300000>;
+		regulator-suspend-min-microvolt = <3300000>;
+	};
+};
+
 /* RTC */
 &rv3028 {
 	interrupt-parent = <&gpio1>;
@@ -304,6 +313,7 @@ &usdhc1 {
 	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
 	assigned-clock-rates = <200000000>;
 	bus-width = <4>;
+	keep-power-in-suspend;
 	mmc-pwrseq = <&usdhc1_pwrseq>;
 	non-removable;
 	no-1-8-v;
-- 
2.34.1


