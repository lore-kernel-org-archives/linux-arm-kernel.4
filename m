Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB2F606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tslk9K2i;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PWmhZ0/6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=W1mkk38MEP3WIwplCoe65K9rWekAXtFTdsXbSt3aybI=; b=Tslk9K2iFS1N/oRocymiR4+DxQ
	yh7tbIEdQN5UqMMheBPpa59yd/HYHKM3OnKP62cwn7+XdedL4yvWnXYdDgasp+/sJ7EhSOsSD8EvO
	f1CSRFPhgx9C3bGCTYfu9dSETa3pTAo0O0B1Jk3N0fkmbkEyTtO7zKKMI8f4dVbCSR5OokHVu4Uqa
	iWzKld52TTk9A9lT6CtQVbodOovijvcDooLyJHz075RSS+7DtWnp4yJNebNg5Z4Xi7MGOV+CylOT8
	HRAxqhGEFYNZ9/reB3PEcFZYovVkFAU9k758nzZCbM/NvHouBacLodsZRSrB15Aix1CENWnVbSPet
	vn4BOZ2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd65h-00000007fur-3EGx;
	Mon, 14 Dec 2026 13:27:45 +0000
Received: from m16.mail.163.com ([220.197.31.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd65e-00000007ftc-0kjf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:27:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=W1
	mkk38MEP3WIwplCoe65K9rWekAXtFTdsXbSt3aybI=; b=PWmhZ0/6Ppc2VoufDf
	6CXalSLSLf+FnkB0TbaDsX3S0NlFhLa3jUmdzHHzIwcHEqz7GmRbBxSwKqFXeKdR
	LerZfhROQYRMH5DptI0JyWTXmO98sxmG3biMmZK8JFzMTH7UA9ITCUZOMUo8SDpo
	TS8HAd0bXSI14dcUpv93Robcg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDXv7+z7h9rAmSWOA--.30893S2;
	Mon, 14 Dec 2026 21:27:15 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/exynos: mixer: do not free devm-allocated ctx in mixer_bind()
Date: Mon, 14 Dec 2026 21:27:15 +0800
Message-ID: <20261214132715.227905-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDXv7+z7h9rAmSWOA--.30893S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WrW3tw1DCr45Cw18Jr15XFb_yoW8AF13pr
	WxCFW5C3y0q3y0qFyjy3WIyFy3J3WxCFZ2g3s3C3s3ur1Yvr1Yyw1FkFy2v3W5Cr97Xr17
	AF4kJry3Aw15CF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jG38nUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RSL22sf7rQbQwAA3f
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_052742_767023_2D5EE002 
X-CRM114-Status: UNSURE (   9.83  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In mixer_bind(), ctx->planes[] are registered with the DRM device via
exynos_plane_init() before exynos_drm_crtc_create() is called. When
exynos_drm_crtc_create() fails, mixer_bind() jumps to free_ctx and calls
devm_kfree(dev, ctx).

However, ctx is allocated in mixer_probe() and stored as driver data,
while ctx->planes[].base remain linked into drm_dev->mode_config.plane_list
until drm_mode_config_cleanup() runs during bind unwind, causing
use-after-free in drm_mode_config_cleanup().

Match sibling Exynos drivers (such as exynos_drm_vidi.c) by dropping the
devm_kfree(dev, ctx) error block and returning PTR_ERR(ctx->crtc) directly.

Compile-tested only on x86_64.

Fixes: 93bca243ec96 ("drm/exynos: remove struct exynos_drm_manager")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpu/drm/exynos/exynos_mixer.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 9b210ff7449f..7c59de2c887a 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -1201,15 +1201,10 @@ static int mixer_bind(struct device *dev, struct device *manager, void *data)
 			EXYNOS_DISPLAY_TYPE_HDMI, &mixer_crtc_ops, ctx);
 	if (IS_ERR(ctx->crtc)) {
 		mixer_ctx_remove(ctx);
-		ret = PTR_ERR(ctx->crtc);
-		goto free_ctx;
+		return PTR_ERR(ctx->crtc);
 	}
 
 	return 0;
-
-free_ctx:
-	devm_kfree(dev, ctx);
-	return ret;
 }
 
 static void mixer_unbind(struct device *dev, struct device *master, void *data)
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24


