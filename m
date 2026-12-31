Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B00C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 20:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J5Hy2efd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Flv59m/d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+TVYrb8rZLznv0enV2Stypt0p0aOd5jO7/egDoYJ1kQ=; b=J5Hy2efdQnsf4iSDF+XZwlJ8mT
	Xwek2FShDIkfwQ8XMGxoS7LNZPiIBdQXN9WVMaZF0koVw21UPM3tjdOMBFsWNZP7x4NYpydOk0JOO
	SIOsQltlcxVkA/EoInUEt/SU8AYQpGsPmh6oMYH94SsIBfRBEF8nyovLQuRm06w6tF2tOT6lUh4x7
	FqNXYx8gUs0Jc6MMv7mjiPW/QRn+1kuITX2yCSZbLLIcBQNKaVow0R4YuqMLH+ypGzVQ+ecQJwdfa
	Gmcq8cCYXpUNoVf1cEulp6yx8HnHaaGWygKgFOlj9WbvYXf0hZ+kPDeO2yqPh8iH4I0yPRqsS6TZa
	pUyfo0CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMoj-00000000VrA-1d5A;
	Thu, 31 Dec 2026 20:32:09 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMog-00000000VqX-1YrZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 20:32:07 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38a2a394335so11131944eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 12:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749125; x=1799353925; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+TVYrb8rZLznv0enV2Stypt0p0aOd5jO7/egDoYJ1kQ=;
        b=Flv59m/dlIcW/8uxcE8szrVxmke/CxvEGHeKqSr/0Is4sOR8DO5UVoodUdGB6dMrA3
         42tfprGrBSIBJceDgrdQEWC5WMp6WO679Iwv/1s/R9Mc1qcNv23nfxux21K63tRr2HEy
         4k4+3XMZwzlZezShfiLOs06HtpYdkIDogXtetWZj8rS4yh9N/8cl6BB4EzIwyk8DoT9P
         qJvU6c2zWd9H9R9Bef1sgIDeZuyj8nkWTIx0r/JHuQ6h6W2nD3bQHrEXbXG++NRV/Xma
         W8E4rRd7ERLmtLXGq42aHtrAMjv88FSfyP0/m4PDDD8aoCRibdj3bcmffWitCmKJeqqb
         ubOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749125; x=1799353925;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+TVYrb8rZLznv0enV2Stypt0p0aOd5jO7/egDoYJ1kQ=;
        b=M9uz5+eEtu//5JJLy5thl6/2mi3D0/cAyiCbyES/rZnPsjHkfeejFDKrlv6RCZqtKi
         QBwsc/6f9jk3u0xAIFUYq7jN8cDCKI/ekyKbWVt8g2hxQhtxHw9Cjbs7R7yhmhAzLAEu
         xTiTbpCQ89q+kOvnAWjU9SRD0bORcxUNCpl0IUav6KsN29I7N2gSh0MA01pksq/lCMq6
         EJMyDApLxTrAAORHVVJgY0o2qLSMcxTXq2xn5gxUKr4sqjHqDv5iom+3DIRiuyTKSOBN
         xqETLBLBAfXxaGZKut6jXmUc4UAkQZ5LJDHodTSXH+PcCcxhE41LERBBpqtqgae/192Q
         0jdg==
X-Forwarded-Encrypted: i=1; AL+hErG+0VWl5062DoOXRdzdoFxsyy0ELkTgOtl8F9RIqHH8jyifPsAQI+7UbNzqTiz9RU/3Lek8gUTBDdK9oMV6Rf8n@lists.infradead.org
X-Gm-Message-State: AB4q+uE+ObBvuh/fU0dbhZMarDLcW+SrThU1paoeFWaVUEqxw7NRUo2w
	i72IESSrx/vGghNPR9tw0RJA3/Gds8DYs764K427ZND+tue0uELXW+ua
X-Gm-Gg: AZFdTZeVr6eBJzz+vV7LSo23rCHMaGleM3F/wITH2gA2dn8XptJeu7HNSrCvXFsHmv4
	NO02H66Ui6rmaPPDv1xSWpgyS/NtrgB4/a2rr08SIKtup0FikYMofsI80DSOT6ABrNbSS6DRgp9
	Gvq1s8Wd3VdP51njuShXqfhPlPrD3dvhei3O0GZorQwe6vAlm86gcXXWm54Sl8WBOMRoZOpfQ7a
	id0HFsp26GsUjt9afaKUcWPQWbsRBJbsF8YKJU9AwYo8lExDIXRR0cz1laZgrnvhZD2LCv60bzr
	j24ObnyscyJEHEu3+gSJu8osISiRvRzm0DU620SjvRAyuQPHtk6xwhHQN/AXyTOaLDou0/LT4Wo
	pe06xAl0R979EjE2No6P96Nj5oZi5sk0/yEOi5BjbczRKONDJ1BREEnQxdT58iMiAlxr/h9mqqh
	H/J0Y/L8aSS112UiQHucsicZJPGbon75qY5yvuhwswrW8yfiasAPzEUiV11YqOxHPrggNYFW+2g
	pbULZd4mwQGVd2LtkrBU1JSRnviscjg4QooqY+G4GVPPAPOdTzhj1wzXFcW0KVZZMyOMDGRY7rc
	QFDMQJG3/8xBYE3HFMVJJSZBVG3NiymakFzRf4orneGiyT1fFsgI9xoN
X-Received: by 2002:a05:7300:7312:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-38b182e1c5fmr41968985eec.19.1798749125327;
        Thu, 31 Dec 2026 12:32:05 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm60555160eec.21.2026.12.31.12.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:32:04 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/exynos: clear runqueue_node after G2D wait timeout
Date: Fri,  1 Jan 2027 04:31:58 +0800
Message-ID: <20261231203158.3229135-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_123206_413325_97370CE5 
X-CRM114-Status: UNSURE (   9.17  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When g2d_wait_finish() times out it resets the engine, completes the
runqueue node and, for async jobs, frees it with g2d_free_runqueue_node().
g2d->runqueue_node still points to the freed node, so a later
g2d_runqueue_worker() completes and frees it again.

Clear g2d->runqueue_node before completing/freeing the timed-out node.

Fixes: 134a0fe98471 ("drm/exynos: g2d: wait for engine to finish")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a4..5dde591 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1004,6 +1004,7 @@ static void g2d_wait_finish(struct g2d_data *g2d, struct drm_file *file)
 
 	dev_err(dev, "wait timed out, resetting engine...\n");
 	g2d_hw_reset(g2d);
+	g2d->runqueue_node = NULL;
 
 	/*
 	 * After the hardware reset of the engine we are going to loose
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0


