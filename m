Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61866606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mmtMw63z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=eOQMVZKj;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fdLl/JgY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KQODMRJcgReFMpPrc3PPRpDJiwvDSE4KxCxqJhepydA=; b=mmtMw63zZ9BsWK
	rBd4tlVZVskkPX/qmtSUsRdeypQ+y6ALAr5f/bJYJqnQ/1JUtuuAMXBLtq1g+M8ovP1RpPygawX28
	VIpBfTPa6VSn5KWFPFDl4s6z8pIV9te/bvm4OhIoX6l5zVDKK4xX4u5JmNdnZ0d7QoGIgq60TUfHx
	BbNqbMtyDtccu0Zqr1hrGljQzRLgtH8o6Xm9ZOe3fY935vOfImRFYcLJcV8rEkhCx6sL1Nzp1sE7w
	slIbZQ2hnzs1IcczK/WLMI3t17z/5OOBJtQWKk4HmflKCaenRAnLUqM4lQqHKD0VPUHyA4RjokyQK
	zsm6AnI7N1+9Qvn+6dSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabK3-00000006PAn-12A6;
	Mon, 07 Dec 2026 16:12:15 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJq-00000006Odw-3IXs
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 07 Dec 2026 16:12:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=KQODMRJcgReFMpPrc3PPRpDJiwvDSE4KxCxqJhepydA=; b=eOQMVZKjZ6e5MN79VxOxKJJelb
	qsGvqw+Q6iaygGyoX8afo0bXxkVFIRUp/B3gp/PG0k9F7eL/ZWJrO8kmNCvUv0bB788BFUfd2s/jM
	zLBz4ZMRziD9dIb9khDgTcHclug48ow92G7Bp6XjbN0Lv8sb6NVsskFkobOs/o2ibtCzvmTzGV3aZ
	cdGEKzWPE7o2XiEb7bnNRg6TDsD8zdzOg6Yt4lLVsW/QVbi1y6VJLwoNim0xhycN2I+7rG1yWxJ5V
	nKI+J3fpt5bAjnI8f/HvT559p0ziJxweogSq4g0RTyg+fzhGYPwUigm4eqUV0G0KUxrff1EDT7wbu
	Ffd92ecw==;
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJf-000000016Tm-1wnS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:11:58 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so26365395e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659909; x=1797264709; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KQODMRJcgReFMpPrc3PPRpDJiwvDSE4KxCxqJhepydA=;
        b=fdLl/JgYMT56iS3V+x/FpKR1cuXcED78mTRLhwqu0J0aHjYrHYyJdfL3yp+OW9lPmZ
         ogMmGDSPt1bJ9BnEjLYf6NJUhGD+p9LgFZsPwtP11jQEwKobwz1H4+ydc8UUUhL197us
         b3pLMIDXJ34+lrPV+iXa7WmMM4ou72E3xSyYFF8FS/NS+YuNseWcuHR6TKTZGNwbKrhc
         GU5Ahpn4j9OAU54rw18xwAOx4d/G3RNXjqCpYFj5tuS1aDD2a1cQKMQXTTAoe8NPhJox
         hL139/cODo2AeSn7pEOSsH1xmJG9yu5Yqb5gqGYyjp4TdJv75gh98nupHSRK1WK7nv08
         xc3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659909; x=1797264709;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KQODMRJcgReFMpPrc3PPRpDJiwvDSE4KxCxqJhepydA=;
        b=L3oiqY5MR1J8SalUsMq6AMVpCfzuNNEe3pkq2/2xDmZHNDnVryZbNMUXHOi+9AtM/N
         lCtX/yzyKcGdhf8wYjZj0r2ploA4K2YMYHcT3h8kfbgj68J5jvoOvunDlb8XuwUSr496
         S34Fq/7CwbbTyQhWjmQ+ZHSnyCFSGzwRBb5sKeMmuHVyR9olnRIz2c43NTiIyzZNiMAz
         0O/vAPmlqTv3dSQI/fgVkf1I+wWDSS5EZh/YDD9KRZRr86Rx6E63GagQHtNFNcu5eWV3
         UliwBvEO6uGfNMPglOHV1/9JtYgs/nW1Jg/Cx5+RsZRE2UDpOz0+eY6qd1leJui6zpE8
         y5rQ==
X-Forwarded-Encrypted: i=1; AL+hErHJh3YC7AOAPOi45BbrCyYzqk+L4YYMSz2D/oMPGQOb/9J+LyV2ca/W0vZiiR7XKvi1XzKptoIGb/AEAFZdMD2I@lists.infradead.org
X-Gm-Message-State: APuU4Z+wjWdUzSQjA55VlaBQWeANj1Ay+praVF2v63lTk+dCYM2KplQh
	beu+flugAoL542xRwOJe0bxocP8OEQ2HC+xcZtN4BBn12FXeedrwXIguxiwcVj1Jkqjxnujh2MH
	900Ja
X-Gm-Gg: AZFdTZfyBpiL/+QJFd+m+vr6nsQKVilDkGJhE+VzSPkngakBBVIoGr7byDkeozQ8vzO
	nz0y5oLGJHAq9olEsxSh2Gg0pQj1y7WNzmSXfjX06UEyeyzlihmgLOF+qoqSjKXtLcKjGGv1w7z
	QcxVfa2xQXZHcNsBBXe1SP2Q15dSzyRXagPUrtiJuxV1GngZmA7jjpVTP+epvsqRwtYEj2Hoa2g
	RJ96/z1slHX64o1NOHspfE5rDdZ+Y3EvOjJDLBJNpZ9azikKiJQLD+PKbGa8oWqo7QvfgVpPEpn
	l8LUv+V8l3BqgFmJyYmtnK3b1AqBI7tBSnGylo7BG83HjMUUAEkyr7foH0a6Zqdhu+OmLBjxL1y
	cv4wybKbJII86g7t8rC5w/lmvJ8iV7h8oplpRobimdzwynGm+3RtsOaraBPWBQlUYYFiTw4Ija8
	z8yNAVB2ceAJWqxtoE6G5oLimd9gOTnNE2SCbw/a1wpSrec0jj7JTDKo4wmPNTm7xajxp1BVBin
	VIUNWBZ0oTwWQXZBTUFXfW9hoEO28AckM5Kg5Z6KdUSVhacVF69gFINQjJTT0lqOqRReD3IB/iQ
	xvGO7IvInupKwDoVqTX1tRahUJJIgu3q5wPSO5wjW5urFtMRfLI=
X-Received: by 2002:a05:600c:3556:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bbeb8cb001mr228153665e9.16.1796659909535;
        Mon, 07 Dec 2026 08:11:49 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:49 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:49 +0100
Subject: [PATCH v5 05/11] drm/meson: handle primary plane zpos allocation
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-meson-g12a-osd2-v5-5-b51b88720aa7@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=1177;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=gND3t8pfaHVfpUuWaJgIkCLNv/60/yjZBR1qvIynMH4=;
 b=vCnZFCUUH5Ka0ax3qKn+c9O6jVnGI82mYg1jQCus91fns0eAivaHpz5g63eJMn8ys1NIe1EQ+
 PGjn1A5a35yDKywJbu4vy94OwKCb9BzhBqi7IMyuRfzgzLCQXtvOzWC
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_161151_520230_026F3C6A 
X-CRM114-Status: GOOD (  10.65  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index f4bb94927409..224b8936135a 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -590,7 +590,11 @@ int meson_plane_create(struct meson_drm *priv)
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


