Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A51606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 21:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P0elRy/j;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ph/Qw8k/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lmxoPj+Y+lxXoVV6mOhlZvexRQiIxpJk20NV9f8/mL8=; b=P0elRy/jXOrQ0s
	hR1+U1/JUYWSkO9m/3p7GQuq+zOtPM6rjA28R8J1BUeRYLYJJmWJbYmh/p6aQKuUoCmXsVh6HWUgY
	YRmCoC0W5S3WMSJlBRg59VpWOMmwdZdIUGZwSQ8SHS4D/DPe5kMFdzPreDjsBbgbyDyUdLE81ZYEK
	Y1Olx6wUdaLXRV/TDCgkuV6xrHXgyQIWCUqT0RhAXhOjMu4zG0BqioOF8C+M6R4PdHojmWdmTnFlG
	MtS5otkJ6cycSv0OFWNCsUr4nOiMZwDNq0JxsB1oOQBQB95LwEgMWM8SBTMeJzlLe0WdjrxsQYqW6
	vKV0eoedJrqjP1RMFO2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9P8-00000005vd9-3ioq;
	Mon, 30 Nov 2026 21:59:22 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Oh-00000005vMO-1YR5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:58:59 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so9321422f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796075933; x=1796680733; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lmxoPj+Y+lxXoVV6mOhlZvexRQiIxpJk20NV9f8/mL8=;
        b=Ph/Qw8k/gOqgeftAKvC6TwT9Au0OMvxBTixia61zIcdWOYuBL+OpmBJdjC9G37Vhbn
         PkcGOuRrHV2TDwXE1b/MgJLvOOH80A51tvDYbQIi/3S22CDDJqP5AVxnsWRAzr69+ydj
         Xk9f2251npDZhyOue++S7BKuSxBmgmAALybxGwUTkYVe4n3DhbXSZD5eIW2aDpHuzPtL
         88yzNwsimbNG2IlfETMRhFAxE3JOQ6jkJK8YQH2uW6TttzNaM4dX1LpneolJXnBJN3/a
         PBCV/e71xDG9u7t40Rf9pCpXPkQQ27jVgiMkzRxE9margNfsSnWY1IuZgUdHQ34gW6xY
         plag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075933; x=1796680733;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lmxoPj+Y+lxXoVV6mOhlZvexRQiIxpJk20NV9f8/mL8=;
        b=LsMXHAxC6A3aZ949wcYmG791R1V98zY05IGctpyhL+u4uGAbzlCKv4IpIR/Ax/rihM
         hBcnS278zyKGjiDXzsccmVIwtRbExZ5WNKEyBiLRaOBk5H32A1fZLneD34HIw5SNBkqz
         XuxG198XD6GRw97gUTRN73+EF2G9z1fzQiu1lGzyFAa/jokcFhwG15+jw9C4Yi2dJLav
         4suxIWq5cBs47q6IcuMgDZR4Nbo1YFV2n4FjXMVc37wdtFdNxJXiZfok5PyWj0mCqFK0
         jZojjpMGGTcGrZWSYXZnp1KqIFfmDj9yoUOkOXVXmK0IgYSp4SAYOMUGBDbNNXYTnaq5
         eUEA==
X-Forwarded-Encrypted: i=1; AL+hErGRTtJX28P6rc3AD/CrQkpXGyfsNcR/FIEBbIl2/LlLzPwgTyUAwQw5lxSjPKnZuzIORREEM3ufdcuZ7i+3zQcs@lists.infradead.org
X-Gm-Message-State: APuU4Z+52aQQJZ2pu/WYD6zq6o/Vi8vkwtBQh2xkRq14+S9g9KkNVOJN
	DJMVP5BVmKYTrj8sqjYoimOxCTHCkd3HkFUKRm9vrWdUImSwyRycVOFlKVIF8/ptBAY=
X-Gm-Gg: AZFdTZdOpQ4YTqBLCBMjFnyU/1qqWlDCa4dW4RJDAh6u10J9cJqWx039qV9Bok8gJNy
	M4TPavVuqcsm2ubZ3f6ZnvDdrCn+Owk4H0WzUqQ3WpjK4VDUfDoJ1SmP00b5dZ+bkgmC5qMrhFU
	K4by8tHYdohArSgtGxxbE1kSAkdurX4O27kPEuAawgd4Pac9QzPRW4MrAL5tM7NZki1bghecQC6
	Pah8rvloA0OJoxc9AcTdwuEAjWiOouh0NskvxlLRtyySVtNrl0Z17c1ayv7xwmPMX0ZWP+GsdcU
	Tlq3QNRHN4G2ODY43/ieBD5pKfhOy4r6AIF6Js4kMPEfVUVA6F4pG3lHr6kGv+d9g0kyjgEIxPk
	zUH4OVi3iQeaxMBqlI/qUy5SJeqUFIaaxgzjGvILdQWb4+kz7Bjy+fWVSOH4tOGC42KN0X2rE8E
	fa/vzaOfRdFhk/MkiMcDG0ZoUfDWihi2/ESWpmI3hCRVsZykAiabI7VRV4g9VrLV/WXpCYJjm3Q
	eN8rPzDyfNsf2MGOCE8rB7kwSxFhfXnnAY/MjTqO6zZmNBTrwn3tSUl80gjvX+8WSVSekr6S62I
	LmrJj1zG5FAefEw7rgX49njjQlXDth4wqkdETjnrXCR0jVjMrYk=
X-Received: by 2002:a05:6000:2dc7:b0:4a5:bb9f:9c3c with SMTP id ffacd0b85a97d-4abb4c7ac0dmr77794221f8f.53.1796075933539;
        Mon, 30 Nov 2026 13:58:53 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm67416090f8f.44.2026.11.30.13.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:58:52 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 30 Nov 2026 22:57:54 +0100
Subject: [PATCH 5/8] drm/meson: handle primary plane zpos allocation
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-meson-g12a-osd2-v1-5-aa982300c20e@baylibre.com>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
In-Reply-To: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075927; l=1076;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=s1h49EDIKjIWpDmq/sKsch75lBV3sa18YSG0sLJwLbU=;
 b=VjI1pt8QI3B0kk5IKK8v2m08ORGoXU9vHSZWFw9th+toM29ex+ymD8+e5MdrBTSkWZwwqQxSs
 Nlhq+I/kyYzDK8hzieETcSDrbCCT/hHgNNvBd1MZynQLLOqoA9clFcD
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_135856_199192_9B807440 
X-CRM114-Status: GOOD (  12.12  )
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

Return the allocation error and clean up the primary plane if its zpos
property cannot be created. Otherwise probe succeeds without the property
that describes the plane's fixed stacking order.

Fixes: fd311d880c76 ("drm/meson: Add zpos immutable property to planes")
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


