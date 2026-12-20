Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8950F606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a7HNRGoG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vS/DGf9Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h54rcNttePJQnd7xvHSwA1ga++PIMF5FQSCqjOL3/rA=; b=a7HNRGoG7j+bIx
	zQfybmZnCNj5DASVUnJ3XcBJemlWkI5g+ZmwGjsilneNL2BaDrZjL+mCSi0Z07gaTsQKUV+eENv1C
	mB9qSUrbj9CsqZ5TIrvZLP496CD8erASqhhGds3AHaECMtL11vB83dATA1m3Ku2ovEjj1oAkGl647
	Hdu80SUeVQazr84hIlj+T11nODMr+YBuk77GqgFaZMPAnv4pnhbr90Q98bYQPjeLhBQfAnnipxWuC
	fpEIyN9GLNiyJHEW2FPK3gzKIGrjahw4HNfWwvOG+YGH4xxH/U6JkhUnivmDaqOZDIemITWjY6skd
	BFpP0FHwsewoosQdz/9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5ig-00000005YIG-0cSo;
	Sun, 20 Dec 2026 01:28:14 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hg-00000005Xd2-361C
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:27:14 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-866146dc791so1244045a34.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730031; x=1798334831; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h54rcNttePJQnd7xvHSwA1ga++PIMF5FQSCqjOL3/rA=;
        b=vS/DGf9ZrSJfTSVQprClnr37xUJYYs42wkboQgzmueHsikm1zI8XI5Uk+0OV0fqGc0
         Yf1enbXOjRJ6uTN/uxrdaWR4g1UsRQXsMO7x2QvJ7hnEqYE9tErOebqemhG1z1Ff93nQ
         GcLBTmDpwAFgC7lgASwfPadO2/Plt0T/r1ESwKSTjXVMXxPCk0CpcktH1xmjQh5EVqYh
         PNGKuRuTEaJOpz0Svk0P81QvfMjqVNMwvHbYx3xUYTl04cOqC7IbpXCudJL8jFz6NCXd
         4u/5EhKWl2UC+5mKmHk6wPcFmdqI95DGV2awP2hIu6s0iEjAy6zRiuSib1LR2oqvtcCA
         cMnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730031; x=1798334831;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h54rcNttePJQnd7xvHSwA1ga++PIMF5FQSCqjOL3/rA=;
        b=dAqMa5BqRZUx5W9parzFnb1PGd1o5qU97Bzu/Eg9Lmpt0sMW0rP+SfzS4mrab4o/DN
         u1cwxZQTW+/+siXHxLwe9k2Cmfn+Q2VZGBRFGyxYYXxuN6H2PSUN0TLczYlDVOKia4wV
         pYuom4WPbCxZd50TxwwvurGQ4VNOcc/nNVLKnmjjNQ+oQLRn1Tk+iZzb0UlSsHeIyxif
         mjRlPQAkmhOWC0v9dYmWSEAkQfmF/u3rFdXdiDK549S9GDecOp31VKG7u+bRrgtfKC1e
         XoPgpapPUPvi5wJcjd3PRB6tgNEFg6vVoh9/md6wOCzavEXTysuales3kLnbcvPL7VWY
         v4gw==
X-Forwarded-Encrypted: i=1; AL+hErELrKuKj//Hld9zz5+1wMArbmNZHWEUxRVF3QJajLDzjAofNWpKCd0mHmOcsAIo2uWSbc5dtUBleg3u6HJ0xQFY@lists.infradead.org
X-Gm-Message-State: AB4q+uG4F7TEvpw2n8clNn/jJWZeRW9C6PxWTeJjOJoLG8k5mHWMgaqx
	BCJyoRJA78Ikoa3UVSJWXCKI4gSL0aZ216n0mLHhTJICX7+CJomL8907
X-Gm-Gg: AZFdTZeOjKZ9zA72Ptgog4i2mkKX9P6csjTGW4HQx5aBReBZeiVKKpMQAAVbfJSM3yp
	8O0UJY5RBO2FD7uSZ1TaTMXDymMYPCCP7gDiI65Vhp6RO+aBswuzX/NbHQDPXHPVu8/MbGDsqsq
	Q+FV7GJ3lxFRlsSlKe6GLWjCyLitZ+XY9hEikjsmKo52jkUi047325cv6eZAGeqIdyswfna6BRY
	DlOM49vM8i4yG3BLwgGHfZphcoc25arRLFSnvAHQfSL8Ye8CMRZRx1ZfVpa/Xs1afWmuoroJ8li
	sf4rfP+3jdybLE/Ufs6HiVugeDwjuhTruOPfRnNPEUNQ9ED49D+SzYL509DlDxYtCaz5+7Oi0TX
	J1RSgVFp2Ky/KATdrmf/Ju24Kya2Sl99hiDfCcJYyGKC1MRyqFj9Suw4BMlXQ08NLI0NU/Ci7xh
	FJyf6uq3Ykd6NCcO2WtW9LRiYOWu4B6tZXxMB9bDfdgusHkq1LnBk1t1kT4UXSYIgkbmiwyj+Tk
	LQosKy92oAB+dCcvGxfjCS+Vzj/+SQnfMLIBuhtzFOQVeyFYCON0DONQbcv42hjTQtWYuq3TSJ6
	/x2DiK5lHwV4JYmCAFKeeWbGcuStFA/0Lq1yukrqpRPaDV2l1nApVQ04CzerfuS1ejKM5cNJoUP
	LF1Tu1czO9VcFpaRnOqL4bkCDon0xnlxT6iFyTdBW9zQeUQUYnp50P6ch2mwgQC8lVoY6GaqkLG
	OrFy22gPpGIYDjk2GClePdEVwYjcX17lITW56LubEmvHqWhUga/GL4EWEkQqF5lWCSjpt+7FiIf
	55TnWdrxeXLwQGg/pA6D7quEHQ=
