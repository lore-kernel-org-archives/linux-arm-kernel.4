Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89708606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J5RL98rP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJmWccI3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=; b=J5RL98rP3P8Tyb
	4A2ZAoGEOwGuPmSFE4Z45fu6HOcMlIRQSJFe2W30UvwI5ANEZhLbzXnnQKp534143hKXygFN9qimc
	aqC2eSEByTl/vmSXlRe3MoeFRCNf59sC0fL2uBYuVyMxdPqMeU3IHH7l9sFh8Zjyz5yYTU8odMM91
	4a+p7BzrWxscndik3Y1Y7D0KkPfdkp942amO0r1MofBDht0zuIzJ9b1xdkX+d7pj4h3pzOY8PjpBs
	rv37qHxdgGXxGdHhanojBlWbpQK9UVGslilvtEQuCzng4u4t8TsxL9b/1UPBynaEeuew/M6lQ/4GJ
	Z1z+D4HTV+iMWkqP4cKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeomw-00000004GnR-3c9f;
	Sat, 19 Dec 2026 07:23:30 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeomr-00000004GjE-0H5h
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:23:26 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-86103aaac12so632525a34.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 23:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665004; x=1798269804; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=PJmWccI3gJd1505QrAmhBxMvOBb6bDDRlUycaBeMULOKX30gzdTnl8+qaQVTmZvTTB
         XoeT8jvhlfkwkBDODKs9uJiLCFU9rnWz4Na23C+I3bRzSrCxIviL1WYcO8om0e7YT6t6
         4RO2vI+mNQmr3+SrIXxQfnSbTvYuTVFu+yVJifz0+63xPq8kXNSh+N3dr8xcL1kiI1tC
         UGPjzSKIjd/6pjnKhmonEvS9MkDKgeflBfZ/idcMZ0HQHuefxqiW1jaKqGeYzFsA1LNh
         ljtAGb/LdxhJkEhd8FMaT2ap4cYHAO2T+TLKkbFwwShwUqlhx+cjuM4N1Ydx/OP8LLMD
         x47A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665004; x=1798269804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=1cXckeeq88edVOkZkk3c0+1puLrlL8y9TXYGWbeJUzYcdbGGZSpksBx+oHhDgc5ULX
         xoHfsIkzKXea4/i9vUNhGmz3KO8G/39bBY4ZHqyVI7Tyqz0IO2ANErwc+ELhpeItT/qj
         +bdR+EH64I32FWKzA9/4n8cyMpgxORJ6RhpOTV4ufhffFgDqgO2Uez1NuKiD2o7D9cSW
         sKKwunh3f0dr1HcQ9v2Wn7lpJmSzcV3YEE5AMyBY5IBMUn0kpsUJ/Z7Yf/7Sr6mTuzt3
         6pENVPVXeO19UQ9xMSol35X6KXX4fUvwYHqabCKrd5qb8BN1XouSTAProKzle39g2XXM
         yo8w==
X-Forwarded-Encrypted: i=1; AL+hErHe7I7CPhs5uyHUJvTnrLu6/UxzEVyvsQODz01jm50/ZwPWyt916T6iUrpE3gJIZWa+1CwzsCMTfTYB0IrRRsdn@lists.infradead.org
X-Gm-Message-State: AB4q+uF05TYOdJtYHcVyqK5L44zmXfJUImzd19X+Syyty87J3MrKzhv+
	HMeK1Mr/D8ccEcVrn75ho76h3RhVJtMefiOMRveZ/sjM5MuNIhMa22W/
