Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBDE606A682
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FI5h/f3z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=N4dELXNc;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RKxBFalN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=; b=FI5h/f3zEcb5lR
	z6aAGYI9m6UVSfV848Ikcgl6L7qb2EOi5XPOTW9zpRxc9AL+ca7uUdnMj3f28NuPynvf47fSQpery
	es+3z07FfZdropZAySzLkhTjX6iJN6W4XAckZLpU0OLhZkCY32UVp2lJA9Wp9hvOlpcnCbZl/9Ruq
	WcoiH/cu7WnUSoOyAzbcmQzB+0u08ZivlgsLRTGnozjmIjMpb+iaBvUr1hh0riAegWt6ukvzh+R1b
	lo8EGLqMxmt1PRsntCkyB91b+TSn5cS6lug9tMg4jwJzpNo4V6NmT7tFHAlCzKNHtIUE7xFdeRdZX
	ITIeCJr7m4oW2Rs9bddQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNp-0000000Flk7-0oy2;
	Thu, 03 Dec 2026 19:22:21 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNj-0000000FlbZ-2rJK
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:22:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=; b=N4dELXNcDsHWSYRsh/+T2ufDCT
	jzffczwnqDrYGY9StPtYJCEgcLDyTJ1bRzateC3sky7VuN1WEu4s5sB4qSuHT3s+aBL0EFvdDF3BI
	3sc2qIANf8JwJfEf94Uzvh5foR2fZl39oHCUc8vYNhfE2IG7rXQ0JbyhKWamGFjYSCAU0l1jDRwtq
	vLk/CwDdo5jZTci+9jP/YeQtbtJWOmNTZaGnm86I5n/I2Le/628Xz+KOFjOD9kQU956rb0PLFCVyM
	YX3lq0Epcsmsr/DmKnuJF62jFcjKoY23keqafgwnnogFeaOq2EZAcHPwQ7shy8kr70qMwTTRpBpqv
	2Ig0szeQ==;
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNd-00000008C7Y-3p0d
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:22:14 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso123656f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796325728; x=1796930528; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=;
        b=RKxBFalN1RzheDOibP0gsco748XsStQXU5S4GrG1iSNVhEx94iKIIyu1FKyV2/sdod
         33ffCjIJHot1nuedC9lKHfEXurnnYTn2p+4uxSoRj1l9zJJh/LfUzq1GojXeAPGogmFW
         krcthJEXClmaRz3Kx9NsgLIto5Ljg5nI2uE496/z79VML7k1MCiHZj7Sh7an8kxbmbA5
         9ny1SGWOIN1g/OtkqjlwWpDFBzfNiuSPQ1bqTqn8UpKOsD2d9Eh+CX+sIVfkknH4uf86
         vtqdjMYkRHKrPIwFmnt3IJ1yrKOd0BTbCMpGrSv+uYtl6uqqFwOcH4Dsl8y4M4ON6Q+S
         Kl9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325728; x=1796930528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=;
        b=s/VGbB/F/pQtD8le6wTr56ngEldlEgzeIAJUpb21OEme0JOESuZgPLBWaBVjHe1fNC
         berC7sCDoPhB/5Qs0MimTtGH1mzwLDj9geRvMIrSqlJ71MQGm87Hd5zAO7ZiywePjqWb
         osTuxi1W6uD0fuOhoAuEMgc1bsv1ZCa5oWhJn1J7gV7hfEO+BT9E0a7bJBToW5wxbkbM
         KS7e+pIKFl8Oq1vT/2ABbP515Pg3NX1+4OFkQlbNLTLWtp21q3/YCI1zgN7XGmOFDsFP
         OnJ11ABEor6bBFqBnHuka9AOGMpl447RczGPqgm4f0bdjFvSSEH1bUwBFr/poq5mgr2v
         vpxg==
