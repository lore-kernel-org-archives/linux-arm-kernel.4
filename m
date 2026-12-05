Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF75606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 22:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DDFQeiDv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBoeu6cR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4CHf87nQ71TkIxcZ3LKiJSNJpUquVZN3KfD0XiZ0VRo=; b=DDFQeiDvuSc+YbvvO6+dT1SZ4k
	I0rwKchWtVx9AZ8SK9Nie647j7/0EikkBJWZTras3ZIcals7okcbTJ6BQsQKaKEGphKfiwd6h8TWc
	mZxWXfQnGS/C3J7JaxbFpqyrmEmskATpB+CGLXqY/Jde7hAfd4xtOR6XR0QJVNEzx5YOU0BCK2Vru
	Xx25WcBrG3U7Esu3asGUPQrvKKPlYIVM1Fc4zM7bgnZ8VUn0YcJuiBwpvB99ntnXkSrg6TTHbY9PB
	Fw4F3VKQotBxh1WQJmyPfhVjMGJAHsT7CpAgExxznppjrJ0zBJuTQXeOEjRG0XCP8IjnLsK54wSbI
	2VQ+RIGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZycI-00000002xzA-41Zu;
	Sat, 05 Dec 2026 22:52:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZycH-00000002xyu-0YbQ;
	Sat, 05 Dec 2026 22:52:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 87673413E8;
	Sat,  5 Dec 2026 22:52:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796511148;
	b=n7OyhcWs7+g5O9I2w1/pzu8ecGsNnfjURLtbBSroKd4A88F+Qy8ObXJCWDDHEDn+XHtr
	 vEijpcpxSJegBy6H4pedbMwPWxm1O+vbG3zto8BPcT2dHvv7drSGCHCOQg8zD9qL7qAg8
	 /euDOhOMIFBFidz9aN9WzaUgsExM3kri80I3E+/QI7D2DIZC6lXwvU0nQIj7piQOx7ceg
	 lXFXm3aWU5WsJyH3eSeecFHt0YWWriqeRbypts+X1+FYm9J7bv7bgayNb2WR4sAKitHkb
	 Y6Al6UmdM3CA833XflgIf+3a4bUs3skv9iu3Dau8EmAdg2dG8TV1AoOk83IpID6YoPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796511148;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4CHf87nQ71TkIxcZ3LKiJSNJpUquVZN3KfD0XiZ0VRo=;
	b=yocyBSwHHiBTZQq4WEZyiuXQfVZV1HC25Rc8tnIlaTZcpru4LD3kV2zNlgVChu0OR8Lc
	 p4QxIvk+kOUZS5llbKStzy0hO1x/p/mtMMgfUnX7CGIMuKWQt9Yq4R97fG8NSPJvrEQdN
	 IIPcN6xx8hdmaozUvmB5WUtycBJDBSxi+yz9cVQ1NU4POueWO5qQVGdtrkmsJE5Vz2nkv
	 O36oLMx/wX64ffMQXRtwptZVvWmu1aB831Dj0R15KyLmcVEKHP6Ir0elEkcWskT1i+MhB
	 bwo0CEXSe0d6x9iGj8FDEYqjaYkn9s8DR1DNbDFy1066LoQYAKpkntXO3I76ZdjjOMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65F371F00936;
	Sat,  5 Dec 2026 22:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796511148;
	bh=4CHf87nQ71TkIxcZ3LKiJSNJpUquVZN3KfD0XiZ0VRo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nBoeu6cR6Yh3l2NHk4KyNS0Byvz/pYfIod4/LM8aVL9TWzu3cVSPx37omK1Umc7R7
	 XltBaszfUTvfpWxqqlotID4oFC6qeiS1Ld14N97Qf03h85K9H4+qfRtyyANkTLTGHz
	 tWaa2qaBGBymC7E9ruZ7GXBxJG5TfqKl9PyBIVGK3Jk/sQPrg84Zl1Wrm1dTF0Y1HA
	 oTxQ81ojw3tLtnyvIHgFrQr5ZVX/NyYYMKbxV7+LX8BahvTNrTvB3Ivb1Cg2agY0oJ
	 rOG6io7WSz8R7xWO6CdIRiJ9vLYM1EoPM6d/fJ/KucX5HTa7exVBNb0Ep3HlXHVeJ/
	 brGOGtGWWoo2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BB3FF504E0;
	Sat,  5 Dec 2026 22:52:26 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 22:52:27 +0000
Subject: [PATCH] media: verisilicon: av1: Refuse frames 57 to 64 pixels
 high
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-b4-av1-min-height-v1-1-52f646349e56@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB3IDDbVXkVcaDo1UzCWREUQ7
 97YLt/i/wOSRJUEj+KAKJsmnUMGlQU434dRUJ/ZwIYtsbnhUGG/EU4a0IuOfkGurWUyzd3VBLn
 7RHnp/nu23d9pHd7ilmsE5/kFxczz+XUAAAA=
X-Change-ID: 20261205-b4-av1-min-height-286621097c81
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796511146; l=2288;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=psg2tgNymHgTbAgu9TslpA9gqOuSgsqBApHGYBcaLRI=;
 b=hJTiL6XJcwCGLrN6nFHEQwSK52fBnENnSxE0LyZKrum6OeHgqyZkIQCZsM1haf+sn48cy1QQI
 VbKWwHRsmIfCE/eb2s6zzOiEOArVa3vF2tsrAFT96jFXKx2IzjxEA8T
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

The RK3588 AV1 decoder does not finish a frame that is 8 blocks (57 to 64
pixels) high: 64 at widths 16 to 256, and 58, 60 and 62 at width 128,
with 64 and 128 pixel superblocks. Each frame ends in the decoder timeout
(status 0x00040100) after about 0.7 seconds and its buffer is returned
with the error flag. Rockchip's MPP computes the height-dependent
registers the same way and has no special case for these heights.

Fail these frames before starting the decoder.

Fixes: 727a400686a2 ("media: verisilicon: Add Rockchip AV1 decoder")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Tested on an Orange Pi 5 (RK3588S): AV1 frames 128 wide and 57 to 64 high
are refused without starting the decoder (before: 0.7 s timeout per frame
at heights 58, 60, 62 and 64); heights 49 to 56 and 65 to 80 decode
bit-exact with FFmpeg and GStreamer.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.
---
 drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
index f143df99cdb5..171b4088b49e 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
@@ -1375,6 +1375,7 @@ rockchip_vpu981_av1_dec_set_output_buffer(struct hantro_ctx *ctx)
 
 int rockchip_vpu981_av1_dec_run(struct hantro_ctx *ctx)
 {
+	struct hantro_av1_dec_ctrls *ctrls = &ctx->av1_dec.ctrls;
 	struct hantro_dev *vpu = ctx->dev;
 	struct vb2_v4l2_buffer *vb2_src;
 	int ret;
@@ -1385,6 +1386,12 @@ int rockchip_vpu981_av1_dec_run(struct hantro_ctx *ctx)
 	if (ret)
 		goto prepare_error;
 
+	/* The decoder times out on frames 8 blocks (57 to 64 pixels) high */
+	if (DIV_ROUND_UP(ctrls->frame->frame_height_minus_1 + 1, 8) == 8) {
+		ret = -EINVAL;
+		goto prepare_error;
+	}
+
 	vb2_src = hantro_get_src_buf(ctx);
 	if (!vb2_src) {
 		ret = -EINVAL;

---
base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
change-id: 20261205-b4-av1-min-height-286621097c81

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>



