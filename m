Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A381606A69A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gABVXib4;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ecF/VKAJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cp6kH0XhNb6yxAzBM/LQ/xYpxiHMWeA0D3u3j+J0aTM=; b=gABVXib44Ayjv3
	azUNOcI3R8GxMnIyrbntYbLUVpxNhNSFT33mnymckG/nmtasaaBleZCry4dEB35NygcZD/eu5b65G
	+xeDOKr9ZtFpi0Ff5dAx7dKlDTiTejN3ukZ+BRpFNj2yTBrRD4+sOVvmACsGPsoPBkG/IVf8+SS2F
	UNG3+tvq35KoU07c3Z4me1e4HiPkkMAcMZz3hkGeRhfinijtq2YV9pGH+bu6NFtI0YJyfVHGfY11R
	ywnK69qWwMDexs5sZTvIAXaP1qJIwZZLwQXVhHiKhhtatxdxw0MyUnBEzizq7E/MT3RtGRq1SPZa2
	KeEWLR6iL38+s++XF2Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68B-0000000BQXE-2ti8;
	Tue, 22 Dec 2026 20:06:43 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg688-0000000BQUa-3EqQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:06:43 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4efce145bdbso633491f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797969999; x=1798574799; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cp6kH0XhNb6yxAzBM/LQ/xYpxiHMWeA0D3u3j+J0aTM=;
        b=ecF/VKAJQ3pV2DCpThigPopv2A2YZF91TywElBnj3WdBa8vrjFqJsemKEJq7mqr2O8
         dyer8gnUbJV71kfZB6TU809YcPsSo8ibXglXEG+ggl95Yf2PATG8OIooqgn6lpamsyb0
         KG6qEMf2f91jTQbFRbCU4V83+ns5nPIqEtPL/y8YCXD454gLyvpuxcHu4alxk1t849de
         xWIpcMrWKwMPMGe3IbIwFUxrJIz+Kmosop4GNbjWnjvs3LA00FnRpG4auUQHYal9PR9S
         phJ7JA3nnUGTwZvGggHEvgU/l/rLHuqQoy3TYZstfimhaSTsCYCIczzOEbHgb42KT4sg
         PLfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969999; x=1798574799;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cp6kH0XhNb6yxAzBM/LQ/xYpxiHMWeA0D3u3j+J0aTM=;
        b=pBfyV7q4KKTgHiNqHHosUXY9ysK9tRzZtnG7E2hnLLegib8i0e+50/aO5uuSuTnoxv
         X+Xo/N+/dNSkqKBwRTnGtKc82cP/KUObSpl9D62zwQukUKTa9zPjZGoLfQY8WxX1yhNc
         2XfKYcYZTuFvTC2YTSfoS1Eg/I9+EKddFyXehxXAl3CVWwGuWlMgB8OCG9WVWOTham4q
         JPaAQFdbKRX0lFCZNekiyuSBa24kUl22Pl2hWtAz2G1gEG915dfMBqxUSKROcApe/XkT
         Tj9v4jIAxjGYuYdqVN0ZHfzSbSqM5i6upEHwt1EK/HAPv1YgvuLHzvEdu7TkbqKWhSwd
         ZPHA==
X-Forwarded-Encrypted: i=1; AL+hErH9iwf2fU6wL75sR1DTpG/OuOiXHmFtGPPIWlHbid/sk4cobeNHQ0lLFnGqGJWqvs2CT/rQQSdG7Y6j5JJNg+HI@lists.infradead.org
X-Gm-Message-State: AB4q+uFldhdPiPsXh8TO1rCbvnjxSXplXrfxQXR2fQaZF7ykhZr+ixlu
	CvdkCY+miIlB0oQXn/QrYq/j3B8vAJEuzjAH5RFQcGPwHMYozl97Q65s/mCDfb3NdEM=
