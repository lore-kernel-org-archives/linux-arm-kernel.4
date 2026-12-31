Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED56606A683
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 06:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fBW68EOA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Erhh0aq8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HxktEtYlnjvssJkD/XISmVbe011jouEK7cz9IxYUfZk=; b=fBW68EOAuyaf1mgopBYR6uXpBs
	5qsKtgwRmqH+X5wOjEIxkxi18SWpNdIhBO3FCil4XJJTmgK3gPi9Pl8c889Mv3g92hkFta9C2Kx5R
	RlNQPLq3qTf/d32F6PrX40JitauRgLhgWeqju1ZmGUvZa5GzpeYPKOp4narmdpBAmXIbB9GXaBzS9
	o/ancM1NPCymNS61P7Hqg8emgWuB6J9KG/QmnDSPWX5oIhGUt99T7YXzQa0GvMWJkvcgRWmYpbQ66
	eyOZZd7LdJFBR7LjP7jCdS6bI1pNpiIy7MqYb19VxdHYWYLRXOcO0z9pipYMDe7sC2EIeudK5c9im
	xIMp6Vrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj9qm-00000006xur-1jak;
	Thu, 31 Dec 2026 06:41:24 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj9ql-00000006xuj-0dbT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 06:41:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3CCA260E2F;
	Thu, 31 Dec 2026 06:41:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798699281;
	b=Ip/ASg9qouzfX9cLySouGDQy5OudFMyi3Bqr6lAYK/A+qXpOAgj3JaG+s/KXwu/NjwuA
	 kSHtEePoL/fIU/QSjDgVWnAQDrblqIUUoUinlIePBwiFh1lqQ4odnu8geIkWSXknluD6w
	 Dhfypnvf1cw85HdcSTyS2JkUxAfdEe5HTqpmXVXodQs7J6wpzjPhRJjfbskpM7B0qmFhS
	 bX2icwNI6qNXR7YDYr8lwTodBNMI00hKp/+NGWWF4ECLeUtAaxoRo2Oy61Cn+gfRK/s1e
	 CdplKCASLKS68l9/qCELYknltR7FeIkqUBYSI1k6F1ffkhcFx88qmR523pmVJ9eS69g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798699281;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HxktEtYlnjvssJkD/XISmVbe011jouEK7cz9IxYUfZk=;
	b=DqgO+HzKWNvBpwWeHK6lJDTCqx5YwsLzEW3UTr/XP0wKcY/LFI2JKokBYyEKMCmrpz12
	 mZ/eyJIvnokaryKHJoKzujYwSBW/svhhiTPOoGvKxgrowBXbKASYuzQxzAPzHDHKMIcem
	 28VoTtjW8pfzy28/ONHp8g/OT79GZGhGfmKjgEvuPBqkCkT/KTf5OAE4Rw7pGf5VRWCIN
	 zhSToi5y13LalTyuK8YQuYhOw7d8UvyZzdpYG8a5DQ4JpyuE3/hDF4S/Kw0cdolJdJkTI
	 vHrz3IQS8ABITnBNY97HxSW3o9AVumDfCz6ZtBVICFB3oFHGux0tFxhHh5sRoGQEIBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6964C1F000DA;
	Thu, 31 Dec 2026 06:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798699281;
	bh=HxktEtYlnjvssJkD/XISmVbe011jouEK7cz9IxYUfZk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Erhh0aq80r8OB0SwilxOn70tOCZwjpF682tVxdpt3hFnmUoAa8QISwy0PmvaRq112
	 6O/dEZaKEwsbJAWdT3llTT1OHoHwOjd9eahuAyRn9ASznu5CcvKfVbBHwnKQYgvELx
	 3mhkH6q/NE59xdaCLP9Edcbl/W/yNdbd5s9D3PXrf1Y0d1Qhf6GBQttto17TLXHxFX
	 IsEy9zn+TSBcDwRmSldJ6Uw7OTedRJIVxwXipwia4wOyqDD9z/hOtzhPmTqgSqZzwV
	 zHChuS+LL7oT7O78gPo2WCFb9mKJrKcfT3Cgu+ae9/u/rwApBw2RxSTsIfzoFri/9u
	 Ku8yIeOh3RJ/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B9B1958D9F;
	Thu, 31 Dec 2026 06:41:20 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 14:41:20 +0800
Subject: [PATCH] iio: adc: imx8qxp-adc: clamp the FIFO count in
 imx8qxp_adc_isr()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-imx8qxp-adc-fifo-count-v1-1-ca11d576d67d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAA/5NWsC/3WMQQ7CIBBFr9LM2kmAGlK9inEBdLBjIlRoG5Kmd
 xd07fL9vP92yJSYMly7HRJtnDmGCvLUgZtMeBDyWBmUUFqqXiK/yvAuM5rRoWcf0cU1LKgH54W
 /9GdhNNTznMhz+YZv9x/n1T7JLa3WDGsyoU0muKlNf7rNguP4AC8HxTKoAAAA
X-Change-ID: 20261231-imx8qxp-adc-fifo-count-68cf0f9340a6
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, imx@lists.linux.dev, 
 Maoyi Xie <maoyixie.tju@gmail.com>, Cai Huoqing <cai.huoqing@linux.dev>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Frank Li <Frank.Li@nxp.com>, 
 Haibo Chen <haibo.chen@nxp.com>, linux-arm-kernel@lists.infradead.org, 
 linux-iio@vger.kernel.org, Fabio Estevam <festevam@gmail.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798699280; l=1370;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=OxANk40rx6Xp2IqVXX5qg6xHm4fi/+wZwIRmju/FJtk=;
 b=hxvyggFBU95qvhBkhnkhmDWs3SRDCMdFfPYAbJY0Y1JdT40YDYcOzj/fEZdAUtTz0W19E5hkr
 Yc3rA8jTK++Cf1Je+6tVwFThWRAkr98i16g9bxC3q/bp/huArTutjPF
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: maoyixie.tju@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maoyi Xie <maoyixie.tju@gmail.com>

imx8qxp_adc_isr() reads the 5-bit FCOUNT field of the FCTRL register
and stores that many RESFIFO entries in adc->fifo[]. The array has
IMX8QXP_ADC_MAX_FIFO_SIZE (16) entries and is the last member of the
private data, so a count of 17 to 31 writes up to 60 bytes past it.
This needs an ADC that reports more than 16 entries.

Clamp the count to the size of adc->fifo.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Found with a CodeQL-based static analysis tool and compile-tested only
with W=1.

I used an LLM to help write the harness and this patch.
---
 drivers/iio/adc/imx8qxp-adc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/adc/imx8qxp-adc.c b/drivers/iio/adc/imx8qxp-adc.c
index d7cc9774359e..b5ef5cc6a87c 100644
--- a/drivers/iio/adc/imx8qxp-adc.c
+++ b/drivers/iio/adc/imx8qxp-adc.c
@@ -269,6 +269,7 @@ static irqreturn_t imx8qxp_adc_isr(int irq, void *dev_id)
 
 	fifo_count = FIELD_GET(IMX8QXP_ADC_FCTRL_FCOUNT_MASK,
 			       readl(adc->regs + IMX8QXP_ADR_ADC_FCTRL));
+	fifo_count = min(fifo_count, ARRAY_SIZE(adc->fifo));
 
 	for (i = 0; i < fifo_count; i++)
 		adc->fifo[i] = FIELD_GET(IMX8QXP_ADC_RESFIFO_VAL_MASK,

---
base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
change-id: 20261231-imx8qxp-adc-fifo-count-68cf0f9340a6

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>



