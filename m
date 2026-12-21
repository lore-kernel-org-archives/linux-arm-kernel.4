Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24072606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 16:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XOyi3FhY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qN3tzvPO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ou+by95Pv+rO+11SHq5c9WREcdFHOlFLtB8L0fMSePw=; b=XOyi3FhYh2vATH98v3VyZPro0O
	5X1hpbfVtxj7rq6+7VmdaBcopY0DF4pbTUHMPzA0Yjzwgco8e4VE3ETs4qLMbU1rhbYmIuke6uGTL
	zyKlP4AIQKHB2SOiORlCJHwZyrSgJnfcInFpp5TdEphAkLOMqqXI1ysogm/AG1iJkuEHiDQqGh1h0
	dABxM/hXjBDBL3qvwQ6BsAk/4bMs478cSjl1xDpHnt4NnWp+vQV05ot1vMETm7CKCBBrfLgJ45mxQ
	ocBiPCjjoFFQApnq2mqovpsUi+DP/mlSAC70+uCFxfkTyuEiryXn1YtNFJXRT24qspKsvdjMPmS46
	SgrkChyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgYb-00000008avf-3IQ6;
	Mon, 21 Dec 2026 16:48:17 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgYZ-00000008auQ-2KNU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:48:16 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so2564915a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871694; x=1798476494; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ou+by95Pv+rO+11SHq5c9WREcdFHOlFLtB8L0fMSePw=;
        b=qN3tzvPOdFfukfEyGeDcIO0mwNcNuE7+vmmQ5y7YXTwEhkkvSvnBn+vC6a87U0X6bm
         mlxKQs9Hsy22tjBoIQ4k/AjHHoVTOK8xHeQ9ouKwwFVlNGKJoPXSqukGquB+ptd3oQYC
         L3+fDRmc2CL+0Xh/G0tvWB1xqKl65RnptASTeniZxh00YZOO9nbh4GfKborN3HQr1NgP
         Vc4bh1JmbRjazGlZX5LVoBNFbEOFAaB5U7ZjcU2dLE68fSYUDblCmcYp6EJs2/qN3y9i
         MDibqh5Kef62mZHsbR4bFYXqONsyd1jMLXCC45m16KxAjNSeh8LViGUgYwmMXVyRTL2b
         u34g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871694; x=1798476494;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ou+by95Pv+rO+11SHq5c9WREcdFHOlFLtB8L0fMSePw=;
        b=0BuIRXEmzV/muY+u2VY1p5TPc6TXX7LtxW4oVwBvJdb+YyRKPBi31HUpfvBDzMnbjw
         O6AS+xeVwSMXwGw57bNhk4pufT2/7rC7SXsBpNuoGOTW6DHcAtIprs1JNSCctl/+8rDG
         Qs8pMBfOfVgL6drAJnAQne/Q6qaPcAJyxG2DYEW1dW5mmD0T74tdZoI3x84yAChatmiX
         yaUCUN8OTgmaiflrkexaR/tWvxv5AcR14WY/Cq4YOz3962XzOZiAQP9D5IggjQKEVRad
         in8Bj5SD6RXbZ+MIIyeiFzv2ESF+q9ybiYkXFSifhbOD/GGsGmRpHtfirgr5/9PfZmku
         widg==
X-Forwarded-Encrypted: i=1; AL+hErEUw5zu3rq2/OHKyU/JtGsWrZVjWaWCiImm7j0dWXdjQBPTbk8jbRPsCU1f6Yw9MrTwZyhLMSPOPUPvgetSu5CK@lists.infradead.org
X-Gm-Message-State: AB4q+uGaz3fqJsrzxxhL70CLFnonsyVLKv67HuHyIJAztYdISmdHZpOX
	Av4cS+X5LMcKK5IeeQ8YywcSYAScQ1tU3Ll9DVb9Aq0fJdQHzPzB1sCw
X-Gm-Gg: AZFdTZdbpq+MV/BSuUkn508VndFq3Hy5xYJUoSbwMLZod17HehobHUDKqpIUd8dxl6H
	HA8XbTCppyK01UDYmY6jDhTFYAiBPGrorLUy5BQaUCT2ydqE49Nbsj+sy7efDhPHtJ47y69iql2
	e2rLBSoRbAzIs2DahNxv9s/HPwm+StE4OuGal3pYQg6ZfORy7VLHZggvPhiOygKiL2WkArTJ+IP
	T4x+X4YEr89q4q4UuYNz6yu0GtVn5QGppw9hsIuH9ckfo/Djby+77miGnmMXBqxX0s3hZMZ9p8K
	c4YqIaAQxinI50yiJlMSh4EFTzNc2Lq7iza1RYepc4jQBvxd43Z9p3I5T/8LpIH3/HHbBsqr4gZ
	I/IibPmb87w5YmX77OtKsvzEK/1fPaNa835A7rxQTw8PxhUximTf2kMJSh1tkKuxyBeQx/TIaFH
	bpxxUlOkFWVJC6MGtIV+hczB6+HUL2JF5jIOUwiVjTskhvgQuHpRf1RyNMw6nqxeNz+sNlumeeQ
	KYEku7NUl+hkbLNwNfWzPugFDWpDb47kh8PeOTk/oHDn3YRpk/int98PbXdYW0f2hCU6VuAEzZ7
	/s6G3PM2LwJOZ7rxnRD5WGhFVfKaLTO3OO8WDJUgwceUjoQ=
