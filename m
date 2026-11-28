Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F73606A324
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 17:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A8VSG1f/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgFDPkLN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d8XxXH3FhCbbzy8plj8wG/xWGfVNQxE3P+idx9y1B/I=; b=A8VSG1f/lFnc3DTfXuGzdH/R4A
	8Dh5nu7/CbV0GRkPy7EXs3H3ue0dLN8rjQHk/089TIsyNA4yqrQyIaMESto7RJgiym6BbETq3yqFA
	xOrjZP2DZeNDUIvfaUC66lWa1X7faRk+1woQSz57x9ZWJ2YUtt7UkKaZVDG8+Slgbs4nQ/WVjY8N7
	v5V4h1N/RpWF2UC9II8cxfSXjYibgy5aZPg9lVV6OnBpx/XdFbeMk8PnIpC9NFklRbpQ0bZYhxt0P
	GgnjmrHRp3EM/Nk3E5lqDIrAjCHkfrt5pSznA15tifvR95OGBTCnJ8QFyELDnvg39wvrMJ6yBThIJ
	kO/ObG5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXMLF-000000013A9-3vEu;
	Sat, 28 Nov 2026 17:36:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXMLE-0000000139t-0jkX
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 17:36:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B90A0440B5;
	Sat, 28 Nov 2026 17:36:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795887363;
	b=U4ZtNH2jCYmKyFM4h2DeAVykIYYKv1gupR7yr4TKZ8vrMatSA+PiZGQKB20wL3+K6MYx
	 CE+GKBN6pufF/f5HxbNrRN7umn9a06Tx9wyC3rlvLcaBqCm1q1P3FLfXOAF18Rb4qpS3p
	 nsgaUb1OdHThxzhWGnpsb7Yei4LMZLwI++1UvnsziMJYQgCCBtIqn4Dsw9taMJxtLspgB
	 ryOLZrDOHPsvjPfV9h5E12s+ZhwJaFc5r6vsmTEkajrYPz5Afo3VZPhDaCrcCk27AZZnn
	 nWOmue3Q6Y33Z0aUQii9+g9LE+9ifhrBQvmFK8gcgnxh6Q8flaN5XrrN0OT4+eLKArg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795887363;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d8XxXH3FhCbbzy8plj8wG/xWGfVNQxE3P+idx9y1B/I=;
	b=g74FMz0UgLB1ATVd8EkTWAPIrefOalkXjM/+5xsPwWiOtBP9IYwWkZTJjnPAlN5VecFW
	 KS2i+HZKwHFDuVRT3FeaBE836GxG3DzcaMQjyIUPGmcnJYKM9NVJPJtD/hE4lvkBmccDn
	 F1z5fAzSIQnsYQ+aiakz1sjP+HMP4G18cXhDmxj2yapFyayDONvjLJA0ES8J1crVBgm0X
	 wfsRRqvGrahIoQ/JKVwCzQKjnXL6yHGstEb0gmtaV7DCfITKbX/6H2FHqBpkUPu0VUyOg
	 qNJhLpynvG3unHl29IyQCBJwx6ZJIfYvSWTgDBrwbYpXLmIzYDy+S4aPLqOj8XUw3pQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 221781F00925;
	Sat, 28 Nov 2026 17:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795887363;
	bh=d8XxXH3FhCbbzy8plj8wG/xWGfVNQxE3P+idx9y1B/I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EgFDPkLNkdIvOEyhlbOvobkAaY7R//heYBAukt5geRWBaerxWo64n7zCqM7SrjWei
	 Q7t2GwikBGoz1/a8aVxiK000qzTf5GMO4IiJKfAJYPsLazdpfz+Wb95XuiDM7l/w3N
	 jTG0zX8mbREd67M2bvonJcVMO3ZCk2y1lukY1ua9+5BC9Bv1yMQMTFnQXucyTf0PO4
	 5o4Ygs9/iIi70ZViKJWXlR32OzBjivs25ee0cD0AOyMfVA56Ft2KESeCfxRprdHxrS
	 GYWq4tY/VwzMIoTaaWbNgeLQmizBZG8XScOcLGsMlRKP5KPO0euwOmR1+xPQqsRq/8
	 VEpypPBdTb2AQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A89934E183;
	Sat, 28 Nov 2026 17:35:52 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 17:35:53 +0000
Subject: [PATCH v2 2/2] media: cedrus: report only the picture as capture
 payload
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261128-b4-cedrus-generic-fixes-v2-2-af8472be660b@gmail.com>
References: <20261128-b4-cedrus-generic-fixes-v2-0-af8472be660b@gmail.com>
In-Reply-To: <20261128-b4-cedrus-generic-fixes-v2-0-af8472be660b@gmail.com>
To: Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795887352; l=1509;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=FP6Lm3fHTfm6zAAHrW3o7Y6Gw9UVBp+bRwgni+SH+6A=;
 b=hopLpEAIwrBwxe2SeBvid6cQFivWi2rGxLd/TsBXBzdyUctPiAdC7cDaAL//p7juLiEsakXNM
 I0PsnauJlxbAzEpsZebUZlOdwA+Y0+T8BZILxmwqodxstcD1dPLusgd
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

For 10-bit H.265 the driver appends the low 2 bits of every sample to
the capture buffer and counts them in sizeimage (extra_cap_size).
buf_prepare reports the whole sizeimage as bytesused, so userspace that
copies the payload gets the private plane as part of the picture.

Report only the picture; sizeimage stays the allocation size.

Fixes: 65429ba82572 ("media: cedrus: h265: Support decoding 10-bit frames")
Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_video.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_video.c b/drivers/staging/media/sunxi/cedrus/cedrus_video.c
index 9b2d24e77fdb..b7e0cbe548e6 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_video.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_video.c
@@ -511,8 +511,15 @@ static int cedrus_buf_prepare(struct vb2_buffer *vb)
 	 * (for OUTPUT buffers, if userspace passes 0 bytesused, v4l2-core sets
 	 * it to buffer length).
 	 */
-	if (V4L2_TYPE_IS_CAPTURE(vq->type))
-		vb2_set_plane_payload(vb, 0, pix_fmt->sizeimage);
+	if (V4L2_TYPE_IS_CAPTURE(vq->type)) {
+		unsigned int payload = pix_fmt->sizeimage;
+
+		if (ctx->current_codec->extra_cap_size)
+			payload -= ctx->current_codec->extra_cap_size(ctx,
+								     pix_fmt);
+
+		vb2_set_plane_payload(vb, 0, payload);
+	}
 
 	return 0;
 }

-- 
2.55.0



