Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BA5606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 06:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fNP66mOy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2asrO4P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nwpQwTqcfxsqVl93rEc1rIuh2rl36fJeDKxsZRmMhlk=; b=fNP66mOy6qQUs3
	k90VlaTGe4ptTLdYPE9z5ZWg3NfZScqPnbAV9/A7V1I4JzoiQ10IxJ6mDyqkBocbMQH3+F/mmH8Co
	1uzypkjbo89yjfF3HG3NjaqE48CoAy0g9gXkEgKN7XPpOUAdQx2D53YhEI5qeSZ33lT/EiDv5aSi+
	Xg/nk6NxS/CrLs3RJPY9+WMs/wAGGKoryGXa7EDw9YvJ1bY1ZT0PTO5ui9x9lVv1TqKUmzJv44791
	bwnlYZ6NVMVsBsGE0RWv1fg6GByHSGNWN8BGxRZwXwIY0EwYkz9hPdsXNPBEyO74u5FK/itNlIYYJ
	xyFmlRA089PEVKxF3wcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0PA-0000000DfbA-2vgb;
	Thu, 03 Dec 2026 06:34:56 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0P7-0000000DfZN-0gTg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 06:34:54 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8b5a6f2f27fso5433870b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 22:34:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279692; x=1796884492; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nwpQwTqcfxsqVl93rEc1rIuh2rl36fJeDKxsZRmMhlk=;
        b=e2asrO4P0dMAxSVchG65gNhQctRQ9bt9e8RzdVkYKMaRsAbDrLsTBpo14HY3lTfYtz
         /INQidJzFtnNMisK7TuT2CZ/ENPElkFI4ZEAgKDFw9S38TMStdX1+nkS0Pf+EjzxsMso
         1eMVShAo+aWXCqnEfxoT6QyVkfcDh3VzLu4lpzfFWalf1c1Ur+ecHMkRdUIYxTI7BTzx
         DD9Dv5nVZvqMm+gMxNUTEPQ72KLQJr9u/jKsQLqEy2+CSX1LJy1QCOEPVbbVTa+dJ2DI
         z71kJ31/FxaZyLoPqCfspo7ogNSf/QiWj9XXyM0LS1zDZ49aQUbAptbL5OQv45eJ3eq3
         5LkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279692; x=1796884492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nwpQwTqcfxsqVl93rEc1rIuh2rl36fJeDKxsZRmMhlk=;
        b=H/FCNQch6Xc8fPysGbKSCP17PHTIZKPTGrCRdywXGSAW+wmiSSghNqZpp3/yOCVd37
         MwXvwni87Fg1dmdwHXT4jsMebHQfUqqylOHvXIliRsHxZobQkeoXVtTgT47nWZhQImaL
         l/KrlfdtFmPNybpFRFTLEX2sSn9s99R5kdviH1TwvOQFmKI/uxs8LsnxclR/an7vcSLG
         qrKYoNgy/ucZOYInpgpxUmPKMTmb0U58D6QK6KHcJkNCcyQK8dQe7mSMoGfFRWw0V78/
         LjzRLVja9RVEcU0S43xjg3tWm6ZC72BI0rE8rLMvs2WJURRTLa3UtUG646hcHJoaFopp
         tlwQ==
X-Forwarded-Encrypted: i=1; AL+hErEEALKBfO7hDdUcZHsAQ6HBwC7bgnqlmNVB4D/edD2pwcyykCfgggvHIzMn4ChNdWXOHtiGfyK1sgbey7/KjSFX@lists.infradead.org
X-Gm-Message-State: APuU4Z8Z3Uia9TZZ5ewF0cz510A9LAxYqsZ2xriusQcU7F7odnYlhOVA
	BI/a1rQ+YXjNCSvWiTkeAfil7iDKdfQH0cV0VkoXUpy4CXa+bpYLF1Yn
X-Gm-Gg: AZFdTZfklhIxzErz8R6Bn71K4k+8pAIAi5d2Ons181DHIcCXldzn+2FKI+pRL7NrBni
	A5rPvj1nOoquKwf97YacTtUn0tvv80iiQa5P37dvM1JRpSQoIOLMRaTIwP0NUL2tKZgcrf8Jtx3
	w+PlH0HOiXlNx1l++3ycef1Weh1G0YitDQodj1w+VcEJJg7G+WGFaI2aQolCiYIJTlLru4mqcMw
	FD+HfG+rxjoe/FxaofOfQ14o6B/fjACypcvrvzNzd12Lp2CKpoSLeCAGshjqicCWLAh/tTgcDBu
	qhMFy5Q3kiqTUUpMcqb+qd5FIXTRcjWyrOCtABL4+Cw4V/sgQzSXQRMH0C9Lev4Y9EpnwaL6kFK
	lzy/egS4f1Jx7KrSnYYRlcco+hL5RvGVp8GmV+AIS9RbEVq+w98Wnp81MbF2QfoYITENkAl8t2b
	eovtSLNC9j9vyu+SlMTjWS8ZH4Al0S/ks2A7p6espB17mRMUZcaXsOjzzpD4vTgirr73gj9Rn+r
	s91ekSb4w++Zte7quGMVJa04N/vhSnxMYgGGGw+A9fP8z2YRFLDlRiJLls3EW686z4e1GZE8mq8
	RTsBxzB3i3dKQslCSvIYGTFJnQS0kJ2DqCIpNahsqVw1eWCqsUvmdvudQeBbnTJqGDYGA6IQRno
	0uPebGMZ3QwmnuTZ7bB9gqO9fMEHRR74boPIdgdKz9/uwbw==
