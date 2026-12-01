Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03395606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZyL3u/qy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlGGWe26
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YjHoPPy2Ya1T0Jou1HzhOOXieyIz1Avqi8MB58HiOwQ=; b=ZyL3u/qy+pBzeXStKj32ALM24X
	aMl2EyhFo83tRyW73z0uz4+d2TqHXgvTGSl8lGagItPT8bUYL57bGOBRgVTrdQ4aeCvMIaygcP1aX
	JQ9MIHYnLqHjeFTxAXHFRNzQ8S0oK50ko2Npvk4AfhxmbSfxSWhbBnx5JlqTZ/DrbNUGvMnQ+JaLc
	5RP3bGTQeBxOrVEm2OjbLQnBwcfWmfbM0LzY9sa92ntJANQsqnKswVzgBZelrwWcKToyNLGKAahIX
	to1//PP75JoEtKZNX7TImt/6Q1MNZf1pmQ0Gtq1+fbNqetzAijwd5SoJCOM0NGK1AtF8eqeDJQdqo
	lhxeNmlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPlB-00000008XX4-3Y9D;
	Tue, 01 Dec 2026 15:27:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPl6-00000008XTv-1aID
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:27:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 258A4437FE;
	Tue,  1 Dec 2026 15:27:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796138828;
	b=BpYTrNcf2lLNzE3eA8Qkj6/QKUfHf2AYSeLxBLcAY1QyudybXv8oJHsqGTtqqSbIG1Pf
	 M+UMcXY+vxPRGrdFBUHbhqg8q/hmCEwdcrS1gbWp7OPQqfZunugP3uXgaRmVPCPa8IrPN
	 r9J97hwjLOm+jxau83j+opFf9YU637T5FnDxAWWAoRL2isguWESoVeVx4HqDM6QkTtfHo
	 azD+MuHdvR3qTLow7x+OP+gn/VrVMtYlI6T4FgqROnUm0WET9+7mv17ERXtecmK80KyHX
	 e9zHmWTvY9h6aPU02IRzWWbhjcds/U2tBNOgT5nQO8viXcVZxLefo+v/goR7yxlE3bA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138828;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YjHoPPy2Ya1T0Jou1HzhOOXieyIz1Avqi8MB58HiOwQ=;
	b=wlP34KiRphZYapZgQpQTWCA8eMNbJusOGncz9fa6J7PKEHzIjuAMjKhnqxHPmFCVzEup
	 JpDlZiqtwDuV0SDmZIERmHYs1OsyeuF0/6WMljtXFHDCLC67YCiGL16iWVD7mkuiNIcnT
	 HjQiExW/SpHuib2j51BkdKNq0n79G988h57g2yEBj8meaRl6rMG5jcLyY9YfLUecxPp7Z
	 zYIBlMwdc/IJ584uYEmlqE02TK77eWvn7aee4rE6zuwCjvdtDsJCop4TJt7gHjp9LhSGk
	 3oR165sEAJ49Xrsdq5sX7Z/Z0JWtFU65tDC3WTOWt/EYjOKncf70rpME3mD3Y9o8U7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2D6451F00898;
	Tue,  1 Dec 2026 15:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138827;
	bh=YjHoPPy2Ya1T0Jou1HzhOOXieyIz1Avqi8MB58HiOwQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DlGGWe261i9GGmk69nwprkyQsxE9C78ytWr+284TiPdcJK8ObHiuOFHrJHT4EZQDO
	 1T8YKEUrPrVyYJXqVfWBwSiBswofoSA2ZMZBggsunka6XEI7TDMWfHZR1wGj16fdGE
	 8PBZ34npMkPmF1CDjgqi45Fp5byEb+qD32ykz3ZDoJOpZ3/F44L0zLUZRJxT9EdJgv
	 fQuj6Sqg+T2vnXTR6S63AVwZDpcuKXBMF0qjKsQgfFT4Vv0uMOexoW3eiBgk3bkdzY
	 2PqetMMVt8c9PyDxcZpgUG998xBWYQXLQ8W3By4DJF9ZcLHxnN7goOcSSYjTFha2OF
	 7WKixI8kVjMkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A74ED4EE5E;
	Tue,  1 Dec 2026 15:26:57 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 15:26:58 +0000
Subject: [PATCH 2/5] media: staging: cedrus: h264: reject a slice header
 larger than the slice
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-b4-cedrus-bitreader-v1-2-678ded51faf1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796138816; l=963;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=T76nhLvJBZq9g8P1TbaUzzVZJrDUUzRLXIRhekpx50g=;
 b=3NcuFgycv+B/5Myd5Aj4wAD2buoFk3OcaRD0+pE53iZiPXXztafZxyD8MtK5xXLH0NMhVmWgI
 DGzeT0h5CfDBWB2tv/A/tAMarZQS4dgOMFnqhqgxHiPqw6qHqs602S1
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

header_bit_size comes from userspace and is not checked; skipping up to
2^31 bits takes seconds. Fail the job when it is larger than the slice.

Fixes: 61ad123318c2 ("media: cedrus: Fix decoding for some H264 videos")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_h264.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_h264.c b/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
index c683f1261da7..5ff13fea9f55 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
@@ -384,6 +384,9 @@ static int cedrus_set_params(struct cedrus_ctx *ctx,
 	u32 reg;
 	int ret;
 
+	if (slice->header_bit_size > slice_bytes * 8)
+		return -EINVAL;
+
 	cedrus_write(dev, VE_H264_VLD_LEN, slice_bytes * 8);
 	cedrus_write(dev, VE_H264_VLD_OFFSET, 0);
 

-- 
2.55.0



