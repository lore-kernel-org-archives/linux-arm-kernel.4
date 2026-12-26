Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A600606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 17:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jKjPeSzu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bSwFeg1z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ojypssfMUTkMzEX7fMR3a35QPIJgawf6MT7coS/N7Uw=; b=jKjPeSzu6JUa4zQTNEFR/cEZrr
	TYg+GTwv/FxsW6fBnpbDMr5U5Pp1u0xsNm/9SBps6QPM1SoCgzHNFnoQ0qnfPRWRkurP4CsP55cPi
	/eUNqpJFTB4Fg1ktRwEgSUIamiVf7PD1+6KTZXQNdABR4PI3mzYQQOOEWbaY2SIns+3w/hK4jQG/O
	yjRkE1r4jQ90YylCA2idANXKW/HS88upwvPXHTTq+85ihKocGr1pnRgcI82N4FduJ2TmhVUSao7Rp
	L4G+kF4wBB5DgLYh9zTEYPTQDUAWs5zsD747x7eAFcR/THIHV+3eR+t/70AC8JRocigoHCJ4WW/MA
	/AlZJmgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVB1-000000001Si-36UG;
	Sat, 26 Dec 2026 17:03:27 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVAy-000000001SH-2yiy
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 17:03:26 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38adbe81e8dso5141618eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 09:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304604; x=1798909404; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ojypssfMUTkMzEX7fMR3a35QPIJgawf6MT7coS/N7Uw=;
        b=bSwFeg1zY7zoEW/MeKJ92Vo7SIpUyS2wPmR4Sk2BcEIWSXRXEBjteB/0KTaAz6Bl7S
         Pj6BZCUE5xLOhNdiTWy1d0MWBcFai2zWAMxfrAwyegLHglTqC6UzlmDZYNOO3aThUNks
         UAw7EvK31yhn8VkD7Q5i4AF8Oo9UL1MSY33PgjcM0kzgI4qY9OqSgpQC9DAgFUPZ7qxn
         sdIl85T1fOLQkRV+fYDVSktozQJ7g6lRLUO9lvdk2qgsrTJ0mkn32MWTUZs1ztlUeYjw
         n7TMPPzl2Udk4hLItbZ8qOQuhOHBatmdm96BN2ktwe96iILbQmWVbC5UKKIPBW1NK5B/
         uFAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304604; x=1798909404;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ojypssfMUTkMzEX7fMR3a35QPIJgawf6MT7coS/N7Uw=;
        b=OqMrJfiAAyNrMuyrA6XFu2VH77RHXda1s0JaDpKEHn5pZvVSAGp/7ISHHu8JC0mFNc
         Se57+04w0vr4UQVirkXBm2me2dMKOm2a970xXL7YRT6rUu1D8uoOazgV16Cd56li8L5y
         XmlgSjXbi7GlZuwGNDEFdEOFR+xiVU+q0DdyNEpJKv4jfjL7v/TS3IGIYV9N98hw8R+p
         zB+bbPfmvHCpDRIN3W3EdVfTz7BqJpYNiioMdNDiI8HwLAuyBBgk42gBuoysviWlYJ2y
         yMIUeePCgU/97yot4nk6buEdBX9V25LejKCX++telqHdU+vrcXShdPX9O1D+FGrWKQNw
         a9CA==
X-Forwarded-Encrypted: i=1; AL+hErEXtfje2tAUI/1yjbFrHQZ0g6Y72mQYoM1zYfoCNiYE3q09lE0RKB9e+L9RyWUBQhBNsyDCniN6wHyeP3T4qQlM@lists.infradead.org
X-Gm-Message-State: AB4q+uEfprSHUkZEAzIqgFYGBrZdyN3cAk6Z+qxFRJFz8rAnIHPEO//i
	38EPglfDj+0OBkyICWXLXmamBHT07358zZ9X2UTmRp8MauKAF4Lo5syH
