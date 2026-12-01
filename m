Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E116606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kkMc/vee;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxGbaI6d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oL0VVeUAMS/cAYw5aae+AnVEUFV+4AZfMFXvaIb7Mos=; b=kkMc/veew27i65JDRPX2h/vMvM
	hmwZduPOOYQ1dY36MjTifbj+a5ZIqATUgjR75en2LM0+aucbvRIS7sv+mZeij79TlfYq1b4UuPEeq
	bsGzvpoEZrzD//gs+twBrt1so+It8Fv6X0UAFXGJFRh+EkC9zb8wgZ/d/JKwwU8vLweLHUcL5SfIP
	NE8lDJgE5atpTU4gHlQnMbcB6jr6XLPVs/42jv9SVSHmfQ91qsFAaJpm1tiAQmejCqoXERKlM5Y9u
	PA6nOq2xTxA9B1psI9jY+WBfm/7ABVCs/7PghFbzXLpcwyzyPPIXhYwPg6PlrDxO34bd1At+0cjCH
	obWJcdGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLdX-00000007Ucb-45fJ;
	Tue, 01 Dec 2026 11:03:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLdW-00000007Uaw-3dDj;
	Tue, 01 Dec 2026 11:03:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1FDDB62479;
	Tue,  1 Dec 2026 11:03:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796122981;
	b=LptWGa28yIVa0diiQjLJPsoKtdnZCaOiRC+JUZraC4cL5ifN0ZIh6lI8TuTW9UIWqe/a
	 EUyNTotbva3kMB+GYMsVNPhA/Ah9ZSMcPGse8Oxjazr7E1U7FtYXSUxKv54z4OH6WLM9a
	 C+YwuEm38nDirot8fnha5i/jCYZ1REsrOnI5qaLd7Q4eQqbdKyCWAgqGMtudm1ax9kvPe
	 l7uZ0KFoCPZEe9Cd+0tXRojTU1X2VN9a+YC93jKAWFFjMECT91RI3qmbE0LUaOcSm1rOi
	 e1OKyrrEB/Ya5WOnxXNDUTdB8k4rUrlmxQfAvpcwDxfDq8cweNAAJgmcRrp33SB1sYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796122981;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oL0VVeUAMS/cAYw5aae+AnVEUFV+4AZfMFXvaIb7Mos=;
	b=M1qSzwH4cz0IBpkX4Tc2+EmNSiE1+FU8x3wP8qph5PZY5lu/UcZKRoQpaVZTL7rsDgHt
	 c9Suw5SFKoXoit16rvXO8ZknsymPuDoh2VDABsktn5VyuinLoDbcUXmKzJ/ktfyW+Y5Qd
	 hLKyisFfY3JFHA+8d+dx6WDzI0K1UVeqz9qaOec7a3wcET+AEKrJHy0WAUEHeyATmvAtg
	 /ChNKQa1BnoVRfS5ezuG6qrOyj/JRhhIPEJw9z20Y1Lyp1p6NkDIEYTlv4HskRzMCvL46
	 0s1Nx7MWn0xieiqlCUdEuvcc3zQvQ9wyIfEmuU5jaCMt6PLgOm3L4w+NPlOSVmE64ZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF2391F00897;
	Tue,  1 Dec 2026 11:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122981;
	bh=oL0VVeUAMS/cAYw5aae+AnVEUFV+4AZfMFXvaIb7Mos=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VxGbaI6dysmQeCkX827QDSLPhoG2c83IS4BY5oHL1G+F8XJB+nOLwl1aOcIKH3nIs
	 y8AvbCoq2mH9mJaZsyjbetvthKesvr4x6z220GtL1hD0g0RBMJTLeBBz/xh5cXPB3I
	 eJ632ggmme045F/lc4ZRhsUForkNMwNc2JrXt9MrGoVgOS1BW59yqtRXKjk5RnCRvh
	 +tS+fDUsR/caRghVdIPfa0GpAxOv8XBjEAV/0zOcY4n68ra8TUVryz3EANy2xUQbF9
	 89Ssj3emIKieTIgQ7trMo25Uc50kI/ybh4z4vMwfKWgGNm9UhBzWdqDblcFCZCdN4U
	 JmTSMNmy16nlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 769AF4ED3B;
	Tue,  1 Dec 2026 11:03:00 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 11:02:59 +0000
