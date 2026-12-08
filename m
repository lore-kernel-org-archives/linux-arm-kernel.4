Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94FA606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mLnaxC//;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBE6K6wq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3QxXaCo2JFAC+ZJpB0t460oineWQ/0maGRlsApMAxZ0=; b=mLnaxC//0/jb46
	tAf5xTI5UiNKc0ksfp04e9Dh1yxWxvc0Siz+B66BWIAgGH1sZocqjhGY9l+p3hasOx51G2e4k5/RT
	kphuRgA7DebrMcaxc8foqfKYkUR3RAJe9BvaVXnFvpHePRQ7h0QOsCB6LRaIfF6XFyvEwryQystUd
	6I7DwK5bu5UhJL3PV5BzSoZI39jnY9UN0nQSu4ZrXLu7kUbFUO6rp72CoY+pU5lcRxlPtUxc6oihg
	VYsuquGjPZy9Eedk5sZ817MtAYsIQJ6bNeD+iG5YUgw7KeUYjPIPDt4erShwUYpFoqWdnyJXcLzfV
	fMqVChRU3ge79nO0Eycg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazBc-00000009r29-09AA;
	Tue, 08 Dec 2026 17:41:08 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazBU-00000009qxG-0vyD
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:41:04 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f402a5e13bso665075ad.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751659; x=1797356459; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3QxXaCo2JFAC+ZJpB0t460oineWQ/0maGRlsApMAxZ0=;
        b=MBE6K6wqRZw623F+0gC20zgDxE4/BtbXFvqJ1hfIW1q5WfbEy10vxZztC6aqQpCooW
         hYEeiD73gpecK6YYjOqGAeuL0XAcpaD/52l98vz6jYuC5NHc4cmU1NtvBnPRfuCnyd1Y
         QT3N3wULJxDmNZMmdOctwiPboWrrI6aQdWMNjc2CwpvO1urwS18WxNNwHnaGnBf8+HQ4
         2PNPpnxizpA63XTxcJsQ3xdN7692yZA14jWYRvYu9dtHKXOraA8tacvxkzFVjeojrsIr
         IKzoKRYnbK9HeXqhIX8SptP06aezCw5JVk9EQyqL96VnL0x/lpulrpKdl/47IfLDznPX
         mSrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751659; x=1797356459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3QxXaCo2JFAC+ZJpB0t460oineWQ/0maGRlsApMAxZ0=;
        b=wIsKtDPsNvhVNxX4ixc5R8sAE3WNhJpZIkEiFz1KYesPhQ+D+9dZRqpm+G+fhU5fb4
         zn4WcPy2ZtM23vK1ixGGa5sKr1b/BI62mjfWMzNXiOoAmZDFGpTa9JCyuSOf+SSmCYJR
         cYvuZ+emLD/FvM/BHG+BvQzJot3umgJDLfY2fhm0I/+xPzrljAEfqi1EIQy9Ym0fapvp
         V6Rc1NpaSQjaJWBvqMJMK6pfkyBmwsO3M0EVdSgd6NafXp5ArdgdoI0GsueqipSvbRLg
         vPGvUmVSc1Mzh6K3Bp60vq2VyxLaMhrXEa/cxP3O2uVvNK6t7Iq6/qdmiLESofgLDeLR
         uqkw==
X-Forwarded-Encrypted: i=1; AL+hErH+pV4Y//Ir4RQMOr3NJjlcvDeLsyFX05okAz0iOx0BFz67R9U8XVogD6Ktci8bua35Ncxa7PJtHFyFiWvaJwSi@lists.infradead.org
X-Gm-Message-State: AB4q+uF7ylTllSs1MWLNtX+xjoTt/ZkelB9jMue0pFOzoIxCGvLYXhNw
	b0B1ULtMUnoNfHwJM0rw6gDcZTkOFde6L8Fab06FnZeRpzEDK22RaYk=
