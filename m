Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D82606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dSvh9/1v;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekFIkff8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ky4j0NeT2QKgV23Z4WfBCfP44Ms8zBRAUXp09hZDcPw=; b=dSvh9/1vnGYfMXa51dYhyrQ2/f
	LNQ0bmFQ9xsw4093Tmyy/GyMqSk9P3URKbSEbRqf1ueeuwoxgPCWr1eoCEY4oeVYwv9TC0i4BDzP5
	li0aG7KEhAZ+FDcsjdMts8J193fnufeEQFGgTiQKeLPevyXxLLy/oTE/AxCKsgMMGhoB9KmltFzJo
	PaGDPjbVOqGrQMUYHlza7c7uGjgvLRR8bU+UA4/n1XkkAL84VjUokPU5Hw7xA+sfr8RrmTiFNaeFu
	SfekNrCV8I65/0UmUsKyWH5RG90OJqJUApYNdpkULd9s/mfUnIRaHVQoJ75jEP3eX76dM+rRaB4GU
	B7VpB5iA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPlB-00000008XXK-3yw9;
	Tue, 01 Dec 2026 15:27:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPl6-00000008XTu-1E6C
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:27:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 112554015F;
	Tue,  1 Dec 2026 15:27:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796138827;
	b=D9rnvUucUZviN3q38sLCrXoWMWQZrI230zbB1TKIVui0cuXzqmD3p4vLx/NP/hTha27O
	 pXloMBe9iSPcPGacTDBWSE+eUC2pDxXSX8bteK5dz+LzQwhtoC2PeKOFaOrAFRG5YBHAm
	 85maHsZwh8++douNoFbjocSFMUfN/c56SXTYfxltsqtGOJgREIPWzOb0pqjxXujrT2E4L
	 Kv2ZDCZKqAZXvDm+TGuYr6WuPwxqJVnMDDTGUp8aMHPsRX54nn6TxKVbFMW6cBlqLvpMw
	 XpHYxpXidX6IJSzaMOZ1m0ba1YF/YL1nz/wiot6ezNdylPHKBmnAi1zeyGHVMNL5XhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138827;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ky4j0NeT2QKgV23Z4WfBCfP44Ms8zBRAUXp09hZDcPw=;
	b=P0Fz2BfQf7szoK5/KenWNNTxQRg9+28m7SxjBG2fL3TeoRnztKNjVlyq48paSubbwgIZ
	 ToZt66NgfSOJPYpynwiVlVU9E5VfaiDNMHaRZVzG9fHq+xBjteBAYO0o0OqecU1WEu12T
	 NvhaM8lL9CeyVb0V5+ICyLH78I+WFek1YW90crhht4T8qm5OdDObOg7bZihAGMM1BsIaX
	 So8tz5b9YAFU3hUwfuQuc65G441W/R/MRQRtDPv9OqI2LsOpFCrJHZg1SV73EskZxt0Se
	 J3AaHEWwv1MQlRZWwYprhhwe8StM0WTKumawAATEOC+Ob0nb4uau5jWprfbB973qxKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79F931F0089B;
	Tue,  1 Dec 2026 15:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138827;
	bh=ky4j0NeT2QKgV23Z4WfBCfP44Ms8zBRAUXp09hZDcPw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ekFIkff87R5zMelo5vYgTtYPrpmQOlrxEtpcucXPgjr9tisgr0dKU4/rzabf+gZpg
	 8Euwh9XVW6Hh+RASFct9CEn7FdsOseXs8vp98c2AbAxBVieXrx0XpUcOu0/chPGe6T
	 UguV4ywQE+zlmhgABAkxmvfzeXfWEbqcES8gqsHj1v7orGAdKc210YT74FD2MaGn4r
	 N7OKi4Z8CB2s+w0IOGbthYnqIeZhO4OMGDrHzHzAxJzrA3swDhc88bhHm9s+P6f6pn
	 4uHe6zAyo/WhFIMVcLVJHiglvrER1Fhkv6FcLS9wwdy7BNiBN31Rk+wNtDPs5Q5vKJ
	 rqHTlH3KE3b2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F0DE04EE66;
	Tue,  1 Dec 2026 15:26:57 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 15:27:00 +0000
Subject: [PATCH 4/5] media: staging: cedrus: h265: fail the job when the
 bit reader times out
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-b4-cedrus-bitreader-v1-4-678ded51faf1@gmail.com>
References: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
In-Reply-To: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
To: Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796138816; l=3882;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=4MDbdzEEv6maD3l3XBWBVCpbzc0WAaojv6piD6XP+Kw=;
 b=KuRAcIjiTq3VWapSj31kNmz8uHwWNCG18kU1Q/31pFI1qEXe5GrJklRad/oxsYzxoxx4ma0Jw
 oSsyn4t8HatDF9bVe6PqmULBK0VLv77h8PZz3lF4KVnaTd0u+hlrVqc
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

