Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC3B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vr18Kcjf;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ay0hkHJn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9CLopqc41s52gluqAbhQk2Gqm6YUBbWz6Jl2MPj9Ca4=; b=Vr18KcjfPBY8qaDecJs9yAE30E
	+D3uWbR7oUReL4fZUgEqM6wD/Kk5aUkLM164OT5f2LZWOshLF2NQgLMZh02Hgdel7nawJGEE0WlIs
	3Ad8bUC/Hh4LgQFgCwZlYy4HHAd60Y/1sGJG2836ihnvoydahjYuUqfN8BLw4XkL9edTWmeNaw7is
	jkwdo/vOzPF3IBXJch8rziJrjBPHybeU0Uq/S70XF0KlWszWHwshdtEZRzP8PDu82lmFeNw8//7HX
	RxpSSzlK1/u3qvn8Gh7iJMmE84WkiLmTRRR/249ac0Glk3apidvoJcfLbLkS7HWn1crwPy6wwflQi
	yDHw4A5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe84m-0000000GGmB-3yDd;
	Thu, 17 Dec 2026 09:47:04 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe84h-0000000GGkx-296S
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:47:03 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso4886285e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 01:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797500817; x=1798105617; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9CLopqc41s52gluqAbhQk2Gqm6YUBbWz6Jl2MPj9Ca4=;
        b=Ay0hkHJnfAlX8tfbx5xpWSPMizbvKr2CR8Sx95+jXlx6WFrx1GhjcjQXkmp834eX1b
         jGY70ujXryynIZs/22UzQuJQEG/1Q4IfYPtShpVzsTIf1rCZ861zuWdN9uFTUdDET95X
         0IIDrdxpfGuWQBKs4tdzNYy284uLfC95pfbI3fukU3C9jNdaA+YZ0bHR9yC7rQKcMaV2
         ui4SZH0+Vl+8+Je8XE2xxzfjyZMs9dnbm5EHyXZlCbhslQPjW4GiXRP8Fl/WZtH3B8ck
         X9mj22YqUdKI9JehH3bititvkvmfFBz4SQEXv6PX2xEHxwfYTOuQlv739tnO0rWwGsNW
         Uc9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500817; x=1798105617;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9CLopqc41s52gluqAbhQk2Gqm6YUBbWz6Jl2MPj9Ca4=;
        b=MBvUn/RvXSgcV8RDSNAL4FbtPNetavjndS9+J3liXInWO47GdbSndMPisD5UxJEW+z
         3Cf6kVi+M5mGDY0h7JCT9v2UbLyPz9pIx3d1g1V8QQcE/Ukd0Wy82rO7RIPKPI/50fkg
         wCk/vvh7ScbZ5t67suE6yJINmnd04vpzzkcn3Pby7G1VEQd/4tjgUrxoAOpITbCgIi/l
         LcbAZNwcf33787YW7moT7naWD4M5ZfOIRP1JBPlPiyI3sWgTp7t1kAR1ABymRdHH5fYq
         d5AgfKJazNuE0FYUMYDHDHrwQiPU8p3CgmGyKNxcuguYHEuybSTajFEiW2krcOPvgoXW
         1hqA==
X-Forwarded-Encrypted: i=1; AL+hErFzRH7rbI9q8ap9LiC6uWDujeER67L9SqvdfSFFiOZ7bdCm6iT/qz4E08yFjCyr5FVxYMKRe8Udweq0YVBRMRLN@lists.infradead.org
X-Gm-Message-State: AB4q+uFdWmLCbFRksJ5ArjcdqjgjrPM5G85jopHdAjJWJiKzEIoMQHKx
	3f4DpbqhvRtxnqLapz+C7Lhw+l0vLCyaLf+yxdMjoMliYPNyBQVCryq3g4+C+oubj18j/lldcxX
	CzLJiYQg=
X-Gm-Gg: AZFdTZeo4CfLBQnLnyuTkgZ8t9MokJdXmTZcg0WtaWWvs+L6GV/ajTeAmT/S9a8IiSN
	j7SNPAGQTn3VtsJKY/rtrgP+K7XGdON533infvl1HS2CMsGrkMdieyxktC8ACinvv94yai1Xoy7
	ILxvFwfYczG4fcsYtqa+uHcCYwxMxzNttkMYlMxjdF2K+ClrmD8CBz93MpDt6YhUsGE6/qE2enL
	yEllUFxb/E6pJfIB7Grh65yczir7IdIQuzIMhlOTScq/JQLVOlOBSDxzBLmhA3wazcItL+vAvhn
	zuBgu5UGzj3nDPDL0a+Tap1fSMQg2n3/s8PpCsC6Sz8ZjOBBUUIGur3x5z+zR4YNvK+rEAvFZfh
	g6xMUPZpzUTJERBf9y09FGCGWzfP18MCbbmoF02WZUq/HbNP3NDnySbcsyo5x6ep5+AIsXI3hnu
	pUyVj5+FT6YWe4W7DWZ3MNrN47NFHT/hrwWVs4ctplQLy0tD76TejeASN7on46H4XLcLlZTOCOG
	Wh09xAT6nyYL/TYse+HLzZF8rDbpDZD9wAR6Al79ABdMtlHDqJeQbjMpHbAJP0TLvnhhy6KcnMf
	E7i2aBvHukYzYCBP+rreZzZilezfQFojPagg3pmCTZEgbtY=
