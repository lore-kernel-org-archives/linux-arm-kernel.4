Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E633E606A695
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 05:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZEyYgHHJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PR8MQ66P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GsEW3ibcHuSPVvsQ2PJhr3V3f16EZKkDSKFin17Vvug=; b=ZEyYgHHJe/60EKFmYHHmFl0Zoe
	P8KV2INPgUtJsLm8w2MC/xAd8mVJkjSz3RDl3snzZe00wTLJCmfKV9ce6s9YVZmdXqtmoiQFp+Jyi
	JEiKQU94pfNjkQ6Qx4j0DYTVwatRoWnpQTj8mgdCdjSxZCW/yu5iXpkUJDkNeosAMhIXV0TtRkpR0
	NLkN61Anwq65XoKgTHk8HJHv4gTwk8vAcfGSNywZQg9jA0DiTOrr+eoIE29lGBTRXawDZoomjIv/y
	RYKsFil9ZKiUxrpeiEwmS2wBbJVg1Jx+7EuVIKjq2nqVYvcXmNTUoCbKQB+HVXys5iSw4eU5Zb4nl
	vS9OBJkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5Fo-00000003GpM-1pzO;
	Sun, 06 Dec 2026 05:57:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5Fk-00000003GlF-1nM5;
	Sun, 06 Dec 2026 05:57:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 04C964530D;
	Sun,  6 Dec 2026 05:57:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536659;
	b=MM0zQHFs9fpW54lQqvOhEgY3cwuPwFZ2koLSXVys0XevSqUkiWFbgxBRMgjGSrYo/qak
	 2dpw7faRpaKAemsmCzDBI7B+BAg54yZwrob8cRPMXDw3HsWtuuf1IjLVcUxgV/jB4RAPy
	 nvRVADqOvW1Dz+GgjbElpXoKRni5bTUldExj1WQL1nHO4SqT4aJSvWGrnU6trSs5ow0FK
	 w6Qr8gtav3VQ6qu6+y/g0XrvO7N8MweIXp8VjghAy4hPK2vHpxXa4ajxGgOG6iC4p1cVq
	 ocywAlTTdBVTVxvVLF2/brwsLzwrE9bz1D33lRe47a0c74nEPHSHEgsLRvd7le84fHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536659;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GsEW3ibcHuSPVvsQ2PJhr3V3f16EZKkDSKFin17Vvug=;
	b=Vc36t0ponrtxJ6tCXDY2hWmx/UKM5nGXfd60Ud52tJV5FjrjlAl67mDPaQdozEH1CssX
	 Nkoeo6BYHNWKoGhw8Ujclxni5+PztV+PR5s4OI2LL2HWoaXE8DTwFwfrtRGtmoRl7rHx7
	 XRnOYbEqay8csJuOzfNF6KtkuYCH77jRd+gwzwcSTMMPoc/lyCikrR2cSwzmA1bmAwM0K
	 FvAV0bXUMllCMywsmIh2TDZ77g/F5yDFij6hkBVEaX+BUDzCkfvTUS+tyrVNKc72fcuiD
	 pRfxACQcUmWUsZgt4yKFHIua4vv5zDYfUnLKa8iaM0WVxnQn8ksGogtV67wfD0V+1bQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E98F91F00A10;
	Sun,  6 Dec 2026 05:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536659;
	bh=GsEW3ibcHuSPVvsQ2PJhr3V3f16EZKkDSKFin17Vvug=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PR8MQ66PVm7THou30xSX8+S9x3eVW3pOb+GQFvb0e1vBdWhtAR8uzb2DCoWGIzUPg
	 xMwKTEe5oBfuc5XJtCqDSHMBSQd6lKURBzigk7U69hBO4VlFKAaNgNrMNveqiUGnmG
	 BJAikn/6akm7O/FTC5V/NDBKEdib+uFqXIw4Ucv0G3qK3l/jrCYi4rjChMgNGLb1Mz
	 Ucp8DFf3vqA2vFS1jnfKLeaTvVXiqwCtMbLCBG1axFZfEyDoZGl2WaQeRxM5jWwxwO
	 sn3ATSMY2qFRSy8UMU6AV5TAqAvKiyJAqF7Rn/4PGfEeBYdNgRIGeYxE5ur7ijVahQ
	 hyWCgV23lI/ZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70BAB50619;
	Sun,  6 Dec 2026 05:57:38 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:38 +0000
Subject: [PATCH v4 03/18] media: verisilicon: Complete the request when the
 VPU can't resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-hantro-robust-v4-3-b99d33a5ec6d@gmail.com>
References: <20261206-hantro-robust-v4-0-b99d33a5ec6d@gmail.com>
In-Reply-To: <20261206-hantro-robust-v4-0-b99d33a5ec6d@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Nicolas Frattaroli <frattaroli.nicolas@gmail.com>, 
 Andrzej Pietrasiewicz <andrzej.p@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-media@vger.kernel.org, iommu@lists.linux.dev, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sergei Khomenkov <shomenkow@gmail.com>, 
 Tharit Tangkijwanichakul <tharitt97@gmail.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=1356;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=RXpUGYCb74tFccwbm+tGoG+u+Xxx/phv2/1MGWCVEiM=;
 b=gbk97s5alQdqg9cF/UZari4t9rZLRhWFZoJfqAooY88+ozV9HUO9rz4gYWdufLkVVmPk8VBwW
 MWFU+GOf4E+BqQtWo5iDuk4KhuOZ2m5GqAsiZ/MJkHGb0mn/fZ1Rj55
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

If pm_runtime_resume_and_get() fails, device_run() returns the buffers
without completing the controls of the request, and the request stays
queued forever. Complete them on that path.

Fixes: 7d47b45dc590 ("media: rockchip/vpu: Support the Request API")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index da9813c60cf7..fa867168b947 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -203,16 +203,20 @@ static void device_run(void *priv)
 	dst = hantro_get_dst_buf(ctx);
 
 	ret = pm_runtime_resume_and_get(vpu->dev);
-	if (ret < 0) {
-		hantro_job_finish_no_pm(ctx, VB2_BUF_STATE_ERROR);
-		return;
-	}
+	if (ret < 0)
+		goto err_cancel_job;
 
 	v4l2_m2m_buf_copy_metadata(src, dst);
 
 	ret = ctx->codec_ops->run(ctx);
 	if (ret)
 		hantro_job_finish(ctx, VB2_BUF_STATE_ERROR);
+
+	return;
+
+err_cancel_job:
+	v4l2_ctrl_request_complete(src->vb2_buf.req_obj.req, &ctx->ctrl_handler);
+	hantro_job_finish_no_pm(ctx, VB2_BUF_STATE_ERROR);
 }
 
 static const struct v4l2_m2m_ops vpu_m2m_ops = {

-- 
2.55.0



