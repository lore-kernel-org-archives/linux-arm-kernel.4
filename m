Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BF160A2603
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 16:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vl09Ujhn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHBubdKW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JMjMgiaRz2gOghFwp1/l0z144wy45LT4unm63LE6OVI=; b=Vl09UjhnRFxGE/
	QPYKKwmdDKm8rSG6HqOgOrFOsK6QVgz70OWzTsPygX/kGMOmrGBJkqK/HyOf+QVupf83oFsoq3hA1
	bhBQ3sIudWOjDsqtAKjhFdmXTQJXbSmLLrtDrMuq7PTUGryceQEkZz14KVHfNBTpn54t2+lh9HI7U
	n3Jbt0kgaMXXhnFH4yfBjh/1aiPEUE6DtmVmahN7Qhnh4wVY8KuUQqXOgZmhLx/NwLKSGQb2bDx3e
	bV51SXS7Ful81uZJbs+NE8PmrfAKKKf5QrNtl/+sM/v2r0Lc+CkdY8wozT121xQvLrMsO0aq9MF8z
	k/ekw0V2B2U1vCyaUN6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgOz-00000008ZTf-0hGc;
	Mon, 21 Dec 2026 16:38:21 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgOq-00000008ZQU-3OKW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:38:14 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so4056807a12.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871092; x=1798475892; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JMjMgiaRz2gOghFwp1/l0z144wy45LT4unm63LE6OVI=;
        b=BHBubdKWju7bVabF7Fh+74BExiKIpDr9+/VdNSxqgZrpSmkOE/6WahA3eakx85QMSk
         OvAx6XMHd58sF72RECXcClhwkD1oWWoecCD2Awp9y8IMnOnZaJ4h/ta3Dy6AQHqhFkrh
         in8C1vY0dLY+FDVYR+3fV0nE3e/XC+ZUFazh7dqWOj3Laf7VzS1U39DwEwUvhQ7xXQqu
         SXQH0M9VthC5Hfgojs3b5f3z7+TsRaoeM687N8co38GF05679995d9DJejrXzWBcBvLu
         zUX6f8n1bztyKQbRlg7oRSVTrklZiLp+s/PqUjr9ZFT2xRZ0nz9HhfzEz9mmIXp56Sqg
         9QPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871092; x=1798475892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JMjMgiaRz2gOghFwp1/l0z144wy45LT4unm63LE6OVI=;
        b=xwycVE7cXAnCd7+bAb8lJWTgjvRqkWpaZwr7C9P7vI2PvNgjN7ZD4cgsM26tA6Ou0x
         u4l21LMRIl1ztGh//VKhPnvhJNR68TQ6+cSQreSASnczevgFsgfTBv4MFtiyF9kdopma
         f+xiGURzcgLTWyJk5BbOzwgDH2q+k1Pm3+2AyWnFHYTWm2g2K9OXSFhZst5IQXaX7Bep
         /MdwnoWRLU+O+MNhGGFwbzmiSUDYa/bYYuRsHziGaz3jxAE3sl+01e42/V3uLaNZX4kn
         sMsQWW/wHoLF5YA0hFn6T514Cq01PGmRZLNZeER4K2SlGRj0cjqiO+Itw41JoFSCvKwp
         /fRw==
X-Forwarded-Encrypted: i=1; AL+hErF83P0jikOMkqwXMc3Zm58K8Nv06bFomDQx/Xc67aUx6xWF7x05A9/KL2pp1Q5ixIpwP7BPd+7/wFdaQKcBUZ9i@lists.infradead.org
X-Gm-Message-State: AB4q+uHYnpnhOCDmU8XD97XctVKV8UlivmTiJDVKfvoHAd1blKtjvmzE
	ZxGoK8FRRz34TtukjKampV3e/Zc7aV6P3oDiIpphiNFXjQ6N7/0q0IF7
X-Gm-Gg: AZFdTZeWJE7hTS4TofJnjTBiiNFi+Dt/hz8RTFOulPCdA0Ei6hh78Y6CCMl2U+W5i+f
	cIxZu+2lNc1pf/VwuRit0dXcr2Hzz87vBj/c+VM6m+o7LebXHld4cBrN8azf3JSt6Zr7q6sbDZl
	bUbGR0pFC3Lv6s534zvYia0LknDYdj+mj41fzUm9Gf1roQydNYvZbPV+vx4hEd7ggU/wj07rCvX
	+j37CTCm/sJ+D3TWUhafBBxsMf9GumtsGsrYZeLkm20TAqpTLGUXEnTR/orddw2daGmdJy5HeIS
	rTgOBkHdvRNSzETVNdUIPZTHcOGJKD6Q9QpgrtJIzcNQyrcBC+4sVzQZGOv/J/QL6aHjtFUoCxd
	peEVJW0NqtaL1ZzlDlaA2HUWpk1bBsrRLMtHBSwrGzHt/VUB5zn2fKKH+EOvuLHUkUevYzg5v8V
	KYEsWiMsJdZbNGRptIpNgfMnydZrgFRz4757QbqDTCYi7m0kQlYXiwW/8kmunRMVwwP6f/tVRY8
	6q0Z9+PykAl+I45lE9X3HiYeOYp1CWWkv/Tj67wxluei3CoKFFUkckS1gDFo27fwZv3NcQ+pdzT
	S7tLiv7Bduro/WP1HsaXoNFd/pFNB7y60RpOAgdXdyr8K651zxlF1h3QsD9pJZJqPuYGTMH+hp8
	PrMYDZ2H/rC4gMrzqC2IfzcPIh4kWdw8W4sq3SjHbKUeg0SdAIevS5VlxdOiqZm71
X-Received: by 2002:a17:90b:2645:b0:3bb:882c:56a3 with SMTP id 98e67ed59e1d1-3bb882c5fb0mr2355778a91.4.1797871091819;
        Mon, 21 Dec 2026 08:38:11 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-f1ff-b52f-fe05-2019-2640.dynamic-ip6.hinet.net. [2001:b011:2019:f1ff:b52f:fe05:2019:2640])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm8249663a91.8.2026.12.21.08.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:38:11 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Maxime Ripard <mripard@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	Kaustabh Chakraborty <kauschluss@disroot.org>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH 1/2] drm/exynos: fimd: Fix runtime PM usage counter underflow
Date: Tue, 22 Dec 2026 00:37:59 +0800
Message-Id: <20261221163800.14863-2-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221163800.14863-1-s921975628@gmail.com>
References: <20261221163800.14863-1-s921975628@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_083812_850687_721308D5 
X-CRM114-Status: GOOD (  12.79  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fimd_atomic_enable() clears ctx->suspended before resuming the device.
If the resume fails, the flag still says powered, so the next
fimd_atomic_disable() drops a reference that was never taken.

Clear the flag only after the resume succeeds.

Fixes: 445d3bed75de ("drm/exynos: use pm_runtime_resume_and_get()")
Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_fimd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
index 60af868ac2141..a1118a501f1af 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
@@ -945,13 +945,13 @@ static void fimd_atomic_enable(struct exynos_drm_crtc *crtc)
 	if (!ctx->suspended)
 		return;
 
-	ctx->suspended = false;
-
 	if (pm_runtime_resume_and_get(ctx->dev) < 0) {
 		dev_warn(ctx->dev, "failed to enable FIMD device.\n");
 		return;
 	}
 
+	ctx->suspended = false;
+
 	/* if vblank was enabled status, enable it again. */
 	if (test_and_clear_bit(0, &ctx->irq_flags))
 		fimd_enable_vblank(ctx->crtc);
-- 
2.34.1


