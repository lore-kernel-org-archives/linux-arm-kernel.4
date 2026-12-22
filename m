Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636EA606A69C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V1UakiHM;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=QPsQ2eG+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7E2gO2dcLm3Dv4HOAaY/NCTgjblDncyksUTyFesFuhs=; b=V1UakiHMpou1r1
	AleTRDp4dp5K7QPmTdcMOoNq2n58E/53p8R6g9HpAlycR6EYtXxoqHWvojZcWdsgHVD7Kp0x2eHma
	yYbNZEwe8AXix+WaWlyXY2R5g4YTzHdMqVysjzChYvOJR54JSI+EUAO9vW48lUe9E3E72r0Shm4lA
	qAFiMNcTOYvmWFePR68PJHafXdIxEV0Y2uqIiyPYQOGdqXJqWiaZDRZv3TQ+LAC5wufPY4z5KwbcJ
	Q+KlEF60BPBMgWHHOTF8BYmyw0lii7ybGal5CTWpO2Nieb7iMGBO100zD4PrgLFubDa8pr0IY981l
	VT+uSZXsmmrYmaz0FDeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfv1m-0000000A2Rl-1mKU;
	Tue, 22 Dec 2026 08:15:22 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfv1X-0000000A2EE-1776
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:15:12 +0000
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id CB1F6177A;
	Tue, 22 Dec 2026 09:12:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797927132;
	bh=CAeEUIpNmV+DzBdHFT0ji1HJI15nVBUu1dThimXNH3w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=QPsQ2eG+KRLiwBJ7aGNJzY5+qqWiJv8sMS1K0/YfS4WX8idtuGae7ywLC08gPA5lY
	 mdc+TILJHbHa2Yu5qh1j8C6LM8Iy7yy7VT5zaTOjZ7v7J7E0FVGd/Em6Oje+UcZJfC
	 dD7ar6c1HJZjCE0KKJSpaElKgmV4EYqe9IMOiFx4=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Tue, 22 Dec 2026 10:14:25 +0200
Subject: [PATCH v8 08/11] drm/tidss: Remove the global dispc_common_regmap
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-beagley-ai-display-v8-8-fabb678aefee@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3735;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=CAeEUIpNmV+DzBdHFT0ji1HJI15nVBUu1dThimXNH3w=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrKjF6tSylTZ3o0gJdTNhnEk5MnkT1dpN3x0E93
 w4x9pUDi/iJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayoxegAKCRD6PaqMvJYe
 9TRVD/4xF6gBILRNasmffVrhOYmhK4PdemTOa+MVfLkwI11s7ilYmQVpYWRdkaS4J5uuBwsOqhW
 f9PghqBt9n4kVOBOdsvlqzdIQwJAu/7tYcavoGdmZ3BWoEArP/EaXRtffJ/PKxbdPpjdBoXD+l1
 18Vc5IwvsR6Ybhd+PPdRV4VatPZIKpkzsbNGJeSCDxh+04qPOGxlbDTVBltoEA1tGYDYO4I6h7M
 /H/oK71KcnkQX8uPa0qbD717zzXGx5mdLN4L7GVuOXDJnSPjMRbe1F1KP+RQpHw6X2ZyS9U+BTG
 0kXDAE9iqf3Mz06LUDkEvG9pUciPailE3clPJRw3AOW3JAk2/FfJthwEd8OHEa2wfcKoYqIRhd6
 qUBW0bG64skTYMvBhzU6psEanbPkOIW/NiN5KT2Yg/yvzRAhWeItngdWdc8AXTH+EcCGVKTK4a5
 Ey19qI3lAPx7mqY9PlQXciIBtxE3OJ3vxY0xFdWt6VwfdcGihQmbDM0QDkzS57o2EvB/WpseBqB
 IYWO9/H2ucSuhP1UAH5M8c7SYfLGgMNaxF6bxyTzY+jJaNa++BEDOpe9g+JS7vyZRay05DjK79e
 RUNTj+XIs7g8+KNU8LoXoh9p2nFO+9+FT73uuTR0kjXllk17xemoWQSu1CPQaKPnzegsmJQp999
 HxkJv16kazAqe+w==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_001507_517770_CFD2E3D0 
X-CRM114-Status: GOOD (  18.92  )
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

