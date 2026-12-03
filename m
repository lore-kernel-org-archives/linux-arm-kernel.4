Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39992606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kqiEljTL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Q0SQo02e;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HRo+oGCb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RYdUQyagCaVomh7/23VYb3PebK7VC/yRey4kLH2W61k=; b=kqiEljTLMTuivC
	mTJfq6looKB3KNfk83ID8WJlDbymnVlctY/tDNo++EB7WeMYbMhdhdHVfrd/pCNGqeFAu7gMXrG8+
	Te2H+wY8QjGOrSPOiTa1GYlQL2Ekk7RPmEnAQJ0IC6Ft3cHQ8b/GWlNzUWaTRmtDuQof+MDHTQNrb
	2CG1dPDytrRstusrxnVlLp5gPll+dHpQa3sWjMYITtnxI4z8C7ySgx5refCcNiMAGEwNdy1sPTgVs
	A8eE59/5Nmm54TX5XFg8ey271Jvl6+EPXghrxS58taB9XuK8RpWF6AqmvWFmcagBCAtoLtelDf7dR
	EmxlTgh4yUjxFKDuO+ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCO3-0000000Fm5R-0j9K;
	Thu, 03 Dec 2026 19:22:35 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNi-0000000FlbA-1Qla
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:22:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=RYdUQyagCaVomh7/23VYb3PebK7VC/yRey4kLH2W61k=; b=Q0SQo02e3FAnagXHU/sILWEtkG
	Yk5tLDTh5L/QzpmrLb7CvO31dgVbN1Hxh3BBJi8IapJ4FiCxp5kM3ZaO7tNAMoRkfSAetlBdpIs38
	599KBjk6angwpIyv+l6ilnZbdN3GqhRwk6ewF57aj/KOWq/lSyngHmNElArDI/Xnh3LkoNx5cRBTS
	HCzQBj2gHMCdNPZ5VopyRkhsKhzTkPk1MoIcqtnDjtNRYnNT+CAts5N0f0lx4M8X5kx3njvkJswnl
	TAyvB9ZLMQn+Deg/Bx83faNzQcaqLlanjP69WTb6LJmoNbBDlW3X2xz9WtBuCk4Z85vPUWJtUmNbp
	cy/ssNeA==;
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNb-0000000DbhF-1lGv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:22:10 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-492f0a1b685so181643f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796325726; x=1796930526; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RYdUQyagCaVomh7/23VYb3PebK7VC/yRey4kLH2W61k=;
        b=HRo+oGCbXfUXMEf/Vwwv0R+iGJ8E7N2GTv7EKFqObDDUskNOWVuOt9dVgjuSb+Xoen
         HBE08DTj1hbRm570GYGN69hefQaAljWZYRnGu8G+PgD7mn1CtJhHBA9Dj0WHLxJkUOLQ
         Hw/dYCU1CuAggduGxn8TqieYIDGVGfmav7fxiSUu7AnlUpR+BWD7a+Ocnfb0Nxqty+fK
         BjQlk7JKBwr795St3djo1t4bb7YedZIrreaDti+UXYZd5U29vjmV+FE2TBEreb+ZZouT
         7a73pzmg2LH4Sua5QVDlGffKaLYnJQCY77FZwE1brYW35KIPGk0Xh4mp/tHN/rG0Voyk
         Ybsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325726; x=1796930526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYdUQyagCaVomh7/23VYb3PebK7VC/yRey4kLH2W61k=;
        b=BGqg5UqpwM/sIfCPARwiC6IzlBmRwdEr6lDOUKzoUGtF6bXwabYn+MtvKo8/yQnjPH
         57N/4I5qQwm5FUn/UeA9XfjrhXRyTc4JdDR9kIkhxY7KMYxoVHBhXWZM0MObFC+43kwu
         /9yV6kMbN9Eyd+axWMh1k6DQ6HA6/LNAcHTGarGpQ6GjJ5afN01Taprtuc7oPNEx3pu0
         b8Q33+JBd3H2XrTXSjH/ya8DArXG/1SP/Xw22KnBbUrTCD6nBt0STPOLqU5JLmwjeOcP
         kwT5m+Tqeh9zi85uQ4sSHFl3Ol9hSDZMG4kxnHc+Nd3WJachijck6xdHnnGcAC/U3JMy
         FtOA==
