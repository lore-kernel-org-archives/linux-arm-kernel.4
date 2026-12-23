Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5785B60A2602
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cg196UIR;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=uuPlMRF/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kktl5l9squgoRxSYpYNr0W1UncgYgaDkBhBK0u3q9+A=; b=Cg196UIRm2LCgGHo4uqAKln7U3
	1sOBzo0uCmNPXeC4Y9mJo6vyU8GfWs3MlQSE8C8jYYEBISnApGUXAcku1Y/6+2QNi/9CK2OhqdP+L
	lswsNSXy2eA+0AmIZMYXNxCl61M9ineML8pF/tIj+y50LNO7CfhYHt+Kt79nyxANCCLA2Em2WQ6ko
	FKgKYyGpcnT5KJXT/FthVIIjTAj5atV+KBHFdZc49E6RqltrXwT+aHbLv3Rdz0devVSAq+OVAZuaY
	wr2BFynNDrNapxBd3zLNmzBQTTF5wp5fqFwUHRbsWwdmPzJIdStUX6dxvbQUZO2yndn+Pg5cOYtkY
	NJD3jTqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ9j-0000000CwaV-3JI3;
	Wed, 23 Dec 2026 10:01:12 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ9d-0000000CwWq-2wnd
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:01:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798020066; x=1829556066;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=mQ7BKqeK5Qh0W0gJndUnfT/m3kFBRg5WHcxBf5T8eAc=;
  b=uuPlMRF/xqyJk9kJrGNg/bWPHyBoFuMpvJiac2NzGISHGQAYww5vhQjZ
   y58Nf8DIa/GrHAIQ2XXqwF8E8WH5PIwTpVKzpyDrQiuXH7JgGyEV9yItA
   C9ssxWK1AiArljiYN6CU8YQuY0ZtlSLPZkRnfM3SkBj8WGUqeu4fSNF7y
   TtC6a15dpspOCjCVIuMQhQdWO9xLZTu+1I3nwiFxQrLMBrzE71K53Ct78
   /4nnbu89kqCTCnNV9SQkWByfU7eMIRCWE5+T2xIguA6+5Mp2qz1wPnoRv
   81Zf9QD86yntedn0Ilz2K5qEwJHcnNskPS9+11OaD5PMlXbZiNYFJT/wc
   Q==;
X-CSE-ConnectionGUID: 5IUQo61fQvmgbWTeQ5oGIw==
X-CSE-MsgGUID: rEleMMmeQlm3sXi5HOu5yA==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="68291187"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 03:01:05 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 23 Dec 2026 03:01:03 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 03:00:59 -0700
From: Varshini Rajendran <varshini.rajendran@microchip.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: Andy Shevchenko <andy@kernel.org>, Eugen Hristev <ehristev@kernel.org>,
	David Lechner <dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>, Nicolas Ferre <nicolas.ferre@microchip.com>, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, Claudiu Beznea
	<claudiu.beznea@tuxon.dev>, <linux-iio@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<varshini.rajendran@microchip.com>
Subject: [PATCH v2 0/2] iio: adc: at91-sama5d2_adc: buffer fixes for sama7 devices
Date: Wed, 23 Dec 2026 15:30:50 +0530
Message-ID: <20261223100052.3089935-1-varshini.rajendran@microchip.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_020105_961700_CCCF56CF 
X-CRM114-Status: UNSURE (   9.50  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.5 (-----)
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Changes in v2:

	- Adjusted layout of at91_adc_platform structure to avoid holes
	- Moved the scope of loop variable to local and made it unsigned
	  while at it

Link to v1: https://lore.kernel.org/linux-arm-kernel/20261216120806.1636329-1-varshini.rajendran@microchip.com/


Varshini Rajendran (2):
  iio: adc: at91-sama5d2_adc: skip the touch mask for unsupported
    devices
  iio: adc: at91-sama5d2_adc: do not expose the temperature channel to
    buffers

 drivers/iio/adc/at91-sama5d2_adc.c | 34 ++++++++++++++++++++++++------
 1 file changed, 27 insertions(+), 7 deletions(-)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.43.0


