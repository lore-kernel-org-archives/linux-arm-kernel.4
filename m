Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF7A606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k0eGehPC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULv8dJ+F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y2iKvhJax8688gjSfXeeocKf6ePs4UxNkXz843+SbS8=; b=k0eGehPCr508juOT5WmgyY8Jym
	hkmQs+K0mU/rachFnunV78SfGQ1wxhy/Z066dn/pj5v0/uE6e61TFcjYCN4UX23FjY1/2j2xl7DCy
	VNKvIg6yBZgrYKP17+f52bHo8+k7QAcHZjTY6QUze2pBLdbVzHjINNNfdSpfrsw2l2kR6rR0Z7PP+
	UteEnS7EL5xj7Qch1Hv6ewElAIZu/7CTyk6J62arNRf9pX46qSYwq0k0b42DPNgxS94sA1O0w/FNS
	limogRzGH8GqVNfuU9qO02Ped/vMzl6m465n3aNs4cV5/Wzk6nEntthjk6rjXuViEMztu1u+eAS5i
	EU7qtl7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY12r-00000004bro-2em4;
	Mon, 30 Nov 2026 13:03:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY12X-00000004blb-3dar
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:03:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 54E2D620AC;
	Mon, 30 Nov 2026 13:03:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043809;
	b=TnvK2jSF+axLfHk520hBo38Ff6Uc5fFvFvr7OI1iMA9CSiury4A9qR6MTHTYXJ2aoS3I
	 WWb2V9Lfk5OK6vFFkeTIoGW03+5OxeUTOJsr/KBC3dKv5sMfdpbeaAhny0IfNj39WS1NN
	 sZiYlzfGpYCXrMFLYxoHbVJpVfKSYK8J4g1L0CXKr9Cr2pgGan4Hp/9qsMxY+JBpTZdbg
	 7KT3OxZi5oS/nhWt9WJILDpUzEt/mWOhVlCm/m3bR1dYNCDAWoQuNJ6391pa1YePmd7lJ
	 M6hykpC57fKkVZBNzFIanrxHeHVRCRAzWC0QT29ECPu3Lo4XaZj/z5iMpnWcbGp3pog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043809;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y2iKvhJax8688gjSfXeeocKf6ePs4UxNkXz843+SbS8=;
	b=BtmncookPQnR1DvGZt/Q9soD6HUBCRQgeZZOz7wwQkPw5FGKlqT2cUiYYOFDnjxHjLCE
	 p+tIsodgeQNJWoyafudvu60cJCtrna3Oab/vOfqs1Eh2u9z+UR1ZMtuopqd0C6MHlAYsA
	 oWMRoTb9sETkcgeGRUoRgRtQMRqTGGqvj8O0fHAN1wLX8NSsUp0Ncbrg+rLSew7KIxw4u
	 V+2+5YiTRbY3LxVN52dRjo7JSyK/FBusHxFAlGSkpmuAH3aywUWZpYPPmKG+Kb430/eOc
	 ChQXj6731gOt7aJjJQdNQn1U2hpmoNyppssHVWeMj08WjkzO025WIuCJjO5RUaoJ5Mg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F5471F00926;
	Mon, 30 Nov 2026 13:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043809;
	bh=Y2iKvhJax8688gjSfXeeocKf6ePs4UxNkXz843+SbS8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ULv8dJ+Fz1gQdZbnSodjOBt9mqQnZfLKvdpisbCHNvpwqRmO5IMbSoBUo9Sw3kJy8
	 SOpi7nqldhrCaLoZQ4r0/P8MiHp8XvR5qFxeIz/BjD1HFrG99OM5LyU9Z9bzlV4SPf
	 e37yLlOda/Xzeg7jFo+UbkrzY441OezzNkn4/Lum8m6j9xucomVMa93J2cKpeS+gQP
	 dvlX7D6Xlj4iPN8Xnkoayrqz70gEQLTBHJHEeDpTP7KDLhKNnzsVzd+escrFymYrOM
	 TcEeidaFGUdtWPKr6c9ovN6nhzlrwBQHedPBxirk+/SdXeUq/IwWHpHoxh8ZjJVC9H
	 2P6BUWpQ+uajA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D55BF4E897;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
From: Shigeaki Asai via B4 Relay <devnull+y-asai.0816.docomonet.jp@kernel.org>
Date: Mon, 30 Nov 2026 22:02:38 +0900
Subject: [PATCH 7/7] media: s5p-mfc: do not fail V4L2_DEC_CMD_STOP when not
 streaming
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-s5p-mfc-seek-v1-7-6787e278c1d1@docomonet.jp>
References: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
In-Reply-To: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
To: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Kyngmin Park <kyungmin.park@samsung.com>, 
 Kamil Debski <k.debski@samsung.com>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Shigeaki Asai <y-asai.0816@docomonet.jp>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796043786; l=1464;
 i=y-asai.0816@docomonet.jp; s=20261004; h=from:subject:message-id;
 bh=32yxRqV/u/qwk5znMoYrDcAz5suMgPsyf9E314Ibof0=;
 b=DhrdoHkXvdb9C85K2RIe0J8be4vSkKn8aJn/IufC8q2f/XbHjDCJdvwtDweXx8mA1ONJsrROi
 xZeGSKqJG6fAID+78KzlB3SCr2zFL29Gy2aGphER32tJV4dZ/aZIaq8
X-Developer-Key: i=y-asai.0816@docomonet.jp; a=ed25519;
 pk=jkd95ViSn8i/X3oPMHYG1A8mae8IOwOKGE64kzLqC5c=
X-Endpoint-Received: by B4 Relay for y-asai.0816@docomonet.jp/20261004 with
 auth_id=1110
X-Original-From: Shigeaki Asai <y-asai.0816@docomonet.jp>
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
Reply-To: y-asai.0816@docomonet.jp
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shigeaki Asai <y-asai.0816@docomonet.jp>

The stateful decoder interface says that VIDIOC_DECODER_CMD with
V4L2_DEC_CMD_STOP does not fail if a queue is not streaming; it only
does not start the drain sequence. The driver returns -EINVAL when the
OUTPUT queue is not streaming, so v4l2-compliance reports:

  fail: v4l2-test-codecs.cpp(165): ret
  test VIDIOC_(TRY_)DECODER_CMD: FAIL

Return 0 in that case, without starting the drain sequence.

Tested on an ODROID-XU4 (Exynos5422) with Kodi/FFmpeg and
v4l2-compliance 1.32.0 on a 7.3.4 kernel (LibreELEC).

The problem was investigated and this patch was prepared with the help
of Claude (AI).

Fixes: a34026e75bd1 ("[media] s5p-mfc: Add support for EOS command and EOS event in video decoder")
Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
index 6b52617254d9..211301d902c3 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
@@ -885,7 +885,7 @@ static int vidioc_decoder_cmd(struct file *file, void *priv,
 			return -EINVAL;
 
 		if (!vb2_is_streaming(&ctx->vq_src))
-			return -EINVAL;
+			return 0;
 
 		spin_lock_irqsave(&dev->irqlock, flags);
 		if (list_empty(&ctx->src_queue)) {

-- 
2.43.0



