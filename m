Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FF760A2603
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xrtxr/ki;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=eP/MitzY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tg1Jmz6m1gGdJM7rwUsx8P9bCB34SfNwZawl1W1C2yM=; b=Xrtxr/kilOD6i6
	1a6lWXgr9njvQ7orNDAfIVEC0Pqv0hm1TBuybXo8yErwAQNOr9CBdAuD4H5ef7xbyZqIWdmirOPyE
	F6u0qmlmbf58Yi+oI6MHQUDttsOJW+5iEMibAbhhT5X2R3W5bNu5LuQXz3O10Lf8lzIPGIdfpQuBm
	5CPamlEWdXOWmW7VcMNZfXbhbljEHzSMReRaNJ5GhUEEH32u+bCx7fzRHZQujbuTAKNCSU4Vmwabo
	XPxGZSXEkJhl5GNaJbi2Qk1sZl97nND7511ThToi+4LOIidGMpphC1fKxP4R+//z35x6IqSP+vo0e
	/+h/z39VvIwRzAB7wfHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEgT-0000000HQpw-0pfX;
	Thu, 17 Dec 2026 16:50:25 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEgQ-0000000HQnu-21Hm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:50:23 +0000
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 36323C59;
	Thu, 17 Dec 2026 17:47:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797526050;
	bh=OdxoBMgdJChWbcbCzH6UX6tveqwpflm0OqTm+/3BPbY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=eP/MitzYH3+k4b5zfNbHJMHPI/zg6et8Louo1hr9sNdEalsi4ZceC2S3ZmlAOtXYh
	 D6wVbJye8u69+Q+sycE1cKM6NV6W7mgtFbFycpwvU47hJaaYLmz+gnBSgbgKFbLRXp
	 7E97PiXqWp0RPJ1ElHiIRHmwYKcFOsoVXk/oDIOs=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Thu, 17 Dec 2026 18:49:50 +0200
Subject: [PATCH v7 02/10] drm/tidss: Remove the unused 'is_enabled'
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-beagley-ai-display-v7-2-cc226a0642d0@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1086;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=OdxoBMgdJChWbcbCzH6UX6tveqwpflm0OqTm+/3BPbY=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrJBLEZwyFeXdudDucUzg3eu/Lq0yCdtKaRwVp+
 1xuBLeD2c6JAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayQSxAAKCRD6PaqMvJYe
 9QU1D/9whXHiOblSRPKzIggWPTVxPod9SPB2LYLUTUzvvZg5l3rDF+lQO5p+qPjsf/RV0YHT3b7
 g3LvUi7LWFGTmoINqpp/GG8VV1ppbn6+Wwqe/mX6x7XX6ki575Sfa6zo5qJwTCANy7kDfNHRJxw
 8gi068S1KlV0DlOxqRTGWBxiVebVmS0CqlBma2bqdkRWCAJLXxfiogOK/9hgj+8g87lbi8EeXA7
 Vax4BTuLU1146hjM/P9ldyGmWn4UFVBt2jMOVjPUukdukgRG+HBy/WfWkL6THWkOSQLWGtBjTH6
 8rIeImzvoWMd+uaOT1zW87XXMx8pMdjiqARX+OmzU8ojKKMYYNBHVkFLtgATDDNEhPf0G1ZDs23
 hjyQ4ms74CyM2Ty4x6dus0kuhb+34vnT08/eo+eP1wsW+Dvv1gCgkx8zvLqMhp68j2i6kXUFhmh
 j4FFjwtSNerN7XF8Jn2uasEn0xPGaM/e+rRrZ+uGOYJ6IDTCIhUji7FIj5I6A4HOOcnJNJX/8EW
 LtPvOGdikh0c6vrEEB76bQWAm+kkRwXRYJpaJMA9mS5oOuXu8nvrivcqIpLaWnvGYa4YvYWfvco
 VPRVVn5M27iFKqPz76OUQnEtT2Dr7j0zlkEadIYA2OShn4cp90XakraM5gbdwVanE4d4ZjkIYB6
 JuExpL1Pgsyilkw==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_085022_695357_378B8447 
X-CRM114-Status: UNSURE (   7.91  )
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