X-Received: by 2002:a05:600c:4b89:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bd9901943amr37252755e9.14.1797500817498;
        Thu, 17 Dec 2026 01:46:57 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm10971251f8f.20.2026.12.17.01.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:46:57 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Thu, 17 Dec 2026 10:46:48 +0100
Subject: [PATCH] ASoC: meson: audin-fifo: use regmap on trigger to prevent
 sleeping
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-audin-use-regmap-v1-1-42ea7493f57a@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAIevI2sC/yXMwQqDMAyA4VeRnA3YwubwVcRD1kSXwao0VgbFd
 1+3Hb/D/xcwSSoGQ1MgyaGma6xwbQPhQXERVK4G3/mr865HyqwRswkmWV60ITu+EQfq50sHNdu
 SzPr+Lcfpb8v3p4T9+4Hz/AAZanfDdAAAAA==
X-Change-ID: 20261217-audin-use-regmap-d1d8adca7f50
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3213; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=weG3uvRfqSLBqP2vwfCN+gVsMJdKaS4pm2ZJ+VsJVDU=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNnK67v5Hgddu8PO+1i1d//BK7EPjnjVbmy77af88n6Cc
 EBV2slHHaUsDGJcDLJiiiws0+/9LihVe2iccLIAZg4rE8gQBi5OAZiI4RtGhtbZ7hvPPbhRxhSz
 iWtj+I9fF75p9p4LZ3Ex0XvIluSzw42RYZ7Iy998T17f9W9MldML7BB/XF7lkptvaGN0bN7MnJA
 EXgA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_014659_581345_316433CF 
X-CRM114-Status: GOOD (  14.09  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dai_links in the gx-card are atomic which means that the DAI trigger
callback is called with the spinlock held. This means that usage of
potentially sleeping functions (e.g. mutexes) is not allowed here.

Unfortunately 'snd_soc_component_update_bits' takes the component's
io_mutex on entry. Replace it with 'regmap_update_bits'.

This is conceptually identical to the patch that has recently been
merged for AIU FIFOs [1].

[1]: https://lore.kernel.org/all/20261113-aiu-fifo-fix-sleep-on-spinlock-v2-1-f72015c933bf@baylibre.com/

Fixes: c8874647313b ("ASoC: meson: add AUDIN driver")
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
This is a quick fixup after [1] has been merged. It is basically identical
to another fix that has recently been merged for AIU FIFOs [2].

Based on broonie/for-7.5, where [1] has been applied.

[1] https://lore.kernel.org/all/20261018-audin-v5-0-4b8cc13a1b22@baylibre.com/
[2] https://lore.kernel.org/all/20261113-aiu-fifo-fix-sleep-on-spinlock-v2-1-f72015c933bf@baylibre.com/
---
 sound/soc/meson/audin-fifo.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/sound/soc/meson/audin-fifo.c b/sound/soc/meson/audin-fifo.c
index 5b254c90c710..0b02fe068c46 100644
--- a/sound/soc/meson/audin-fifo.c
+++ b/sound/soc/meson/audin-fifo.c
@@ -96,14 +96,23 @@ static int audin_fifo_dai_trigger(struct snd_pcm_substream *substream, int cmd,
 {
 	struct audin_fifo_dai_data *data = snd_soc_dai_dma_data_get_capture(dai);
 	struct snd_soc_component *component = dai->component;
+	int ret;
 
 	switch (cmd) {
 	case SNDRV_PCM_TRIGGER_START:
 	case SNDRV_PCM_TRIGGER_RESUME:
 	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
-		snd_soc_component_update_bits(component, dai->driver->base + AUDIN_FIFO_CTRL,
-					      AUDIN_FIFO_CTRL_EN,
-					      AUDIN_FIFO_CTRL_EN);
+		/*
+		 * Trigger runs in atomic context: use regmap directly since
+		 * snd_soc_component_update_bits() takes the component io_mutex.
+		 */
+		ret = regmap_update_bits(component->regmap,
+					 dai->driver->base + AUDIN_FIFO_CTRL,
+					 AUDIN_FIFO_CTRL_EN, AUDIN_FIFO_CTRL_EN);
+		if (ret < 0)
+			return snd_soc_ret(component->dev, ret,
+					   "Failed to enable FIFO on trigger\n");
+
 		WRITE_ONCE(data->running, true);
 		hrtimer_start(&data->polling_timer,
 			      audin_fifo_bytes_to_ns(data, data->period_bytes),
@@ -119,8 +128,12 @@ static int audin_fifo_dai_trigger(struct snd_pcm_substream *substream, int cmd,
 		 * properly stopped in sync_stop() and shutdown() callbacks.
 		 */
 		hrtimer_try_to_cancel(&data->polling_timer);
-		snd_soc_component_update_bits(component, dai->driver->base + AUDIN_FIFO_CTRL,
-					      AUDIN_FIFO_CTRL_EN, 0);
+		ret = regmap_update_bits(component->regmap,
+					 dai->driver->base + AUDIN_FIFO_CTRL,
+					 AUDIN_FIFO_CTRL_EN, 0);
+		if (ret < 0)
+			return snd_soc_ret(component->dev, ret,
+					   "Failed to disable FIFO on trigger\n");
 		break;
 	default:
 		return -EINVAL;

---
base-commit: d4ca287397a87eed6b15ee2b744f647b927fffae
change-id: 20261217-audin-use-regmap-d1d8adca7f50

Best regards,
--  
Valerio Setti <vsetti@baylibre.com>


