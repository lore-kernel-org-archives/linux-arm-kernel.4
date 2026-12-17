Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB10606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IvXr2yUx;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Wb4rJMcI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MhVNlooqMUbzBb7VDfdcUCsR+2OrjUUfaeoIHcR2E+I=; b=IvXr2yUxBQ6fxO
	AprdMH3ozlS7iyVCvf+p6S9O7pdm4XG40LPraiGMzeiB1+Eee8SXkttTH5F3PW+U8O55FXnAibuDK
	hcdLg7tiPOnwXCMr4pR7qhp0UcMV4dUz6hQ2+r9G8yBBuBiVvlmP2ZEuhzLisd19CwLBvEO4ipH16
	pThR/RtDB81JCwODctsv3655EbAcHQBOjTAPmOhQ5qm1MdD3OjWKzIjjD11IoBCO1CwPrqq2W7hnx
	//jDTzUZs3h9TlZWERptAx/7o7uRJ8x42xhFgA0Bs7hMs9uAP+CDKsTtjbXSWCa/v+GhRy81acLac
	+jmAsNdm7w2bkfDg9eAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEgb-0000000HQvR-3Z5N;
	Thu, 17 Dec 2026 16:50:33 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEgU-0000000HQpY-0pHg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:50:29 +0000
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 738FF1AAD;
	Thu, 17 Dec 2026 17:47:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797526054;
	bh=ugHAFTdHDu1KwXvGnpIgaS4OJeawKyGYhb3ye+u03BA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Wb4rJMcIy6lXXkPcOEalkDs3OznLxFtvQ1OtHqQG3a/PPw/JxJDEJzFXSwUyreLQs
	 JvdT52RPADvz1332dEK9/NzFJEPH1eQhYOpx49zep03to/OHcLHEvTFAqqAGJSGFAE
	 eefKh+ijbirc0SWl/BWxYSFyx4hNw61WYdRt1Tpk=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Thu, 17 Dec 2026 18:49:53 +0200
Subject: [PATCH v7 05/10] drm/tidss: oldi: Use
 of_drm_get_bridge_by_endpoint()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-beagley-ai-display-v7-5-cc226a0642d0@ideasonboard.com>
References: <20261217-beagley-ai-display-v7-0-cc226a0642d0@ideasonboard.com>
In-Reply-To: <20261217-beagley-ai-display-v7-0-cc226a0642d0@ideasonboard.com>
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
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrJBLFHK2BLJuqNWmCFWPNLyv7UKfw9T0StEbgd
 KmkJbbNgaGJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayQSxQAKCRD6PaqMvJYe
 9dQAD/9CA4jnWbp0KKlbVJhWNpxRqQ5tzYspmBbSaq4NvzRyV3vNoXRtw6Pi+ZsEH4yqTjXu+ta
 7QWk/co7onUZRheD3hCeDdavC1I7oIZJdVfJDGNa980OlbKrsyQQMuhTvfY0Y77yJ/GSiM5KQdq
 AEc4OzqC8XQTZtddsvyAis+5uUOg6P66h8hGBq7IWSXYgOMqYSTCNZWHv12/M0Odv+oc3YtYXOS
 PRQvmpCkYDO2n3oIkYn6WxdKXXdllsG4jUr+2etMvcac+LyTVpq3zOnJs4G+XqfAG5FmsXjTX4g
 0VqrOi2tOs3QfUicGWaOsFT3x1XBo9g3HrgsWW2nRIer9xBOUC7skfmn0DVDbZndUJQdJSP3FIa
 8Jk9DvL9q0Dv+Cryno66U7Y4xCvwt0VYOgoeFuzsmZGFyMSro8IpOJvKYnIjXr7U5WPFfv8z0xq
 uY+IhyN+6VHjf3FufI5mznCrzvg9l+dNGvls5Ej7xm9Wf83bZiYK98VgFBMiWRD8kas4gWkoMKR
 bPr/GsFS1lnyvHGgxRuAGrdCLMaJmYiV4Tm1szkySMpyNmSPPHOQPbbT4dyDAb8JTgvAsibpQt2
 vYdAOmgknPnzNBJ4r4q70I6T/4teOKe5XN+LyWqw7zq6txXRuqTfBu38J3DE4TMsZYpfs5latWc
 bHHdeR4N4H0hAdQ==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_085026_405707_FC781431 
X-CRM114-Status: GOOD (  12.03  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


