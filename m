Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEAF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 07:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0FtGPfy0;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=V2akjhDR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7ZK5pBB5Y9hqMae+s0uCp+jrOhfFbC5FMiSA6a0/uQs=; b=0FtGPfy0DAQQ2sjAPdgvAYJ2Y8
	xIHfoxPj8zf5G+34SHFD7aMIxu/upsYWqGbUHJQ/GPqzpRUtBmiTchdbhExX7/zc9VLqgOi3+jvoY
	cbhwmGusEtEqePaGoSQb48NKGL83FNApmcvewV9enFrSTITsM/sqCLr0OZzxWg9jPwqCtxItjEnoJ
	gunVrNL/kTY8DA7hitUCip+F97LXQNDnaAYxyWzUNdbaf/ewMxc7bBmI8wT5jh19yWMKojLisM7/Z
	fuzf2/VbYgl9qbba4XzfrlVYWtKWwdsGo8MAZXWkaNyzoQDwRSIOa3bCt4Nz8efTj6tEl9ji1nGnY
	1oqqRwWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeqy-0000000AXPV-2CNt;
	Wed, 02 Dec 2026 07:34:12 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeqq-0000000AXGB-0wlU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 07:34:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796196844; x=1827732844;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3RMIrm1r8d6q8dPa1Zpifdcx83dAoYCO0CIfl0Yxplg=;
  b=V2akjhDReGUSnB3K4mfX9S3yNn5N9L3GYAfjhOuzxz2j6k5HnIeCfk5I
   3hM9frHK9ZGxuFfP878MCbOZhYww4tGQVmnFY8Ee+XzKn0JjNEXL9QW2U
   D1kGfreA3TLFipsw4+ycKyD2nN+nOiEtSKQQGSYvTcgc56ljaND/431iD
   rftdjh56ERSKE07nEYCX36n053Qh5TuKAy+1gDD5mabI5I0EBdftj42Gq
   zDaoyQnSmmV78b0ok5oidDl/0b9sWKqnFcvziMPuC60TZYqRbPkXI/HUN
   UdzCAcG7tkIfCiWa9aT9tWJFeYJB95a4TWzxsUvVhJC+QvHnZRXY2eObr
   A==;
X-CSE-ConnectionGUID: SG7ZPA0VRxSq82iqZ6yuRw==
X-CSE-MsgGUID: 6P/bDo4LTmWkFCrnEpDGNQ==
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="67333572"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 00:05:46 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 2 Dec 2026 00:05:45 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 2 Dec 2026 00:05:40 -0700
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
Subject: [PATCH v7 07/18] iio: adc: at91-sama5d2_adc: remove unnecessary casts in of_device_id
Date: Wed, 2 Dec 2026 12:34:45 +0530
Message-ID: <20261202070458.87970-8-varshini.rajendran@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202070458.87970-1-varshini.rajendran@microchip.com>
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_233404_281110_2F250D5C 
X-CRM114-Status: GOOD (  11.65  )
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

The .data field in struct of_device_id is 'const void *', so explicit
casts are unnecessary when assigning addresses of const structs.

Reviewed-by: Eugen Hristev <ehristev@kernel.org>
Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
---
 drivers/iio/adc/at91-sama5d2_adc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/at91-sama5d2_adc.c b/drivers/iio/adc/at91-sama5d2_adc.c
index 01132aaf6dca..604434fec2ba 100644
--- a/drivers/iio/adc/at91-sama5d2_adc.c
+++ b/drivers/iio/adc/at91-sama5d2_adc.c
@@ -2632,10 +2632,10 @@ static const struct dev_pm_ops at91_adc_pm_ops = {
 static const struct of_device_id at91_adc_dt_match[] = {
 	{
 		.compatible = "atmel,sama5d2-adc",
-		.data = (const void *)&sama5d2_platform,
+		.data = &sama5d2_platform,
 	}, {
 		.compatible = "microchip,sama7g5-adc",
-		.data = (const void *)&sama7g5_platform,
+		.data = &sama7g5_platform,
 	}, {
 		/* sentinel */
 	}
-- 
2.43.0


