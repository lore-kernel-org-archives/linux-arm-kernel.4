Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABA4606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Aqdm+GCf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghl2e4rc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0NM63gnE7cOVo3tVY85OEcTZu55UZM7YvBEMDxlwYHs=; b=Aqdm+GCfKtEaFHCBVA1cch2WgO
	W3dmsIOLMOeM3SSh1m5t5zf4u6uwSqqwyj7XqYGdPAb3l7Xj+V1MmEZrjE7u7Bgxkgnzq6GjxCEeD
	+1lqNUd1QxKcX/W3ZGJL6qxpbZS8z4gfTK5Xu5S6wEFDOUSClPrecwtk2rM03tznreDb9I4ZHMq8t
	61h6ysvnFuauEv1b4kCDxV7Uxp9id5ItadqXcfTjbFNHNn3TrVjS+ULd5toVnYiwZXqkrMpwI7ca1
	DrLpV4y/LcQxkTdo+5fKX3lkhWKFh24KC9q4LwKViJAJAMCW8ke381iy7zKe8xVNLJ22gQiLetfao
	4nLSdXUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIDH-0000000CCcu-2JPc;
	Wed, 09 Dec 2026 14:00:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIDG-0000000CCcl-2t3q;
	Wed, 09 Dec 2026 14:00:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CC3A060E3A;
	Wed,  9 Dec 2026 14:00:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796824805;
	b=ztp0teIWTkoMC4rwge3XfJsKZbTug+LG/UOY/wy74vT1w81lBxhO7+H2keAHwmFxyVzS
	 Is86U8+iwdi4eJLJrIietR9Vj01M8J6e/wpZly5jweQdPEBU+1IeivpxC9lf+RIgZO1Q9
	 K3B+bdSQvKbH+jsGQsuaKTbWN4DKbTzlB6+74S12ci2wYVF5/8z/6EMdJ3wEoFgVt4xd0
	 sFEx6wxKHwKEfnrH1Nml92vJc8du/eEK8KiA8ab18Q7O1m0L7REqHQ7F/PjDcxY9KUMi+
	 VfGmc2ZfTi6Ud1na390voFtBOEarLR3KRGPGQ3jHmUbrMtxfVkwAdSlT2ntZ3V1tk/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796824805;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0NM63gnE7cOVo3tVY85OEcTZu55UZM7YvBEMDxlwYHs=;
	b=bQYABKbvRrFyFhklByV6g7VHPdG4p9Ge0enZwroFItfLKCF6JvbwwozHchEQPtFnH5qC
	 GZRu0jVejj3YuqAYKSVG47OHt+UDWF8NK7thauPJnqFlo5HZRRAsNT+RqMHwAHIMKUSNr
	 R6d0/BCUCFNQbHJbQYkxqqtcKMCTLZ0VOVei8WimWWfUWpzP5ot4sYAEFbZ85bPSFCyAI
	 E0fAcnHyfPbY97Gb2mEXlNx1FtEF0Q2i/w+X37XkjzI5tzLHc7CqETMDFHExRDADuoLzH
	 pF39Hgjqupnx4EeJjio1s094bonaHVdJefxVYhC1ViTOF6j/a+8olk3/cd7C8YIqPrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 029861F00936;
	Wed,  9 Dec 2026 14:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824805;
	bh=0NM63gnE7cOVo3tVY85OEcTZu55UZM7YvBEMDxlwYHs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ghl2e4rcp1iz6T5cWwswXh6ruwF9uAALouUESw8l0Uly4wNoo5TQACUnJ6H3hPbJH
	 C6sSu+AKpuVA11djh8MO1Rnv90PrS5iWPTtotf84UywksTQiPPI3yzNheA0ueZ/Glx
	 QlpGoOv3YEr+rReFBKD1oFAvdHphWCn/vXNrclEDES1Y65rGBCCwOKRykMfwWJ7TMg
	 xPTmUhQ7Cq9AkInpEbTZOGUNGBF7Fwm/LRWpFbLv8OJ/G6AOK+In1SgEan1dKZBjRQ
	 i1lcOPWMxWdy9uHebbQIbs7THdTWxJaoaLy2bSWQPAlUbsQ9wMeHFfcmYlmvrIxRxq
	 EMAFA8UBnKVSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 570C751996;
	Wed,  9 Dec 2026 14:00:04 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 14:00:03 +0000
Subject: [PATCH] crypto: rockchip - Don't unmap the destination if mapping
 it failed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-rockchip-sgs-unmap-v1-1-602cfb0bef93@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOJeGWsC/yXMQQ5EQBBA0atIrVVCRyrMVcSCnkIRrdOFSMTdp
 4flW/x/gXIQVvgkFwQ+RGV1EXmagB1bNzDKNxpMZig3WYVhtbMdxaMOirtbWo8VE5mSiKkgiKE
 P3Mv5TOvmte7dxHb7n+C+f/mired2AAAA
X-Change-ID: 20261209-rockchip-sgs-unmap-9e662866e646
To: herbert@gondor.apana.org.au, clabbe@baylibre.com, heiko@sntech.de, 
 davem@davemloft.net
Cc: linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 john@keeping.me.uk
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796824803; l=1742;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=fHfuSn/cjBU89HXu88FD5dRnRgCMF/hS/ZlNeWE0pMY=;
 b=p3E8hD5p3QFVNwUCakSDikUkCH/QQTAdKZWZ4nRd99MpMcIOOLZeILTnrl8K+yfw6e5IkMGkH
 rTESc0skrWKACAjSbfdV9M+MRls4G3SJEJ5P6eEgMsGFGvCWKhQ53R1
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: shyckless@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Suyuan Wang <stevewong@hust.edu.cn>

When the source and destination scatterlists differ, rk_cipher_run()
maps the source first and then the destination:

	err = dma_map_sg(rkc->dev, sgs, 1, DMA_TO_DEVICE);
	...
	err = dma_map_sg(rkc->dev, sgd, 1, DMA_FROM_DEVICE);
	if (err <= 0) {
		err = -EINVAL;
		goto theend_sgs;
	}

This is the only jump to theend_sgs. But theend_sgs unmaps both the
source and the destination, so it calls dma_unmap_sg() on the
destination entry that was never mapped.

Only unmap the source there.

Found with a static analysis tool and checked by hand.

Fixes: 57d67c6e8219 ("crypto: rockchip - rework by using crypto_engine")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on arm64 (W=1, no new warnings); I don't have an RK3288
or RK3399 board.
---
 drivers/crypto/rockchip/rk3288_crypto_skcipher.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/crypto/rockchip/rk3288_crypto_skcipher.c b/drivers/crypto/rockchip/rk3288_crypto_skcipher.c
index 3f285175a194..b46a7a23fccd 100644
--- a/drivers/crypto/rockchip/rk3288_crypto_skcipher.c
+++ b/drivers/crypto/rockchip/rk3288_crypto_skcipher.c
@@ -420,12 +420,7 @@ static int rk_cipher_run(struct crypto_engine *engine, void *async_req)
 	return 0;
 
 theend_sgs:
-	if (sgs == sgd) {
-		dma_unmap_sg(rkc->dev, sgs, 1, DMA_BIDIRECTIONAL);
-	} else {
-		dma_unmap_sg(rkc->dev, sgs, 1, DMA_TO_DEVICE);
-		dma_unmap_sg(rkc->dev, sgd, 1, DMA_FROM_DEVICE);
-	}
+	dma_unmap_sg(rkc->dev, sgs, 1, DMA_TO_DEVICE);
 theend_iv:
 	pm_runtime_put_autosuspend(rkc->dev);
 	return err;





