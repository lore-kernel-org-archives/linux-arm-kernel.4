Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E98606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Lmc9Fd4;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ZUF8sOcL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kAuIF+0Ygx0qglF/scdiM7X+r6l6U8TCyvkLvQX926k=; b=2Lmc9Fd4PBOOIe
	FustPqwKAIPMmC3jSMyw6PnrxSWDd2gXBHRozjFHifxzwercgUQQuPaSILxwwzpOVodEXqjDfgyhs
	m8TQXWjFybE0VquL8nXD3Fy6hSzJKcLzQmLlBQqVx+/EPS+3BNLFvzBVpA1MhkZqievohbkKwzfED
	g/3n2ijxx2O3xHvz+nhJsrQgwYT9U2eIbwl1ecFDJEp1xsOeV1UhbHpV5WxxV1qkKH8gWYPRr1qRc
	TVjO9Kue+JHQiitHFLVVTxz4Ks0xEDB2ctyIcA3HZ4R492HmelyJ7MFJ4HIFpYHwldjyx+Htjgbat
	4BT/NyZ2L+Lz7ghzu9iA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL1M-0000000CmGU-1SCL;
	Wed, 09 Dec 2026 17:00:00 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL1A-0000000CmBm-0Swz
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:59:50 +0000
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 0F6BE802;
	Wed,  9 Dec 2026 17:48:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796834897;
	bh=kKfwr8icRvo7v+88ZrFv8YYcOHyH4DrLlxufpQPOLfI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ZUF8sOcLselKfSvyGuisLxaKsFsjnNfNP1WatRw6AvwJLBkYpxuy9+qlgz1WD13oA
	 UlmddMoCFgO1bwluGa+TymsYagjESAT3wbvBHi/68cxinYvQ6ghFUSmKAoZTrG9+3h
	 UiNI5SGucK3EtSFbPSOkZ3y27aQUQhV8RULOa7Gg=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Wed, 09 Dec 2026 18:50:26 +0200
Subject: [PATCH v6 03/12] drm/tidss: oldi: Remove the next bridge check in
 the bridge attach
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-beagley-ai-display-v6-3-191e4892223a@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1045;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=kKfwr8icRvo7v+88ZrFv8YYcOHyH4DrLlxufpQPOLfI=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGYbryXvXlgq7RckXrddfvBcjl4JEXqnmlGZ2t
 hRRjXszDBeJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxmG6wAKCRD6PaqMvJYe
 9cabD/49L97NPgkgybFnjqoCEz1zAYhNQRGUlrzPRN9hIPKUT2sGBGUpfGxovtRKsiOH5jcTC+L
 QHaEpvhWOArp67F1NJuzhF9mHBi2xe335FqfgJHtcVCEqS/5p8nxRB9qej/d7YlZ30uscfk543e
 Ab86shygaHV2vKXUjGFfeCwlURcRZLO5wSqVFP5ynPwe/q2HUIPajkV/XsMdZCJj7QFoq0NhsR0
 hJmxLDsJGyC7qE57jfqjKNjAgqQsvoLSTqOvl+mpw2CfVX09QMWqF0mPiVYAW4M2H9bFVZPtiAJ
 vUiY0wm4G9r/41OXNqs0sZLGGYi7vcWvYyHEuVUA/dEdB2g9VqTpA7rKKKjj6g01l5cQ052N2eU
 svKr7hoMfMeAfRxi6bA3H4QiMg0+TLALNmJsCl4zOLVgDHA2vZ/yYJEJ6gnTV7aySl1BCGK/HFY
 DWxZs7Vb+1EkPD6wrh8BvJhkSQ5QJaaoHbyffzpI3hEX78c0L0H/Zft/IQb0a+EJ+fxBSB/V/7q
 EEEI4uM99UTaHvCvRDYCRthTfukUcTIPeGumEQY5yRkeUQDPEd/8d0Bu/gkP7fWXwjBXESWzj/M
 jq2yvh7iukT5VJPZl5bUWt+AEAgjabnZYdBhuYfw+cZpruiRo8iDc7oTxs2Itcm2T+ZW9mwVc05
 xfuju2sg5p8Kd9Q==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_085948_317600_0510B9B6 
X-CRM114-Status: UNSURE (   9.80  )
X-CRM114-Notice: Please train this message.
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


