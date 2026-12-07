Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C548C606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qOyMeJxs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=e5cBCPhu;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z+1NQd+i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KpfcUAdRui6L3+VV3U9T5nDsSCR8syzuBLzqPAtYSB4=; b=qOyMeJxsP0061S
	khOm6yNol7cGbMQITgHornDBGkFF3UGXK4JSBDwekgQXe7VYNSWty7Q8CcxL13XfGoBSkSmoRW+ux
	2E6/BW7DjpywmpO0FKOKbM3BgweiZfK8lGNYxRiq6F4eV4Gq6Oz7lGWwVxjjzyquImO2+PBs9HO6P
	BiI+makHnp/+cN393C6lGzlR1kcBocVMeL4qoHXqzaapEMi5l5ALQQhUe5qNDB0st/yn36BbkJGDi
	XK8yz1wJqrwbfjc9XMTAZAwqI0AQsdD8InA1MBc6FEL8jb0LGW8I/qVz4wCeZ8YTPhsAykgUU8Fpu
	adTTx4rE06T9SIvmv8vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJz-00000006P22-1ZWb;
	Mon, 07 Dec 2026 16:12:11 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJp-00000006OhI-2Aeh
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 07 Dec 2026 16:12:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=KpfcUAdRui6L3+VV3U9T5nDsSCR8syzuBLzqPAtYSB4=; b=e5cBCPhub+KduqZt0B2doU9IBm
	yY8N3Lb1y8RaSOT0P80hGMyZ4BSEofQorcSThRXDi1EZMGQi9p1Tij5CBj5dIHbOiHXSU7OetemVK
	WbN2CEVfDWtjHITYD32Qo6a5W/Vj1gcGdzJ1o1LEY/DJtle5YZhs5Quq+xRPOuz39nvwVZvEL8FqJ
	9+PBwAfO6sqlWxpEOZWPhoWg6K2Ohx8Vhyc5uWLetNMZj/Kgr66SZBctk5aR5A5Is6QKg2Bcpld9x
	KHsj4bhLiyyVCfXox4eWq/EJE9ujnasebGVFxrb0mJ5Sc70XAqCxnFlpiY51qIN5n4t3+1HcB3F5J
	pePovgOw==;
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJl-0000000Gafx-0J1K
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:11:59 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so32947095e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659915; x=1797264715; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KpfcUAdRui6L3+VV3U9T5nDsSCR8syzuBLzqPAtYSB4=;
        b=Z+1NQd+ix1Cy3pjN9V4sBKNeYd+CZh6r7h7+bsal/kckBHw37xyyEuAXQtakeEvxWs
         tkqzTmAG1P1RE/bOZaVY1slaWMYKgAdHOnqOQopdTKxhrn6i25dItvwZfidQULnULuEe
         aoQTAbNWCxqr/uHiTty7FvDDTvabRl/S3YnpAyFO0BkCJbNRGsm/xEpv/JCAeoEhwMLt
         OjJtmq2ufGAzXNq0OwWjorIKI/SJ+3zkjrzyxhAq+yfEdB49qwbCpODjLggRpkg4/YBd
         3iv0OUb0Coe0kf8p0iD6a4Owh2+ZB4Ypjvbx2DB+WNKzDZV9QkAdjIQ8GYu50U2CTCAn
         5Caw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659915; x=1797264715;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KpfcUAdRui6L3+VV3U9T5nDsSCR8syzuBLzqPAtYSB4=;
        b=lU0i6oykJ+whTnISI0lYGgKH7E4ZpRM+76N729+GUk63rABF3G2KYWJPu78tz2cLnz
         8YORg8/LCy2n8Ct/yW1R1aJwI930oeCH+119oGYQ4bVXBvmBZnb6f0bezLYQBf3qZPH+
         8jhsfmFueKe1JuzFBZi15FMFfo5gFWLHUHlxFvqFIYZMaK4bqmqp31Pz5m4spbLJLVU3
         vU7VuJTyqQO89iduq19c0b5Y2UWzZDipcer8LnSk2RcQnmlNbHca/CKq08AQshBYP+rC
         aCtubJWSHlyNDgH9yOrgUCEXcf15iG78tX2WjUBssCO2LDxXiSgFU7Nltgs3PaDtLoN3
         0sGg==