X-Gm-Gg: AZFdTZeYxr+Jo9k5hkVSbdeHwrfsmtVh3SbOohHWZk7wKDWxnD8VP2n9RZ6H0Iq1mDh
	ZkgbeNNboOZSqlcmvP/GTMxRt4H//Y8Vl1wCR8HPuFDvIHgWmY8jMHUjb4P9Ant4x13c7PiwJYN
	58Ylph5xNDD0iiQQkyvJ7ntXR4I/3HmqDWswzPNlVN/AYcuUlnWIXT4fd4vigtUY02Ix26ukjxR
	DH87J+lnYApYv60TYhvPIiFDMYsxXEuWT3E14WJoXggaPlpUf5NWM2n6X6EaYKK5iIj/lMtpuhN
	BvmJipS9ZGOLL7UOt0GgXXefMlLF5h2HtvhsL7JtLPa7PwkYaNmBpJ9PJ0Z4VCgSFDtiy+Eu+s1
	qJZg4iqhTSS38vDB+388VYnOP+a7bB6I4BTRKZ7Inq7vadehvdnb+Gk9ba90/Em0e7ZlXcoTlYd
	sdh0v48yZ3cJDffhDQr2xZ8aRLLLr60DxkvSf2LXTk9jaUHxiHOy9MGqj+kh1eRHV0iouCIla0k
	erw5UuGk92TJIA4/UNVXdGzYI7P3Qod3etApNpnDUohr6ZP6M9lI+17glE6/tzrwjNWDYVI545I
	imrQ9aFsnjDsmhCOwv9CFvv8mWFBo4qjadnQMl9x7aptEvs0syiKx8QVkIGXqzeOzLy5iRy9
X-Received: by 2002:a05:6000:454f:b0:4f1:3c7a:5a0b with SMTP id ffacd0b85a97d-4f13c7a5b4bmr1658635f8f.41.1797969998768;
        Tue, 22 Dec 2026 12:06:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:38 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:45 +0100
Subject: [PATCH 1/8] drm/meson: only unbind components after a successful
 bind
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-meson-flip-fixes-v1-1-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=1938;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=4Sc04oI+GNC989CGilIoVpA/vSz2cex1q1pz/omoXq0=;
 b=l6BY2M+GuMXLco+lb27j+36/UqBUhZn3KxsK3Hj/raeFuontjt9NCVxN21w4heWPZWwt5doPv
 HviBpHBSwDyCTLDoAvFeKndfqW+pAoYSr+6d2X+13O4qdmNj8WFrmoJ
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120640_820620_B399464C 
X-CRM114-Status: GOOD (  13.67  )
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

A failure before component_bind_all() leads to a WARN_ON() in
component_unbind(). If allocating priv fails, the encoder cleanup
code dereferences NULL before we even get there.

Return early in that case and only unbind components we bound.

Fixes: 6a044642988b ("drm/meson: fix unbind path if HDMI fails to bind")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_drv.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index d6742e857644..ed6e45d02231 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -278,6 +278,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	const struct meson_drm_match_data *match;
 	struct meson_drm *priv;
 	struct drm_device *drm;
+	bool components_bound = false;
 	struct resource *res;
 	void __iomem *regs;
 	int ret, i;
@@ -298,8 +299,8 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv) {
-		ret = -ENOMEM;
-		goto free_drm;
+		drm_dev_put(drm);
+		return -ENOMEM;
 	}
 	drm->dev_private = priv;
 	priv->drm = drm;
@@ -411,10 +412,9 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 		ret = component_bind_all(dev, drm);
 		if (ret) {
 			dev_err(drm->dev, "Couldn't bind all components\n");
-			/* Do not try to unbind */
-			has_components = false;
 			goto exit_afbcd;
 		}
+		components_bound = true;
 	}
 
 	ret = meson_encoder_hdmi_probe(priv);
@@ -487,7 +487,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	meson_encoder_hdmi_remove(priv);
 	meson_encoder_cvbs_remove(priv);
 
-	if (has_components)
+	if (components_bound)
 		component_unbind_all(dev, drm);
 
 	return ret;

-- 
2.34.1


