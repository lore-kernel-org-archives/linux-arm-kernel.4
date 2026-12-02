Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF65606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 07:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ErONqOD0;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=HRcvtIJa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AwTVS/SH6b/54wozkryHokhHVqdXJ3i5quNm7hSCIWc=; b=ErONqOD0KOTkFxtG7liuVLOfik
	z7yu8D3TsvCN9O58xyWXgd/928GTQtkoy223jZeHGmCV5BTxgbdjNNo3PdJnGN4Fq0vrJb0mqizYo
	BlqHRIFa2xAHUTF2WzEJskBuWBk0LhsaTXlthQZ3M+SySSVPeNx6G38QflLkHCLdNB5EE79NpYL+y
	ZvhWnyMZvvJ09tXLpxiZSaHSDG8bjzpN/WWKqIivJC8E6DRRT+6KQvoe//so7Z/t0P7O9GXx8riir
	L/nzl+cVHbflDddBZQVmpGBGJfN/q1B0oULJyKF3WgyjcVLQRWrO/mF6yl9QTee+e0842aSb0nuen
	ZFkUi0lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeqW-0000000AWrF-3dqs;
	Wed, 02 Dec 2026 07:33:44 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeqT-0000000AWlr-1bTX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 07:33:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796196821; x=1827732821;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Kh8F4Bnx3zsk4UU0WNfL0aaFSZD9bg6/DVKxplv1T1s=;
  b=HRcvtIJa4Mc/gRB5GjhwS7Uizd6mzOw/kFicbo+EeF4Y5bkNPZjkq3XU
   cVuybxxruRwIPdytony/80gNV5xBUzexAllTX8LKdSfl8Vqa2M905m8SL
   4nmsrI7zaMIsoRcF3YcExccBIRYY+jPNYBnhMEjrDhIpKaWmuKC2vf9PX
   fOq9GcEyw9ZYc93U23y1XpUx+I+P08NaBMU5XUXZQe1Ypma+8ikAQf/fW
   8XNvbYQGln+/u2dSVEIV+owp8TRy8dqVz7Owd8zr3UQUhrkp7CMX86mTS
   T5ABgPY05mUNGHDj6IPrSuMmR1xs36N87M3gifWwYJcAC4fS+uriYRSBZ
   Q==;
X-CSE-ConnectionGUID: qrkSUqy4SFCQGxn9hRmq3g==
X-CSE-MsgGUID: 2NM+DBWsQ+i/3JCq/6dOYQ==
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="67550360"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 00:05:11 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 2 Dec 2026 00:05:11 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 2 Dec 2026 00:05:06 -0700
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
	<linux-kernel@vger.kernel.org>, <varshini.rajendran@microchip.com>,
	"Krzysztof Kozlowski" <krzysztof.kozlowski@linaro.org>
Subject: [PATCH v7 01/18] dt-bindings: iio: adc: at91-sama5d2: document sama7d65
Date: Wed, 2 Dec 2026 12:34:39 +0530
Message-ID: <20261202070458.87970-2-varshini.rajendran@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202070458.87970-1-varshini.rajendran@microchip.com>
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_233341_512395_F183D193 
X-CRM114-Status: UNSURE (   9.24  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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

Add dt-binding documentation for sama7d65 ADC.

sama7d65 requires an individual compatible to address the differences
from its predecessor sama7g5. The main difference is the temperature
calibration layout and its handling.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
---
 Documentation/devicetree/bindings/iio/adc/atmel,sama5d2-adc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/atmel,sama5d2-adc.yaml b/Documentation/devicetree/bindings/iio/adc/atmel,sama5d2-adc.yaml
index 4817b840977a..b1d2416013f4 100644
--- a/Documentation/devicetree/bindings/iio/adc/atmel,sama5d2-adc.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/atmel,sama5d2-adc.yaml
@@ -14,6 +14,7 @@ properties:
     enum:
       - atmel,sama5d2-adc
       - microchip,sam9x60-adc
+      - microchip,sama7d65-adc
       - microchip,sama7g5-adc
 
   reg:
-- 
2.43.0


