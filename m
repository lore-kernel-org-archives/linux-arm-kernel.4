Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F2860A3838
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 16:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bgVdtDnu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFh12bqQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cryVvbTeLqvmoNI5iYZ81U2LiExSJu9LLqggTCIgcbk=; b=bgVdtDnu+NaCUz
	VRVuirPKN25ZX7nzMapOvttW6BwDEkL8yRbel7Fst7R7uzqO9paDpSN37i4VCCY6OW5x4s/x/B/2i
	gp3Vjz3ZDbixpmvS49SS5iRI7jvLN/vIOYWWb8X+Flh/klYEz3M7ujtzkEXsk6np/YvPH16Ht/uL7
	1haubQV4fuUeS+qVGpj7kTGtvFkXnp4mHkZsVyjAqCh45bYv0zvcKY1ECU7ThxkBY+77BdOFuvHXH
	sZQafGfxec49ZMxMnTVBmBwislu5QDGJ3P8yIC9+Rd4pbEmoY6F5QZWhn+K8vrH03Vy0M0WGaABXD
	QlARc7xxKtHladcXfZjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgOz-00000008ZTr-12Oe;
	Mon, 21 Dec 2026 16:38:21 +0000
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgOu-00000008ZRb-1I7T
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:38:17 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso2400054a91.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871095; x=1798475895; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cryVvbTeLqvmoNI5iYZ81U2LiExSJu9LLqggTCIgcbk=;
        b=eFh12bqQXur5VtOtTZnLD90WmkbYFpovgmMTMt9/5AIMUeRODCz1BASRGp/mjFoVW3
         SvnFIE0Vc/DrIPCD+af5+Eu3zHotK7hEDjk9/cHiJG6K9KRwZLh5APP12adJZxs5oKSY
         jjwJ4ChFU0mSQy7eTatYTvzg+2U3FsIkiCmMhEaE1iQ7IlKp3Qne2+60gwboKAtd/gmN
         Dz/JKRT53dOr1PW/X65GgX+31aPgEBn2OW9pm3D7LJbeuggUZWaENL+/jHuX8nMWRVeT
         Keh+fPDhZ5rxko58eT166Kw+dsCrz1qllpm/zdqYMtB/4YhiuiLSNyarp8EKiytxWaD7
         ATKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871095; x=1798475895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cryVvbTeLqvmoNI5iYZ81U2LiExSJu9LLqggTCIgcbk=;
        b=XH0zsrMt4CweC6h/0wRU16RH+8UbtPyObfxjX3TqbcuzlwNEPAsxAus1PO+zoIdEIe
         p6qoHrIIk088WSL+4KrVrAZssjySciah7tFNPKEeKa6FB39PrvyFoSet6X/yvaVyiVyp
         MxGOHNADxmipoYCRbSFgzBfOZpRnznt0WAIewtzxZQM/1qGfN++ysfKHkpzSos0Wn20p
         RF2JcfyVDukcgfnJr0eJjk70PHuCKw/YtGU//AdK1Fma6cfre5MbVl5LKXYhZ1AVnNC4
         QY1LPnaBqa2rUGhHB7lQky4J9t5P6MX5l0Yw32XQ//rkW8ztKk8yAFy6IB6aOxVLRZwS
         9zKA==
X-Forwarded-Encrypted: i=1; AL+hErGfvlTzTZJXBR5dKYDI/AothOpYtAvFGgbzRGJqpWaK4TlGO5voEdW5JgnEWA8j/jFiKSp71IyTzu7Ey0wVtFDH@lists.infradead.org
X-Gm-Message-State: AB4q+uHa3Je+5LT7KjkKFMvwziXwjsXgkZcdmhjWZhqvESfued67Wrj8
	6lRKAUtf4/9JUoN2GYQvCSc5YHjX7gy6jWugbcn+bSxnmVfg6kp4YXbvE01EbgqO3bQ=
