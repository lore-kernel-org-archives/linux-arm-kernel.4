Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735B2606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UgDEK1Id;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igsm6OPx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XjAsnTglYoAPYtGAuXUjdH8QN16YxlWtzILi6I4XHfw=; b=UgDEK1IdA6Y60N
	xwwyTZQGNiq1yI7jz0YKijsemJjHp9AKoZQkfyKbBnn+D3OCwXw+1ccy/hl8UUaXLY/ujTBHnblJ2
	wgAN1t2zex5ktZwF+aiXqnYOS+305HEJEYujVf/Ulr4tuX5fYrETVFdCXp57hhpzQnlob/KWl+asU
	99REduBCT6KKY8IWSvSGBRHd0UptD5ll8HcNX62c+Pjz9ZvYoF8cq7nviitwmO359l9LXWpB8UaPw
	NasYkkfZY3lBzNSYG96uw0E7bvai2CZcazUGdmAMXTtXYtP4KunX1S9wt2xNfART/d5kDOG1iMxcz
	r09xvbwWcc9CHWFFbUog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5ha-00000005XUT-2N41;
	Sun, 20 Dec 2026 01:27:06 +0000
Received: from mail-oa1-x2d.google.com ([2001:4860:4864:20::2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hR-00000005XQ6-3Afb
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:27:00 +0000
Received: by mail-oa1-x2d.google.com with SMTP id 586e51a60fabf-50a5ee7e950so1515011fac.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730017; x=1798334817; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjAsnTglYoAPYtGAuXUjdH8QN16YxlWtzILi6I4XHfw=;
        b=igsm6OPx248nuLIjfsdJkf1/JOUK8QM33ger18lUyXQcRVAu887gjfMSRboj9m2T6Y
         8V6nIPzqSsxXqXUKH1CQVpcKJ2z6ACG0ZIYzOm0W5m+KQiyfo0y/oRPGXlmW5nS173kc
         DAu6MclNUopOldHsPjT8UBkElauHt2Tbmc3/HQgketxuiIeUv9TRUlVZRlq30dmRh/73
         OXfvdE91VrDUFazOonPyA0AqOGpQTJKjv/hY9pmx8nsQO03vbW8b/qcpc632TXY3DocQ
         OeSlX0dH69aodoFpbUz2QaURb753bmqfS7jZkmNuFf1aW7h6/a78auZ2uy23uasIy8Ps
         WzEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730017; x=1798334817;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjAsnTglYoAPYtGAuXUjdH8QN16YxlWtzILi6I4XHfw=;
        b=pn8JeOK1cmGIj5tbajF3rNLOi7eBs0fuwtXNy5yN9+XQB0Wl2SZ9TdsDx8BQHDDrzJ
         ZPJVfPvgzkX/SHiHNTbC0Nhn5iAMy+v8qJZLu5rRIexnO35YPuXECIesC2ah3ghXO6VC
         5M6ejhKgVQ0Zgv4IEkMyK7x80jmwv9+WT39nzuIlOB9dB3MaSM9C1B7HJPO8ky0lBw6a
         jSVADLbbyjjtvty7jPtAp3O69Ic67/XxF4zfAkWB6B0HFCbWYkD3bRjN7aL+ghkaA/Tt
         CGO3M902uTdUD02YD0oaAM4TMDxb7AtGVF+k87cYUUojWUUlOoC09FDv0Lk7Ui9wTUXQ
         0ycA==
X-Forwarded-Encrypted: i=1; AL+hErECeJryh5Tk+fBF2PoLzzRslM24K1GVRIiIcwDfLifN2iVo8xffczi1xzlwTsxverGxMPe+38I0vK+fM08m5ifX@lists.infradead.org
X-Gm-Message-State: AB4q+uFeK1V3CBiz3iyba5D+IQH+QKg7PpAQW5/OuPFxWzn053CBKO7G
	np8ldnr5J4LpVtx01U8c2dA+einDpEFRwXhP4hrCYX2BmF//kmr3dYWE
X-Gm-Gg: AZFdTZeNxuTiEC3kGdCCCLrTyHsghcNc4G6rom6gE94iQ6sr8EceoJEotShkC2xWFCF
	q6dm4K5vnsvXUAWyg9pFqZD5go4tpeJWxcZnu8KJv+4bajLfTMP/uW0LMqSa6p+ln7wwJ9et09l
	7ufiJXq49QKJWVzoPZtqDIitAeYlKBxQ7YDSTFmf8QY3LNZnEtCbO0XBy30I6N6tkfXB76jJz6L
	pqKBNGaqjKWlByBihr+KutH5h0Ik74BHn21mnTyQC+6xbd6FbKXCONm9j13h13nu5q/bgrc9GIL
	IJU5yVP5jIMReoOWuGUeBl8fmqXE9rYtrrwtsbIDkppldvLAINuKXDV1gzmuRjFnuPdqYqWf/j9
	IGxPprF02E/K5ZUPuu/ecdNqkn6L+FO2abz3grA2KeUHXCdY0coKY99uBpWgnv+BpUjDjFq1adQ
	LXMN7a8fvNmn21Ea/CsQHORdSsImc9F4Of5fd35NkqqI86HiJKqNbv7PuNVG2CUB/Xp1g6HbOSa
	WAT3d02cOCzT5Qc1Hj9b81/525i3RA+KabvGSEmqlsm1tnffVoo/jY8Csxt78h+1Z9rHbW7MT7m
	lBCOOcPbvYRzbrr7Lfmc++NGhDonpLwFiE8K7lMj3Tm2PghYIwut9OzZwNxCX5KjmLhMRECQjbt
	JpZBdm3wtqv18znSKNYEsDL8jJYWXviSovscjA/09ROQtTodnsDbWsqumwy/Imk+y1CZD87pupq
	EJXxYqvcTtNGo7Daq/03uSOnCSQvxoqU5SHz+Ws3luj8CWzZfLakWVayxwnJzcYI6Sg9i7S5lvz
	Fn9
X-Received: by 2002:a05:6820:188e:b0:726:96af:b8d with SMTP id 006d021491bc7-72ee2be37fbmr1629063eaf.85.1797730016675;
        Sat, 19 Dec 2026 17:26:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:11 -0700
Subject: [PATCH v6 02/16] dmaengine: sun6i: fix physical channel index in
 interrupt handler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-2-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_172657_812314_EEA11281 
X-CRM114-Status: GOOD (  13.85  )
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

From: Hongling Zeng <zenghongling@kylinos.cn>

The interrupt handler iterates over register banks in the outer loop,
but the physical channel lookup uses only the inner loop index. It
therefore handles every bank as if it belonged to the first channels.

For controllers with eight channels per bank, interrupts from channels
8 and above are routed to channels 0-7. On A733, each bank covers one
channel, so every interrupt is routed to channel 0. This can falsely
complete descriptors for unrelated channels and corrupt their data.

Use the absolute channel index, calculated from the bank number and the
controller's configured number of channels per bank.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
[james: use the configured bank size and describe the A733 case]
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 495bf2e239de..6fc3a587d622 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -605,7 +605,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 		sun6i_write_irq_stat(sdev, i, status);
 
 		for (j = 0; (j < sdev->cfg->num_channels_per_reg) && status; j++) {
-			pchan = sdev->pchans + j;
+			pchan = sdev->pchans + i * sdev->cfg->num_channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
 				if (vchan->cyclic) {

-- 
2.53.0


