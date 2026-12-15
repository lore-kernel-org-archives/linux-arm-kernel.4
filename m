Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26AFF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GkoEvnEw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q4rsLMuN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/4EYIPjAlAjpJZSRL1yajrU2F/aMIf7HIQeoWQFoI2I=; b=GkoEvnEw5rfC50
	UYnjq+eKzcThVbQlBoa3XwnVBCM540iyFDu7HEFCF26DaU2l8w1KIJPKtgNgBdPZ42Y6hYRWMzNqF
	AdFlM9MUU2qroe20C64f7C05zjGLFNjrF5Re8K2ThBlnIGiNyek83/unWOnYEyWbZ5OnkeHxLFSXQ
	aVyuGpZAfBnYUeVlKVIO+FjYzQJnrHmuMIVD2QIZRnnfBITXeB/NhxLX8Jg5LDPKdwvKWd/miYTSe
	2J+1r5Q+58T34Eimvq04dJW/bPxUjUTSBiZPod/5o/pURcCHEYrHpZwP98sDB81Q71CcKrbxK190e
	szGpzcAFaQ0ZnFnqPpgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWJJ-0000000BGk5-2V35;
	Tue, 15 Dec 2026 17:27:33 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWIg-0000000BGdj-0K6R
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:26:55 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f04f61282dso5632235ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 09:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355613; x=1797960413; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4EYIPjAlAjpJZSRL1yajrU2F/aMIf7HIQeoWQFoI2I=;
        b=q4rsLMuNp8E7Q9FjBN1d0oHVyRJZ6UDF3i0k/0OW2W44yW6wggdV9nlj8lc3WVhQT+
         ABeeBdc8+xp8X4Jr/YRn8L0t7mmGFqa1yrJWv8wW4SHckRf7WwWITeLLlxnw7unLQE2h
         4nrHYEyocuDcB/PXlBzkQ9ZogESLK6iXZ4FXwGHNDXtj/APpaHyjlypy7hz/EmPSxfHV
         eRpsuSAhbtZwQApunsuKc5ORxym2vWP3Kfl7Kfj+0c2G/GFnxsrjsTuQE/k5CJ7zW+yT
         noprd4EE7Cf2PLYg6XJC8bdwywF0KcnaCXVw10HpAXB/WmQJfdoB3Wzy4bfPy2fs6qyt
         QjiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355613; x=1797960413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/4EYIPjAlAjpJZSRL1yajrU2F/aMIf7HIQeoWQFoI2I=;
        b=nOhe7DMXiYMYA5l+//sj99l5K0daHTjXCEu9UfEAGp967zx4qVbQMT13GScwb+Daq5
         G9MsCR54BbYCGbnUSFBtTNm/H3pCL7ICe8fkRFrm5a5TPCxORvAtpIW+ijOU6RdUJX1K
         5/TvKCgk8sF4MijMuwao+f3f16n7mJxcbpRh7KZfGdzn/nsv5BdXKDuIbs04Lk/y8pL5
         uTft4tZUftZv1298MD4OmIbzo+lm2Fmk7LXoMc3bCQZAXRM4PzsWOZxaC1nrzdFKRlMd
         865fxFOvaAqrWAaQQtrO7jfifkriF8kv/Yzw+1LTsDCPYPOYWNVDzenDY8zOzV1bV33Q
         JLag==
X-Forwarded-Encrypted: i=1; AL+hErE4hdUbe95xwhw1Mi+Grkd6iHsEWgRGwLSzyURYnv5Od3XAdwZw4QU9mF/wbw+xo0PWXJg8/wXUmvZLrI4rOaWo@lists.infradead.org
X-Gm-Message-State: AB4q+uHE/40P3b1rqQAYD+RXl+dVB/nd/Z7uIgFhlsWc6VKWbKi9RYPZ
	Yh4cRgkM8zlIXjks/jdCiPACVlsGH8tRMBjuu9PUwldDbPRPRpgyvuJf
X-Gm-Gg: AZFdTZeVIfujvbiF3c1TFKY0QBr5Tc9XLw2kaaBT5R6URDX18U9Qt7mmdbQ2szcgfMP
	9/SYdG0s21hjaXWKdXD/GVr+n2Yo4OcdJmoRLqtG0C4eHHrNZruuW5TCNSgjPwD33xRkytyk1i9
	5BkxX1MRtcqFGBxuIjw9kweByH8zMl80QpISeN2Dqio9qphqPtPLTSsiHNI7HYu+DH59sJB0s4o
	Ps4RscouqlqbtdtyCR5ACXRzzwzAr+CWIcMS/WHyExPjI701DqdoKJYr1k35j9n8AoiIptlgSoP
	bjPdl213nEfAkN7Z9IBLDdCDzGMvbzrJIMvEhlyqPqWRRaidCImq9EVAoCZ+MHep7yCSfXFwGi4
	H7FUCRU7y5cVRwVwLC/giI/2yyCw3E5LOJywtx91Je0Rr2scpmE3ddFpslc1y4Bnt0KEhGLRYUd
	+50omtT4hcHKM/l/NJbjd5ZmZouJDn98oRCOY3DhTmnKIEWe1scvnEFSLT1099VWlXrFPM88dZQ
	IZZl0rnNLdo/+qymgaUOmPLPb5sMBWC8kKNXxoPSQzKBuZpjgtP+xlJBlEo+cwPw7U2f3pX1noP
	rh8YVo7TuO92yuVUsXvNdI4n03BT4nLCsMUCzOYTB/Jplg==
