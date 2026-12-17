Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAD4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MftOPBFW;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=cUM5/MCp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kAuIF+0Ygx0qglF/scdiM7X+r6l6U8TCyvkLvQX926k=; b=MftOPBFW1yfWN8
	eG3aLZtHyrZi+ky3sYIb7ZpyIo+nZ0ZZWo15SD1CDBUFFn+w4MzDJiVqUt2fHG0B2rw66ymjVGIfV
	zGYxsMSaI+b0/qSIG22ReWuQJM9YXXhlEn+w7SZHlxof+saDe4npPOwGFkDFgfDIe1rFFnwqPzHw6
	2kliFsNy6qvvMbcQ0CoRih1Fy9SYKCCR0OIoiguidQpUbtYl+25vCnPC3B8+LkYRd6DsgS7d4WBzt
	YBa5rYQnEmzKsWjqr2g/oY7gtfBvZVeHiLn/Y6Ut9lCYu9D34gTZa1xKIsvPxpse7fzFfU/BBGUwJ
	9gsEEGLTlV9vX6Ypc95Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEgb-0000000HQv3-2skW;
	Thu, 17 Dec 2026 16:50:33 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEgS-0000000HQoy-4Azq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:50:26 +0000
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 10AB21716;
	Thu, 17 Dec 2026 17:47:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797526053;
	bh=kKfwr8icRvo7v+88ZrFv8YYcOHyH4DrLlxufpQPOLfI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=cUM5/MCpcKDhOZ1uPT4d4z0x/yvE9qwveWzMOtYdv5W7RR7l3B6pxbN4TbpLh7o7I
	 iFp6NllHQGA5LSyF76SGF7eESWR/ZTpEFEdtSC/3c0sY/eO+6n48iCozS52Zw/qUPD
	 +5D8R/jIwke/Vx4+pmJ1xeRKzKfF+JmndM7QON5g=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Thu, 17 Dec 2026 18:49:52 +0200
Subject: [PATCH v7 04/10] drm/tidss: oldi: Remove the next bridge check in
 the bridge attach
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-beagley-ai-display-v7-4-cc226a0642d0@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1045;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=kKfwr8icRvo7v+88ZrFv8YYcOHyH4DrLlxufpQPOLfI=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrJBLFBvzy3vmeRO87iScjJTQ1LmGX2bigEC5O0
 seeSWtFXjCJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayQSxQAKCRD6PaqMvJYe
 9XO3EACovx9rlCJugwRveuQGSHmzPGg1qccBZm61khBehp/gzdI3B7uFas9SU9Lbk4jpO88L1ua
 b1mdGiQ0+R4u5YH5kpV7abv0Axm0VhkrAtEwBBpb3tyNcR1hPV1rKUqnAq55HPFHIJznOLrXIxX
 mgYYTmH7MTJ+ppvlcaS7JJ5Ld2AkuWfIzIy85q2VjC29l4x5Ok9VIjLKa4At1vj4g8kGCnyAont
 ++iNe8NrT68m67bi5UZ7sHLOh+hYc8w8ypljkfD6WeBryXXr+dtzfryx3aHo0TbFBhUUdShKpL7
 MOz5o1dPzH0fSnjl1YaBb5W0/s9P67SlPE9YdDqMXaHkHI//bMmHQhpUVStsp+MvTFH9lAUpn/E
 F5wArMeGKy+RKhomzM1iA+yM/Ww2KBiVCnQ81JmHUNDqbBAxobfEbj5KTbvFy/gdQWcUXsdBv2W
 19a/rhFeh3OqFSyI6MhjEmFgvb/k8FkWBDkdDKSj08TV3/241geFyzGcaHNiEx0Q/0iYkoUTw65
 /mjF4oKYm5tv9TehaZ2pu5Nl7GMYOgTHbuGBqNhQHWfJc+SEfwnvWv/Lsg80rly0lddebv04+iK
 WFFJ1gq2/Aw03yE8NSomBN318Ht5R+khMgQJbALwYhCh10DMYld82x2X3W9/b6WDQZE8R0I4jXu
 11znQ6RXt3E8eGA==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_085025_236179_97638D3F 
X-CRM114-Status: UNSURE (   9.28  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


