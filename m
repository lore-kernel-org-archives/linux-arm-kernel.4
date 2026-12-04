Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA37606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 03:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yYfrNt2G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFWhFtHv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LRz96CZzCUp+vQpzdqDZoVKV+pxI82gj+QGoeeGgUcU=; b=yYfrNt2GMPpLZt
	yBufOdUPrIPaCLuTufyMonyBPzmTTNldbHBxWgNlTyDUHwMfqxq1sGi9LyK6PzROQEa7OAllYV9mv
	pnk4TW2A1mVEK4iauMTx4jeovx3UrUVQdZGUJ9OKxdtQ4Z2dwhzottZMMVhDDf146k7GxJQuWee+z
	wnXILCRad6smGxrTxluvFTRdVrJML+6IqtdY/uFfVXLOFhYQvfK9hFb3F4+scl5ZjNtM1JpbH5Y9C
	zehWLmAdqJ6jabDaty3WEhmYVdKFE6OYvRBt0lpoFgDAkintJ5svLFIPKPogVK/qfKM+RQSEWMXM0
	aecnNHEZcZX+9X2dqquQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJoA-0000000GU9B-3ced;
	Fri, 04 Dec 2026 03:18:02 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJnz-0000000GU5N-0UDO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 03:18:00 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso254405a91.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 19:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354270; x=1796959070; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LRz96CZzCUp+vQpzdqDZoVKV+pxI82gj+QGoeeGgUcU=;
        b=OFWhFtHvSZkT6qI6Ykrf06iy5L+MQLU8qcJFpb5owwFZfwmErGWZnYfuUHfev7rvNQ
         kUP1ou9VL97J1gXzDhvp+IMGKH3GVW++Nczi2uAMVOsUbNJsvd6PSKEE4pglQo9iQmlt
         AbQCDEXU75Nq8VpbfaNTDIZiLXi+lMh2ubnhX4bpZaUxWuCdh2xtX77Pu/V3TYcOXOYQ
         2gJVjp/FNMg+0yCUMgsy0L9pX+GYM7q6CBunueaVHHwA5mDcxHUXsMe3bvBlcEF8tyPu
         U4lkPs3VPZkFGhzXi1SuaFwkeOHIBzk3x1tjpR0tycKHMz+LHFo250sk7rF6be+5KKlX
         SaXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354270; x=1796959070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LRz96CZzCUp+vQpzdqDZoVKV+pxI82gj+QGoeeGgUcU=;
        b=xQP5R2c58w75BqyptnZKg0dPIHrK/BgyakUEaXnLqw0e/4I6Krd+3E05FPrDn/VLZD
         kyn8g7r5dh/NqUOefcf9p4yL4S2rxN6463/I5i/VLTPR3UKbCpi22IVkWbvFBVehsG2n
         nsoJMuWSmwoMeChn3dDheBnYSqWpf6wXfwcsl1oB09pqJDFlleA00xdon+xfp+9/LQo9
         xOmjQaoEJX28Ike4w1ZiD1+oee4hneD+BU0n5QlqHcJW2kDdi/gcxxmOEpijxhZMKJ2j
         7dXR1UZGiOkLKreuUvsL0ZND5JBhut3KkSatJ4vrRuecQctzEr3GuUFwkVCbFaXjmQLu
         6ntQ==
X-Forwarded-Encrypted: i=1; AL+hErE1yFZdYAC5+3dOYD7G8MWPQ1lh9r8q5GXSceSbRXIwIJ1JoQFYpokqyXMidZpH3ScwBxv4HlIXnFG5ySME9OHP@lists.infradead.org
X-Gm-Message-State: APuU4Z/7GYanf53KE56JYQDj/DmHO+V1AC7amW7CF+vnp1bl83974XRy
	zzIJqqvFQvbXegVFhUapU6fTA269PRGlYWPWCTCGPRwRZ2zDzXvpLZDY
