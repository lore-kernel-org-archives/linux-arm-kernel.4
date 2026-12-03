Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8521B606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bGzdNbUz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=fkvpbflT;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CD3Qm+m0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3IyQuMonIG4fSHA3+8JroMvD/Km9VxTDPdan78acPsM=; b=bGzdNbUzt1ML1M
	yaXtOJKas+HQpDw2FCUD6Qi5tmQDdwsFP5QOXaDHbOUw34q4VpGRJfvmglC/eWO58hDuMupWOhb6m
	kXLvOh1yXQw1Ax/tw3rO0sPvRi1aYf4FqNklihmoZMFiZijfsxjjTGEVkqgq+nggt7P+FH0lxdjhx
	YaOFWlGltfSXdP2iiDTYG+U1znKqPWHP7+oyGl/W6Ne0DNcKSYWqN1kxukQ9tmArs3ScoCxVmQQ0Q
	C93wPjVRidps/jJvSVPdiwmNm+lSpOLYrsVWmxkU4Tae+vPn7bPDeU3lsWxdM+Ux9WgHO7baU1V1y
	rfLL5Ij/mHUWJtcepHbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCxF-0000000Fsmb-0ilC;
	Thu, 03 Dec 2026 19:58:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCx0-0000000FsX0-2wrk
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:58:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=3IyQuMonIG4fSHA3+8JroMvD/Km9VxTDPdan78acPsM=; b=fkvpbflTit/W1TZK18mUpSelbZ
	bhprW+C2624ONoH+DzDV6u/0zvKZU5Ltdhe4IrLvB1HRJLj/CQaBO3sOZmz/zdeNzf7hxOuF9kdkc
	IILlDqsc5tmY0pct24PU5XGck4RqPo+AEsB6/ILCL8ebzf6P744PPJhkmf514enDt4U3lsDtR/+KR
	B8KVnA6nTfejdxSdSVlFag40kC0QNZ0zzEh2SKb8zNsodesm8e71uApU6+1jzH/ci+nfwG/+jr65r
	UNsaZ230wyHgsom9VDH0f09ZlyPwwxCTi+gnvb02uKTNsOdAZWqeMmT6njP++Tg9SXKFzuPOQkacg
	CvleF1jA==;
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCww-0000000Ddvo-34Zx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:58:40 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso140419f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327917; x=1796932717; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IyQuMonIG4fSHA3+8JroMvD/Km9VxTDPdan78acPsM=;
        b=CD3Qm+m0U053WpKfScQXE6nXsfN33EsOflLV3/G53qOsRWhunLlMTztnmNTNG8wGCp
         cHWo3dHxWmHIJLyWPGIV82WcrLQ4ZZaqETWIhjOOgCjQF+gOTqgssCybM/YGd+/KqRVo
         eSj2m/uYt1v4URNIpUxixWMIbiniSY4awFXySDzPNy1/xyfKD+OA763dP0boX6ai0Cc6
         CW3lzr655YXqcTyQ9yWq1J+NDpa1hFItLpIVqfr0EvjmBd0rH9igyzSH07LXialoy8MX
         /Bfush91A00QtSAL50bot4dr1DkH7uVZ7A2YSjLys9JDmNS7ZwnG0CadHbBftn6IPbUR
         C5MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327917; x=1796932717;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3IyQuMonIG4fSHA3+8JroMvD/Km9VxTDPdan78acPsM=;
        b=hKbsNdydB/jni+7Zo0lEvmaJINL6Di5onPG+f0KHYj8zdPLpOOg617iCll5iZa6Hq9
         EwrdRDmNVv1+p8s5i77trYOkHLxTHxWM5fYxQ8JjKWs7xiP+EkNHlJbvEvOiWOD6Jif2
         PIKlW/JDJIkqlJ7geYvqMPrfQWjY9GBQQQ1xovTKNrJ5l0i5Bdh1hrCvFqmYk/mq2SA8
         5l6foLUwHnLZXhv9rXqJu2n+dgwYfJJhU/1GA4g/ebRvEeYPSO2t0+ob2UMHeiPW23tc
         v0TUpzDbfvX3/vjD1kf7zAGRECSqYklRravFIk40LrW+UENm11uv8j9oW+Av3ZTqyWQj
         A7Zg==