X-Gm-Gg: AZFdTZcRTlPQ6w63TBfCAsFc7wyguOCzedyA1SwpwSY+JwU6R/GbeSxyKdJlGqdvleS
	lc0eZstkl9Hrm4HaurtP03C055PEQE9Wk6DG7Jvw9SUQ/UUjKRJcw/H0hT2ZysISIC87yVzNfQW
	m59sF3RdXj57wlKfurrZBnZAtPt+CXig+LLD7+CWVobJjnYGCxVaLq0+unZbz4zZEc6pJMHRdrI
	dUFXOhSXaXmavtKV2XTryYAytuvqWgtYS9XjMtjk+y4C7hrhDzqHa8VT624IhuR5SvP+BBBSJhy
	U2OpXqRdw44kd2hcMuWyR/xRpSDIR9Is+ehJT+hzMuOYFZJa2w1FPCjoXO9WXFjR7+keiaRbxZH
	R7Ht6RExBikMIvDkbOyRV4+MjhOGMi6a+B5WvTD4kwXTynTUg1FIYMm2M/yOaBzSrENALu1EMlg
	bs+VEGlq6MKeuh2t3Y9cZ2WSGyu0CUwOXYhKcQhw8vNgM4yklEyGrn6m1fg9wUUYPVQzLSwcv1B
	P4HZWNgtjiwgDZBliO9Jq4vq80kB0EM+BHMPaix8uEO2NdIH6+bOkGxC46+d8fHlG12iC0oIXcw
	AhKxLH3N7jlnqva+5ZrvbMYqQ8p3Sn0lsNakAhmMkqzTwCntECXktCuT+Tj2nl3bdoiCfet7ICb
	YUzLfc17wLN887E/pHX93vi8/wjXZZcGY5ik4hzvHUHm9vqjvn7TK52ypFwv7JHHp
X-Received: by 2002:a17:90b:3d8e:b0:3b9:a4c7:4d4b with SMTP id 98e67ed59e1d1-3b9b3d6bb54mr5898830a91.62.1797871095179;
        Mon, 21 Dec 2026 08:38:15 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-f1ff-b52f-fe05-2019-2640.dynamic-ip6.hinet.net. [2001:b011:2019:f1ff:b52f:fe05:2019:2640])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm8249663a91.8.2026.12.21.08.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:38:14 -0800 (PST)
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
Subject: [PATCH 2/2] drm/exynos: decon: Fix double disable on unbind
Date: Tue, 22 Dec 2026 00:38:00 +0800
Message-Id: <20261221163800.14863-3-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221163800.14863-1-s921975628@gmail.com>
References: <20261221163800.14863-1-s921975628@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_083816_365774_0190EDE2 
X-CRM114-Status: GOOD (  11.82  )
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

exynos_drm_unbind() disables all CRTCs with drm_atomic_helper_shutdown()
before it unbinds the components, yet decon_unbind() calls
decon_atomic_disable() once more. The second call drops a runtime PM
reference that is no longer held and underflows the usage counter.

Drop the redundant call from both DECON drivers.

Fixes: 16ac5b21b31b ("drm/exynos: Call drm_atomic_helper_shutdown() at shutdown/unbind time")
Fixes: e1361a4f1be9 ("drm/exynos: exynos7_drm_decon: remove ctx->suspended")
Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 drivers/gpu/drm/exynos/exynos5433_drm_decon.c | 2 --
 drivers/gpu/drm/exynos/exynos7_drm_decon.c    | 2 --
 2 files changed, 4 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos5433_drm_decon.c b/drivers/gpu/drm/exynos/exynos5433_drm_decon.c
index 4393ed768996c..b7f23eb53de4c 100644
--- a/drivers/gpu/drm/exynos/exynos5433_drm_decon.c
+++ b/drivers/gpu/drm/exynos/exynos5433_drm_decon.c
@@ -659,8 +659,6 @@ static void decon_unbind(struct device *dev, struct device *master, void *data)
 {
 	struct decon_context *ctx = dev_get_drvdata(dev);
 
-	decon_atomic_disable(ctx->crtc);
-
 	/* detach this sub driver from iommu mapping if supported. */
 	exynos_drm_unregister_dma(ctx->drm_dev, ctx->dev, &ctx->dma_priv);
 }
diff --git a/drivers/gpu/drm/exynos/exynos7_drm_decon.c b/drivers/gpu/drm/exynos/exynos7_drm_decon.c
index 3ab5d35867923..265847fd0aa3b 100644
--- a/drivers/gpu/drm/exynos/exynos7_drm_decon.c
+++ b/drivers/gpu/drm/exynos/exynos7_drm_decon.c
@@ -665,8 +665,6 @@ static void decon_unbind(struct device *dev, struct device *master,
 {
 	struct decon_context *ctx = dev_get_drvdata(dev);
 
-	decon_atomic_disable(ctx->crtc);
-
 	if (ctx->encoder)
 		exynos_dpi_remove(ctx->encoder);
 
-- 
2.34.1


