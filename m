Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D84F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 07:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=phF+qISy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=LmOexwrJ;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=dxUllSZF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ht88OzG1v/JGEqXX1PlnC93cshR5y6kuTRkhFan8M/Y=; b=phF+qISyb1AdKc1Z6SctX/9jzw
	qrgEX3G1HrWQC8R1EkO021htbfEosFUAr8+U28CDbXhyjbzHt2xfx+KwYuo6cQ3IHwBYIMCZezDR5
	5RAXxyU+zqLrVlzcNeQ5cB1DqLsArqTTf3f27ZFp5EzV9H1FgdEFr16Iz4Kh7pSsy/kiKEpjHYQgv
	Y13oS+60I5L9x1Ja5my1DQCnaYF7GBYAlXufQhGn5iWBxwv6ycFizsU8/uL3u6dmop2lxRHG4rYdy
	89xdy0+vgqo19i9NARUiFDmVRwkM0s3ANhb3zwhcum5HsGH7CeNlt5UQwYDOgrDwY6XnkCtW7E3Fv
	9MPs4VMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYerY-0000000AXzV-0Kxe;
	Wed, 02 Dec 2026 07:34:48 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYerW-0000000AXwH-1td1
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 07:34:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=ht88OzG1v/JGEqXX1PlnC93cshR5y6kuTRkhFan8M/Y=; b=LmOexwrJqtAfCKSBYCGfWK7Mrd
	S0qChJhwFboFBP6cCUWIY9K0nqhb9p4U42gF9g4KcBZPcb+PIz3ruzzDEyFokMrzpd0sqIY665iU5
	JX7Eu2ac8bPa2Jy0fhylAOIk2iDXkfFBW8DeYQ6YnIeuD9YpYE7oru8hQdZd/PFTpnssiVBkMhWxH
	mKTbCWey5vKIyalRG4/2gQDgchROF1gpTf7uLldec0tWuWLkxusJ1QCAzPirP9WQgf3EB3K7ww/Ls
	TqKjzwO88S/zGdw0mCVeH7wRRirPvTjGgGgmHKm4T64gqxyMiH3n3ja8JENxxXvzbnC3aNXzpa3S4
	dhXLZL/w==;
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYerT-0000000BwJn-09uc
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 07:34:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796196881; x=1827732881;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=QI2Qw7qDYQld09lldUGvNKnXR0x9FsX9ZhUfHCKwlFM=;
  b=dxUllSZFF7RDMhj6jqcmuz7XBraJ2gXl1xdW6al8Iffeq1IRq1LqCaX1
   nfyzgbrRRm4GxIpcevf4w+N8q+sLYy//F3HkErwto5uyWSo8BDI7cEA38
   GdWwziaZJQYinwBxPk/NVHCeo8Dd+YUVyZrzupfPRqG0nROtdS2bHHvSD
   lsjI/55DCJT3cl0uaC5rsQQDIDPO8ciCxMG4St70GpQyrFNC1GSK1XGKI
   VzzA3cuerkQVzsDfBtlVhk2Ef36DYZ9jbNxL4Ai3mMG4fQwXBR67I1Vc7
   LRae2JyolwjIhJAyEi+0HHG6w9srKgI6q89sTZZ0oKFQbhM9Tf7pssbJa
   w==;
X-CSE-ConnectionGUID: G8cPtC/LQwWBbqwRX87+dA==
X-CSE-MsgGUID: XHNTc1ehSn+i9K8RbY6kCg==
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="298746882"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 00:06:41 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 2 Dec 2026 00:06:40 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 2 Dec 2026 00:06:35 -0700
From: Varshini Rajendran <varshini.rajendran@microchip.com>
To: Jonathan Cameron <jic23@kernel.org>, Srinivas Kandagatla
	<srini@kernel.org>, Claudiu Beznea <claudiu.beznea@tuxon.dev>
CC: Eugen Hristev <ehristev@kernel.org>, David Lechner
	<dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Nicolas
 Ferre" <nicolas.ferre@microchip.com>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, <linux-iio@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <varshini.rajendran@microchip.com>
Subject: [PATCH v7 17/18] ARM: dts: microchip: sama7d65: add temperature sensor
Date: Wed, 2 Dec 2026 12:34:55 +0530
Message-ID: <20261202070458.87970-18-varshini.rajendran@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202070458.87970-1-varshini.rajendran@microchip.com>
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_073443_477633_FBD3305D 
X-CRM114-Status: GOOD (  10.17  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the generic-adc-thermal temperature sensor node for SAMA7D65.

Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
---
 arch/arm/boot/dts/microchip/sama7d65.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm/boot/dts/microchip/sama7d65.dtsi b/arch/arm/boot/dts/microchip/sama7d65.dtsi
index f44b7df8be45..59eb66ca6f15 100644
--- a/arch/arm/boot/dts/microchip/sama7d65.dtsi
+++ b/arch/arm/boot/dts/microchip/sama7d65.dtsi
@@ -118,6 +118,13 @@ pmu {
 		interrupts = <GIC_SPI 107 IRQ_TYPE_LEVEL_HIGH>;
 	};
 
+	thermal_sensor: thermal-sensor {
+		compatible = "generic-adc-thermal";
+		#thermal-sensor-cells = <0>;
+		io-channels = <&adc AT91_SAMA7G5_ADC_TEMP_CHANNEL>;
+		io-channel-names = "sensor-channel";
+	};
+
 	soc {
 		compatible = "simple-bus";
 		ranges;
-- 
2.43.0


