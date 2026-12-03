Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55193606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PQOXjhX9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=L7pEitqe;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=S24dm2rl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=E9Js93Qc5K2EGefpcFi0EgKMg8A2ZMYsR4YaNnejUwo=; b=PQOXjhX9yTEOAm38VY7xUo01Ol
	bL3LGTUlh+ysWgtoad2MDpul+L9T0BFhiFgwlZ8MZvYq7HVvUBCOcdKhPKKSS1hNhtrybsGNY5JOF
	F17svxdnh8R2eKy9DtdIpZDPi7PXWRfbMnkYb4P+v4kNMDRR1QJ7cS7a4px2ZVTOjw2PPq5GzXngO
	8mDuUMQjt6lo4pKE8L4QzNdMK5Twn4Ig/2DoEJDMBDuparvTvbGTakLNF9Tcc9+7Wy/RcjUtUHFAz
	rjt+K2664aWQw81PCgdnn1IezS92NTObI9RY0npDhN52UQ1xDNNnNeRcOQOxMfzPifdjG8XQRDzDC
	/xIBwVzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6SR-0000000Eezh-2kBm;
	Thu, 03 Dec 2026 13:02:43 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6SQ-0000000Eez2-29f6
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 03 Dec 2026 13:02:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=E9Js93Qc5K2EGefpcFi0EgKMg8A2ZMYsR4YaNnejUwo=; b=L7pEitqep8Nug3bnhhF85kkqh5
	3THdH765OxPl43ckCsYw3lAkriN9t6MzKpIQ03DPxtvIUdW1LM5c8Md+AT/U6jzg/Y9T/O9kkIYDn
	K2WNMY2KZuMwdQNnueTOPvJRXLuWM7rHOSuFdeWjU+N+NycCTetCOKB6gRB1Tl8jlbplG4W+XtfD1
	Mryyv0M/iS98L+Qe0stNzpg4c0kwYygXQSWtvUcaFaV6uG69RfRqQxErOFKZh9Tc1eFobQG13hHMy
	S9mppmVbNemq2d+QK+bg8HP/0neLhjSTy/v2/aLTMjTQ2pGzvoQUyOgt1mTgVaqZVRgf3jgAD9VlD
	urTz+Xjw==;
Received: from cp2.siel.si ([46.19.12.180])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6SF-0000000DI04-1WRa
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:02:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=E9Js93Qc5K2EGefpcFi0EgKMg8A2ZMYsR4YaNnejUwo=; b=S24dm2rlkhEoGkBq+1FyP4kF4A
	XIIyykcvO/BCWYEyitmjwoIediRtVe0N3JK4gq45k4/kjj9euYQIqDgDktVThjVYJWAucfg/xKZQ/
	MsCmZ9fgfEWCjM+TiGcPDAsHBf8yF/3OEGJfb95/6R/m2wUxS3nx78wWGDpUy2bI/VHbxX7soX31S
	EOI7lO/ZCzhqvaKFMz9e47dG92qIDkF6+jTt6Gy/aS5WabtfHOHX+HhUX8fg73Y4LZrJBc46XAtCj
	uGcAV9f+7dZzKiG7cI2ydxVtbTjOD/52nvlAP8r384U6H0xBx/xrfRNBY038f1W503ySIuV62heJs
	NWwNt4cg==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:51180 helo=and-HP-Z4..)
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <andrej.picej@norik.com>)
	id 1xZ6Qp-0000000BNgk-10vU;
	Thu, 03 Dec 2026 14:01:02 +0100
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
Subject: [PATCH] arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN powered in suspend
Date: Thu,  3 Dec 2026 14:00:49 +0100
Message-Id: <20261203130049.2041041-1-andrej.picej@norik.com>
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
X-CRM114-CacheID: sfid-20261203_130239_036297_8D5A46B9 
X-CRM114-Status: UNSURE (   5.37  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without cap-power-off-card, brcmfmac keeps the WLAN card powered during
suspend and requests MMC_PM_KEEP_POWER. usdhc1 does not advertise it, so
mmc_sdio_suspend() warns and the card stops responding (-110).

Add keep-power-in-suspend to usdhc1.

Signed-off-by: Andrej Picej <andrej.picej@norik.com>
---
 arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
index 6043e7d16306..e3e99485fae3 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
@@ -304,6 +304,7 @@ &usdhc1 {
 	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
 	assigned-clock-rates = <200000000>;
 	bus-width = <4>;
+	keep-power-in-suspend;
 	mmc-pwrseq = <&usdhc1_pwrseq>;
 	non-removable;
 	no-1-8-v;
-- 
2.34.1


