Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230A0606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 12:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZUbJDMDZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=CTeWd48u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=d6Rhtw/S6ea/xRx3zJ/1+HhUf2RH/MfsH6hDmpDoBO8=; b=ZUbJDMDZ4tGZRrUpTagvIXIlb7
	sDDNU/CyUlY2lXeAS1ypvPDNhzThsju4OGhnfDBqyzhxzWTgE8s8RSgaxL6P3yoyP6/MhNViLDLv9
	Wv50+jiihwtuU2vNv0RGA8qUkrbOlJn1ht192amMCVRUf/EbVU5IjguZap4hUqsEF12mHmpp2xhcq
	+2yxst2sm5HZ18Sl888U3dpkNFkeiV/sfKJt1soeG2yf8STeBYQTJ9tG2hYWzju3EhyWJL9jESPd5
	9cw/D+22ULm8YrD+ntPHrJTaYhb3hsNIApVz6fqGaCy9u2nXlUW4MFzLvZMb9ejrslCOCya4cEMjM
	345Eb5sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauPy-00000008yMa-0WoP;
	Tue, 08 Dec 2026 12:35:38 +0000
Received: from cp2.siel.si ([46.19.12.180])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauPu-00000008yMA-23Hn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 12:35:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=d6Rhtw/S6ea/xRx3zJ/1+HhUf2RH/MfsH6hDmpDoBO8=; b=CTeWd48unuwigeuh7I8YLfi8vM
	LF+7X2ymQxVIiSXVQGfMieiqPyVNsMOe4ZCpoKPNJVdmfokaGw2fCnaNAunIuMkEZjI+PD3yO6XHi
	qeRZbWdugJ9f6TgA0GEM8FCD51L0FAUpa7hJndyEa/2eaZvzqJ89JUsM3hbwbtwnan6nOg9WutALJ
	iI6CG3h4FWk46s6gdWhpl+6nidOOLGm87wJRRsseKzAMopVwv5d2LpI+MOTlczGYnTuq8VIba2VR/
	t086J8FgUvUJ+SPuC4vXiP06srknj3HVd4dea3Ja665zNRQqjOmqdiHYuA99obybmUKYGmSonnWLX
	2mkoNJ9Q==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:46796 helo=and-HP-Z4..)
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xauPs-0000000H8YP-3x3F;
	Tue, 08 Dec 2026 13:35:30 +0100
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
Subject: [PATCH v2] arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN powered in suspend
Date: Tue,  8 Dec 2026 13:35:14 +0100
Message-Id: <20261208123514.1960035-1-andrej.picej@norik.com>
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
X-CRM114-CacheID: sfid-20261208_043535_018923_B7206EDA 
X-CRM114-Status: UNSURE (   5.41  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without cap-power-off-card, brcmfmac keeps the WLAN card powered during
suspend and requests MMC_PM_KEEP_POWER. usdhc1 does not advertise it, so
mmc_sdio_suspend() warns and the card stops responding (-110).

Add keep-power-in-suspend to usdhc1. As the card stays powered, also keep
NVCC_SD1, the I/O supply of the usdhc1 pins and WL_REG_ON, on in suspend.

Signed-off-by: Andrej Picej <andrej.picej@norik.com>
---
Changes in v2:
- Also keep NVCC_SD1 (reg_nvcc_sd1) on in suspend, it supplies the usdhc1
  pins and WL_REG_ON of the powered card (Sashiko review)
- Link to v1: https://lore.kernel.org/all/20261203130049.2041041-1-andrej.picej@norik.com/
---

 .../boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts      | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
index 6043e7d16306..c010585862a7 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
@@ -218,6 +218,13 @@ &pcie_phy {
 	status = "okay";
 };
 
+&reg_nvcc_sd1 {
+	regulator-state-mem {
+		/delete-property/ regulator-off-in-suspend;
+		regulator-on-in-suspend;
+	};
+};
+
 /* RTC */
 &rv3028 {
 	interrupt-parent = <&gpio1>;
@@ -304,6 +311,7 @@ &usdhc1 {
 	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
 	assigned-clock-rates = <200000000>;
 	bus-width = <4>;
+	keep-power-in-suspend;
 	mmc-pwrseq = <&usdhc1_pwrseq>;
 	non-removable;
 	no-1-8-v;
-- 
2.34.1


