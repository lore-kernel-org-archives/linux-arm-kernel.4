Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE902606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lk7ToGav;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=s+YvKGrq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gpp1Ptu7Ai5Af/alY9g3XT5N9eOyIdCxN5G4kPobj3Y=; b=lk7ToGavDfcnAI
	F2Oe+bl21leMucKcz4CWnp9LKUSzDt3XZi1l/ZWxTFNyA5skDkWEXGaAD3L0/LCb4+7j2Acs59157
	riGRxufeSFyc3Ysb8Peh0JACtRuyulrZyPio2Gb9FHhSH7RobkeJvxNeKkkX8gNjZzcBl478quDkv
	/EaS67hSylvygH30hpnm3yZm4p4lhLZJSNO/HL3DCvJlXMz70Sy/upnGYy9gvqIrm3aXyuANfGBXY
	HmW51SnPkT2it70/XmaJaE4ABvDMjUllIelWaOf8NO2JKrUchV56Uc04Fbo4Xh9lf8iOloZGX9+Y8
	B/436CgwIq+jcq24W5mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeVz-0000000FIXJ-0lr2;
	Thu, 10 Dec 2026 13:48:55 +0000
Received: from mail.fris.de ([116.203.77.234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeVu-0000000FIRv-0Toz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:48:53 +0000
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796910524;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gpp1Ptu7Ai5Af/alY9g3XT5N9eOyIdCxN5G4kPobj3Y=;
	b=s+YvKGrq3WIORg8+30wj1nlm1KrcOjMW/qiMwZjghKBz/iRfN+ibIzzLoV1ou3Vm9jV0W9
	EU+1JtfALUVZcov6TTVadzMZkOnZjd63lYV8t2+b5IJ66EUjAQCBS7xmo6QR7Bz9eRRmID
	PIObohtwP2M5P41dnyryoWAqy/3ZP1woZNW4fNMOxorPtV0261+GG8CbO/lQJQpjr8Owut
	VpnYSxGdUyM7ZmyJewvrMyPvGZjLem2uXmF/fgLG/IAWdJxue1kmNa+4HREUJ82S/Vl5Gu
	JgxY25YC4ZJkzTOcfOzhKj3STxkEb2csdBbZ+3q6nPKgDs1EGNsVY1qtWdeVcg==
Date: Thu, 10 Dec 2026 14:47:59 +0100
Subject: [PATCH 4/5] arm64: dts: imx8mm-kontron: Run eMMC at 200 MHz in
 HS400 mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v1-4-48b145dd6975@kontron.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1804;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=UZlt5G5i+M1mVLaSaXiK3z3UitzMtzExTHTbziwgND0=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtq7c7sE++KDqVb5U95nsN1duG1ud5HpqaH5e/R19ucp
 58pYrO1o5SFQYyLQVZMkUWK3+K1rVmsj/yx6iiYOaxMIEMYuDgFYCJHPzAyfO8TKVrcFnm07WbM
 OtZrK28YNOTpiW5Y9raMM9J1uWtbO8M/C3+JwDUG/s9k///yjfoWz6qxNWtfkuWZ66ufJp0KWr6
 DAwA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_054850_663635_18B8024A 
X-CRM114-Status: UNSURE (   9.23  )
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

Assign 400 MHz to the USDHC1 root clock for the SL and OSM-S modules
to get the full HS400 bus clock.

On the OSM-S i.MX8MM this raises the O_DIRECT read throughput from
160/171/174 MB/s to 233/271/283 MB/s (128k/512k/4M block size).

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi | 2 ++
 arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi    | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
index 06b6de220a803..9306a86e2a28f 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
@@ -427,6 +427,8 @@ &usbotg2 {
 };
 
 &usdhc1 {
+	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
+	assigned-clock-rates = <400000000>;
 	pinctrl-names = "default", "state_100mhz", "state_200mhz";
 	pinctrl-0 = <&pinctrl_usdhc1>;
 	pinctrl-1 = <&pinctrl_usdhc1_100mhz>;
diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
index dbdf503980fe7..4c83c367ae443 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
@@ -207,6 +207,8 @@ &uart3 { /* console */
 };
 
 &usdhc1 {
+	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
+	assigned-clock-rates = <400000000>;
 	pinctrl-names = "default", "state_100mhz", "state_200mhz";
 	pinctrl-0 = <&pinctrl_usdhc1>;
 	pinctrl-1 = <&pinctrl_usdhc1_100mhz>;

-- 
2.56.1