X-Gm-Gg: AZFdTZeYbPtsJFmJ0TgPxD0P4/TO1KPK9C+YpwAjQsyRQcuBqWxX/oSGzODe0mvEnrT
	uWeKZHJjdbIiov2TRGdQe0NR7ihiKefB/ym7NOEiriIW777+uzXYJQfcp61ZsIpqWCjpHWglSvO
	RAiht0Ee9whzRJhAHRYHyFOXe5e0arKKnxMwWUwnNxFfPd+UDla7q5j5V64FIhfTvoO1C5eerRx
	aSPqUjk/IXRBORmhSC8TVvYV8nUfHRsl6TDMxcJdng96OM2OLZhn/3lHWRNbVtezS47nGCJSrlF
	qnE9h0oZaEeTXthkGFk+js/042GPWmcZeqOgF+G6Bgi0gD3Qktu4JFbMA4CFJuDHUVTAit3idzS
	f91kxlw21FzOT+TC4fBKhEvGZYpEbQEIrJavTBS8URyMqUpVSelp6JtRqy4W39gykHw1pMc4L8P
	xKPo2JAcf0KDFIZ6i5+P4pwwy3wBtoaUqjoxlHgX0GiisrA16KFw7SwVZfpKtQ33IcLUI9fhvOJ
	jJ0dUMHneMV+urC039riGT2E1I/0SyOdZ3vNZ2J/VIXdGxln1cPoAay81NDfj4LdSWPEVC+p42X
	kU7+58oKRCjj28NWNhFMD6dt/mj2LQVtaAmQ/Voe3iGvKTF6W3xt0NLHwAzq058703qary+jaTV
	m7dV/8lm6yfeqGv7dXnGcQYk3g9G0kgsvhtjtU/SZxcK46nr0aEgbFjv4Ci+xmKR9nf+2jApofE
	L1W2Vjc+AtNKa7iVgag83+tdm3mdXCQm22sEJW2qav03nUCseAAeewjRSKMxIll6vtSgwaCHwi+
	5o=
X-Received: by 2002:a9d:6166:0:b0:864:46e2:1a3d with SMTP id 46e09a7af769-86647a3850amr1466532a34.26.1797665003915;
        Fri, 18 Dec 2026 23:23:23 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:11 -0700
Subject: [PATCH v5 6/8] dmaengine: sun4i: retain cyclic descriptors until
 callbacks drain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-6-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_232325_395743_DF8FE7FC 
X-CRM114-Status: GOOD (  15.82  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Terminating a cyclic transfer can free its descriptor while the
virt-dma tasklet still needs it. The tasklet may have a callback
pending in vc->cyclic or have already picked it up and dropped the
channel lock. Clients also have no device_synchronize callback to
wait for callbacks before releasing their own resources.

Use vchan_terminate_engine_owned_descriptors() to cancel the pending
cyclic callback and retain the active cyclic descriptor until callbacks
drain. Reclaim other engine-owned descriptors immediately, so repeated
non-cyclic aborts do not accumulate them. Leave prepared descriptors
with the client. A non-cyclic callback already running owns its
descriptor on the tasklet's private list.

The IRQ handler checks ownership under the same lock that termination
uses to detach the transfer. Once detached, the transfer cannot queue
another callback. Drain the tasklet in device_synchronize so that
termination itself remains usable in atomic context and from a callback.

On final release, dma_chan_put() calls dmaengine_synchronize() while
holding dma_list_mutex. Waiting for the tasklet can delay requests
and releases on unrelated controllers, but the core must not free
channel resources while a callback can still use them.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index d811feb5dd39..8363ecd04ba8 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -295,6 +295,13 @@ static int convert_buswidth(enum dma_slave_buswidth addr_width)
 	return (addr_width >> 1);
 }
 
+static void sun4i_dma_synchronize(struct dma_chan *chan)
+{
+	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+
+	vchan_synchronize(&vchan->vc);
+}
+
 static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
@@ -973,12 +980,15 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+	struct virt_dma_desc *retained = NULL;
 	struct sun4i_dma_pchan *pchan;
-	LIST_HEAD(head);
 	unsigned long flags;
+	LIST_HEAD(head);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 	pchan = vchan->pchan;
+	if (pchan && vchan->contract->is_cyclic)
+		retained = &vchan->contract->vd;
 
 	/*
 	 * Clearing the configuration register will halt the pchan. Interrupts
@@ -998,9 +1008,9 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan->pchan = NULL;
 	vchan->contract = NULL;
 
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* A tasklet may already be using the active cyclic descriptor. */
+	vchan_terminate_engine_owned_descriptors(&vchan->vc, retained, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
-
 	vchan_dma_desc_free_list(&vchan->vc, &head);
 
 	return 0;
@@ -1287,6 +1297,7 @@ static int sun4i_dma_probe(struct platform_device *pdev)
 	priv->slave.device_prep_dma_cyclic	= sun4i_dma_prep_dma_cyclic;
 	priv->slave.device_config		= sun4i_dma_config;
 	priv->slave.device_terminate_all	= sun4i_dma_terminate_all;
+	priv->slave.device_synchronize	= sun4i_dma_synchronize;
 	priv->slave.copy_align			= 2;
 	priv->slave.src_addr_widths		= BIT(DMA_SLAVE_BUSWIDTH_1_BYTE) |
 						  BIT(DMA_SLAVE_BUSWIDTH_2_BYTES) |

-- 
2.53.0