X-Forwarded-Encrypted: i=1; AL+hErEjy+QYbG51uNGQ6eiL02JCZmKLUmEJTbCgvlnxtrxatDo+QiS3efhMmRNkP1eBwqYgcBYR+tWkqfAX0JHl6PSA@lists.infradead.org
X-Gm-Message-State: APuU4Z/s3+NTOQLG+mL+7NuJOB2Z/9wdKnhZhXgAYAOfk4DY1AmgHATm
	qRdGfJCApH1YPdW16yWCoMBU8gO0XG2ADvIwOQkEedI8zk8n9Ack14LC593z8pJQqbs=
X-Gm-Gg: AZFdTZeSsL2t4Beg4dg2paCu6gvcFbzPc2u8uLQ7e38RodQ/WsXuG1EetCeKfBO9/5a
	71h1860cQMwMHK76vahl5hlz/khXgG/ZG6kk348zDHCEFZ9wiKbgHJFnneDfrCzOUHMT7y12Cj6
	dgIhAloMyioLtgaIl7PeJtpNRQGSWk8vLFG+h5LK17E/FKLx45/xeBlO4Pdbpa6pw/qvJlLhd0c
	uf8bm7VQ/ST2HPpLMWAelYtcOaGuxSYXIIKddf/w+g6rUlAr2oLOJRi1v2zlHa2YE5FCtsdtU1Z
	izG/MN5YFwq5RUeb79kTB8xTzuHiMk+g0eDZOinElqmc1IMkqbtSvMZL/qOEaDA2hZ/Cr5UUQzP
	Sf3cPtI5RvOOOXRJGa4zxTimGwlcOcr+MORe1rkGc+/HeVd8jKLQTqMHQJr0GqD4g7nNAANAiuI
	atyYkk6aMyeFvgLOxZJIILvvlGgKyqeihtkM3s8e5hhEw9tXzBklP+Esz8Eugs2AyurADoJWSNN
	WvucvXICfdo2wHaooZ4Yz7yToq2yCDqO+VAB0h88mRs6tTqOFKDUqu9Ji3BMXTZwVhCJrArV3Iz
	l/fGXz7f2XIh15dP3bitlZDBSZ1oZnnYemhdhkHgbtWJcH00wiOv9KlkSA==
X-Received: by 2002:a05:600c:4743:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bbeb851326mr219818365e9.4.1796659914768;
        Mon, 07 Dec 2026 08:11:54 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:53 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:53 +0100
Subject: [PATCH v5 09/11] drm/meson: release canvas slots after stopping
 scanout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-meson-g12a-osd2-v5-9-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=1407;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=3cnk9QgDuSF90lCJZftr/I0Mmpa23Uj4NdJfw8zpE4g=;
 b=ggHQGrX2txQPWfZ/n8VaGFQn83d+sPN0Xw9G3j+xVYNu90D2g9ohYDOEzxPkx9gGnXdNAFxCY
 u5QeTgauxtTDghkomH/if8UPSkl7zV2MUXQg0F8OEC2/QnT2rXJDBoR
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_161157_077886_4C22AA74 
X-CRM114-Status: GOOD (  10.25  )
X-Spam-Score: -0.2 (/)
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

The vblank handler programs canvas descriptors while scanout is active.
Keep the slots reserved until shutdown has disabled the planes and
free_irq() has drained the handler.

Fixes: 66cae477c380 ("drm/meson: Use optional canvas provider")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_drv.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 0f1552cd1875..8ca096d7c2b8 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -490,6 +490,11 @@ static void meson_drv_unbind(struct device *dev)
 	struct meson_drm *priv = dev_get_drvdata(dev);
 	struct drm_device *drm = priv->drm;
 
+	drm_dev_unregister(drm);
+	drm_kms_helper_poll_fini(drm);
+	drm_atomic_helper_shutdown(drm);
+	free_irq(priv->vsync_irq, drm);
+
 	if (priv->canvas) {
 		meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_0);
@@ -497,10 +502,6 @@ static void meson_drv_unbind(struct device *dev)
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_2);
 	}
 
-	drm_dev_unregister(drm);
-	drm_kms_helper_poll_fini(drm);
-	drm_atomic_helper_shutdown(drm);
-	free_irq(priv->vsync_irq, drm);
 	drm_dev_put(drm);
 
 	meson_encoder_dsi_remove(priv);

-- 
2.34.1


