Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6288E606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kkyty9D2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QK1q/pQi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mL8jIi2fLCtzKqs9D0WHfRqg0rvankiwDuZ/AboC+zM=; b=kkyty9D2xzVoUY
	KFhXHDTMZf8wgyUc9ybjyN0jkgUgeae4ioYZDcwcAUYZ7ePOMTz+Pt16kQhonqxOtJrTjuIzdwjfc
	3KPuEWn7CwDpcnAQJwJSF+YWrcTwcmvm0srHdtPnEp4zTotZs1GVOnFexPAkNYqEEgagQbh2FftCz
	iTfw2YC6RhsILCTMTsg0GFtAqiuTRS0kkuYU+q3YcPjnsdS2TN2PQmVE+Sk0ieOZ/DSIwDhiZizD0
	QPUQLpk7SVDFPYMYyd785Y/fzQrKQAS3zbqJ3lIa4adxI6ZiCEgO6nLRWDjVwY46QaHYTL0GoSWp5
	BDG7Bqn8a3kWgWMXIa3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hb-00000005XVG-1CbD;
	Sun, 20 Dec 2026 01:27:07 +0000
Received: from mail-oo1-xc2a.google.com ([2607:f8b0:4864:20::c2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hS-00000005XQU-3fhU
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:27:00 +0000
Received: by mail-oo1-xc2a.google.com with SMTP id 006d021491bc7-7324cbf47c8so63150eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730018; x=1798334818; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mL8jIi2fLCtzKqs9D0WHfRqg0rvankiwDuZ/AboC+zM=;
        b=QK1q/pQifX/a2qGZBjLQN1dnnUqMx/F7Qc72jJUPP7ZLAmhZXmnC6/DP0ZArhHO7X2
         hRKsYqZNWbPfYYpHjQA4CFmvaEDDYExUcbOh5jVagBNs+GpDJ2CLBmsdIlIj0DCn6hin
         HBRozvEJhNkW16zKlDzQJdF0uMNxTnCOO3tIWHTWeFj22s6P8NH3QF2BeSYt7GdmTW3t
         tmEV5u31IrlaW8wp/Wj7aKJ9r3BCvcs1rwHN2ivEkqZd8tt5nK0wXdlAmRApCje8QoHt
         2e5KPF1y/P0QZPFKLxxQB5EVRIhEweO70G7cRHKKcjRhRmPdADP/bZ96W1/4koumt1Vb
         xOyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730018; x=1798334818;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mL8jIi2fLCtzKqs9D0WHfRqg0rvankiwDuZ/AboC+zM=;
        b=ymvQISdOO47WTIZpvlnPPDUfYg2gg6ry0DNvo/D2Hg6vhgc2qT6wmJup+W9WTpdGnE
         gnLi6JpwLI/pi9ce8uTafolyr7EG2UqGlsASYHkdVsWIq300KrO8XBAmsVxB6leN6sUi
         wh3O0MEIiG+I66wuhKTYbu1qj6ADwgHZ3LlG5iGiqmFyLOT8mvxyI2tE33x2BLLqdky3
         tkG70RiDUULTjAHx08bGeDRv5+bJZ0eGE4N4WhGABlyKZmbxunBdozQ48FdVTGjNg9Xw
         29Hk78psFE/5DbLvaJAAk6SEqN4PfTlr41HMl9y3zBkg6PoUaJxueya8svGFSUqmVq3k
         Gvsw==
X-Forwarded-Encrypted: i=1; AL+hErFJ2INKu7lquqvGOMXtnBUiPcB+SmAy6Yq8PvONIL+qjl8RBqFbLlsOXoX7zpnBfrE5hJ4dL/+YwUw+koZm4M5+@lists.infradead.org
X-Gm-Message-State: AB4q+uFs7PzONh2CrZQYRaN1AwWi9DfGmifQVotq4d09iqJqDvqDWe/I
	TTPnclGg6Sbzx992IPuKvbucVfiUmBv28+QVnKYs5S79czgOvv2Hjdee
X-Gm-Gg: AZFdTZfexwpHi2rclw6ciA3QLJyNx5DdP+u6OO+VfwY7kDe14XvRJidWkwnY2cUqpGG
	0WmwhvOgzdTi1K3Unm3JAHtqpTzidBn+kSU2ecKeKhOmEXPXrvpxe3HQSx1yhUWwiFJh9WoWa4S
	6YwO+5i8VRG49bo9j2wxE4HsgIE7HR6TOuCYT4br/GkNavqF4vCUyj2NXJnwIej5vMw+Io2b82H
	NbpISVe+R858M6CHuurNiCEeMIFOuXahFnsi978oDQ9jNdKupEVRQln0qzkOBc7BebHbwv4Jw+O
	NcOicN7f9oE/Wps+RUt6GEQfoBK+olFxd+gFykhIsS3AyTZek0LMfe49msTfvrR/VG019Z2vgvl
	y6Se91QNYUhfxGR3yqN1CZ+c9mKcTHm6WaeEebeA0+Tw3rWJL4QWaYHVIzIZHfcOpn9Yt7VH/wY
	LpykXc+9yF1mPrF7jhDSqnZE8WrQwDmFTKVcl1muEt1LzD3krEdoxLyoFkt3DoHyrd43STA65qx
	vtRrlDCF2IlOrNDj2hhxlCbUeygACk4U7UoFiZQmPznzh0fzl4fCjYPffwbi/kwS6IPomjlrV/d
	uWGMixpWKPRYE1gxwdwIcngwtG4yqs3pZt9nYYA4K4jFD5t+br5EsrCZyXP24KRet9ZZhGOu0xV
	o1p0ZEDVx+owYvUURHIgFizkQMkhmX+lMnTuq7bayR2xiFvkUrJKxnqvpVxYmUPtk8RnHuX9AMy
	DNkcJsavOUtRJAPHRCZHPIrn9bjWqzBvvbiu+Z/16maMe0H6pvMsixWNvrSn7IsZDJoIsn4erGo
	kl2
X-Received: by 2002:a05:6820:1898:b0:729:2561:d6e8 with SMTP id 006d021491bc7-72ecb2e8ae9mr1853300eaf.88.1797730017737;
        Sat, 19 Dec 2026 17:26:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:12 -0700
Subject: [PATCH v6 03/16] dmaengine: sun6i: handle the last partial
 interrupt bank
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-3-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_172658_936475_3B441DCC 
X-CRM114-Status: GOOD (  14.45  )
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

The number of physical channels need not be a multiple of the number
covered by an interrupt-status register. H3 has twelve channels and
eight channels per bank. Rounding down the number of banks leaves its
channels 8 through 11 without completion handling.

Share the register dump's rounded-up bank count with the interrupt
handler. Stop processing the last bank at num_pchans so unused status
bits cannot index past the physical channel array. Use the configured
bank size for both limits and the physical channel index.

Fixes: f008db8c00c1 ("dmaengine: sun6i: Add support for Allwinner H3 (sun8i) variant")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260706065650.34B131F00A3A@smtp.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 6fc3a587d622..14daf3662aab 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -247,6 +247,11 @@ to_sun6i_desc(struct dma_async_tx_descriptor *tx)
 	return container_of(tx, struct sun6i_desc, vd.tx);
 }
 
+static u32 sun6i_dma_irq_banks(const struct sun6i_dma_dev *sdev)
+{
+	return DIV_ROUND_UP(sdev->num_pchans, sdev->cfg->num_channels_per_reg);
+}
+
 static u32 sun6i_read_irq_en(struct sun6i_dma_dev *sdev, u32 irq_reg)
 {
 	return readl(sdev->base + irq_reg * sdev->cfg->irq_stride + sdev->cfg->irq_en_offset);
@@ -269,9 +274,10 @@ static void sun6i_write_irq_stat(struct sun6i_dma_dev *sdev, u32 irq_reg, u32 st
 
 static inline void sun6i_dma_dump_com_regs(struct sun6i_dma_dev *sdev)
 {
+	u32 banks = sun6i_dma_irq_banks(sdev);
 	int i;
 
-	for (i = 0; i < DIV_ROUND_UP(sdev->num_pchans, sdev->cfg->num_channels_per_reg); i++) {
+	for (i = 0; i < banks; i++) {
 		dev_dbg(sdev->slave.dev, "Common register:\n"
 			"chan num %d\n"
 			"\tmask(%04x): 0x%08x\n"
@@ -589,12 +595,14 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 {
 	struct sun6i_dma_dev *sdev = dev_id;
+	u32 channels_per_reg = sdev->cfg->num_channels_per_reg;
+	u32 banks = sun6i_dma_irq_banks(sdev);
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
-	for (i = 0; i < sdev->num_pchans / sdev->cfg->num_channels_per_reg; i++) {
+	for (i = 0; i < banks; i++) {
 		status = sun6i_read_irq_stat(sdev, i);
 		if (!status)
 			continue;
@@ -604,8 +612,9 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 
 		sun6i_write_irq_stat(sdev, i, status);
 
-		for (j = 0; (j < sdev->cfg->num_channels_per_reg) && status; j++) {
-			pchan = sdev->pchans + i * sdev->cfg->num_channels_per_reg + j;
+		for (j = 0; status && j < channels_per_reg &&
+		     i * channels_per_reg + j < sdev->num_pchans; j++) {
+			pchan = sdev->pchans + i * channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
 				if (vchan->cyclic) {

-- 
2.53.0


