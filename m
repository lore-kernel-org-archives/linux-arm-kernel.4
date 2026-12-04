Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCF2606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 03:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mDBYoxHE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mo8l6chi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nwpQwTqcfxsqVl93rEc1rIuh2rl36fJeDKxsZRmMhlk=; b=mDBYoxHESYX2ie
	WzYgezYIx2VVcmfqisob39fZJmdCy5alLf+5krp+DU/PrX5IaCKW0fZix8AjEElvo+8ljucIOM0tA
	KA16CuaOQIiSmB+Pp0EDGbN5efj27YL28/mKIy9yBQNv53IukNRDFCOSYJ9bHWYcTHF3gCxYfelCQ
	TYaOsmr5y9G7SujkXBJ/sruoTiALhLOHe5VWMUJfB0gNSW0NKPkZPRv6MycEzgu+xbz4B8fB2YwVi
	1U8A+5Z3C5hGZJsTHMKuqn3akI4X6jLjtqf0i+R5WTTgUQtLfdq8w82Q3PLfdFPHp1KL7nTQAmnXi
	EMGSUPPFeHJpZifsOJAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJo7-0000000GU79-2XBn;
	Fri, 04 Dec 2026 03:17:59 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJnr-0000000GU40-0iOQ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 03:17:44 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so352564b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 19:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354262; x=1796959062; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nwpQwTqcfxsqVl93rEc1rIuh2rl36fJeDKxsZRmMhlk=;
        b=mo8l6chiAxtOZbo6cLL+3QJ07DMrDmAeSuiQ2fOwKX1Bm61PwHT2vTXCwl9nDleQqe
         Mnm8XOYFfhC0DKtoq9Y/AzIfef5/+FLqnqd/oQTN2SzXD4gqbwULVDw9UcRxzjpJwjsP
         LZzz5m5uLmQDIlaqmsccg9VKnXgk2sl1VsguoHgPKIDt4KCxwiDWgz/ZwVbFAGn7K2ew
         0DTLgolghVz0A4WV2uUieuGEefBJqHsSi6GH06APqk/0MCaPii9I/evu3/AqtLPrdFDA
         NZEsv7EVsNX3l/Ra4osJL64qUmUmSj1niGLhs5LJEzgupsKLAbDrAwqmucHnjKQuG+EQ
         gPtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354262; x=1796959062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nwpQwTqcfxsqVl93rEc1rIuh2rl36fJeDKxsZRmMhlk=;
        b=Q9chyxbXsObESzJDz/PHBV1aCrcz88TrVJ01kWvc5bvgANhWr7ANYuIKVUtBab/N4j
         sgym6Dmy9R4Z/8RsUIY5kPbq1nj98fVaykPI3HnE00wh3O66JYlq8z24gNq1Pk1mXzGV
         Gozm1e4WDEmJOz7r8/e49QD7cB6VwFLZ/8uHEaD8/bY/+/4uNizZE46DwR5codAV1vj9
         eDehs35fo2Ym7/hzROzx3AQJu9eORNqJUTi6Ay+bKTR1Qi5cNie4ptkrRVEQo9oL3jnP
         VHGF6hJ3wv/l6G9kXa6w+DzMLB2a4Pv6x8DOSsJsk7QylUZmixlYkQnNNa5qYnX2oB5A
         UsEA==
X-Forwarded-Encrypted: i=1; AL+hErFNOnX5zd55J7uvgPKDBbRldIJpUoR3FgxlsUoixPSNYB4PS9/1Zc2E1BgoxTPg2rUDmgpA82oHLFc8Xsj9qZt1@lists.infradead.org
X-Gm-Message-State: APuU4Z/6DxqoAE3Oi/b5StVImQ7SEqTH0i+YEosKOwunpE2NHdOpRQcr
	oCaAZIbNAtxaTqrntk+etehmLnRlaMurzQYuTJHoE2MFaFOTjepz9qhl
X-Gm-Gg: AZFdTZeLAvP6nlr9uqAPpi9VY9RGLKj4bcSNbeQ2HWWPYdz9I5g5rnfornBeFv1ZIGb
	vag5oaJORSfkSAPpK3ZDK1O0v0N2q5JFxidTezPUYn+ig6LslbuzOgA0+bWufgsYa/1bJPTc4AF
	CjFx3w5l/VhDhCo8lW/ppfT1pGKn0E9TBmPW7OVlWE3azAMM8+kkwdheE+Q3jw88XKHAmfDkrh/
	Q/a0pZs/16PIObIzQrJbZkh01e4IztSz/Ebo0o7G8XQOEDlc6myS1ToNxlktKB6u5sojw+LEhrU
	q9U1s2ElKlUoysR4ozcADqkkBNUnS4DDBbt8b01u5rchmVWANkEZ1RihQkTw5+pGsjkNSEP1E8R
	3fi0mSlFOZwwRzbPjfHxlafD9zlgMAvlyRbI9XO+AYS7gneFApM7aDn9eBtl91AbJ+O6vWKctkK
	NY547gheJpn1PHE/B3tt4+C89FXNMcg6ckpRZFwYxrwk1fQ92Wy5nNbF4cwN7AdcXM71pxiEvm7
	79pmMvVSPBC3gPjhGuYjup9mUc+jl2chf9NX2S6wPsTmqfXKjdEe664gEQ7Gw3O103yxLuQyJht
	K7cPHNwI0TPXBDN1huACUHWKhttdZaW9vkWQ2EsyR+tL8Tu+B4oSHXGSYwStNFl9DAWHe6IPR5K
	YIAAQKUJUUqBm5zb5V2wJmgrtfCNJ7G0BmvhjJwcWMZRz
X-Received: by 2002:a17:90a:dfcf:b0:3b0:9e2c:9b57 with SMTP id 98e67ed59e1d1-3b5e053b045mr530513a91.4.1796354262223;
        Thu, 03 Dec 2026 19:17:42 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de2aeab8sm602899a91.1.2026.12.03.19.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:17:41 -0800 (PST)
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
Subject: [PATCH v2 1/2] ASoC: bcm2835-i2s: Remove redundant clock start/stop in trigger path
Date: Fri,  4 Dec 2026 10:17:15 +0700
Message-ID: <20261204031716.9685-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204031716.9685-1-phucduc.bui@gmail.com>
References: <20261204031716.9685-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191743_221740_BC062186 
X-CRM114-Status: GOOD (  16.94  )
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