X-Gm-Gg: AZFdTZflCO/1XqsqqvpnltvJkfQFlDgA5zW28+0EYK4VInzlthNnEVzlyB1xtUyNAG0
	dfDI4faoDOPtVMKUlHYMkNaI2GftpXBXD2RJdJyUvuZTShv92e27AOp/UWCVtlxbfYkdTLOnDLy
	VugUJ9HGc5PYJabrvOId6MfWXazigbT6uqUNf2FDXskgB0BHL2vfNrhNUJKOMRrIX6759gFdmnp
	jG39P+A32Pp6Sg5OaDavtGUsQwlcTn+l0fdqPLJbXcVKst3kM58yF+4FRkLAmuodeKat3apSU30
	FOePKjVCTCX/gtkw8tAywgpjZLWJHOqOZyrjNhkly3LaJqVbl/vrV2re5c58nVsOPl7LmbsAca5
	dmbRObCq2reBmL4m9N/hxqBUDXtng4CuPKaMCWoOxFYW+3LInClZApOjidFgStxFNiCEpQUCcoe
	xRrcA2roDnAtGBLGuIXLwIb4McyVLAYfjL60kBOdME4T0jhDwGyrK4Mb8bxsiJxBC6Bgv7guP6Y
	3gbJLVy8pe43YL/BecMmLBiqN2e2dbdrbSQQqTMvfswQjCkSuG+xQevWt4XMQun27bT/jzCBn5i
	byFBHe0NPKAXweHcnDNC/BKamHQU7ZLmMHMcFjpmvwtQUzvKETf3q2yp4yuofJX8uclfySvQLSt
	DfX/RQYLn0HrkcQhV0sN/zrmLFv1qGRM2jQVPRWZg4ercFFnBx26SknxDJ69USApWbw==
X-Received: by 2002:a17:90b:2dc5:b0:3ae:8106:6074 with SMTP id 98e67ed59e1d1-3b5e0693f8bmr590094a91.16.1796354270114;
        Thu, 03 Dec 2026 19:17:50 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de2aeab8sm602899a91.1.2026.12.03.19.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:17:49 -0800 (PST)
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
Subject: [PATCH v2 2/2] ASoC: bcm2835-i2s: Check clock enable return value
Date: Fri,  4 Dec 2026 10:17:16 +0700
Message-ID: <20261204031716.9685-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204031716.9685-1-phucduc.bui@gmail.com>
References: <20261204031716.9685-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191759_153628_FF6C8A78 
X-CRM114-Status: GOOD (  18.76  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

bcm2835_i2s_start_clock() ignores the return value of
clk_prepare_enable() and marks the clock as prepared even on failure,
so bcm2835_i2s_stop_clock() later disables a clock that was never
enabled.

Return the error and only set clk_prepared on success. Propagate it
from .hw_params and .prepare, and skip clearing the FIFOs when the
clock cannot be enabled.

Fixes: 517e7a1537ae ("ASoC: bcm2835: move to use the clock framework")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes in v2: 
 - Change bcm2835_i2s_clear_fifos() to return int and propagate 
   the error to its callers.

 sound/soc/bcm/bcm2835-i2s.c | 42 ++++++++++++++++++++++++++-----------
 1 file changed, 30 insertions(+), 12 deletions(-)

diff --git a/sound/soc/bcm/bcm2835-i2s.c b/sound/soc/bcm/bcm2835-i2s.c
index 68be1ded6f93..385e2ba803b8 100644
--- a/sound/soc/bcm/bcm2835-i2s.c
+++ b/sound/soc/bcm/bcm2835-i2s.c
@@ -125,22 +125,29 @@ struct bcm2835_i2s_dev {
 	int					clk_rate;
 };
 
-static void bcm2835_i2s_start_clock(struct bcm2835_i2s_dev *dev)
+static int bcm2835_i2s_start_clock(struct bcm2835_i2s_dev *dev)
 {
 	unsigned int provider = dev->fmt & SND_SOC_DAIFMT_CLOCK_PROVIDER_MASK;
+	int ret;
 
 	if (dev->clk_prepared)
-		return;
+		return 0;
 
 	switch (provider) {
 	case SND_SOC_DAIFMT_BP_FP:
 	case SND_SOC_DAIFMT_BP_FC:
-		clk_prepare_enable(dev->clk);
+		ret = clk_prepare_enable(dev->clk);
+		if (ret) {
+			dev_err(dev->dev, "Failed to enable clock: %d\n", ret);
+			return ret;
+		}
 		dev->clk_prepared = true;
 		break;
 	default:
 		break;
 	}
+
+	return 0;
 }
 
 static void bcm2835_i2s_stop_clock(struct bcm2835_i2s_dev *dev)
@@ -150,10 +157,11 @@ static void bcm2835_i2s_stop_clock(struct bcm2835_i2s_dev *dev)
 	dev->clk_prepared = false;
 }
 
