Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0611B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gUqKGwJR;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=g+YM0naa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rW5re7TR6sLcPRoWGmQuJn+quJoeQNNPbtVzCZMbwTY=; b=gUqKGwJRt7M39/
	HdQGwHH8+5ckVkOV+qL/z1y7KYbsEWklQUDcwpYq7s6AaPcidRz+NxhEURmfUug36FbF5vTucMX4n
	bOaXAJDBwB60aXuRT2qGnGBjuklPMAIC+gagcJa7R7Fp3k0n1ey6IAdtlPp43XKfK2iOU60Ma0j/D
	yIJY1XGEhwRy9LwsEM70fP/Q6QHMMzYThjCuv4cWnIid7Rp67XygIqsuwlkWOMFoj4TKg4JfhFImJ
	vv1zgME7ouMeFc3aQQRcIb6U+gVgaeep9elrd9P0sx3myhIY86h6KSlq3+aTRfBVW/h0x7UjbAhRR
	WU+8LMXRHN8obExdrQSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONw-0000000H3Hs-0Qjx;
	Fri, 04 Dec 2026 08:11:21 +0000
Received: from mail-ed1-f45.google.com ([209.85.208.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONo-0000000H39T-1MZS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:11:12 +0000
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so722084a12.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371866; x=1796976666; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rW5re7TR6sLcPRoWGmQuJn+quJoeQNNPbtVzCZMbwTY=;
        b=g+YM0naaVgNxPZKmcl2K0LQNDAkH3kirv+toifCDZ9gF5ev9yewkHb4GzWO81l3XKx
         tdspfiStBppTYQQcLUHj99cKX6YsVV6EGV0Uzga0iJdM3aMjqfigI27HCykIZ5jMAGit
         UqZNJyGJdegYn2rzQdgvah9qkz7oWvbystZEhsF2hByQVl4xscqUgRjGLTvSxUqnfdwH
         oLMLJX+ix7mDS5GjaX/i6R28TLkwKxQFDl9DVLGiSyC042vlO5Ba5lqjLOwAhZR2u9L+
         ECQsHnd0zhBwTGOmHbFptO2GBC7HZbOIbDzztjqrIr6DVjGmqJBfYoBH15IB42DLKaAS
         mX0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371866; x=1796976666;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rW5re7TR6sLcPRoWGmQuJn+quJoeQNNPbtVzCZMbwTY=;
        b=YapzKLO+iuDTvzKt/e3ofvPkPFniMAAFGDxRfKy5BgtYXMzxCrZd//KpXmyuFVYR1+
         9C2y2sVmFVREaYXKZzopDburbR6WFh+cpxsvhuG0xrDjL9KE3pOgs8KdbwN3yaS3aKvr
         Vx8Z1o+v+mjsC0SeXtjXFqcWMLeVfe23+RUnS1qPKSRtBCgjXhgQdg/B7Qady1x8yoLj
         +N9VOw7aMEjtR2SZXE8K5gxoUbpu9tKBKJu04gYpMTCLU3PCEiWoyhp1i39RZ6f4VaLB
         tY/xy2Bq1mIeDiXXy31MoO0ix3GQ9fKWR14Uvf8D9Nj20ClByJzxQJbhb2vwfN13RC3m
         aFuw==
X-Forwarded-Encrypted: i=1; AL+hErGqVN8kVWJKorW4AlSa1H+skOowE4OrVPR9Tq1xHCcBMydcLMVphNhjV+UY9Oh2j5C47PwSeVBIWBHJckntvVWT@lists.infradead.org
X-Gm-Message-State: APuU4Z9y/xsEcRmuAuqoWWNb6ojLx8NrM9aQBySOW6+x3QWyVIuHUUTR
	sDQAs0lJUNxstfLS1eBDvJgK88FXfRl54++REG62xjep4WtV5Lrffe8QXRvcP1vIXso=
X-Gm-Gg: AZFdTZfQlwydfISfMmtIZ0lZi4qmKlKZhCHLCs7w2Fh2Kk6pP1CLok+mWw8ZFOfp1M1
	DfbHZrzWKDSg2SiE6viQunVdEQUj+VlsCAMuQG/TJWQH10Iui6dEUmItrz7OVviXrqa+rXMNie7
	LT3SdvuAFk3HDmwAM5xJgfXRp1yq9rWToyamrXgG9BJLONAz3kO6SgLjbMzmAu2M7zkwRVS6zbP
	lAWA4b4s/o5+rnSj0g+C1OdkPXyQ+3dg/lGpMsRVjSt7PPZqrGVJnW22GCTPTLNZdGfUbpGvt6Y
	2lwp6n0oOG26UKSBwQKhtn9K16tfuAbCQ5Tlie+Uu3umMrrkBfPVfr+v8EbaaL4XgKZU4DYznrI
	FaO5/T6keSJe9jNK7GZ6ZOdNzjpR5yHnYN+d2GwqKep3MRP6tBHSQtnS6BLdhWctlvEP53LvNN2
	aCV4au8gXGZzPYs0U3oQsx85tsf0Ya5G655lsR1wPKyjIzfiO2aQ/KONLvDpw3AHTeGvX+CpCBr
	JZr8mwJPKzRTrhNa2XKSH8zS+amAHgetIjA3Fl5+Azh1X3Ae6kn0oCQ/vm2Pb0eAPJjUIWin5sL
	vr1vImwdWLP/eB8HfFYMulmxNgLaEzzrPRPbBo6rHxJDOjFAq3A=
X-Received: by 2002:a05:6402:eaa:b0:6ba:9b13:1726 with SMTP id 4fb4d7f45d1cf-6bcc164155fmr732145a12.16.1796371865661;
        Fri, 04 Dec 2026 00:11:05 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:05 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:06 +0100
Subject: [PATCH v4 5/9] drm/meson: handle primary plane zpos allocation
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-meson-g12a-osd2-v4-5-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
In-Reply-To: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=1177;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=21NZInHuXqWsn/Rvw0qxha9Q2FarZ7bKoTIV30vMhHg=;
 b=1Dj2uQeg0DyXJJelppJpzAHyWd7ZTY8tK5aeVGJ8a4GSGpc7K7Whpk5lgcilZ947DvH2gjpdD
 vzI7tkjL5pYDBFvq4vJEhlDXpzom/h4dsm20sxUCTg/JRI/UnRklfzZ
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_001108_415278_6401A438 
X-CRM114-Status: GOOD (  11.07  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 06b326bfd007..466be9b2d169 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -588,7 +588,11 @@ int meson_plane_create(struct meson_drm *priv)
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


