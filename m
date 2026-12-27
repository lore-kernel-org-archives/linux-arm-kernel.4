Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC4F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 06:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PF0u/oc1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvTexcRb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zGM307HkEd6oqSma64LqRkhZXh06YL4hJ9YAU5tMz/c=; b=PF0u/oc1/iorDVlqf/nGFOMQIQ
	ibXak0rRZaAxOpFm6eWGqOTx1d3Tnt1jvj+RHLKejLvTBfsJA8wgrhAzKmB5d6hTJj3Raym0+Ce0n
	53+PLilJOUOpGGOdv2s8pEkQxgPEJ/Bd/GT1iqi8IVh1ZBU/XdPZshMbWTM3p3Gr8ypGlSHdZMTVi
	RGLxtg2RNe+QOKzl9rAHd8PxXSS+2d3xNp1zd7jVv3OA7QameMNNremGHEdXHoHdkq7XUb6pyoVxH
	nuN8EwZYlFGhe3xUcpC6eK6zkrqFD5tZrMc1AFxibIiH/vFO86NPoetk4++EDTGb1oXGOh/B0SqsI
	hbFyXlvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhi4K-00000000VQb-2136;
	Sun, 27 Dec 2026 06:49:24 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhi4I-00000000VPt-1Qde
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 06:49:23 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso34485215e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 22:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798354160; x=1798958960; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGM307HkEd6oqSma64LqRkhZXh06YL4hJ9YAU5tMz/c=;
        b=DvTexcRbc0CwZn72fU+5F/vmsnCqqAIw8R6ulRaKPHTkNmRL4YQDd7wwCAaN7kb3q3
         x0p0B2J8G/3Mkyv6cfaJVYwlsbZAas3mDazzeR83vmnNQkfRM7GgP6oxpxm49tfvdGyy
         1v0oc/a9KWFKPkDPbGI7VQjyT4FaVij0I5XDvQrkMokfbJ4eqN2yzw6Wf3Z4bG+exMRn
         BsvNU3EkFe2FHH4GRmDS1fPKVt1NyqzQBzQnmyddOeP1kSrILujMpvUxVW9idtDuoObx
         htJYYDhQMDlGfWqmTct6wqoQDu96R2OXsJjJyHOR0iszmkYzpKDBAfA4uMnN7Gasc1KP
         Dn6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798354160; x=1798958960;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zGM307HkEd6oqSma64LqRkhZXh06YL4hJ9YAU5tMz/c=;
        b=IAu53KQqut0YJWRANcpKjZgdb54w1hk9VOa4We0ZAOxFdhxwBqav2eKkt+cNpCS0QL
         ubKRi/ZKfAhBSl9oOvJIV/jzstt5qSF4uN44YbpaW0t6iEhG3a7pZdfK1ruNWmjA5cks
         E6tSllH0V+/ljVAG1kC+apowxtDI5ahKwgkD7CQK6IfXJ8wsGCgG7rsJRGAhhcIke3YB
         qQ12e1fC02nSiVyOKk44FXN9uz1ol3vYfIibSyGZny/ccONnWf124XxnjVS/65CwylNk
         zAWwSOIwYrQG1zF2Y+K/J6GmM5goIhK8py/QiRz21/SCcNx8mNavU0Eiy8EJniWotE4P
         oB/Q==
X-Forwarded-Encrypted: i=1; AL+hErFGfmBfH8yjuJ60CbYJOCdlAILocx0L/jOoYvyQr10vOOeiEmrGkwNWfzTr772D1LOMu6qXRdBVCu+Vl0tjK5f+@lists.infradead.org
X-Gm-Message-State: AB4q+uHydAHpv/D7sfyF3lHuVSmnpfJlKghPKKinOBivlOzaBXZ2qonK
	mHvWwiI4hqrqMnmrf4+HExBWAUf8/CKoG3j1dGMFIh1b2mUdMQn8kHT6
X-Gm-Gg: AZFdTZdLwU9VuxPN0Nzg7fJaN4Du2IXb846wT8u3Uk2qCL2eU8csc34svvQ0cGNfJoN
	w1HRX51BNajN1TpiaakYgeYK9a+wwerEd/YkNc6EzRYE6jUagVlKnc1Zv2dQKIu3OEoJzPc1g+G
	6glKEmxAjpg+AYy8EJuMJB+TvQQtaL8fmjkIbyVIT9IofJHRAFO5Qmn5FN5vqKen9mLsQuf1yaX
	0JEoxRIWHtaJM5x5qE/YqPoF5U+6ZDiI9lc5EkF+MT2tKNNcJsfHsfOCO4NAADDEHBYJ8DOS22Z
	JK0HrbV0jgax9LMYTmD+UmplwS4wP9SkBEtmVdsNVELL2B4aBUzg7xDQcDdZxut/UD4nYJmEQV8
	r5BaJDJSH9jVWPLqRuTOlHn6L/I06Klbe9ttyFa1OCBXnBGBM5yviuC84rZtR1xZY/LN+q6lEW8
	XGwbAk+OFU/XGYGvmyeNtxSyB4SGUKADEhmQh5/2sZHdsyADZKSq0dha4hEDaGfEopBiDAeUfs9
	j6cAODET5emA5MO7oraNvd9bsbe3FHt0UGZOtGnMmepbFv1pVkBNq96OFiuyno+VFM7tB8yVHAf
	o8jdqHqplxLh/CVyLHGD5tmV2N6j3QfKRBs47j5V18xNGVSOqRVUE21+AyrpTCj8k6bV+l8bcbs
	MlHwp6VDHUKs8qgI5GzN9f5zqXUOPfI8DUHY5atPF+cktig==
