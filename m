Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBAF606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BeIRJAd3;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=dPpqCl0B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MhVNlooqMUbzBb7VDfdcUCsR+2OrjUUfaeoIHcR2E+I=; b=BeIRJAd3VExghG
	GG5uYKnPb8kALQNpSqsO4lJmUNRlHVwVHBbf0NxON9nKR5Y4Crd1vWBuQul3CYXjtdek7izDWF3sJ
	zzX3qt/iFjPor66Rh+dXMLFPk4aJGvp9JEW8+P9YLsZ/97HCoof+SnUHxHpZdHSlm2MhzQYqHwg0c
	w1a7J/485ncEcJkwIWgKzmzyECERkUbJdmEL+IDdWHI4d68x7g9Pu+EQF8tDAPAkcQeu9z1ylV/VN
	x6C/AzbZgt7JJ692X83dF4m+A3FMagogGWN/tXlLB8d7m6nDWfzZk2axnsvhV9tbtVSJypu+5fY6W
	npkDGiTlfsRxeM0q70BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL1M-0000000CmGq-2D0J;
	Wed, 09 Dec 2026 17:00:00 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL1A-0000000CmBn-0gvG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:59:50 +0000
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 667E615CD;
	Wed,  9 Dec 2026 17:48:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796834898;
	bh=ugHAFTdHDu1KwXvGnpIgaS4OJeawKyGYhb3ye+u03BA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=dPpqCl0Bs/yLec4bnRYldCQmsONMh2lGldzSkI8GrNMVjDSDTpgqXFCDCqSVukDcn
	 nbps9rJsw6DIZJ/rw/JvYR5LwqidkKvTd+f70aE1cjljCRFmjaf6OseRoG+r+jL6eb
	 CA71SZYT47qjxB9EB9vudkU5OOrc8BzmGhIFmeiQ=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Wed, 09 Dec 2026 18:50:27 +0200
Subject: [PATCH v6 04/12] drm/tidss: oldi: Use
 of_drm_get_bridge_by_endpoint()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-beagley-ai-display-v6-4-191e4892223a@ideasonboard.com>
References: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
In-Reply-To: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2276;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=ugHAFTdHDu1KwXvGnpIgaS4OJeawKyGYhb3ye+u03BA=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGYbs/hSxe2eoHu7E1qyZTNwmaCkGLzUqVORce
 t9Bf24rwWyJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxmG7AAKCRD6PaqMvJYe
 9Y1YD/43uVZzqVZnMHfosYGvJB8s7cU4+fqmBC1Ge9aPMUWv+fk/Wuxi6+7C0nybj/81CY1KvHE
 wbchPjumOnc9r2ioXNQiM49+ZDNeYehu1BP9pfVVBhKcnrlnbXEH0x7tbCf/n928GTbrBB017xd
 VPVfW8+KFfBSAIe0pfwT2jtiimN0uyRYNJ6L1z8ZB4QbVpPa0mJ18URHLL0ahP7uvKvd8rD9GZn
 QAHudKYz7a12W1jV+kX7UCHe/zYBrdUyGsddmUyn7NINloJYmkq4v2xxr+b/Bi1XMPNAPVUZel/
 ASmP10cjb0Tc2++In0EHNo0EUfGM/pCri1aua/K9oTT/FP6CGg4FDlCegXl5gkBjSjkMjWGu/mn
 JU+uxarnN4vXbo2FSOI5F/5Hentx5BGpJYnVPJyz537Bik+AlMCVV9aZcSSQEsqNXjKuNBOTS00
 U5f/FuUgGt/GGkNj1srUx9sagxf9YL/Iqt/xYBnJqJAEA/3K7qrHYjno5W/YfDgZJSH9W9mTXJZ
 Zxzr+MknmJttikjKwLHnpXfhrMuaofHP9LZnHDa47DeLyFIZ9R4A/8ByI0GRDrMSkjMq4Zaa1Ci
 gzPADhduiw69kGlGO3xPbcPRF1Lv1U+jwofUVYJ7nONjwSs4kVNQLCpGaeyTZhzNCzMPZgIJn11
 agW3iqlfhAd101Q==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_085948_385341_3DC97E84 
X-CRM114-Status: GOOD (  12.55  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

devm_drm_of_get_bridge() is deprecated in favor of
of_drm_get_bridge_by_endpoint().

Use of_drm_get_bridge_by_endpoint() and store the next bridge in the
bridge->next_bridge field instead of OLDI's own tidss_oldi->next_bridge.
The DRM core puts the bridge->next_bridge reference automatically at
remove time.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_oldi.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/tidss_oldi.c
index 2952774f30ba..f5af745d5de8 100644
--- a/drivers/gpu/drm/tidss/tidss_oldi.c
+++ b/drivers/gpu/drm/tidss/tidss_oldi.c
@@ -25,7 +25,6 @@ struct tidss_oldi {
 	struct device		*dev;
 
 	struct drm_bridge	bridge;
-	struct drm_bridge	*next_bridge;
 
 	enum tidss_oldi_link_type link_type;
 	const struct oldi_bus_format *bus_format;
@@ -71,7 +70,7 @@ static int tidss_oldi_bridge_attach(struct drm_bridge *bridge,
 		return -EINVAL;
 	}
 
-	return drm_bridge_attach(encoder, oldi->next_bridge, bridge, flags);
+	return drm_bridge_attach(encoder, bridge->next_bridge, bridge, flags);
 }
 
 static int
@@ -544,8 +543,7 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 	 * let's continue getting the OLDI sinks ahead and other OLDI
 	 * properties.
 	 */
-	bridge = devm_drm_of_get_bridge(tidss->dev, oldi_tx,
-					OLDI_OUTPUT_PORT, 0);
+	bridge = of_drm_get_bridge_by_endpoint(oldi_tx, OLDI_OUTPUT_PORT, 0);
 	if (IS_ERR(bridge)) {
 		/*
 		 * Either there was no OLDI sink in the devicetree, or
@@ -563,16 +561,16 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 	oldi = devm_drm_bridge_alloc(tidss->dev, struct tidss_oldi, bridge,
 				     &tidss_oldi_bridge_funcs);
 	if (IS_ERR(oldi)) {
-		ret = PTR_ERR(oldi);
-		return ret;
+		drm_bridge_put(bridge);
+		return PTR_ERR(oldi);
 	}
 
+	oldi->bridge.next_bridge = bridge;
 	oldi->parent_vp = parent_vp;
 	oldi->oldi_instance = oldi_instance;
 	oldi->companion_instance = companion_instance;
 	oldi->link_type = link_type;
 	oldi->dev = tidss->dev;
-	oldi->next_bridge = bridge;
 
 	/*
 	 * Only the primary OLDI needs to reference the io-ctrl system

-- 
2.53.0


