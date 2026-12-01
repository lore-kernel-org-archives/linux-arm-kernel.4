Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE44606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OjDqtcjZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAsCqpxH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z7cV/lm8K6MEnxS/30T+coQRzqUFeuFxppbg4czM2us=; b=OjDqtcjZstcInF5TPxxQJytlNy
	YC0neok255wCJHfXnhkFuvXItx4Ox44nzD0sPDmJOve1RNpkXXMryU3a3LJsFeNxx/6x58kjkVOb7
	a+aKeOP55WKAekAnJyysWT80czLWzzl8sYuctwiaJqBLRsWeYGrc8KuQ/oEkpEbctw/fbIv5KWpMa
	zMFkLoLE9ctpgOuKaxduezEpd0VfHGJoaxfm7PyclpeQnuzBRFTShcdjeW5+Srcc5r1+qfXWoinMM
	ufey2YXyS9Pu/LAQPmmyxSXhfsEy1OYackHKuwRca39xBl/eaoNRmUf6xo1lNMS1OZHoK9Le65Gsf
	pd2/Gp0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPlB-00000008XWt-39Ca;
	Tue, 01 Dec 2026 15:27:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPl6-00000008XU2-2mRG
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:27:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 496354543C;
	Tue,  1 Dec 2026 15:27:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796138828;
	b=UdVybJarwll2CLtl3M8Fv6zqm8pATDSEM7NulBlj+2RnvSflmACCbGtkJZwfLo/tOjqb
	 UGktpMFlOyikSaJrQ3RUsbzevoINMdd1LWmZBeWAzCnRJelTacvx9F3pOheVYwCVD8HZ2
	 BGQXCEFtjojRPPNYRFlh8ftgDL9SaAUTzrhVXgXjEvKVjkpK5d7tVsSTFLizZg7dTBpqw
	 b6yjBu802ZuMYuxSxSo5P19zswhu0acyzcNytHeCL2d3M3gbjCBv6ULPdKgcCtbVi/57I
	 /qPdgCtJfdmUArFZOuF/eP8JgZ4yxTjaznwDd86XQjahwFH3JC7MFnHOSYRn2L3xGAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138828;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z7cV/lm8K6MEnxS/30T+coQRzqUFeuFxppbg4czM2us=;
	b=J8mUrvMauQO9FW74lKaTAzwswmQIl8hB8VnllQ2bTfgEslUyNYA4aZStZFfDcFVpKk10
	 vWbRmOulUnMznbR9RUjQjMCSVYkc0j1XalE7c56RiWMrCcDqOTO9jOaUlxRTgfIfDVdkJ
	 yTk0adqSmUcG2n6r+G/nzU1N0M+gk7IcvACAVnxV7hYAuOVXCejGdKH1EaHP2rD8SCiD2
	 CMrxB50YcppLZa5jS6JknIXcojjoD9nYlVYmNIb8UaKyUxNEZtwPa4GYrYL4cDG8yFaXu
	 cmhUg4cH8S3jjlEnoMBIoztHNezbUcZz04TGoZG9IDhbWe9TiZQaiATPWm8Qg0fa5Lw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 543381F0089A;
	Tue,  1 Dec 2026 15:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138828;
	bh=z7cV/lm8K6MEnxS/30T+coQRzqUFeuFxppbg4czM2us=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WAsCqpxH6g0C13LOkSpn+776QF2cZ8WKJD6shp4HQPmAa+8LTTF2zXvZ1B3ccy8Yd
	 i+L3u1DEKp9sOzTw2AbrG5QFKjJtH9AbjeNomSbIK0w3Y376kSptw42OChYcpCRgkQ
	 nBkWwj8j3TFRdvttQXuN5BCk9YQklitTypzf2o6PC+KTowT4Xny9yZttAhRhfC+nNb
	 y61oNPzE4X9i0miNP6H0BsPqJZAz1ICrkSFKLXcGMd8LIBJFRUPAgrz8MHQwfuHhjc
	 os72SMajKfH81Tp+1vOzMnM1YJygjHc/kqkSdNfKwSuLBNRwmNHvKdn7vxHSQM8aLu
	 CazURtTA0Mvww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CD1A24EE62;
	Tue,  1 Dec 2026 15:26:57 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 15:26:59 +0000
Subject: [PATCH 3/5] media: staging: cedrus: h265: reject a slice data
 offset past the slice
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-b4-cedrus-bitreader-v1-3-678ded51faf1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796138816; l=1085;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=zvYSqtBnq0K+ugx6KGZGbEkDhuPfTZERABYbYhRHtRA=;
 b=xC115KpRsQTz3EYc2ko3tRYJ6jw52KilZfQZQKaV5yJu05WljLSiZqTRLzQws8TJnnCPfqkoT
 W+E0f8iieBtC8BwQzsoXEEabqdBtwDPxAuk1SCErxnodFC9FrH0xgdJ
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

data_byte_offset comes from userspace and is only checked against 0; an
offset past the slice locked up the SoC. Fail the job in that case.

Fixes: 7678c5462680 ("media: cedrus: Fix decoding for some HEVC videos")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_h265.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
index f10178106ba6..44539936b550 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
@@ -457,6 +457,9 @@ static int cedrus_h265_setup(struct cedrus_ctx *ctx, struct cedrus_run *run)
 	    num_entry_point_offsets != run->h265.entry_points_count)
 		return -ERANGE;
 
+	if (slice_params->data_byte_offset > slice_bytes)
+		return -EINVAL;
+
 	log2_max_luma_coding_block_size =
 		sps->log2_min_luma_coding_block_size_minus3 + 3 +
 		sps->log2_diff_max_min_luma_coding_block_size;

-- 
2.55.0