Subject: [PATCH v2 1/2] media: rkvdec: vdpu381: Compress the co-located
 motion vectors of H.264
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-rkvdec-colmv-v2-1-8ba3e18eab46@gmail.com>
References: <20261201-rkvdec-colmv-v2-0-8ba3e18eab46@gmail.com>
In-Reply-To: <20261201-rkvdec-colmv-v2-0-8ba3e18eab46@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796122980; l=2917;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=xUcDexkDvXpP9NvQ7Yeaxf7cUJh7BnBc4mUP/T8FmOw=;
 b=HrrWiJNMgiZEVuv40t6tdVgnXESAgrshJK4XbPHzx42nyz/kSEEADci/xU0TuPdEuNIA/VEC0
 uKzLMfD3wwrAYTEbWhMElNsRbf/7Vlxxn9DYbWs52A5vw8ZThcS/r2d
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

The VDPU381 can store the co-located motion vectors compressed (reg012
colmv_compress_en). Enable it for frame-only H.264 streams, as the
vendor code (MPP, hal_h264d_vdpu34x.c) does. On RK3588 a 4K stream
decodes at 68.4 instead of 65.4 fps and a 1080p one at 234 instead of
214 fps, with identical frames.

Compressed, a 64x16 segment takes up to 1 KiB plus a header byte, twice
the 128 bytes per macroblock reserved today. Reserve that, as the vendor
code does: 8.3 MB instead of 4.1 MB per 4K CAPTURE buffer, also for
HEVC.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-h264.c |  2 ++
 drivers/media/platform/rockchip/rkvdec/rkvdec.c              | 12 +++++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-h264.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-h264.c
index b961fddc8583..afc7f5b49b1d 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-h264.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-h264.c
@@ -242,6 +242,8 @@ static void config_registers(struct rkvdec_ctx *ctx,
 	 * with some frames, it will try to use the address set in the register.
 	 */
 	regs->common.reg012_secondary_en.scanlist_addr_valid_en = 1;
+	regs->common.reg012_secondary_en.colmv_compress_en =
+		!!(run->sps->flags & V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY);
 
 	/* Set IDR flag */
 	regs->common.reg013_en_mode_set.cur_pic_is_idr =
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 6cd7445b18c4..6bbb6c065e8b 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -20,6 +20,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/pm_runtime.h>
+#include <linux/sizes.h>
 #include <linux/slab.h>
 #include <linux/videodev2.h>
 #include <linux/workqueue.h>
@@ -93,6 +94,15 @@ static u32 rkvdec_colmv_size(u16 width, u16 height)
 	return 128 * DIV_ROUND_UP(width, 16) * DIV_ROUND_UP(height, 16);
 }
 
+/* Compressed H.264 worst case: a header byte and 1 KiB per 64x16 segment */
+static u32 vdpu381_colmv_size(u16 width, u16 height)
+{
+	u32 seg_w = DIV_ROUND_UP(width, 64);
+	u32 seg_h = DIV_ROUND_UP(height, 16);
+
+	return ALIGN(ALIGN(seg_w, 16) * seg_h + seg_w * seg_h * SZ_1K, 128);
+}
+
 static u32 vdpu383_colmv_size(u16 width, u16 height)
 {
 	return ALIGN(width, 64) * ALIGN(height, 16);
@@ -1719,7 +1729,7 @@ static const struct rcb_size_info vdpu381_rcb_sizes[] = {
 
 static const struct rkvdec_variant_ops vdpu381_variant_ops = {
 	.irq_handler = vdpu381_irq_handler,
-	.colmv_size = rkvdec_colmv_size,
+	.colmv_size = vdpu381_colmv_size,
 	.flatten_matrices = transpose_and_flatten_matrices,
 };
 

-- 
2.55.0