X-Received: by 2002:a05:600c:3e11:b0:4bd:c5d1:e11f with SMTP id 5b1f17b1804b1-4bdcf8ed148mr258438075e9.34.1798354159999;
        Sat, 26 Dec 2026 22:49:19 -0800 (PST)
Received: from DESKTOP-MARC ([2a00:1d36:9c45:b400:6b:8c9d:91de:5d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm620702435e9.12.2026.12.26.22.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:49:18 -0800 (PST)
From: =?UTF-8?q?Yusuf=20Mira=C3=A7=20=C3=9Cz=C3=BCmc=C3=BCler?= <ymiracuzumculer@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	=?UTF-8?q?Yusuf=20Mira=C3=A7=20=C3=9Cz=C3=BCmc=C3=BCler?= <ymiracuzumculer@gmail.com>
Subject: [PATCH] drm/rockchip: Only expose dirtyfb when self refresh is used
Date: Sun, 27 Dec 2026 09:49:14 +0300
Message-ID: <20261227064914.1999-1-ymiracuzumculer@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_224922_414285_AE5F27AE 
X-CRM114-Status: GOOD (  19.23  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 6c83ca795f2c ("drm/rockchip: Use dirtyfb helper") made DIRTYFB
go through drm_atomic_helper_dirtyfb() so that frontbuffer rendering
wakes up panels using self refresh (VOP with analogix eDP PSR on
RK3399). The helper does a blocking atomic commit that waits for the
next vblank.

VOP2 (RK3568/RK3588) never initialises the self refresh helpers, so on
those SoCs the hook only adds latency: the Xorg modesetting driver
calls DIRTYFB from its block handler after every damaged frame, and
each call blocks the X server until the next vblank. On an Orange Pi 5
(RK3588S, HDMI 1920x1080@60, Xorg 21.1.16 modesetting with glamor on
Mali-G610) sampling the X server's /proc state every 10 ms while
dragging a window for 20 s gave:

                                  hook present    hook not exposed
  time in D state (wait_for_vblanks)  88-91 %         0 %
  longest uninterrupted wait          ~1000 ms        0 ms
  waits longer than 30 ms             >15             0

The hook causes the same waits with glamor disabled, so this is not a
GPU issue. The visible result is stuttering window moves, which are
smooth without it.

Only expose .dirty when at least one CRTC of the device uses self
refresh. Without it, DIRTYFB returns -ENOSYS and the modesetting driver
disables dirty updates ("Disabling kernel dirty updates, not
required."), which is the correct behaviour for continuously scanned
out displays. Devices whose CRTCs use self refresh keep the current
behaviour.

A similar unconditional removal was proposed for RK3399 in 2021 by Toni
Spets; this version keeps dirtyfb where self refresh needs it.

The cause was tracked down, and the code and this changelog were
drafted, with the help of an AI assistant (Claude). The measurements
were taken by me on real hardware.

Fixes: 6c83ca795f2c ("drm/rockchip: Use dirtyfb helper")
Signed-off-by: Yusuf Miraç Üzümcüler <ymiracuzumculer@gmail.com>
---
Notes:
- The "hook not exposed" column was measured on 6.18.56 with .dirty
  removed unconditionally. On RK3588 this patch takes the same path (no
  CRTC has self_refresh_data), but I have not repeated the measurement
  with this exact version.
- Applies cleanly to mainline. Not tested on RK3399 (no hardware), where
  the VOP CRTCs init the self refresh helpers, so .dirty should still be
  exposed and behaviour should be unchanged.
- I can share the measurement script if useful.

 drivers/gpu/drm/rockchip/rockchip_drm_fb.c | 27 +++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_fb.c b/drivers/gpu/drm/rockchip/rockchip_drm_fb.c
index 45588b7..028d649 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_fb.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_fb.c
@@ -24,6 +24,29 @@ static const struct drm_framebuffer_funcs rockchip_drm_fb_funcs = {
 	.dirty	       = drm_atomic_helper_dirtyfb,
 };
 
+/*
+ * Without self refresh nothing has to be woken up on DIRTYFB: the CRTC
+ * scans out the framebuffer continuously. Don't expose .dirty in that
+ * case, otherwise every DIRTYFB call from userspace (the Xorg modesetting
+ * driver issues one after each damaged frame) becomes a blocking atomic
+ * commit that waits for the next vblank.
+ */
+static const struct drm_framebuffer_funcs rockchip_drm_fb_funcs_no_dirty = {
+	.destroy       = drm_gem_fb_destroy,
+	.create_handle = drm_gem_fb_create_handle,
+};
+
+static bool rockchip_drm_needs_dirtyfb(struct drm_device *dev)
+{
+	struct drm_crtc *crtc;
+
+	drm_for_each_crtc(crtc, dev)
+		if (crtc->self_refresh_data)
+			return true;
+
+	return false;
+}
+
 static const struct drm_mode_config_helper_funcs rockchip_mode_config_helpers = {
 	.atomic_commit_tail = drm_atomic_helper_commit_tail_rpm,
 };
@@ -42,7 +65,9 @@ rockchip_fb_create(struct drm_device *dev, struct drm_file *file,
 
 	ret = drm_gem_fb_init_with_funcs(dev, &afbc_fb->base,
 					 file, info, mode_cmd,
-					 &rockchip_drm_fb_funcs);
+					 rockchip_drm_needs_dirtyfb(dev) ?
+					 &rockchip_drm_fb_funcs :
+					 &rockchip_drm_fb_funcs_no_dirty);
 	if (ret) {
 		kfree(afbc_fb);
 		return ERR_PTR(ret);
-- 
2.47.3