X-Forwarded-Encrypted: i=1; AL+hErGGWpt8K1DsfIjLbyZqydJ7OZHdr1Ez7+0kQWzPMEPYr4KeIa/XS5Y/snkvqx3d5t5dl3XrU6WeT1s1OMp9kq5c@lists.infradead.org
X-Gm-Message-State: APuU4Z9VNpvxriUe2RuPKzwVA/n9IN8SVhUK8vuIBWKxsoNqjSz+ei47
	jkgBkeZIgDUF5Aund5Ppukwz2e82gKPDnLdF333I8D5ifEUPCPadoEgpzqHSDmUBxVE=
X-Gm-Gg: AZFdTZf1HS3n66pfzGMWPeUvtUa53RVNkbDpoyWQWNSrhHOdquwxWQFBqvUOghKBjHq
	p1vytc7AEo36RKjkM8UjWfMVod2VlzfYbxEUM5eS8/Av5I9mxMOFY5ZpAvPi3NMJPOIwiNx7VMq
	YZ1n1Am04RlwZ17TJ9WGqgPGrLW0Tr3plwB0mpSIKIMI8xheS5YMgoomb4R/2X0g5a55Z0nIMx0
	w+SmZvWGkRHTlqcP4lZuZ5Wk7IhZ7UAUM3eiwacZIidwz0nAI51EXIdMJp5sszVJsIO+xZTkkPm
	+Oj58gbGkQkwUfA2tB6T5izFKVqXqMGXXZypyzZwECJ2kDAB8119T4zRaUqsVsyDQ/aIbNgga5i
	Uqdicrg0xeTyhcFrOlV0vTzr4Xc+yayJBH9zTbiF7iBUmRjvJ8/vJ8IM7HRuzAQinv7d3aMOMEW
	LeHmTPo4zX9vstdwuLEce9yZqOUFJV0zV1t6ENoKJ3Hl1OCPg761S7v2EPYJcEZJnwGPtuehSi3
	eKBUzcAqna78tO0zyxt0r0wbfK0IF7wOHenJGb/SaF0KWTBmu2NNs9S1Wcqif5Em4/kwVahsalj
	Z9Gx7AR3i4Yw1sM5lU56p6/1fSPkaOFIZpqVqhyzPagHSdPuzxQ=
X-Received: by 2002:a05:6000:2893:b0:494:6f49:246d with SMTP id ffacd0b85a97d-4abb47b24e7mr86754161f8f.24.1796325728123;
        Thu, 03 Dec 2026 11:22:08 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm878935f8f.19.2026.12.03.11.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:22:07 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:21:54 +0100
Subject: [PATCH v2 8/9] drm/meson: clear pending primary updates while
 disabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v2-8-8a4a57d32e20@baylibre.com>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796325720; l=1080;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=DkX+3wMHaN+dsicCYvWtRZVapel6tq9E31O19zpJzKM=;
 b=gooIzGcQepmTMWfn9pT5b4fIDqBmbRdLTd1GjTH4VuhWkp2vjjntd71FWb6/DP/LukxxlNZIw
 pEd9fUGgmSkDUskFBjwD6PMCYaXFrICzs1AxiQoCdoFbHFMXTdKTOCb
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_192210_035295_4F97E179 
X-CRM114-Status: GOOD (  10.36  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A flush with the primary plane disabled leaves its commit flag set.
When the plane is enabled again, an IRQ can consume its new register
cache before atomic_flush publishes the update.

Clear the pending flag at each vsync after handling OSD1, including
when the plane is disabled.

Fixes: cc0c43a0450c ("drm/meson: Use crtc_state for hdisplay and fix atomic flush/enable sync for vsync commit")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 70acb034b812..19412d0d7432 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -400,9 +400,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 			priv->afbcd.ops->enable(priv);
 			meson_crtc->vsync_forced = true;
 		}
-
-		priv->viu.osd[0].commit = false;
 	}
+	priv->viu.osd[0].commit = false;
 
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 

-- 
2.34.1


