Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4838A606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZTw/TThv;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=FawrcXR4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kAuIF+0Ygx0qglF/scdiM7X+r6l6U8TCyvkLvQX926k=; b=ZTw/TThvBgY2HZ
	McGkX1Y+rw7OTf5DUTsjwc/euwUg2Xl/iDkqPMGcUM6ayg6Yxbx9PYbEUrgCnJqPP4iS3fXKKDsOI
	0aviWMsPD+wtQuMqpnDkcw9FnP6pgH2VeDZuy+Fdd9AVOgVJJf/INvW7ZN54GHrvJOq4phRFgTAKb
	cvfKz7vHQ0VURuhs+oMsR2dE2b/OcL4J2l77z+0ipdnpJql2YCDVcOZoR/pYX284U5uL3mfAL4cNP
	CZMd4/G/w/3c++/c+4T6KLSMTM8gGAKFsUNBqS+bTSfwcnpcSxwxvMt1WGAstdh3bvAp+zWSbxfOq
	W9NTLqf1HVTQJRNfRkqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfv1l-0000000A2Q3-3IiV;
	Tue, 22 Dec 2026 08:15:21 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfv1R-0000000A2An-1ZPj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:15:06 +0000
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 05951B07;
	Tue, 22 Dec 2026 09:12:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797927126;
	bh=kKfwr8icRvo7v+88ZrFv8YYcOHyH4DrLlxufpQPOLfI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=FawrcXR4v5SVvb0YKZ7Jh3qUSAEccxlAVteVdEtOQSiBBjPQ9meKrbDQzILmtQnkw
	 4qD+pD4s6ajHSnMYSgteTGMX8fu3IkT/L5PP+e2YTM8NMXNbHLiWVmt6mavXnZ8TpA
	 JnXP2FZVvIEOGYCcv91AV6RvwwKzWtqYLqE2rX+I=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Tue, 22 Dec 2026 10:14:21 +0200
Subject: [PATCH v8 04/11] drm/tidss: oldi: Remove the next bridge check in
 the bridge attach
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-beagley-ai-display-v8-4-fabb678aefee@ideasonboard.com>
References: <20261222-beagley-ai-display-v8-0-fabb678aefee@ideasonboard.com>
In-Reply-To: <20261222-beagley-ai-display-v8-0-fabb678aefee@ideasonboard.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Aradhya Bhatia <aradhya.bhatia@linux.dev>, Nishanth Menon <nm@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Swamil Jain <s-jain1@ti.com>, 
 Devarsh Thakkar <devarsht@ti.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, Jyri Sarha <jyri.sarha@iki.fi>, 
 Jayesh Choudhary <j-choudhary@ti.com>, Aradhya Bhatia <a-bhatia1@ti.com>, 
 Tero Kristo <kristo@kernel.org>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Jyri Sarha <jsarha@ti.com>, Tomi Valkeinen <tomi.valkeinen@ti.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1045;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=kKfwr8icRvo7v+88ZrFv8YYcOHyH4DrLlxufpQPOLfI=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrKjF5iWCAvLZi/2+GTokyBnwLV9NJC0jkO+qPW
 NA+zWqsXsGJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayoxeQAKCRD6PaqMvJYe
 9SdYEACuLpRI6lFow716N9sL2hhvDRSqMrlBbJoz1CVpsfOy/PAXys6+0g8dyfU3abPpTaeH9gl
 aGLBSkvvhiv4mr17ZT0rHwr/LJiPtI16YdM+cV+K3QP5BJnz6eSvUoZP+Y62NXOSyxntHjpdMKU
 lDBgPH8z1vdG7H4yMNl8BL2B1RkJZaZ5WoEZrCXWmIKjKQbPtYylXeLyb27uQhn9WEnbUfsuFi6
 fEX2BX477OwB640ZlhvUKlJfA1OmR3ie3uZmXwktVSEZFgUKV5sAZHhp9qj1aHGfXpqpqZgLoHF
 eyfk/Rffos0x5uwncGM8m5C7NmKxE3qtPxGX23bc+sMbbToqm69riKgJGbSLTYfFOWuvhJ/tAjp
 nplcdAmtN85oGewIpv1BE4vUxktKT5I82ro6RpQk724tD0tvDikViOxfQFuobpFuH9NmelqD/UV
 w7hp2Eb5Kdton1A//UgffBaZNI4MEtYqM668+zZAEOldFVQppssieIlJ2LtRTBvc2B7i+VGt2Td
 kx/ZcBzrZUHH0St4n4P1GaTZYc/T5iInIBdMwX+WF0TCKeDLs9PZZU8jgZ9P7IbkbvnvklJJk1m
 GsMleumU1QkJWsWs3KeBBTTfy+WSLzt9DG0WYlFQxSKlZk+4VXuTW2isqwxx5hEDrNYUrSUYOUf
 NJaGv8joK3/wa9A==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_001501_867080_43A07E17 
X-CRM114-Status: GOOD (  10.00  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There should never be a case where tidss_oldi_bridge_attach() is called
and oldi->next_bridge is NULL, as the oldi init has already failed
earlier if the next bridge is not found.

Remove the check.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_oldi.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/tidss_oldi.c
index bcadf9d124fc..2952774f30ba 100644
--- a/drivers/gpu/drm/tidss/tidss_oldi.c
+++ b/drivers/gpu/drm/tidss/tidss_oldi.c
@@ -64,13 +64,6 @@ static int tidss_oldi_bridge_attach(struct drm_bridge *bridge,
 {
 	struct tidss_oldi *oldi = drm_bridge_to_tidss_oldi(bridge);
 
-	if (!oldi->next_bridge) {
-		dev_err(oldi->dev,
-			"%s: OLDI%u Failure attach next bridge\n",
-			__func__, oldi->oldi_instance);
-		return -ENODEV;
-	}
-
 	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR)) {
 		dev_err(oldi->dev,
 			"%s: OLDI%u DRM_BRIDGE_ATTACH_NO_CONNECTOR is mandatory.\n",

-- 
2.53.0