X-Received: by 2002:a05:6a20:a111:b0:3e2:8f4:ce69 with SMTP id adf61e73a8af0-42cb399a637mr6770441637.5.1797871694465;
        Mon, 21 Dec 2026 08:48:14 -0800 (PST)
Received: from fedora ([103.176.18.217])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41ce04826sm6567652a12.0.2026.12.21.08.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:48:14 -0800 (PST)
From: Samir Alam <imlunex2011@gmail.com>
To: hjc@rock-chips.com,
	heiko@sntech.de
Cc: andyshrk@163.com,
	chaoyi.chen@rock-chips.com,
	damon.ding@rock-chips.com,
	mripard@kernel.org,
	luca.ceresoli@bootlin.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Samir Alam <imlunex2011@gmail.com>
Subject: [PATCH v4] drm/rockchip: rgb: switch to of_drm_get_bridge_by_endpoint()
Date: Mon, 21 Dec 2026 22:47:55 +0600
Message-ID: <20261221164757.62669-1-imlunex2011@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_084815_629652_DEEB3084 
X-CRM114-Status: GOOD (  13.22  )
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The panel_bridge API is deprecated now that every drm_panel carries
an embedded drm_bridge (see Documentation/gpu/todo.rst).

Replace drm_of_find_panel_or_bridge() + drm_panel_bridge_add() with
of_drm_get_bridge_by_endpoint(), which returns the downstream bridge
directly with a reference held. Drop drm_panel_bridge_remove() and
release the reference with drm_bridge_put() instead.

Compile-tested only

Signed-off-by: Samir Alam <imlunex2011@gmail.com>
---
v4: fix teardown ordering, drm_bridge_put() now runs after  
    drm_encoder_cleanup() so the bridge isn't freed while the  
    encoder still references it (potential use-after-free) 
v3: rebase over the (linux-next) conversion to avoid conflicts;
    remove dead NULL checks since of_drm_get_bridge_by_endpoint()
    never returns NULL, it returns a valid bridge pointer or an
    ERR_PTR() on failure.
v2: use of_drm_get_bridge_by_endpoint() instead of the also-
    deprecated devm_drm_panel_bridge_add_typed(); release the
    bridge reference on all paths (reported by Sashiko on [PATCH v1])
---
 drivers/gpu/drm/rockchip/rockchip_rgb.c | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_rgb.c b/drivers/gpu/drm/rockchip/rockchip_rgb.c
index 4cb12eb67a..a7ac4da317 100644
--- a/drivers/gpu/drm/rockchip/rockchip_rgb.c
+++ b/drivers/gpu/drm/rockchip/rockchip_rgb.c
@@ -14,7 +14,6 @@
 #include <drm/drm_bridge.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_of.h>
-#include <drm/drm_panel.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
 
@@ -83,7 +82,6 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	struct device_node *port, *endpoint;
 	u32 endpoint_id;
 	int ret = 0, child_count = 0;
-	struct drm_panel *panel;
 	struct drm_bridge *bridge;
 	struct drm_connector *connector;
 
@@ -107,12 +105,14 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 			continue;
 
 		child_count++;
-		ret = drm_of_find_panel_or_bridge(dev->of_node, video_port,
-						  endpoint_id, &panel, &bridge);
-		if (!ret) {
+		bridge = of_drm_get_bridge_by_endpoint(dev->of_node, video_port,
+						       endpoint_id);
+		if (!IS_ERR(bridge)) {
 			of_node_put(endpoint);
+			ret = 0;
 			break;
 		}
+		ret = PTR_ERR(bridge);
 	}
 
 	of_node_put(port);
@@ -123,7 +123,7 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 
 	if (ret < 0) {
 		if (ret != -EPROBE_DEFER)
-			DRM_DEV_ERROR(dev, "failed to find panel or bridge %d\n", ret);
+			DRM_DEV_ERROR(dev, "failed to get downstream bridge %d\n", ret);
 		return ERR_PTR(ret);
 	}
 
@@ -135,20 +135,12 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	if (ret < 0) {
 		DRM_DEV_ERROR(drm_dev->dev,
 			      "failed to initialize encoder: %d\n", ret);
-		if (panel)
-			drm_panel_put(panel);
+		drm_bridge_put(bridge);
 		return ERR_PTR(ret);
 	}
 
 	drm_encoder_helper_add(encoder, &rockchip_rgb_encoder_helper_funcs);
 
-	if (panel) {
-		bridge = drm_panel_bridge_add(panel);
-		drm_panel_put(panel);
-		if (IS_ERR(bridge))
-			return ERR_CAST(bridge);
-	}
-
 	rgb->bridge = bridge;
 
 	ret = drm_bridge_attach(encoder, rgb->bridge, NULL,
@@ -172,14 +164,15 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 
 err_free_encoder:
 	drm_encoder_cleanup(encoder);
+	drm_bridge_put(bridge);
 	return ERR_PTR(ret);
 }
 EXPORT_SYMBOL_GPL(rockchip_rgb_init);
 
 void rockchip_rgb_fini(struct rockchip_rgb *rgb)
 {
-	drm_panel_bridge_remove(rgb->bridge);
 	drm_connector_cleanup(&rgb->connector);
 	drm_encoder_cleanup(&rgb->encoder.encoder);
+	drm_bridge_put(rgb->bridge);
 }
 EXPORT_SYMBOL_GPL(rockchip_rgb_fini);
-- 
2.56.1


