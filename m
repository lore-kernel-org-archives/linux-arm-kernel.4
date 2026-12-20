Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576BF606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pRpxLwLS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4SkftIr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5PzmtGzoVanb81iJon3UFZnh56F7RiugbnQO5Nux8gc=; b=pRpxLwLSZn3Pab
	RYegcWkTdV9CKQO11+qLZrkbUn+r6lrZg2MVHvfYHiRC26zjLahm55zGBCD2FmsrrKy9FeD/nGMYU
	EcW5me8fywYyfhdAq9AglpwdG3KJZ8IPUlomtTMqNZcY6MqA2JYO0k5wybUsFQkHuxHyPaCOgPD1V
	Yx5eabnAhR9AGUO/WAZWFlOnCfoFt0CD1f7Hrz6z+yEXgWmLhV7HPlB/sAUeCJPBONUpU/dlmwTbL
	1YwJ+g4q4UomTpAf313qFdTpWodMjQzjLdtplbgHnHxqIRzXOuf25NSNnIXyGJKMr2xRTvMakGi3J
	Hle5wiTvRJR69ACvdeyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5ig-00000005YIv-2WaT;
	Sun, 20 Dec 2026 01:28:14 +0000
Received: from mail-oo1-xc35.google.com ([2607:f8b0:4864:20::c35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hh-00000005XeW-3Ab0
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:27:15 +0000
Received: by mail-oo1-xc35.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso1919564eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730033; x=1798334833; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PzmtGzoVanb81iJon3UFZnh56F7RiugbnQO5Nux8gc=;
        b=W4SkftIrIjEq0JYBpEwSCfRW9tUxK/2qrrbhJu6VWfon/8nQksOc5gui6t7PY0XIgp
         5aioQR6bleQLdbVKiizsambCfGETtG98kBZfQq9LAVttGPyOXg+y/FYYNIvEigyiCC/r
         ZkU8q7WtVdJasxJ55YELDsFaOnM2IoKFiN/zYT3enJiUM4HkDmg7c4e4ugYcxH3Qx3tL
         E7HQ1fF1+vfeOBf11EjxfsnAgWWnnfX7z9KsHIc7yvwg5yXqKLPT4xZUV8myg+emhe/9
         waqmsJ/zn3kjQEchJ75EaZreY9g8jPGd+q5+dZflSVV4fg07GAjH7wiwraAnuOnIkpo/
         SdYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730033; x=1798334833;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5PzmtGzoVanb81iJon3UFZnh56F7RiugbnQO5Nux8gc=;
        b=CzE6oNvpP8HzFEfEa7sggTDZVzW4vyaMx+8F1CPXg49MMhAz1elHUb440Onr5mVwgo
         OTLXXwqtVOiB3HKEcmEpeAmeBNnwrKiNgsaohOeq5P8WXB1+JrMnI1LoOwfwy60UOSKk
         cP7P0tptVQAv6KzSyXNUb2ucjUi32fsLvfojOQQ+JrJ/y49n3Qt44mhJWG6AEfCcSxHD
         BoAx1mGvrJGx99aAIizcA21CDS1uk0wJvkA/zLUy4xFGomy3DFumZsMoiaiAnTX2ojzO
         4wV29GI/xM+hqSWqA2IwTqRZpy3rJU3lwl3Z76kgAtpXSQeI8nTmwRPpBeZyfjbousiV
         HSKg==
X-Forwarded-Encrypted: i=1; AL+hErFfeEh0lRpLd1Oxd+XDYO9lfPzA9EG7tcJD9NtsR2mTDG8aKaJfTKfwPOQO8YydaPzUVh2ZM7de12DelFmB9N7X@lists.infradead.org
X-Gm-Message-State: AB4q+uEDc9whlMiZaP9EauS3oqBujhAD/BLRRBNm/yyYO7VUfpAr8AE6
	QT3A0g44OVxEM02WpDbczAT46mUihhlh9TuZVwwrWEwhRaBe73e3uvid
X-Gm-Gg: AZFdTZe7cC/ndT5+vdwScMAICSTCk6u0fMREVhHhT0DmzznZNDxOuDAG7ewozt8ybJD
	hkhKXm4/Kpo2DEoVI+ypqpfyUE4X9tNG8PpE2XNRcM+zqI0g+34NO3dbWTyB29mQ76KiH7L+IoS
	XK4C4fUOb8nQ/QKG1rnnFD+gSIk6TwxFLHpeY6AKNOHAcVhJUa0Krn3AsNLDShndDL24lEYMFe6
	e8ndD2N2M5006z2OKK8yvxmBASfw3RjodHtOX3U7LdaSj++luDP+bJaZzjnmnMh4O6GkWRGFJOY
	V0vugLlq2A8Ew5WraqeVFvsornmtiZEwDjoulrh4FECJQau7L+H0Apqslcx80H2jawKRJnyM0fK
	4gtLxleVPi9CrRTv1I0J1kXFZXopYUa2Wzh48NZhIqNCSMplNQu2RjhycH0O3hW596N6VSN5BxH
	OZS7vXJKs/IOQhNMuKyOp5bpkXilqxcz/gMwE2cGtBJ1LeRMXNJGwISOg0yDoBxsjyP1dsm3quJ
	vvbd/U3BBc2gqqOQkeIj1xlykB0GWCK1uy38JYHbrKxqvMu5Mi7BlUuYy1UN/qj+k9SvczAuzjP
	JzffvfN/IpJ5Tc1jVXxrJoegxJ7EvUeataJL+/0pWiGpMG/i8WUVl769eZjtThmPq1T1WVX1IgC
	gH1zUiLyxFTJAxJkPMQCkRdQnyQpn7gHTeTeoGFFCcH4eam1dxSn76gZFxCJEXz7Dvr1015z8aB
	N1K3rxJPG2tuJAQRZ/8A+9QHu7CNGjFFtJWjQfMQTQui/2SXRWL35wn2HulDfvV1l+XJ0RP2mGc
	+gT
X-Received: by 2002:a05:6820:1899:b0:71a:fec1:da41 with SMTP id 006d021491bc7-72ecad222e9mr1850713eaf.37.1797730032971;
        Sat, 19 Dec 2026 17:27:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:25 -0700
Subject: [PATCH v6 16/16] dmaengine: sun6i: keep transfer status queries
 local to the channel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-16-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_172714_258798_B09E43C7 
X-CRM114-Status: GOOD (  14.67  )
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

Polling a long scatterlist can delay interrupt handling and starts
on unrelated physical channels while the driver retries the register
snapshot or walks the link chain under the controller lock.

Assignment, completion and termination already take both the device
and virtual channel locks. Take the virtual channel lock when pausing
as well, in the same order as resume. Holding that lock alone then
keeps the physical channel and descriptor stable throughout a status
query and serializes the query with pause and resume.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 71761f549de2..9ca4d32db6f2 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -219,7 +219,9 @@ struct sun6i_dma_dev {
 	struct clk		*clk_mbus;
 	int			irq;
 	/*
-	 * Physical channels, pending list and registers; nests outside vc.lock.
+	 * Physical channel assignment, pending list and shared registers.
+	 * Nest outside vc.lock when changing ownership or pause state so
+	 * tx_status can sample its own channel under vc.lock alone.
 	 * virt-dma also takes vc.lock independently for its lists and cookies.
 	 */
 	spinlock_t		lock;
@@ -973,6 +975,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
 	vchan->paused = true;
 	pchan = vchan->phy;
 	if (pchan) {
@@ -983,6 +986,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	} else {
 		list_del_init(&vchan->node);
 	}
+	spin_unlock(&vchan->vc.lock);
 	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return 0;
@@ -1094,15 +1098,13 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   dma_cookie_t cookie,
 					   struct dma_tx_state *state)
 {
-	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
 	enum dma_status ret;
 	unsigned long flags;
 	size_t bytes;
 
-	spin_lock_irqsave(&sdev->lock, flags);
-	spin_lock(&vchan->vc.lock);
+	spin_lock_irqsave(&vchan->vc.lock, flags);
 	ret = dma_cookie_status(chan, cookie, state);
 	if (ret == DMA_IN_PROGRESS && vchan->paused)
 		ret = DMA_PAUSED;
@@ -1117,8 +1119,7 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 
 	dma_set_residue(state, bytes);
 out:
-	spin_unlock(&vchan->vc.lock);
-	spin_unlock_irqrestore(&sdev->lock, flags);
+	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	return ret;
 }

-- 
2.53.0