X-Gm-Gg: AZFdTZdcFbucTrWWDBZK3MiuXJx1puokaFTOyJyGinCX7m2e6qWdDXjqko8xnoooJmP
	wcoiHq0vm/uJ66tmEgGI0Kl1OmFAXrBiu73O4c1WrwwKV3nyIDM1w+bJyrFfr3wg8gHde8shBQQ
	flpklcZuRKYYgwnV2WcncCxd8vTBU9bzd0C7QBrqv1n3KP1KBMr1ac+UFg8aV0KMeXmZY6KInSZ
	xrlLqpxF0zmgMNfndECB7kdNTvwGHVleci1SG7Z1MLIuV5R7zQK8/JGqSBBdAVSKFGNCWwOU2zb
	Tw9++THeQgszDP7JWB0UT8si0dhNq2MP6aPpwdRXfuIAj3LNjygj1lK4IPn6tdO88aGOHg9j/R/
	GyGrjwAxbxWUqSv4nP0J9Riw6fgjmGuaIXXwH1WypdtMoNq0fbHUNGXy2SCYYE6hN1OiEkjh0sy
	NsN7tIcsif+jvfcs1B1vD2uOMaqcS58jv1fy2NkvnL+BTWSt8TsmUb8LIJgHmxxxE6rKjLDnl8Z
	vZLMhdkN/RDyHf2t1tSl85DEuXOCBydcVPxJiu+ysbd5KW+puYIK9lzZAt3NM7UAANqDtSX1Fpn
	HOa5CbjLEtbH+AQE3L99vyDacH2W+YRhO0NoB9NtGb4yKKM4xlXXMtvrp+Up2uQTKpmu
X-Received: by 2002:a17:903:2286:b0:2cc:6018:f030 with SMTP id d9443c01a7336-2f1ba139d5fmr180223315ad.14.1796751658979;
        Tue, 08 Dec 2026 09:40:58 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm70903155ad.76.2026.12.08.09.40.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 09:40:58 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/3] dmaengine: mediatek: hsdma: Fix channel unregistration on remove
Date: Wed,  9 Dec 2026 01:40:47 +0800
Message-ID: <20261209.dma.179674684729.76181.9303558247913646915.3@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
References: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_094102_733403_ADF822EE 
X-CRM114-Status: GOOD (  14.84  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_hsdma_remove() deletes every virtual channel from hsdma->ddev.channels
and then calls dma_async_device_unregister(), which finds the channels
only by walking that list. The dma<N>chan<M> devices are therefore never
unregistered and their chan_dev->chan pointers are never cleared. After
root unbinds the driver or removes the module, devres frees the channel
array while those devices stay in sysfs, so any local user who reads
their in_use, memcpy_count or bytes_transferred attribute reads freed
memory. The channel devices and their per-CPU counters also leak, and a
later bind that gets the same dma_ida id fails with -EEXIST.

Leave the channels on the list, so that dma_async_device_unregister()
unregisters them before devres frees the array, and free the OF DMA
controller before that, as the probe error path does, so that no DT
lookup can reach a channel that is already unregistered.

Static refcount analysis identified the problem. An LLM assisted with
code review and patch drafting.

Fixes: 548c4597e984 ("dmaengine: mediatek: Add MediaTek High-Speed DMA controller for MT7622 and MT7623 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_ARCH_MEDIATEK=y, CONFIG_DMA_ENGINE=y, CONFIG_DMA_OF=y, CONFIG_MTK_HSDMA=y (object only, no new warnings).
Not runtime-tested.
Trigger: on MT7622/MT7623, root unbinds mtk-hsdma through sysfs or removes the module; after that any local user can read the stale dma<N>chan<M> attributes.
Allen's DMA bottom-half conversion also touches this driver. It changes
how bottom halves are stopped and leaves channel unregistration order
unchanged.
https://lore.kernel.org/r/89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com

 drivers/dma/mediatek/mtk-hsdma.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-hsdma.c b/drivers/dma/mediatek/mtk-hsdma.c
index ad5883cf6165..a75b37db5cb8 100644
--- a/drivers/dma/mediatek/mtk-hsdma.c
+++ b/drivers/dma/mediatek/mtk-hsdma.c
@@ -1030,8 +1030,6 @@ static void mtk_hsdma_remove(struct platform_device *pdev)
 	/* Kill VC task */
 	for (i = 0; i < hsdma->dma_requests; i++) {
 		vc = &hsdma->vc[i];
-
-		list_del(&vc->vc.chan.device_node);
 		tasklet_kill(&vc->vc.task);
 	}
 
@@ -1044,8 +1042,8 @@ static void mtk_hsdma_remove(struct platform_device *pdev)
 	/* Disable hardware */
 	mtk_hsdma_hw_deinit(hsdma);
 
-	dma_async_device_unregister(&hsdma->ddev);
 	of_dma_controller_free(pdev->dev.of_node);
+	dma_async_device_unregister(&hsdma->ddev);
 }
 
 static struct platform_driver mtk_hsdma_driver = {