-static void bcm2835_i2s_clear_fifos(struct bcm2835_i2s_dev *dev,
-				    bool tx, bool rx)
+static int bcm2835_i2s_clear_fifos(struct bcm2835_i2s_dev *dev,
+				   bool tx, bool rx)
 {
 	int timeout = 1000;
+	int ret;
 	uint32_t syncval;
 	uint32_t csreg;
 	uint32_t i2s_active_state;
@@ -173,8 +181,11 @@ static void bcm2835_i2s_clear_fifos(struct bcm2835_i2s_dev *dev,
 
 	/* Start clock if not running */
 	clk_was_prepared = dev->clk_prepared;
-	if (!clk_was_prepared)
-		bcm2835_i2s_start_clock(dev);
+	if (!clk_was_prepared) {
+		ret = bcm2835_i2s_start_clock(dev);
+		if (ret)
+			return ret;
+	}
 
 	/* Stop I2S module */
 	regmap_update_bits(dev->i2s_regmap, BCM2835_I2S_CS_A_REG, off, 0);
@@ -214,6 +225,8 @@ static void bcm2835_i2s_clear_fifos(struct bcm2835_i2s_dev *dev,
 	/* Restore I2S state */
 	regmap_update_bits(dev->i2s_regmap, BCM2835_I2S_CS_A_REG,
 			BCM2835_I2S_RXON | BCM2835_I2S_TXON, i2s_active_state);
+
+	return 0;
 }
 
 static int bcm2835_i2s_set_dai_fmt(struct snd_soc_dai *dai,
@@ -424,7 +437,9 @@ static int bcm2835_i2s_hw_params(struct snd_pcm_substream *substream,
 			dev->clk_rate = bclk_rate;
 		}
 
-		bcm2835_i2s_start_clock(dev);
+		ret = bcm2835_i2s_start_clock(dev);
+		if (ret)
+			return ret;
 	}
 
 	/* Setup the frame format */
@@ -589,7 +604,9 @@ static int bcm2835_i2s_hw_params(struct snd_pcm_substream *substream,
 			| BCM2835_I2S_RX(0x20), 0xffffffff);
 
 	/* Clear FIFOs */
-	bcm2835_i2s_clear_fifos(dev, true, true);
+	ret = bcm2835_i2s_clear_fifos(dev, true, true);
+	if (ret)
+		return ret;
 
 	dev_dbg(dev->dev,
 		"slots: %d width: %d rx mask: 0x%02x tx_mask: 0x%02x\n",
@@ -619,6 +636,7 @@ static int bcm2835_i2s_prepare(struct snd_pcm_substream *substream,
 {
 	struct bcm2835_i2s_dev *dev = snd_soc_dai_get_drvdata(dai);
 	uint32_t cs_reg;
+	int ret = 0;
 
 	/*
 	 * Clear both FIFOs if the one that should be started
@@ -630,12 +648,12 @@ static int bcm2835_i2s_prepare(struct snd_pcm_substream *substream,
 
 	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK
 			&& !(cs_reg & BCM2835_I2S_TXE))
-		bcm2835_i2s_clear_fifos(dev, true, false);
+		ret = bcm2835_i2s_clear_fifos(dev, true, false);
 	else if (substream->stream == SNDRV_PCM_STREAM_CAPTURE
 			&& (cs_reg & BCM2835_I2S_RXD))
-		bcm2835_i2s_clear_fifos(dev, false, true);
+		ret = bcm2835_i2s_clear_fifos(dev, false, true);
 
-	return 0;
+	return ret;
 }
 
 static void bcm2835_i2s_stop(struct bcm2835_i2s_dev *dev,
-- 
2.43.0


