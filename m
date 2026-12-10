Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CAC606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FG2s9ooe;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=PyZMo/No
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=omaMVQINuh3MvWAqXJ7J3ZkMqcJbxC5Q7+rJcRw+II0=; b=FG2s9ooen0Fpux
	8P/YmYNbbsCgU9PWbEmrfqYdupMWzJYltzJTHN7q9FrMdRDDGMHVs6O/reYMQrr7kapCDN+9x7TqM
	pFsz7DuU02/nnpwEJtps5G40qeL63fRUdViwHiDjMgQfVwIDGJ6p8V3B4ieVhDaP3S8yhFl/sBZDO
	wSJWSusIIUTwsDYiedF/GX2wt8YmLA+yHL+L0C4+KJdQe12aZ1kGUJcfqBz8IXtr31UKN2thq+7sj
	YDPAnr9qXScBp4GDNhCfLI68nh50E5QtYzdMmlXsk2rdx0lcXG1etwAry2auhry2UkEbntf9MvQdM
	7aQr1QWtqaC368W36RMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeW9-0000000FIfN-24WF;
	Thu, 10 Dec 2026 13:49:05 +0000
Received: from mail.fris.de ([116.203.77.234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeVz-0000000FIWM-1Bo3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:48:56 +0000
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796910525;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=omaMVQINuh3MvWAqXJ7J3ZkMqcJbxC5Q7+rJcRw+II0=;
	b=PyZMo/No2wnOFp1inqm2OmRk+SoGwY+X6syQklAeIMp3+S0W500ZIyyWw36qSsp/Hz+GM6
	CyREcfNA30rV4Zs3jptAXFMU8DtulbV6o8ki8RHI9Jf1/6H5rQvLax+HD4qJrUG3AytXdg
	Et3KgVb1gQbvAYPIlgdVsk7HBnIm3d9lEo5kzYuSgmTHsJpBVUWPE7X8zAL8Xids6e/Ffv
	2kknUdhluldAVjx3V6hA3aUuAYw5tr49V3NVprJOE0VuPvSkXGCAjtc1tuLkBZxXMFr9sV
	rCofx33/K2UEDdDfXBpffSCZ/DnHlrvzPlq/gpqwriToTjUJSzd7rY/usQjYXg==
Date: Thu, 10 Dec 2026 14:48:00 +0100
Subject: [PATCH 5/5] arm64: dts: imx8mp-kontron: Run eMMC at 200 MHz in
 HS400 mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v1-5-48b145dd6975@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1163;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=6U5IqOoS88hH86b7CND3/Lzxg0FLfnXJRzHsEdcO0vQ=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtq7c6tCa++y3/8vT+1RJw5f6/osnclx8TFpx1dyiFXv
 khU7Y1MRykLgxgXg6yYIosUv8VrW7NYH/lj1VEwc1iZQIYwcHEKwEReX2X472wne37iNTfH7gCH
 F1+O3RDNzFmV9eRj1YkVcbl/rn/d0c7wz5JJptr64gXWR1Wnt07TZzvRffFuuEz35QOhHswa3uw
 cLAA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_054855_475517_D6F91D2E 
X-CRM114-Status: UNSURE (   9.78  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frieder Schrempf <frieder.schrempf@kontron.de>

The USDHC1 root clock is left at its default of 200 MHz. In HS400
(DDR) mode the driver divides it by two, so the eMMC bus only runs at
100 MHz instead of 200 MHz.

Assign 400 MHz to the USDHC1 root clock for the OSM-S module to get
the full HS400 bus clock.

On the OSM-S i.MX8MP this raises the O_DIRECT read throughput with
4M block size from 159 MB/s to 260 MB/s.

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi
index ea69c639b30b8..20aac81467557 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi
@@ -392,6 +392,8 @@ &usb3_1 { /* OSM-S USB_B */
 };
 
 &usdhc1 { /* eMMC */
+	assigned-clocks = <&clk IMX8MP_CLK_USDHC1>;
+	assigned-clock-rates = <400000000>;
 	pinctrl-names = "default", "state_100mhz", "state_200mhz";
 	pinctrl-0 = <&pinctrl_usdhc1>;
 	pinctrl-1 = <&pinctrl_usdhc1_100mhz>;

-- 
2.56.1