X-Received: by 2002:a17:902:f789:b0:2f5:46b:2279 with SMTP id d9443c01a7336-2f5046b2799mr26199515ad.26.1797355612933;
        Tue, 15 Dec 2026 09:26:52 -0800 (PST)
Received: from nixos ([103.176.18.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e488csm25342765ad.4.2026.12.15.09.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:26:52 -0800 (PST)
From: Samir Alam <imlunex2011@gmail.com>
To: hjc@rock-chips.com,
	heiko@sntech.de,
	andyshrk@163.com,
	dri-devel@lists.freedesktop.org
Cc: chaoyi.chen@rock-chips.com,
	damon.ding@rock-chips.com,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	luca.ceresoli@bootlin.com,
	mripard@kernel.org,
	Samir Alam <imlunex2011@gmail.com>
Subject: [PATCH v2] drm/rockchip: rgb: switch to of_drm_get_bridge_by_endpoint()
Date: Tue, 15 Dec 2026 23:26:18 +0600
Message-ID: <20261215172618.24859-1-imlunex2011@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215121917.1097704-1-imlunex2011@gmail.com>
References: <20261215121917.1097704-1-imlunex2011@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_092654_636802_BEDE7264 
X-CRM114-Status: GOOD (  15.56  )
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

The panel_bridge API is being phased out now that every drm_panel
carries its own embedded drm_bridge (see Documentation/gpu/todo.rst).

The driver currently wraps the remote panel in a temporary bridge
using drm_of_find_panel_or_bridge() and drm_panel_bridge_add_typed(),
then tears it down in rockchip_rgb_fini().

But the replacement API of_drm_get_bridge_by_endpoint() hands us
the downstream bridge directly, for a panel remote it simply
returns the panel's embedded bridge. Switch to the new API, drop the
wrapper and its removal call, and release the bridge reference
with drm_bridge_put().

Compile-tested only.

Signed-off-by: Samir Alam <imlunex2011@gmail.com>
---
v2: use of_drm_get_bridge_by_endpoint() instead of the also-  
    deprecated devm_drm_panel_bridge_add_typed(); release the  
    bridge reference on all paths (reported by Sashiko on [PATCH v1])  

 drivers/gpu/drm/rockchip/rockchip_rgb.c | 31 +++++++++++--------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_rgb.c b/drivers/gpu/drm/rockchip/rockchip_rgb.c
index 2c6ae70253..b248d6924d 100644
--- a/drivers/gpu/drm/rockchip/rockchip_rgb.c
+++ b/drivers/gpu/drm/rockchip/rockchip_rgb.c
@@ -14,7 +14,6 @@
 #include <drm/drm_bridge.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_of.h>
-#include <drm/drm_panel.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
 
@@ -83,8 +82,7 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	struct device_node *port, *endpoint;
 	u32 endpoint_id;
 	int ret = 0, child_count = 0;
-	struct drm_panel *panel;
-	struct drm_bridge *bridge;
+	struct drm_bridge *bridge = NULL;
 	struct drm_connector *connector;
 
 	rgb = devm_kzalloc_obj(dev, *rgb);
@@ -107,12 +105,15 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 			continue;
 
 		child_count++;
-		ret = drm_of_find_panel_or_bridge(dev->of_node, video_port,
-						  endpoint_id, &panel, &bridge);
-		if (!ret) {
+		bridge = of_drm_get_bridge_by_endpoint(dev->of_node, video_port,
+						       endpoint_id);
+
+		if (!IS_ERR(bridge)) {
 			of_node_put(endpoint);
+			ret = 0;
 			break;
 		}
+		ret = PTR_ERR(bridge);
 	}
 
 	of_node_put(port);
@@ -123,9 +124,11 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 
 	if (ret < 0) {
 		if (ret != -EPROBE_DEFER)
-			DRM_DEV_ERROR(dev, "failed to find panel or bridge %d\n", ret);
+			DRM_DEV_ERROR(dev, "failed to get downstream bridge %d\n", ret);
 		return ERR_PTR(ret);
 	}
+	if (!bridge)
+		return ERR_PTR(-ENODEV);
 
 	encoder = &rgb->encoder.encoder;
 	encoder->possible_crtcs = drm_crtc_mask(crtc);
@@ -135,21 +138,12 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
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
-		bridge = devm_drm_panel_bridge_add_typed(dev, panel,
-							 DRM_MODE_CONNECTOR_LVDS);
-		drm_panel_put(panel);
-		if (IS_ERR(bridge))
-			return ERR_CAST(bridge);
-	}
-
 	rgb->bridge = bridge;
 
 	ret = drm_bridge_attach(encoder, rgb->bridge, NULL,
@@ -172,6 +166,8 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	return rgb;
 
 err_free_encoder:
+	if (bridge)
+		drm_bridge_put(bridge);
 	drm_encoder_cleanup(encoder);
 	return ERR_PTR(ret);
 }
@@ -181,5 +177,6 @@ void rockchip_rgb_fini(struct rockchip_rgb *rgb)
 {
 	drm_connector_cleanup(&rgb->connector);
 	drm_encoder_cleanup(&rgb->encoder.encoder);
+	drm_bridge_put(rgb->bridge);
 }
 EXPORT_SYMBOL_GPL(rockchip_rgb_fini);
-- 
2.54.0


