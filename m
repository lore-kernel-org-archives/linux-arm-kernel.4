Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A15606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 12:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OZvLksQ+;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=QASuKNS7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XPF+7UKqaHUqEGiE+rSuYyQEckBQr774e5GXfOk8zHA=; b=OZvLksQ+r9XwQSvC+XtZv5yLeX
	l+2CSxO8PoiINGR0o7FDe8WhjLVRXV/jJ6IkA8WBcg+lXLiziSmNG4HH7H+iALLIzK8NRrsqstbBY
	w1BW3IbuP1tU6frwb71z/WWct8bNqo6M/UDIQJDY/XVvo/dQm4K1O1t4PbV4YHvlFrySBxMGWFZWI
	sRZLiM9wh8umQj5yaeROW5q/n/v43CBth7piXt8h8YXY4UJxfuuNgnl0eh8mo0c52tm8kALdrKkAn
	0062HCAY/RVN+SuA+UCYmZn66bzWf/F7KkjXsipSe4hozAylQFX/Amz1hfyyK17Yv8jDZZVUJjNP2
	6jHg7uyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnnw-0000000DfGg-1WAr;
	Wed, 16 Dec 2026 12:08:20 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnnt-0000000DfFk-34OP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 12:08:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797422897; x=1828958897;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=KSUvaNv3SvNY2m5fwL6k7+ry3mXzA2gZlbga1MF1Ai8=;
  b=QASuKNS7f76zdsaiS85/OZLyiv/6nHJ0qp3GBXfAbB64hiWpa73zeTzK
   MxDEHRl3uFdnN14AmQtxyDWSiHo7P0w2Q5shFWcbFTQQBY6Rtuyu8SxUv
   HEbssLVahhaY2JX7uA95WJEi9eEa4/O1jF7fjhC0szFH6dj6HpT4saDdu
   puWmg9Q/3kDs1Z8dv1sxwn67MvXESmiLfP5c+Vj6CwnhAHT8tN85P/Hqq
   yjO+5OJG0UkRoxW01+xTFBBg9nloBDkOOT0W7OlvPifunx3BguHOfHSSA
   lRb57JZcXrxNPfBvRDUmB/9dhzaaTW02vnXcKm60ep3QrbcpsLh+aO0Eg
   g==;
X-CSE-ConnectionGUID: RviBLkgyTb+geK26e6Pn+A==
X-CSE-MsgGUID: SLT+w9eKQTe3HTtC54krEQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794898800"; 
   d="scan'208";a="299406535"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:08:16 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 16 Dec 2026 05:08:15 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 16 Dec 2026 05:08:12 -0700
From: Varshini Rajendran <varshini.rajendran@microchip.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: Varshini Rajendran <varshini.rajendran@microchip.com>, Eugen Hristev
	<ehristev@kernel.org>, David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko
	<andy@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, Claudiu Beznea
	<claudiu.beznea@tuxon.dev>, <linux-iio@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [PATCH 0/2] iio: adc: at91-sama5d2_adc: buffer fixes for sama7 devices
Date: Wed, 16 Dec 2026 17:38:04 +0530
Message-ID: <20261216120806.1636329-1-varshini.rajendran@microchip.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_040817_992037_DCBC2D4A 
X-CRM114-Status: UNSURE (   8.37  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series includes several fixes listed below for the IIO device -
AT91 ADC. This is a series generated as a follow up for the discussion
in the mail chain [1].

- Remove Touch mask activation for unsupported devices
- Remove temperature for buffer capture
- Fix the corresponding xlate to get channel number for temperature
  channel


[1] https://lore.kernel.org/lkml/b9f6771b-17ad-4e0c-b7bd-ea8d2d475932@microchip.com/


Varshini Rajendran (2):
  iio: adc: at91-sama5d2_adc: skip the touch mask for unsupported
    devices
  iio: adc: at91-sama5d2_adc: do not expose the temperature channel to
    buffers

 drivers/iio/adc/at91-sama5d2_adc.c | 36 ++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 7 deletions(-)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.43.0