X-Received: by 2002:a05:6820:a06:b0:731:b8e7:7d12 with SMTP id 006d021491bc7-731b8e77f4dmr538866eaf.27.1797730031596;
        Sat, 19 Dec 2026 17:27:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:24 -0700
Subject: [PATCH v6 15/16] dmaengine: sun6i: report paused transfers and fix
 initial residue
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-15-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_172712_801225_89C0FD3B 
X-CRM114-Status: GOOD (  20.74  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the 8250 driver flushes RX DMA, it pauses the channel and checks
the transfer status before terminating it. Reporting DMA_IN_PROGRESS
causes the completion helper to ignore the partial buffer and leave
rx_running set, preventing the next receive from being submitted.

Report DMA_PAUSED for incomplete cookies on a paused virtual channel,
even if the caller does not request residue. Keep returning DMA_COMPLETE
for completed cookies.

The same helper subtracts the residue from the buffer length to decide
how many bytes to pass to the tty layer. Reporting DMA_PAUSED with zero
residue before the first link is fetched would therefore make an empty
buffer look full.

The current byte counter belongs to the fetched link. On an H616
channel enabled while paused, the link address still pointed to the
first link and the counter read zero. Use the full transfer length
while the first fetch is outstanding. A cyclic chain also points back
to its first link during the last period, so keep using the counter
there.

A submitted cookie can also be waiting for issue_pending(). In that
case vchan_find_desc() misses it because it only scans issued work.
Only read the hardware for the active cookie and check both queues
for the others. Accumulate the length when building the chain so
neither case needs a walk over all its links under the lock.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 44 +++++++++++++++++++++++++++++---------------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 19b0a4f5632b..71761f549de2 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -191,6 +191,7 @@ struct sun6i_desc {
 	struct virt_dma_desc	vd;
 	dma_addr_t		p_lli;
 	struct sun6i_dma_lli	*v_lli;
+	size_t			len;
 	bool			cyclic;
 };
 
@@ -406,6 +407,10 @@ static size_t sun6i_get_chan_size(struct sun6i_pchan *pchan)
 		bytes = readl(pchan->base + DMA_CHAN_CUR_CNT);
 	} while (pos != readl(pchan->base + DMA_CHAN_LLI_ADDR));
 
+	/* Only a cyclic chain can point back to the first LLI after fetch. */
+	if (!txd->cyclic && pos == txd->p_lli)
+		return txd->len;
+
 	if (pos == LLI_LAST_ITEM)
 		return bytes;
 
@@ -425,9 +430,10 @@ static void *sun6i_dma_lli_add(struct sun6i_dma_lli *prev,
 			       dma_addr_t next_phy,
 			       struct sun6i_desc *txd)
 {
-	if ((!prev && !txd) || !next)
+	if (!txd || !next)
 		return NULL;
 
+	txd->len += next->len;
 	if (!prev) {
 		txd->p_lli = next_phy;
 		txd->v_lli = next;
@@ -1069,6 +1075,21 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	return 0;
 }
 
+static size_t sun6i_dma_queued_bytes(struct virt_dma_chan *vc, dma_cookie_t cookie)
+{
+	struct virt_dma_desc *vd;
+
+	vd = vchan_find_desc(vc, cookie);
+	if (vd)
+		return to_sun6i_desc(&vd->tx)->len;
+
+	list_for_each_entry(vd, &vc->desc_submitted, node)
+		if (vd->tx.cookie == cookie)
+			return to_sun6i_desc(&vd->tx)->len;
+
+	return 0;
+}
+
 static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   dma_cookie_t cookie,
 					   struct dma_tx_state *state)
@@ -1076,30 +1097,23 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
-	struct sun6i_dma_lli *lli;
-	struct virt_dma_desc *vd;
 	enum dma_status ret;
 	unsigned long flags;
-	size_t bytes = 0;
+	size_t bytes;
 
 	spin_lock_irqsave(&sdev->lock, flags);
 	spin_lock(&vchan->vc.lock);
 	ret = dma_cookie_status(chan, cookie, state);
+	if (ret == DMA_IN_PROGRESS && vchan->paused)
+		ret = DMA_PAUSED;
 	if (ret == DMA_COMPLETE || !state)
 		goto out;
-	pchan = vchan->phy;
 
-	vd = vchan_find_desc(&vchan->vc, cookie);
-
-	if (vd) {
-		struct sun6i_desc *txd = to_sun6i_desc(&vd->tx);
-		for (lli = txd->v_lli; lli != NULL; lli = lli->v_lli_next)
-			bytes += lli->len;
-	} else if (!pchan || !pchan->desc) {
-		bytes = 0;
-	} else {
+	pchan = vchan->phy;
+	if (pchan && pchan->desc && pchan->desc->vd.tx.cookie == cookie)
 		bytes = sun6i_get_chan_size(pchan);
-	}
+	else
+		bytes = sun6i_dma_queued_bytes(&vchan->vc, cookie);
 
 	dma_set_residue(state, bytes);
 out:

-- 
2.53.0


