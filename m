Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB123606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 13:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RTiEZFGN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=knIiE+97
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:MIME-Version:From:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4gqhXsdYrgLOHT3GPcTe3fXz/iiXZ11T2VzRs2ldoWY=; b=RTiEZFGNPxVP+pQ2VJrCTRzvIf
	x3oE7VHoL6kooADwPakz+m8NZJKS87Ib9IA0ogURUj56QQEqx7wNpcup1VJI/Wuj/G7YBiFl3U+/2
	exuv8DxEfP4FMT5DJMVXTOdgJsnhiu2VXI7JqJWXaI9H177Zx8/6R9nTVXyNkl1OrPa5oxs0MYbN2
	MQxVwK9gr4pUgMweH0JVVzCTrtLYUvJ/fPCydHhGpI+qznupF/3pO6l0M6KZ7HAaVa2sJGQFhm2lq
	FFxIfbOK6uMG9qXlCJU1kjveZBZkmmcjF2eBGfa2ZAnHG6tYayjqcH1yRnRPddHwKrVc1fyKZoKIe
	2tSaDn+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAXm-00000002Izr-2ZZq;
	Mon, 28 Dec 2026 13:13:42 +0000
Received: from mail-lr2-x0a.google.com ([2a00:1450:4864:38::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAXk-00000002IzJ-36AY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 13:13:41 +0000
Received: by mail-lr2-x0a.google.com with SMTP id 38308e7fff4ca-3c81b62f0e4so10018631fa.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 05:13:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463619; cv=none;
        d=google.com; s=arc-20260327;
        b=LepSIZqU2P6Jh6LfLaAfF7w223rMQtxwEU8fCNI8qgcwh8yUTjT+utUdGCQUCNO5GC
         85sIOkVb8HTlNW8e0/xik7WBb5Mflw0WIyYYKZdphEhqrUmvWFcweSLFG2Oq9Yeo8QR6
         /ibDv+CG4RKPK0jQhrRAVEnnw9h4qaMQAzFd+e0uHpMuU8MrWQqMJkRdQ3BLoq3NsK8B
         YWd3MxPlaI2de4E928UCKq+5fiy8PT0bn46arW7MW3M7nXoPWWYBqT4XuA+vXuqrW90H
         /r3qATxpxdIoAsoFfYwwA2QpNiEOXJ112KsxxhWkdYvnnY3jpXx9+Bte17BF4jx2z7f1
         pBqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=4gqhXsdYrgLOHT3GPcTe3fXz/iiXZ11T2VzRs2ldoWY=;
        fh=N6hKWsZL2ECn1KUnI9+cLaVCk4pNBrS+DdrDP3307dM=;
        b=DPm/I3+e2zHs26D8y43m5U57kfRv1/69qFNL9fH8ajWbMj6iVqaSsDlm9R6wXO4zq0
         9nWAW/yRegW+4oPqYBUeqECcpFbQNYs9kWSK6jHVAtmKbi8hVFJMHFLjlv30GdEzTukU
         fqTXpa0WnYCuQSjnppP5RxpKk7Z+UOt7Kl+pYo5GYw7Ce1Z0qxzD9MpNZCDg4Ugw+fiX
         sM98QmLh8M2medl1IFOzVAL4DCvEDZyAhcsd7gwuARILcThRteLoUQ8KpHn5UEgH+fwI
         y5LR4EyLXBT4w0Z9tNF6Tpe9k0PuKAhbrax5VOxh+vONeMl+Ite3V9dfpT/FmWPwHTCC
         qhqg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798463619; x=1799068419; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gqhXsdYrgLOHT3GPcTe3fXz/iiXZ11T2VzRs2ldoWY=;
        b=knIiE+97mFNAe/Q64iDNEg45jn3M+OSkJ5Jd5Xt/BaauQKlGT5QclRq7gz2Xggj74t
         S1OWAeMRlGZPH86+67kByU+LrGpkJRwJacw/jv16xJ2RK4f+m7x0KATgvqX5/PA/odO2
         ovG4K+h+L1IFZaPwGJLLMbHqlW6mMxO8aqSmvIMYs20O82wHjQc0BVMLxqfcAOJipoud
         pwNkmvCdg4lS9RP/zxiPU5arlRwsAl3b+Tnb1gt56fyybRi0+bRjJZpn78pTOQdWWGsf
         cZiCI702LCiWUlXtLtQPVRzB8lPNUfnAoYkijjzbGn+85N1Xkub714MM/yvzj2A0ueq3
         0Y5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463619; x=1799068419;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4gqhXsdYrgLOHT3GPcTe3fXz/iiXZ11T2VzRs2ldoWY=;
        b=PYWuli9BlW63l7WuoGUp1TOS5sCJcKatK/ICA6LYguVGZM+aORhty26iaZAuxQ96JD
         qNsix5WmwwNrlY209Ymmi4LBS7XEWI1BIGpBG67wSWV+HljowMw2C2VZletlUsFKlAD7
         8+U/g+iwc92J05eunkBHSB6soEZRPdWKCzFkEqAPgwaoC19ULCBZxeIWOKSBWqOTb6z5
         onTK3I+bMwFMvJ/2UeLx4TLZk4fpBAngf4/YVHR/azLnS/gx39tZ/ylBaqN2SD5WzDPF
         woGSdEt2qrkeDBytcDugRQrXuuh861W3nLVQrryOK415BibkvagntdN42XGCmWK8R9x1
         EPhw==
X-Forwarded-Encrypted: i=1; AL+hErHDqt2WFU5uizAqyJvV6Bi7x67lRZIImGEgLAImH4B4aZ7xCCzpvPmDSrIonY8zoz42ZgtG7EVx0Kn4Zn853wMl@lists.infradead.org
X-Gm-Message-State: AB4q+uHMPRVWdTcF7el2zoKB0fgVFr27Ud3EwQt2Fz9zTqr+XC80S7Gz
	EI52k+U1HhYgcMLuJJm7KVIz2B5rx0cAyP4kC8eUlk1RxoMM7mMBJb9oiUcxvBYZqg0hkVNVSkC
	69DVlWwT0u2ln28ztnQyVNHoftxwdplE=
X-Gm-Gg: AZFdTZcuWEfht9xd1Mfw3I5uSPlI9qMA0U4VwF3erTkb7ez3McrNgKUu/2ASqGqGEH1
	Vufllb3+X3wEta60w8i7WuLBj5JPqrUI2JYNQPjmyR8NKf/dJBlXCyRoK8q+/IqUJ8xyz0EauX+
	vM5QYiNXdiYQVThRL+tXTaAFMTWdJWjzbDrpcg2tUhUKdkJ+5huI2UCElKPvXjtSeDzhsFfJSjH
	WxbRWxTEE/YkX1c3hO+X4ZdnF4RzlZYmNjmeSosSSEPos8ic7Ry/UNQH0+M5L3XzXg+NPSZXiWe
	g7Dx6vDg1JK9rLbLs115u8BiR/pDk97EryG6Og7kuas8VeUcLxQZadUm87O9hASBk1FPdLWfvKI
	ewgZltIhvKr+pi7ehcJD0rMweBpROjnWrLnWuncM5VVRsiuhJGdayN81p10ID0rcr1rV3bz7MLw
	Qw8TpWFPShiPHOyg==
X-Received: by 2002:a05:6512:2513:b0:5c5:c52c:de32 with SMTP id
 2adb3069b0e04-5c5c52cdf95mr3898061e87.7.1798463618537; Mon, 28 Dec 2026
 05:13:38 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:13:37 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:13:37 -0800
X-Gm-Features: Aa3M54pvqZ62FFveBRptqIDG_sf9f6mvNzbEzmZ902z68ij7v2fhxCbKE6rPuD4
Message-ID: <CAKoTxXPtHG3ch7qytx-D_fdKm=aZesh+-BL8qC7=YzGoUx-6VA@mail.gmail.com>
Subject: [PATCH] drm/xlnx: zynqmp_disp: use clipped plane coordinates
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Michal Simek <michal.simek@amd.com>, dri-devel@lists.freedesktop.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051340_815363_C6A58CCA 
X-CRM114-Status: UNSURE (   7.36  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

zynqmp_disp_layer_update() computes the DMA dimensions from the raw CRTC
width and height and starts from the unclipped framebuffer address.
Plane clipping from drm_atomic_helper_check_plane_state() is stored in
state->dst and state->src, so a plane larger than the CRTC still fetches
the full requested rectangle.

Use the clipped destination dimensions and
drm_fb_dma_get_gem_clipped_addr() for the DMA descriptors.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/xlnx/zynqmp_disp.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xlnx/zynqmp_disp.c
b/drivers/gpu/drm/xlnx/zynqmp_disp.c
index 0753236b9546..70621e62fce5 100644
--- a/drivers/gpu/drm/xlnx/zynqmp_disp.c
+++ b/drivers/gpu/drm/xlnx/zynqmp_disp.c
@@ -1165,10 +1165,10 @@ int zynqmp_disp_layer_update(struct
zynqmp_disp_layer *layer,
 		unsigned int width;
 		unsigned int height;

-		width = drm_format_info_plane_width(info, state->crtc_w, i);
-		height = drm_format_info_plane_height(info, state->crtc_h, i);
+		width = drm_format_info_plane_width(info, drm_rect_width(&state->dst), i);
+		height = drm_format_info_plane_height(info, drm_rect_height(&state->dst), i);

-		dma_addr = drm_fb_dma_get_gem_addr(state->fb, state, i);
+		dma_addr = drm_fb_dma_get_gem_clipped_addr(state->fb, state, i);

 		dma->xt.numf = height;
 		dma->sgl.size = drm_format_info_min_pitch(info, i, width);
-- 
2.98.0

