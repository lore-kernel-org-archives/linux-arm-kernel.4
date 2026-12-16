Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFCB606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cPfoQFb3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdzV4YzO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=79/jw4Qk0KWP3WoMrfgh4OEztL4XSp3FICFP48GnQLc=; b=cPfoQFb3LQ6JCy
	tgwa3J0vSc5Gu7AGGTgx2EHblZ5Kg/ll9CvFl1I72FXGkHtqb9rlhxSIdyq8hVHtCeHNhJvmAOc8O
	SwNNlJltNmOdn2UXrFe/XQo54C9gN+7VGpk9IAn59sBOpHCNt+rlyjwRdQI2ZxMTDmFOv243wfvXT
	NSu3qj8HDfpuRk5gRGCqT1VPScMmWPgfl9wEUK64GED8PjVpmXpGMHGmgoRxwmcAIbY7vo2GGzz/u
	JPD27qVk1QfCpa+U+XXwfjPBANjCZhdmXGe7XDCtdfDMeYrljdk9bd2a7lTXlbCWNol/wrYF6crPw
	ZE3X7CHGaIT4Daj023Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcV9-0000000BtRV-0eVZ;
	Wed, 16 Dec 2026 00:04:11 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUp-0000000BtCU-1D4D
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:53 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-86588998470so942690a34.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379430; x=1797984230; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=79/jw4Qk0KWP3WoMrfgh4OEztL4XSp3FICFP48GnQLc=;
        b=XdzV4YzONCWg1cOot6z+3bhW2VIAaPXPzFm/wYWblkypYsW27kUZ5SLhdXz/1atJJP
         EfET+67d0hp3rV+2g6UDy62gASRWtEFgi1YSk9laK0adnEEmv15//oPzq+/RB0J3tqia
         zg1+9RTL96yAUlFwKVhhQdYAdALbVq078MXBPRLk1+TWe+0ej5Sfra6IjnKLMzB6VoLO
         56ge6Opl3fkse2SGEoYZz6XgXUGYm5is84okws7SrzE7l7RIZdrbQtoh/jfovqThSCDz
         1VIR8ksFGMB/5T1ji8fYj1/vpIFy7/LUcyFqyQF2KrrZ2u36ceF6DWXih0QBa/dz80cD
         vPpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379430; x=1797984230;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=79/jw4Qk0KWP3WoMrfgh4OEztL4XSp3FICFP48GnQLc=;
        b=JD34ChtsIprmASMJ3BmtX3pE3u03DdwyhFSrdhbqCQgy0jFMdepfIUxwZFqZJB08LV
         YRS0/SmTCXg1tybr4B9vVX7tcz/oeUP3/kE9nFDQ38YlpYtamv4Sr4Nv4x/kqliVilY1
         g7u2LIGIcAqWyDc7ForVFt6KfGLCT89e5u27pQQYtkr5DmdDOjhlwmGQZHY/OPUVSd0p
         gxcmYs/CkMe1UqC82+DzreCZoJlKIeNEXf5QW2FWuD05i0HNz0qpf3kJcQbqesdkJAnF
         ONSaRptlXL3OTj75+U1PTNqgOLuHQAaOUG1HKkc++aTHtoD99y1rebJbRjcKyOZUT4o0
         4NUg==
X-Forwarded-Encrypted: i=1; AL+hErEo9x+xlKo1Ons+2aJOFH2sFX7GUCtw5VItYeyklrtPgGfcLLuhPEB69azvMn4wobGcztwiySS7bg2/2P+idIvD@lists.infradead.org
X-Gm-Message-State: AB4q+uEf/b98goPkdntZdJ0WSUncXcRfZX7I7daYmTJ1yFa10NGm+awl
	Dmi6c0TNSrWAnzPcF3CHsy5H8OYSc72l1nlND9CYokFIw+8LwwG9PCcu
X-Gm-Gg: AZFdTZcL7rO346UHX+yQSKHoMqwMquXX38fOeFR6bBOijqGaR/YojEbZgbyh3nH/mq+
	giuv2p1w7aNtphE55bbsO6RM8p6es0/L2e+dBI6XKqTcSJQgUoX6KowXSm7aIu4r0VeTqI7W0zj
	wP6T4oqkoQAl0RzwKKl6SuNy+qGu8tixNLTbFQjaN6BGxve1k7h2Bh9xq9+Hux25Bf6WKTikCbb
	Zw2lYdrNyfJYpjlwAUMhayPdEkJt5cqz9OwI7ET6w0lsWdInLA4XYmk15I7oO/nyprs5+Y8HXQ9
	ik6eyN3M3433YBCWEPSfIAIRqrsMq2nkwYSituiqv793VGBqOUQskyqJKQm+yMYaVnmukpqnP9S
	TPU262TRDDr41/Y6VQ2LVAtaiKaLQ85KIw5euu2dGEtj2pM8BycnB5NO8JIsEbZQBNAJo1kUrz5
	Ktst5DXuqD79MUyB0A583X+7/X5n7IhssuZ+GgB9Pg0epiToFrnfgrghVBeQaZdoieCJ15SkXkz
	ao0NRfC63YDQHXZBaMBk+ODLHaVK2Iqc2xHL25v3gieHSqRi1+uusjkXhIy3ArUgFsmLBqN909l
	5fav7aDAKPqVxjQGpAf0+WYbrEAALGsboR7QJkGCrJbM3yS5cd5c6IS4O920/NqX+X0SvXbxYvd
	lh+9lzc5DFNSDuO/+hhc8Ze75EZOxf1y0TBIr0lqCV40ze2VDwEOY6zz1U0sRfe06kbZ+GgR1Io
	6OO+pWM3+qfnOQE1aISwcFFU39V+kYnLMntbdsDTnJgZJaWMVTdyo8USR10jqSm4QfBbZAwNRrq
	Co=
X-Received: by 2002:a05:6830:230d:b0:823:38f9:ea5d with SMTP id 46e09a7af769-866196b9fdamr1106910a34.11.1797379430212;
        Tue, 15 Dec 2026 16:03:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:14 -0700
Subject: [PATCH v5 15/16] dmaengine: sun6i: report paused transfers and fix
 initial residue
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-15-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_160352_021252_764CF6F3 
X-CRM114-Status: GOOD (  21.66  )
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 44 +++++++++++++++++++++++++++++---------------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 97697f9e613d..0f71bba0cc4a 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -191,6 +191,7 @@ struct sun6i_desc {
 	struct virt_dma_desc	vd;
 	dma_addr_t		p_lli;
 	struct sun6i_dma_lli	*v_lli;
+	size_t			len;
 	bool			cyclic;
 };
 
@@ -400,6 +401,10 @@ static size_t sun6i_get_chan_size(struct sun6i_pchan *pchan)
 		bytes = readl(pchan->base + DMA_CHAN_CUR_CNT);
 	} while (pos != readl(pchan->base + DMA_CHAN_LLI_ADDR));
 
+	/* Only a cyclic chain can point back to the first LLI after fetch. */
+	if (!txd->cyclic && pos == txd->p_lli)
+		return txd->len;
+
 	if (pos == LLI_LAST_ITEM)
 		return bytes;
 
@@ -419,9 +424,10 @@ static void *sun6i_dma_lli_add(struct sun6i_dma_lli *prev,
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
@@ -1053,6 +1059,21 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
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
@@ -1060,30 +1081,23 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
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