From Dmitry Osipenko's v1 [1], as Jernej asked [2].

cedrus_h265_skip_bits() logs a timeout and goes on, and
cedrus_h265_show_bits() ignores it, so the slice is set up from a wrong
position. Return -ETIMEDOUT from both and fail the job.

Fixes: 91db7a3fc7fe ("media: cedrus: Fix endless loop in cedrus_h265_skip_bits()")
Fixes: e9120e76a6f7 ("media: cedrus: hevc: Fix offset adjustments")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20220914150105.209484-1-dmitry.osipenko@collabora.com/ [1]
Link: https://lore.kernel.org/all/1733932.VLH7GnMWUR@kista/ [2]
Suggested-by: Jernej Skrabec <jernej.skrabec@gmail.com>
Co-developed-by: Dmitry Osipenko <dmitry.osipenko@collabora.com>
Signed-off-by: Dmitry Osipenko <dmitry.osipenko@collabora.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_h265.c | 37 ++++++++++++++++++------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
index 44539936b550..a00d7bc705c3 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
@@ -237,7 +237,7 @@ static void cedrus_h265_pred_weight_write(struct cedrus_dev *dev,
 	}
 }
 
-static void cedrus_h265_skip_bits(struct cedrus_dev *dev, int num)
+static int cedrus_h265_skip_bits(struct cedrus_dev *dev, int num)
 {
 	int count = 0;
 
@@ -248,23 +248,32 @@ static void cedrus_h265_skip_bits(struct cedrus_dev *dev, int num)
 			     VE_DEC_H265_TRIGGER_FLUSH_BITS |
 			     VE_DEC_H265_TRIGGER_TYPE_N_BITS(tmp));
 
-		if (cedrus_wait_for(dev, VE_DEC_H265_STATUS, VE_DEC_H265_STATUS_VLD_BUSY))
+		if (cedrus_wait_for(dev, VE_DEC_H265_STATUS, VE_DEC_H265_STATUS_VLD_BUSY)) {
 			dev_err_ratelimited(dev->dev, "timed out waiting to skip bits\n");
+			return -ETIMEDOUT;
+		}
 
 		count += tmp;
 	}
+
+	return 0;
 }
 
-static u32 cedrus_h265_show_bits(struct cedrus_dev *dev, int num)
+static int cedrus_h265_show_bits(struct cedrus_dev *dev, int num, u32 *val)
 {
 	cedrus_write(dev, VE_DEC_H265_TRIGGER,
 		     VE_DEC_H265_TRIGGER_SHOW_BITS |
 		     VE_DEC_H265_TRIGGER_TYPE_N_BITS(num));
 
-	cedrus_wait_for(dev, VE_DEC_H265_STATUS,
-			VE_DEC_H265_STATUS_VLD_BUSY);
+	if (cedrus_wait_for(dev, VE_DEC_H265_STATUS,
+			    VE_DEC_H265_STATUS_VLD_BUSY)) {
+		dev_err_ratelimited(dev->dev, "timed out waiting to show bits\n");
+		return -ETIMEDOUT;
+	}
 
-	return cedrus_read(dev, VE_DEC_H265_BITS_READ);
+	*val = cedrus_read(dev, VE_DEC_H265_BITS_READ);
+
+	return 0;
 }
 
 static void cedrus_h265_write_scaling_list(struct cedrus_ctx *ctx,
@@ -433,8 +442,10 @@ static int cedrus_h265_setup(struct cedrus_ctx *ctx, struct cedrus_run *run)
 	u32 pic_order_cnt[2];
 	size_t slice_bytes;
 	u8 padding;
+	u32 bits;
 	int count;
 	u32 reg;
+	int ret;
 
 	sps = run->h265.sps;
 	pps = run->h265.pps;
@@ -546,9 +557,15 @@ static int cedrus_h265_setup(struct cedrus_ctx *ctx, struct cedrus_run *run)
 	if (slice_params->data_byte_offset == 0)
 		return -EOPNOTSUPP;
 
-	cedrus_h265_skip_bits(dev, (slice_params->data_byte_offset - 1) * 8);
+	ret = cedrus_h265_skip_bits(dev, (slice_params->data_byte_offset - 1) * 8);
+	if (ret)
+		return ret;
+
+	ret = cedrus_h265_show_bits(dev, 8, &bits);
+	if (ret)
+		return ret;
 
-	padding = cedrus_h265_show_bits(dev, 8);
+	padding = bits;
 
 	/* at least one bit must be set in that byte */
 	if (padding == 0)
@@ -561,7 +578,9 @@ static int cedrus_h265_setup(struct cedrus_ctx *ctx, struct cedrus_run *run)
 	/* Include the one bit. */
 	count++;
 
-	cedrus_h265_skip_bits(dev, 8 - count);
+	ret = cedrus_h265_skip_bits(dev, 8 - count);
+	if (ret)
+		return ret;
 
 	/* Bitstream parameters. */
 

-- 
2.55.0



