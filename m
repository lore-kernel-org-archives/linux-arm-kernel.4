Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42135606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 16:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MgY0BpDm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI2hWsRV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=32jQBDfWlkwW5jPSU+h8iRzRa0X1hr2hOIDoXyL1xNA=; b=MgY0BpDmF2WMetnuaJiizBbH/p
	Iz9qPLncAMflv1Ea1RRI7xh0VMMEJuppFJb1Mil2Cnemilczln41Tmcif0G2UjWE7Wgj0VwnugYGe
	vPVvPpMRwaS7SHPBP7IHp58KRBH2ZlMJIwEJgrr4XabZWzIgkFXZam93ru+wdQphHiUi3gh6TDZUV
	AMMMoIk7cGg7ncb6QOwq5ObMFydHG94Db6o9d86uTmZ+ymzMcS6BhZVPDFfhhQwvMKV6ixOe6nSX+
	Qe7cIukh/FSgeUNaB6FOSPggG3zcijzBHhGyZl6VTRWqdWvIm61y4i61JZjFyeKG3mzZQWADLBaHu
	KlDIDp+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgK3-00000008Ys0-3pNo;
	Mon, 21 Dec 2026 16:33:15 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgK1-00000008YrL-3GjD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:33:14 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so2336301a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870793; x=1798475593; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=32jQBDfWlkwW5jPSU+h8iRzRa0X1hr2hOIDoXyL1xNA=;
        b=ZI2hWsRVKfJ20+hJtf4oq/PIQzNeVGYt/I+aCe9kOYbMlv6QQ6mXz6xJaHt0+nUD8k
         usk+YS0MvFXmUSYvYh6/El8kOrwi6Occ8w+hduQzGtjnLknxMtq6erFCzRKbGljk26d+
         z6CRLg5DwNkHn7fBUmM+2Nzpp4geWryDtfP5CACM1rsOoOaQvGVBrgC3RBJ/QYLkQKqX
         MczEQruFDap9IeXlNHrBD1kh04Dg6IJTBzerg1XzhMaxKutzuhSDSYEhK1L812YdzO1S
         1SPCZioeom8U8tfEZU5li4oRMv/aMBgnGQvVkPKqiTbinC80t9JEslt/n0YwdYOTFMYy
         JNpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870793; x=1798475593;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=32jQBDfWlkwW5jPSU+h8iRzRa0X1hr2hOIDoXyL1xNA=;
        b=p3ngxD3chLp0NHeWysqKB0e+Jtd76Kelvdvtow4D+C58DpA25mvegoObD3WWIGpn30
         J3UUMMB567r03NpSE1hzCgWa0Z/vpPsR3ygFk2pU+n0oOpE8mINB+cFyQy6SU+pneoP2
         KqU9QZQ2BDGolVXVm9VFShzSSlQ+V3T2t4N0tBDhFHNKASiyt7piPljYGWhD8yb17AUC
         gaP2i8sF7Fc6RYA3nrW8w4sxj7YKDWzUBc0yQtxpyvQpjhrHY5MWAamowSLEks/YN8xS
         Qs7kV5eBdfJIcK8MBJodH8qiJPxuWo4MDReqNImNQV/STbyowhLzBoMf9xgGYdRy5O24
         D3kw==
X-Forwarded-Encrypted: i=1; AL+hErHl7rX2Q7DtdKkJsJ/LvzXlptntho7q6eTj3++NsSi+3ZmccSVEfgP7cqlbWMw+NdBG2rwNQ7rpU9yoMwY0Ewyn@lists.infradead.org
X-Gm-Message-State: AB4q+uEu5rmRBK66oY7gCgSN5zkVY9ZhFPaW6la3WXxAWGs46sv4edBT
	mEQlJUfdX+bobQSdvdQDTAn8uWP6oTJrinNoHRAEfNU7pOABGTMrfP9y
X-Gm-Gg: AZFdTZc3QnjO8lUqCJUbCCuPgLjOEpYlBu0lf+Gv+EiAiE9OIazuH8uyds7MFxVQ3D/
	eRF+26HvPtLTzK3Gd4KS6Mspk+IlVOdLRF263pxS2qkPc4RUJAS15RrksV7Qardj1+PReoqrUHn
	rQS/ekWSR6GO4pQ9/N9Bce/VQ1VUQsV9uqmGyCXJbeUm7t2noI3QabHy2kYvVW196SHbcw4ihw0
	48m5zrz7YH6j06lK6FpwQQKBsONvbZFwm4VEZEH3PgXS2YaUlEZXcBuyAqOnz11hpiP7TRD+bjN
	g45H+xIXEznF6iX3Yp1ZXssLvo3cLqbXfJFHCFwY2kQxZmrmMvodaCYJXFVi4rjsR07m92F0qiE
	xiHvGy3VKLbyuxN+/EM1dYhy0sUhnKKV5b3hl9TeOfPtKTv9ah3Srj0yhQ6634L8qPJMUzCyzzu
	HlwG4PlPgRXCJh0w5GqSAdFFMpGhQDLiJeLRyJdGuxGrb9d57uHMOf7O/34iSF3WIjfJvSLQH0N
	0I+37eaf7Gl/ESK5UtjtCpzRlqPCH5j6oHKYoTzqRsd+rA9jY/ibmsQExjqMHZa81za6js34abV
	l45LDpM7vmx+TtaV8qRp5aNjJq+mPiVgaowB9U2o5EAg8ZQkshRXFowkN1sGoTU5gybJ
X-Received: by 2002:a17:90b:2ec7:b0:3bb:ab70:928f with SMTP id 98e67ed59e1d1-3bbab709300mr746010a91.20.1797870792515;
        Mon, 21 Dec 2026 08:33:12 -0800 (PST)
Received: from fedora ([103.176.18.219])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm10471159a91.10.2026.12.21.08.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:33:12 -0800 (PST)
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
Subject: [PATCH v3] drm/rockchip: rgb: switch to of_drm_get_bridge_by_endpoint()
Date: Mon, 21 Dec 2026 22:32:51 +0600
Message-ID: <20261221163253.60472-1-imlunex2011@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_083313_824514_086D9096 
X-CRM114-Status: GOOD (  12.97  )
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
index 4cb12eb67a..cb37927869 100644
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
@@ -171,6 +163,7 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	return rgb;
 
 err_free_encoder:
+	drm_bridge_put(bridge);
 	drm_encoder_cleanup(encoder);
 	return ERR_PTR(ret);
 }
@@ -178,7 +171,7 @@ EXPORT_SYMBOL_GPL(rockchip_rgb_init);
 
 void rockchip_rgb_fini(struct rockchip_rgb *rgb)
 {
-	drm_panel_bridge_remove(rgb->bridge);
+	drm_bridge_put(rgb->bridge);
 	drm_connector_cleanup(&rgb->connector);
 	drm_encoder_cleanup(&rgb->encoder.encoder);
 }
-- 
2.56.1