X-Forwarded-Encrypted: i=1; AL+hErFriP+431shm39LMHviKVW54bMne6xNTUwILi5j5ITnn0OlotTgfYGWPYvRoEnE+BaCPA2iYyX5bMhxrbBqN6cD@lists.infradead.org
X-Gm-Message-State: APuU4Z/2jLjAM/6z7SnF43Sa3qOSoKfQ5j0DB1kKRHgYKzDfUW0V1MiG
	PECAPgbHl9hzcUVaHYaVFWPC7AhcKiIs1iKgvwDlnhNu0svvCmbUgqSG05t/VotIkmw=
X-Gm-Gg: AZFdTZfacLKds34i7Hkpb3nCOk2BtRf+0oSIpz1Y+7fulgPhzQsoMgK+sUSBFilPfZt
	LsJEvVb3dXoFgduovrOMH0dkCtLJ8RlbhjTUvAk4oWtX3fKTBgiytBmSyYsES4wviv7JF/5TmPB
	MdXAECjTRscYA27yyQy5X4cfm36YoE8pRBXCVTp4DCRYpvFGL6t4wEdXloMLeMlOAlHLOMpONfU
	WnET/tadlBb/sobO9K03kEdGpgxaJfi0M5cd5CNuDXozIfpnbry+hl5SZBXstw2Drv68iKCJBo7
	rpAf7AXj+A19fTwlyydzT/HA8P8S8NqpCdu/seJ26XwIr8PmpcT6mmv/G/hmvIXbRZ8SZquS2YW
	0+KUbLp13EgLMxC6dodXhn6VS0VjURJWTqwXyO9i9DYJZHakSJOAUc7YJqdKR444hpSEEudDMOa
	n25GNfOyeeASOpUlC6xo5iq+ak8bbxiyqlHy3K5wPHHAK85ZeT0AURNhxq4iqp+9VWyDtbcslSu
	rQR8i+tBWOfwDApFRfgY9HdiDH0yZA7jBejf/mN+3QMKi2QZsOHMYLEU4uIQEC8OzNM2i6Q3mZX
	YBSG8jPSzxFjAGiE7FqYhJLEUCiTNssJKv+EtjKjS0QzOb0M8Bc=
X-Received: by 2002:a05:600c:4e0d:b0:4a5:e6fd:65e5 with SMTP id 5b1f17b1804b1-4bb88922a67mr835833205e9.31.1796327917040;
        Thu, 03 Dec 2026 11:58:37 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:36 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:53 +0100
Subject: [PATCH v3 5/9] drm/meson: handle primary plane zpos allocation
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v3-5-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=1177;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=JAb33H75b6b+z2zFEbe1VqdbVRYbU+PBnxiKF8aXqcE=;
 b=k+fVRvg0Wcqr+v4SYgsiOsWJeQshJ9l/QYmp1Tlm2HJ14zBjoLQ+w3uhLWZ0qjg/aVW6vUzlx
 I/zIP0WoN3kDQYvB57hJ5EbhWfho9MLiCV384wCXYtRoa/aTXaNYW3v
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_195838_711208_8A766C82 
X-CRM114-Status: GOOD (  12.06  )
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
index 1698aaecee88..f52eefdd19cc 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -571,7 +571,11 @@ int meson_plane_create(struct meson_drm *priv)
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
 	/* For now, OSD Primary plane is always on the front */
-	drm_plane_create_zpos_immutable_property(plane, 1);
+	ret = drm_plane_create_zpos_immutable_property(plane, 1);
+	if (ret) {
+		drm_plane_cleanup(plane);
+		return ret;
+	}
 
 	ret = drm_plane_create_blend_mode_property(plane, blend_modes);
 	if (ret)

-- 
2.34.1