X-Forwarded-Encrypted: i=1; AL+hErHwcquz1/QjHm3Cs4pOQphTQkxXWTOfUmSXgvjq60ecAUK57VRowu2tPW9f7bQrq7SLsWzLY0kEhuoAJllrbbW6@lists.infradead.org
X-Gm-Message-State: APuU4Z9HC45/qepp+vXE6ne+PgAMuykFcSITELQAqaIupnx7Cp9Aw59U
	Py2DlMjkpHhNr3aQZpCvaJhTJ4QuSktp6thm8WlaAV8mF1/e81vpKZOTU3xeY4N66jw=
X-Gm-Gg: AZFdTZcbp0Bhj1sl4A/77Ae6hWw4d28b7rTDZjZxiP2pA+E+Fktk/IOwum5x2mYzdDo
	nXaTaEljHNGdfWVgV9+92mn7B/4AxPwkXfEwNtA2kVrgQDl/83vKeDjJc4OX7fwM6aXaZdPxcWz
	E6w9J5EgoEylPIlPs+PHatq5RtrVd04k5HCTbS+wPG2+xpsyFgQsmxbLCZksFaTnz6GlFmIGpKU
	wTH54fdNld8whcfN8BdIcC0lHaIcjDogA8eTsuwn/cLjKcGv9Iyxncy5+das6jvwm14RHsuKWW0
	jEcnFZRGq6dFQRArDd7IhyyOaYDGUUXFzr9AJkPGK5XGZRdjl60xyyme1/lYPM+RgRuwyq04Z+G
	ohrzNJdCYER7vGDPVqbTNt/rn8AoeSHq1BRn3H/0NsPY/Ss6PT/zzjpHfXrbQjj0obiU6gm90Wx
	3x5yOB+FJ6nABcVDQHsu0TnESUUBXzs8Be65YuFEOoznYjp6FJKX3qQF9dlT09blKZ1FKtp68Y3
	8gCSQPcboc/zvDnASoAL0pdw7nt492iaSGepa9HbW7DQkPXWO4sKMdNHWNOS67PxZWO/MLj2lzZ
	lFlCfOa+0CSQg1gy87mVVTlJkTpzN/tdtQQxOD8bN/RJqI6IXZuuAZxmnUhh/pk8SdoMhLup
X-Received: by 2002:a05:6000:298d:10b0:492:9630:6a7f with SMTP id ffacd0b85a97d-4abb5db7829mr62602458f8f.55.1796325725722;
        Thu, 03 Dec 2026 11:22:05 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm878935f8f.19.2026.12.03.11.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:22:05 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:21:51 +0100
Subject: [PATCH v2 5/9] drm/meson: handle primary plane zpos allocation
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v2-5-8a4a57d32e20@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796325720; l=1133;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=/2K6twqJrQawG0dnS82mA4OrQMLQclptCYuLlFHOews=;
 b=G5JpSz3+IiIg++uuLYkcXyEr+MqrB8H/z/RAqycHVcyMnrzUsdLE/qWb4aobgrcZt0H/DiURJ
 0nWPgdy6mpABTO5lONrF+m4prWWSE1zYNKwIXW+PtRGwSIsly8gWHnm
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_192209_131467_7064B1A1 
X-CRM114-Status: GOOD (  12.17  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return the allocation error and clean up the primary plane if its zpos
property cannot be created. Otherwise probe succeeds without the property
that describes the plane's fixed stacking order.

Fixes: fd311d880c76 ("drm/meson: Add zpos immutable property to planes")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 3c73fd678fb2..1c65aedd3926 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -575,7 +575,11 @@ int meson_plane_create(struct meson_drm *priv)
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
 	/* For now, OSD Primary plane is always on the front */
-	drm_plane_create_zpos_immutable_property(plane, 1);
+	ret = drm_plane_create_zpos_immutable_property(plane, 1);
+	if (ret) {
+		drm_plane_cleanup(plane);
+		return ret;
+	}
 
 	priv->primary_plane = plane;
 

-- 
2.34.1


