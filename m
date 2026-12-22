Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4B2606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q22C+JWl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=D2Fvfj8D;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Iia0yhgF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Kn5MLg2XFXR6wIx/z6D4A30e0eklPKV7/4q1sWzSUSA=; b=Q22C+JWlBUS53G
	0RnKX7v3qdlfhrr7fIvP+zJorCCVL4doVFy/baJPWVYn2I7duiFVtfMSLNRd2Hd3sJz96g9TzFfoa
	ELv0LnQuE/yoD2V13qvkjmrXK4OKMsGMBO+EFNEOoiFEvDvpQcAjyqPobGA77qANAP/51mbbjpAhI
	Ssrh51HzQ13Jt2Vwwji1WHkRoE1/xmzjpOlUYPqBSI6cx4Z8SeA0j5hUdzqnFEH5sVOmcGhErJlZn
	8jhxTJadwiHqDMiPTGHcx6Z0TANL2fd/0bMDZ75hMYS2izjgRIoKxkeleTmWBAX0KVl+EVHdSqE4T
	MP423JQCl8IKa1lWQxdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg316-0000000B7MY-1HMY;
	Tue, 22 Dec 2026 16:47:12 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg30w-0000000B7FC-2HOG
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 22 Dec 2026 16:47:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=Kn5MLg2XFXR6wIx/z6D4A30e0eklPKV7/4q1sWzSUSA=; b=D2Fvfj8DiFzR6lEnxpm3DabBCe
	EH2/uzrKsQUSrszGcX/kK/kPy3SXHbQCfN6AiAfchniBOVLtcplQS+yIuffNHVaTbxYQMTrzU2eP3
	9v8TZ8Cs3wqWNCxF/sZE2zNG7SsR3LGzBu2QnAUAvWNDgN6PUE5uvSvJ/uEQ0lx3Eamd7aeyFsTUv
	6LdB0OL4glcJZhuXVDVYKg8L/BNzHMPxKDtP+7IpF4/whKahbNqmZRlGqdwsmdn766Sl+70CVSw0e
	bLlR0J/95jEOFFUwNvFtSQSKAm1GgyOU+UCvEv3uzKcBeAQtuVG2+BapzF5R34m4UjcUlqML0J4hV
	KBdv8atA==;
Received: from smtpout-03.galae.net ([185.246.85.4])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg30s-0000000BVyr-38v9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:47:01 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E57394E41A4A;
	Tue, 22 Dec 2026 16:46:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B06EC602E5;
	Tue, 22 Dec 2026 16:46:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B06C2103C1953;
	Tue, 22 Dec 2026 17:46:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797958012; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Kn5MLg2XFXR6wIx/z6D4A30e0eklPKV7/4q1sWzSUSA=;
	b=Iia0yhgFoc0JJeS7Z1k/lukkiD/Y3ngF2T2+jvGjGipsl5sTzE0Cc98wC0yNwO75HuxL6a
	Bm9aBOG7PfDvIFLIZTquvEbOdQfKpxeYq4fzIdRwK5d55Lh4LrH9s30RSehwWek3MtSEro
	XohQgMKymLVE0sixAe0sJC1dkUYHDBk4lwkzw/5eiT5PRQDtrTl9Argn3f/+cRd1vtekHd
	MNSwJJD6+hOvcO6r5r/ZhsWZ1BmhOLJcSEFfmnNvdWm8UZinNaQ0XjR0AHySTv7aej6OJD
	uEGDgag0s7TC+ePfJBZe/66nkhvarJwJWt2hL0ZL/xgIhk4OcIZdqwShwVqzHw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:51 +0100
Subject: [PATCH v4 18/22] phy: cadence-torrent: only enable internal SSC
 when no external SSC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phy-cadence-torrent-ng-v4-18-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_164659_560244_E1A42395 
X-CRM114-Status: GOOD (  15.05  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DisplayPort SSC configuration was decided from two unrelated sources:
tp_dp_configure_rate() enabled internal SSC based only on the dp->ssc
configuration flag, while tp_configure_links() always re-initialized
the links without SSC. Neither considered the "cdns,ssc-mode" device
tree property, the only place that records whether the link uses an
external spread-spectrum clock.

As a result, a link configured for external SSC could get internal SSC
enabled as soon as the DP controller requested SSC during link training,
and the SSC mode in use before suspend was discarded on resume.

Make link->ssc_mode the single source of truth instead. It is still
initialized from the device tree at probe time, but
tp_dp_configure_rate() now records the mode requested by the caller
in link->ssc_mode, unless the link uses external SSC: in that case the
mode is left untouched so internal SSC is never enabled.
tp_configure_links() then restores link->ssc_mode, from the device
tree at probe time or the mode recorded before suspend, instead of
always reinitializing the PHY without SSC.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index e657fdc0e1cd..eb60ab99a678 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -1296,8 +1296,12 @@ static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 	}
 	ndelay(200);
 
+	/* If spread spectrum clock (SSC) is external, do not enable internal SSC */
+	if (link->ssc_mode != EXTERNAL_SSC)
+		link->ssc_mode = dp->ssc ? INTERNAL_SSC : NO_SSC;
+
 	/* Reconfigure registers associated with link rate */
-	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, dp->ssc);
+	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, link->ssc_mode == INTERNAL_SSC);
 	return 0;
 }
 
@@ -2399,13 +2403,14 @@ static int tp_configure_links(struct tp_data *tp_data)
 
 	/*
 	 * PHY PMA registers configuration functions
-	 * Initialize PHY with max supported link rate, without SSC.
+	 * Initialize PHY with max supported link rate, with configured SSC from device tree.
 	 */
 	for (u8 i = 0; i < tp_data->nb_links; ++i) {
 		struct tp_link *link = &tp_data->links[i];
 
 		if (link->phy_type == TYPE_DP)
-			tp_dp_update_pll_freq(tp_data, link, link->max_bit_rate, false);
+			tp_dp_update_pll_freq(tp_data, link, link->max_bit_rate,
+					      link->ssc_mode == INTERNAL_SSC);
 	}
 
 	return 0;

-- 
2.56.1