The offsets of the DSS common registers differ between the DSS versions,
and the driver handles this with per-version offset tables. The table is
stored in a global dispc_common_regmap variable, and set during probe.
This has worked so far as there has only been a single DSS instance per
SoC.

With AM62P, we have two DSS instances, and while they are identical IPs
and thus have identical register maps, they both write the same
dispc_common_regmap. This doesn't cause any issues, but it is rather
ugly to store per-device data in a global variable.

Clean it up by dropping the global variable, and using the common
register map from the device's feature data (dispc->feat->common_regs)
instead. Accessing the registers thus requires having access to the
dispc_device, and to keep this change small, the register access macro
is changed to access the struct dispc_device as a local variable
'dispc'. The only case where a local variable named so is not already
present is tidss_configure_oldi(), so that function needs a slight
additional change.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_dispc.c      | 11 ++++-------
 drivers/gpu/drm/tidss/tidss_dispc_regs.h |  8 ++++----
 2 files changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/tidss/tidss_dispc.c b/drivers/gpu/drm/tidss/tidss_dispc.c
index 9705e25b4b6b..de218ccf918a 100644
--- a/drivers/gpu/drm/tidss/tidss_dispc.c
+++ b/drivers/gpu/drm/tidss/tidss_dispc.c
@@ -383,8 +383,6 @@ const struct dispc_features dispc_am62l_feats = {
 	.has_vp_control_dpienable = true,
 };
 
-static const u16 *dispc_common_regmap;
-
 struct dss_vp_data {
 	u32 *gamma_table;
 	bool dpi_output;
@@ -475,16 +473,17 @@ static u32 dispc_vp_read(struct dispc_device *dispc, u32 hw_videoport, u16 reg)
 int tidss_configure_oldi(struct tidss_device *tidss, u32 hw_videoport,
 			 u32 oldi_cfg)
 {
+	struct dispc_device *dispc = tidss->dispc;
 	u32 count = 0;
 	u32 oldi_reset_bit = BIT(5 + hw_videoport);
 
-	dispc_vp_write(tidss->dispc, hw_videoport, DISPC_VP_DSS_OLDI_CFG, oldi_cfg);
+	dispc_vp_write(dispc, hw_videoport, DISPC_VP_DSS_OLDI_CFG, oldi_cfg);
 
-	while (!(oldi_reset_bit & dispc_read(tidss->dispc, DSS_SYSSTATUS)) &&
+	while (!(oldi_reset_bit & dispc_read(dispc, DSS_SYSSTATUS)) &&
 	       count < 10000)
 		count++;
 
-	if (!(oldi_reset_bit & dispc_read(tidss->dispc, DSS_SYSSTATUS)))
+	if (!(oldi_reset_bit & dispc_read(dispc, DSS_SYSSTATUS)))
 		return -ETIMEDOUT;
 
 	return 0;
@@ -2937,8 +2936,6 @@ int dispc_init(struct tidss_device *tidss)
 
 	dispc->num_fourccs = num_fourccs;
 
-	dispc_common_regmap = dispc->feat->common_regs;
-
 	r = dispc_iomap_resource(pdev, dispc->feat->common,
 				 &dispc->base_common);
 	if (r)
diff --git a/drivers/gpu/drm/tidss/tidss_dispc_regs.h b/drivers/gpu/drm/tidss/tidss_dispc_regs.h
index 13ff00696c2e..d0dfc3ad326c 100644
--- a/drivers/gpu/drm/tidss/tidss_dispc_regs.h
+++ b/drivers/gpu/drm/tidss/tidss_dispc_regs.h
@@ -47,12 +47,12 @@ enum dispc_common_regs {
 };
 
 /*
- * dispc_common_regmap should be defined as const u16 * and pointing
- * to a valid dss common register map for the platform, before the
- * macros below can be used.
+ * The offsets of the common registers differ between the DSS versions. The
+ * macros below look up the offset from the common register map, and they can
+ * only be used where 'struct dispc_device *dispc' is in scope.
  */
 
-#define REG(r) (dispc_common_regmap[r ## _OFF])
+#define REG(r) (dispc->feat->common_regs[r ## _OFF])
 
 #define DSS_REVISION			REG(DSS_REVISION)
 #define DSS_SYSCONFIG			REG(DSS_SYSCONFIG)

-- 
2.53.0