X-Received: by 2002:a05:6a21:115:b0:3e2:a07b:f383 with SMTP id adf61e73a8af0-4014e752d44mr46292037637.70.1796279692131;
        Wed, 02 Dec 2026 22:34:52 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1e2f3sm22767820b3a.54.2026.12.02.22.34.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:34:51 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	linux-sound@vger.kernel.org,
	Kees Cook <kees+treewide@kernel.org>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/2] ASoC: bcm2835-i2s: Remove redundant clock start/stop in trigger path
Date: Thu,  3 Dec 2026 13:34:33 +0700
Message-ID: <20261203063435.13517-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203063435.13517-1-phucduc.bui@gmail.com>
References: <20261203063435.13517-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_223453_223471_ABC6DD1A 
X-CRM114-Status: GOOD (  17.10  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

bcm2835_i2s_stop() is called from .trigger and .shutdown, and stops
the clock when the DAI is no longer active and SND_SOC_DAIFMT_CONT is
not set. In .trigger the DAI is always active, so the clock is never
stopped there. In .shutdown, bcm2835_i2s_shutdown() stops the clock
itself right after calling bcm2835_i2s_stop() once no stream is left.
The check in bcm2835_i2s_stop() is therefore not needed and can be
removed.

Likewise, the bcm2835_i2s_start_clock() call in .trigger has no
effect, as the clock has already been started in .hw_params and is
not stopped before the stream is started.

Remove both, which also keeps clk_prepare_enable() and
clk_disable_unprepare(), which may sleep, out of the atomic .trigger
callback. Drop the now unused dai argument of bcm2835_i2s_stop() and
the outdated comment in bcm2835_i2s_shutdown().

No functional change intended.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/bcm/bcm2835-i2s.c | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/sound/soc/bcm/bcm2835-i2s.c b/sound/soc/bcm/bcm2835-i2s.c
index 8702f1d062df..68be1ded6f93 100644
--- a/sound/soc/bcm/bcm2835-i2s.c
+++ b/sound/soc/bcm/bcm2835-i2s.c
@@ -639,8 +639,7 @@ static int bcm2835_i2s_prepare(struct snd_pcm_substream *substream,
 }
 
 static void bcm2835_i2s_stop(struct bcm2835_i2s_dev *dev,
-		struct snd_pcm_substream *substream,
-		struct snd_soc_dai *dai)
+			     struct snd_pcm_substream *substream)
 {
 	uint32_t mask;
 
@@ -651,10 +650,6 @@ static void bcm2835_i2s_stop(struct bcm2835_i2s_dev *dev,
 
 	regmap_update_bits(dev->i2s_regmap,
 			BCM2835_I2S_CS_A_REG, mask, 0);
-
-	/* Stop also the clock when not SND_SOC_DAIFMT_CONT */
-	if (!snd_soc_dai_active(dai) && !(dev->fmt & SND_SOC_DAIFMT_CONT))
-		bcm2835_i2s_stop_clock(dev);
 }
 
 static int bcm2835_i2s_trigger(struct snd_pcm_substream *substream, int cmd,
@@ -667,7 +662,6 @@ static int bcm2835_i2s_trigger(struct snd_pcm_substream *substream, int cmd,
 	case SNDRV_PCM_TRIGGER_START:
 	case SNDRV_PCM_TRIGGER_RESUME:
 	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
-		bcm2835_i2s_start_clock(dev);
 
 		if (substream->stream == SNDRV_PCM_STREAM_CAPTURE)
 			mask = BCM2835_I2S_RXON;
@@ -681,7 +675,7 @@ static int bcm2835_i2s_trigger(struct snd_pcm_substream *substream, int cmd,
 	case SNDRV_PCM_TRIGGER_STOP:
 	case SNDRV_PCM_TRIGGER_SUSPEND:
 	case SNDRV_PCM_TRIGGER_PAUSE_PUSH:
-		bcm2835_i2s_stop(dev, substream, dai);
+		bcm2835_i2s_stop(dev, substream);
 		break;
 	default:
 		return -EINVAL;
@@ -720,7 +714,7 @@ static void bcm2835_i2s_shutdown(struct snd_pcm_substream *substream,
 {
 	struct bcm2835_i2s_dev *dev = snd_soc_dai_get_drvdata(dai);
 
-	bcm2835_i2s_stop(dev, substream, dai);
+	bcm2835_i2s_stop(dev, substream);
 
 	/* If both streams are stopped, disable module and clock */
 	if (snd_soc_dai_active(dai))
@@ -730,10 +724,6 @@ static void bcm2835_i2s_shutdown(struct snd_pcm_substream *substream,
 	regmap_update_bits(dev->i2s_regmap, BCM2835_I2S_CS_A_REG,
 			BCM2835_I2S_EN, 0);
 
-	/*
-	 * Stopping clock is necessary, because stop does
-	 * not stop the clock when SND_SOC_DAIFMT_CONT
-	 */
 	bcm2835_i2s_stop_clock(dev);
 }
 
-- 
2.43.0


