Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA854606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 06:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zg3AxDjm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fp7jrr/d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RVYJCRBD6N8vQ2Gu0gRcE3m6QdNMGuT2fWtuZiOddm8=; b=Zg3AxDjmgHxnAx48omC4J4kRbt
	s4FCvHSG1dMx46SgEl7aqAQUo2/fcn6ldtZrxFDHU976Hv5UfWeNkxZCe6AdiikrwJX/7ccYFSoRT
	AQoNYAzrCxyL7FuYfzdin1iiRwGun7xuU6MWVcJsyS89cEa1Uywr89I5DiERsdVseWzN/FLs3yXn+
	QcdzmOtIQHYm0A/1KKL2wGUjUQ+V4v+Dom3u5FhHSz6V0bK7KXXoYFCbj6adUO9Gtnk83gZN95EUd
	B9xKV4F1QuI7zM143/fs3/iQ2vhvmHiJslHDiqsv58OZ2la6PU4cbHJMUWqBnMsTGkyf8g4Hn84r6
	3k1Ndacg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5Fo-00000003Gp0-18P8;
	Sun, 06 Dec 2026 05:57:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5Fk-00000003GlD-1nQs;
	Sun, 06 Dec 2026 05:57:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E7328452A8;
	Sun,  6 Dec 2026 05:57:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536659;
	b=U1z1dwj5ntTluI7xJqDrpIP+CMkGfQ+xNYeP63UGx5IfWaaWlZYJwFNvfUtD/6dJZAql
	 Fu/8qIx0W8xfiEENW1SgD64NvYDDbMexUh20VrlET/lSVXGHmEOgc/m/URD4y5O+ssS66
	 mMmhAfeMiMOeNhuKek8XAPG7VFjsC1nV1uCu3R5ynol8LHPqYICIaDBiG0E1lxbo9/eqB
	 kvvD9EpiwwwzlruZSrRB+20TbnvWO3mvv56rKkFrt940y8Dd/baaEpxa9kZaY72F2LwLZ
	 tjVfw7T4qzOKZWMp0A1oOQm/AmFLLVdoPToRWP8r9GLHSIvuXaK5kDnh3BoMFShcuzw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536659;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RVYJCRBD6N8vQ2Gu0gRcE3m6QdNMGuT2fWtuZiOddm8=;
	b=UXVwl/yoyUQ6XhC28YO4wLuCF500gNtzpLQQpxq0L8M4bGffZ93FzkB8vkVShYk3+Fxj
	 pO+XP5wE6mqjn9G/uk+xQYnIu8cc+vH7rh4TBsy9lJJi6ychNfLv/GpNIqdqMhiU9uWqM
	 otWcIE/fLWioiZKeFnIspdwh252sQKfHxzC6wdszNPwdwVE0BcOCJEASOMxz/46Hbdrk7
	 uXYMGz1UK//l0Gy7XVUy+4u0KjBFIqCKSGjGkv+rNnyYqLeSYW8b4jM4EiT4dbOqPdaIC
	 vPC4VTdDZWYBDGL5hxfbBTIBGydphIZtxrgFycN/GYfzvOWXoeXXyEz7Al4027Q0mDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1F58B1F00A11;
	Sun,  6 Dec 2026 05:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536659;
	bh=RVYJCRBD6N8vQ2Gu0gRcE3m6QdNMGuT2fWtuZiOddm8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fp7jrr/dEsCVtFlSdfGnkQS6JPXpq1xHR/77v2vREIWvZVbcARg0zCcQDoBALbYrN
	 g+XLefrqBAbcvH3rcgLgZK62VFnQ9lvR+ln7K4z84PkvTHLFOmm+8sXTFcEPSZB813
	 f6C7nUFCR9X8Q/prgRQv9ngwIvTEjICrGAG8Psgx9lCEzTNUss0PiGn06CyKe3rRBG
	 mgHroVg5pTJ/MneTpCMg6MItHED5bqWU0I+B3pflt90dGi/102YlapyqmMGqGg8p5S
	 wX7B2WpwcE/4dgYMKKfI/GwUneGuh3CawSn9wkTM6Amfcd2w3JI74MCBrhiq7yB2md
	 S07kAMBIdv6fw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9B0F45061D;
	Sun,  6 Dec 2026 05:57:38 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:39 +0000
Subject: [PATCH v4 04/18] media: verisilicon: Copy the buffer metadata
 before a job can fail
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-hantro-robust-v4-4-b99d33a5ec6d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=1246;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=OB5Gtw+zjNXr0FzxiBH7YDVEnqCby3NQ2otGfQ7xI5Q=;
 b=KUxsrufjgIjI8lO+3cC+m1FYUsUD/ntPZLKeEt3QagzsiNlvs7ogLvZ2Jpx+frs7G+E6JjYKH
 CTlAgj03i4WBysXk2H+loBhYnO4Yoi/30Pwf9EuOd9mA3KBaLa69cNS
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

device_run() copies the OUTPUT buffer metadata to the CAPTURE buffer
only after pm_runtime_resume_and_get(). If that fails, the CAPTURE
buffer is returned with the error flag and a stale timestamp, so
userspace that matches buffers by timestamp drops the wrong frame.

Copy the metadata first.

Fixes: 6c2eb77bf566 ("media: hantro: Move copy_metadata() before doing a decode operation")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index fa867168b947..40ff60dd098a 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -202,12 +202,12 @@ static void device_run(void *priv)
 	src = hantro_get_src_buf(ctx);
 	dst = hantro_get_dst_buf(ctx);
 
+	v4l2_m2m_buf_copy_metadata(src, dst);
+
 	ret = pm_runtime_resume_and_get(vpu->dev);
 	if (ret < 0)
 		goto err_cancel_job;
 
-	v4l2_m2m_buf_copy_metadata(src, dst);
-
 	ret = ctx->codec_ops->run(ctx);
 	if (ret)
 		hantro_job_finish(ctx, VB2_BUF_STATE_ERROR);

-- 
2.55.0