X-Gm-Gg: AZFdTZfoo0rfGEJhHD2OalgW4WDH74UnH6lFYiutGsrk9SCYBhN4qEJppspRVTx7nBH
	eJFnvv9XTGWAGv+quJsavrHkkEPHvfIjjqEVgv99lKv2Fai5+8FtNmmxUNiy6mGVHmR86on7yvh
	y7/sUhbHvNMj5aOWHjL8xRgWg9cgc8UCEShTuvqQXnvpVwOv6Y60NowqPQjwM1gUSOOiYZ2sjuW
	avF2oR1RntY9duNENZKF8RwAF3HxjX7geXOhSToFks/Gu2jdwOzfGpRdLIgEHLFQCNtYxINc4eT
	en/+TOK+jg7HMGUP7o9I9LNXs758L1W7H7bM75XLMU7sQJHCP6KLThlhIB9ChlzqFcw6NZxDnZk
	uUxWvBM1Lgk23xf5VS8VBJBHYXvx2BpjuPaKTSTXizJjBQ6pOmQ0FLipwnKQWod9DnUxgD5sszm
	Za+7xUhrkDWJu09vgC6PD+IgpODnQeb3gylJcNR8RdNivYM1ZUj0zGhuB0nWLSPJB/qwI9kmity
	p2h3yWurzC6+PkHiaFpAKSmINuvXkZCXo5hJQh2GiL5NZd6/jLaaPQu1FR4fr7ruYaSYgRp5eRu
	JoPEruo3o/bUORCT0lVHlVcuZfmRZ7/1ElNUYNiZDy9nVxnvNeexTQgLHGlhA6Y16qZxVfgyb3c
	81RfVKoYiyyXT9ehfJaw3fGbHTejbME5G7Tud9NhsDH8ld0rS
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr20757092eec.28.1798304603529;
        Sat, 26 Dec 2026 09:03:23 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm69829899eec.4.2026.12.26.09.03.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:03:23 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: linux-sound@vger.kernel.org
Cc: Aryan Sinha <sinha.aryan03@gmail.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Andrei Simion <andrei.simion@microchip.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] ASoC: mchp-i2s-mcc: Don't let signals skip the wait in hw_free
Date: Sat, 26 Dec 2026 22:32:10 +0530
Message-ID: <20261226170314.3166-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_090324_845058_EC4238E3 
X-CRM114-Status: GOOD (  13.32  )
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

the hw_free waits for the last samples to be transferred before it turns off
the clock, but the wait is interruptible & the result is only checked when timeout, With a signal pending, the wait returns once and clock can be cut in middle of a transfer.

So, lets make the wait uninterruptible, it is limited to 500 ms.

Fixes: b87d37d0231f ("ASoC: mchp-i2s-mcc: add driver for I2SC Multi-Channel Controller")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 sound/soc/atmel/mchp-i2s-mcc.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/sound/soc/atmel/mchp-i2s-mcc.c b/sound/soc/atmel/mchp-i2s-mcc.c
index 6a54d3d67..b6a0b46a5 100644
--- a/sound/soc/atmel/mchp-i2s-mcc.c
+++ b/sound/soc/atmel/mchp-i2s-mcc.c
@@ -301,7 +301,7 @@ static irqreturn_t mchp_i2s_mcc_interrupt(int irq, void *dev_id)
 	     (idra & MCHP_I2SMCC_INT_TXRDY_MASK(dev->channels))) ||
 	    (dev->soc->has_fifo && imrb & MCHP_I2SMCC_INT_TXFFRDY)) {
 		dev->tx_rdy = 1;
-		wake_up_interruptible(&dev->wq_txrdy);
+		wake_up(&dev->wq_txrdy);
 	}
 	if ((!dev->soc->has_fifo &&
 	     (imra & MCHP_I2SMCC_INT_RXRDY_MASK(dev->channels)) &&
@@ -309,7 +309,7 @@ static irqreturn_t mchp_i2s_mcc_interrupt(int irq, void *dev_id)
 	     (idra & MCHP_I2SMCC_INT_RXRDY_MASK(dev->channels))) ||
 	    (dev->soc->has_fifo && imrb & MCHP_I2SMCC_INT_RXFFRDY)) {
 		dev->rx_rdy = 1;
-		wake_up_interruptible(&dev->wq_rxrdy);
+		wake_up(&dev->wq_rxrdy);
 	}
 	if (dev->soc->has_fifo)
 		regmap_write(dev->regmap, MCHP_I2SMCC_IDRB, idrb);
@@ -765,9 +765,8 @@ static int mchp_i2s_mcc_hw_free(struct snd_pcm_substream *substream,
 	long err;
 
 	if (is_playback) {
-		err = wait_event_interruptible_timeout(dev->wq_txrdy,
-						       dev->tx_rdy,
-						       msecs_to_jiffies(500));
+		err = wait_event_timeout(dev->wq_txrdy, dev->tx_rdy,
+					 msecs_to_jiffies(500));
 		if (err == 0) {
 			dev_warn_once(dev->dev,
 				      "Timeout waiting for Tx ready\n");
@@ -781,9 +780,8 @@ static int mchp_i2s_mcc_hw_free(struct snd_pcm_substream *substream,
 			dev->tx_rdy = 1;
 		}
 	} else {
-		err = wait_event_interruptible_timeout(dev->wq_rxrdy,
-						       dev->rx_rdy,
-						       msecs_to_jiffies(500));
+		err = wait_event_timeout(dev->wq_rxrdy, dev->rx_rdy,
+					 msecs_to_jiffies(500));
 		if (err == 0) {
 			dev_warn_once(dev->dev,
 				      "Timeout waiting for Rx ready\n");
-- 
2.46.0


