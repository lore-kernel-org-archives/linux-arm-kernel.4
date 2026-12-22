Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA92606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QY3t2HiF;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=JcrL02xb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tg1Jmz6m1gGdJM7rwUsx8P9bCB34SfNwZawl1W1C2yM=; b=QY3t2HiFYeLhqP
	NNQ4Ms/jnHUsrzyIvb7H8DVxV5WOWIMXQg/7AFi0L4xM67LL654rDKHgxmL+ZxqtcoSrNr2bbWMgu
	pTHK1kIgKq7Js7LGPNaclmA7VgtkE3spqIi+5ETq5j/ssl3kS/298A+CkjEDUbipzHLVbI5JDmVSn
	Oi7ppc4S0YGT4pw4NWAuGjoah+ikgRmbuB/h7pfRCjSfqQpZgwmODoifk2fPSI3Kpzj0WVuClqTjS
	fsnno8sGlQNaSP0hQ1/yDnkkDJR8btyV0cBV7CNEYAcarONOrEXZ14ffN8dcaTLDMDgr+SzldZmc9
	V6doNiDuFM4PvZA8A+8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfv1l-0000000A2Po-2Yvr;
	Tue, 22 Dec 2026 08:15:21 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfv1Q-0000000A29n-0shP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:15:05 +0000
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id D56D2B46;
	Tue, 22 Dec 2026 09:12:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797927123;
	bh=OdxoBMgdJChWbcbCzH6UX6tveqwpflm0OqTm+/3BPbY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=JcrL02xbFpQ88ls7EB8xDRDrZdyxKbRLPggAEN2/Yb8fpZJL5wmwqAsSZFNn+RzDH
	 gItov4FD7AZH3LZZZI+usZ8FVigblsf5Cdw52y/4FC4Xmrcps5rd9sPmDRjXafKcUw
	 kAI0n6fMSWkF6y6Fnsv5YbtQH1o4f3ORv78x4+s0=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Tue, 22 Dec 2026 10:14:19 +0200
Subject: [PATCH v8 02/11] drm/tidss: Remove the unused 'is_enabled'
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-beagley-ai-display-v8-2-fabb678aefee@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1086;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=OdxoBMgdJChWbcbCzH6UX6tveqwpflm0OqTm+/3BPbY=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrKjF4wWLz5BQMoYgICv3AKJ5uRJfbqEPPFOJJZ
 4/ns4y05dmJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayoxeAAKCRD6PaqMvJYe
 9b5ZD/9veROIsGBNXrOZdusUO8puL8v0XukYw2d9y/NooLpcC6QIh0EldtyS/BqTQdUvr58Y8wr
 1vqi/BVtxzbJ/VMNWSbkvQaIGBfnbuKwWFT0frXuxJJ055/QTL5hbTLmPuG465C8wf6SUiLC33c
 wgB80lGVp5vox6AJWzBn6BLl1CV0bL+tTs1516gxOr4clCCIAZ989mfoFrj3d2EVzQYiP3J2jNi
 fqGv/j/3tWFVoVF7ynWes8p1YSAJGx2YHFAesck708+ot3ZRVpybQ3LEyu7IDF5VnGrRugH7/vd
 ruMelzRu+AcrWob4+FfbhOMCANMBphD2083rM5+c6FDAnxoMN6MjsjHhZYiB84pPL0Gp29pUdOj
 T3MixNT6yyzwsSGuBOKx8e7Lu0r8SpsNrF+y2tWlBiIUXvkQP3Y4Hn3QOKLFruIBSqq1vl+c3tq
 KWsB7qEWtiP01qovp7zhtiTJv1YyBfN9wmRX26uPGrs5UR0hZ31M2htOo6gMW5jrgzad1pix+kJ
 yHskcosp6eskKcOavgqCaynSTR842M7K9xXrTb9jfOuFhAvUY9BX2Iu9pWZJBxPBpaNAPe2RJ+I
 5rlwu/v/tkVyOaHgOSr7olIyi7YeY8aRu51aMcStrFhvTpTRSBwPP8QbPlF29sWqe0Yo2Ju2v5b
 IIR11axDfRAVLQg==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_001500_413114_2D2DAF4A 
X-CRM114-Status: UNSURE (   8.62  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dispc_runtime_resume() sets dispc->is_enabled and dispc_runtime_suspend()
clears it. Nothing reads the field.

Remove the field.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_dispc.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/gpu/drm/tidss/tidss_dispc.c b/drivers/gpu/drm/tidss/tidss_dispc.c
index 8c4d7e148eb0..9705e25b4b6b 100644
--- a/drivers/gpu/drm/tidss/tidss_dispc.c
+++ b/drivers/gpu/drm/tidss/tidss_dispc.c
@@ -407,8 +407,6 @@ struct dispc_device {
 
 	struct clk *fclk;
 
-	bool is_enabled;
-
 	struct dss_vp_data vp_data[TIDSS_MAX_PORTS];
 
 	u32 *fourccs;
@@ -2721,8 +2719,6 @@ int dispc_runtime_suspend(struct dispc_device *dispc)
 {
 	dev_dbg(dispc->dev, "suspend\n");
 
-	dispc->is_enabled = false;
-
 	clk_disable_unprepare(dispc->fclk);
 
 	return 0;
@@ -2757,8 +2753,6 @@ int dispc_runtime_resume(struct dispc_device *dispc)
 
 	dispc_initial_config(dispc);
 
-	dispc->is_enabled = true;
-
 	tidss_irq_resume(dispc->tidss);
 
 	return 0;

-- 
2.53.0


