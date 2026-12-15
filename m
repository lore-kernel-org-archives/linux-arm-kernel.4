Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37541606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ovAvitHH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9UfBToQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2JdgzW2WWqj43c1bo2fOeAh1g8jUQlOxOp5JlTuPlt0=; b=ovAvitHHS4P/43
	VBKFl0AvxuZs6h8i3lHzvMDQ2DR8a9hxDffupax38iwreYSXulH7ubahH+wZpMs3dVEyrfo6bznSd
	iWG7UImy9M+DokP/aGgt2Y/bRrWQUdUJYUADTo2LN9CzKupXCMwstsxNn3pHhLyszs1Sb5/gbDNkA
	+czY/DwP8PhVnxlrxK7CdPdCgthUnpVDNMJggB31Z4FvhVzIUW40VSXnQJwgUG7NQQN1SJnHjJRo+
	m+whxKOBgkdmO3QawP5PiIVyijVs+mh6g4CpLz9hLC1exG4Idk2TG5XQXj7X/Vh38b4m8+tVHdX//
	lE72iuKdgo6NeLiYaBug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCV-0000000AOWd-0lpb;
	Tue, 15 Dec 2026 12:00:11 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCQ-0000000AOTo-2Vay
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:00:08 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f04f61282dso3733055ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336006; x=1797940806; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2JdgzW2WWqj43c1bo2fOeAh1g8jUQlOxOp5JlTuPlt0=;
        b=P9UfBToQSoB2pPwveK43t3NHj7qAup4i95f1/766UxJZf56Axy4rDEJZZiIUsvA13V
         yq5NNBqnnCme5NT2Oh7E8i4gwlI0sN/Sbu+nEf4NggKbfmNLO0FyIrLeMF5MAO2W9N0b
         l0Gj39KJMAufX1y9NZ6Hh4aLT0Ink0Dr39Ufyrxd+TeIhfR7bIPoaaRrSpiUu0vMX0xr
         iEKTckKxldMHUZey4Q/FzyaiMZI6GPOYvPLAfrKClJmYpoOmrPxPdK0npbbDwFi70lmt
         Qs8bdpenV0WaAdagIRLVZ5LXr1XOLJRMKqpMCXtWyL38Bl6sdNKxC4qwkidZ/WQ8uwLy
         hBBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336006; x=1797940806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2JdgzW2WWqj43c1bo2fOeAh1g8jUQlOxOp5JlTuPlt0=;
        b=ysmzvRcGTlYlcbLcp4l3ANx4Sdz+/EaQhA3tagX9/xMpC+jy9jdIlp4Pj4Yi7wzujw
         8qfoOGVqcv27bbfQZrKx4kE+4JReDYgjieXgsj/9iBjlAaNSumi1F5OMb26weksDsLce
         KTXUFm+NFX3g6F6Kogx06eCIQpc2xO65x89aEpHHneBGO+AEF7dwJ9ivuVyncbuztoMl
         ZnUVfJxuymh3EiXi/0bsFHev8dGF3nvL4I85Bob2h/jprIzcWnDDotnIx9Yl5FcSrzp/
         23WqfaUh4Lp6x19kpZeri07VCHciG9xCs5vLRdh5V9f4Qxx7Jf2jmk+ChZKOd0lQi+4k
         ro7w==
X-Forwarded-Encrypted: i=1; AL+hErFot5SuifHYfhNSmxZ/cEOtFmIwoJMy3b2xBnnvYPhzLu/rAVVerzn8jF0YPJ6ZiOIzaL3KMh/Vm2QcrR++A85N@lists.infradead.org
X-Gm-Message-State: AB4q+uFaWFw+mDkzZU0EoCgzw4+91JWoovOkqrFIfMsShQIA9mSkO0k+
	PEXVGPz6fY9Tpr8wxIR2avRCxaAftoM9HiM56fQC6bJ399OxVBxQWlNc
X-Gm-Gg: AZFdTZdRBJMOp/Pnaq7XtyBhyd94n6XZ42fnmxdQCLv3n5XMx9J5nQYNymj1pxJBFcm
	57HxreQVMH/TuN0QEvUAMo76c280WP1HzuyheJE/5Gm+RspQLuJboqbtk5fy94VM2t6BnpYkzXs
	UcQbwufTSrd3HTAzX+pCj9nDcxQFGkmbXvKJzigfdLPTWVi9o89kDyRu/fU3iVoAellCSR/HfMx
	x7kGyDQEmDheKNd3aSTLVLdp7gBLnGiqLvEXUWEmg98WPmnAvT5UZB0epo7gKC9QYz0EVoLThPJ
	Sl6Ki138Q0N5fG/z4wfrN129y9KJc/fgHNqySlAlDNMjvyHNli0ywdxfc5N3VwBacdLkBznZWOn
	EofPyhHk9OR2oUYs2HpG3mlG4itvzWRLCzHEzF6icv0hMgVU2eHCBvcKyOF0ml8164KUgwPMCW2
	y0HGElQWvdqUS1QjojESTZNy9iFvAl6l7TOLO9G3+2A4OR3AIZqjnCyZoa/Iaba1Cy/7f5G7CvM
	UquGiBY7cAHoYjvGZiCR3mYToYboFs7BRRwP3MJr03yyNQFABaOilogNN7jFAbLGQCVQ54Fqqz2
	5PD+1S9u+5FMOBFGZSrDwUo0UNZfcqt9F36A8peVqLcsvT4J5QzbliioGbYKV5ce/86qqgMFYTZ
	87c5poUoPpV/EyU9uFmgMO0CN9qT+d+r/qqrMOfuBctAo
X-Received: by 2002:a17:903:3905:b0:2ef:f656:2db8 with SMTP id d9443c01a7336-2f4a92b87edmr80059225ad.30.1797336005489;
        Tue, 15 Dec 2026 04:00:05 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm17117205ad.16.2026.12.15.04.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:05 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/3] ASoC: rockchip: rockchip_sai: Hold a runtime PM reference in IRQ handlers
Date: Tue, 15 Dec 2026 18:59:43 +0700
Message-ID: <20261215115945.207942-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215115945.207942-1-phucduc.bui@gmail.com>
References: <20261215115945.207942-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_040006_964600_CF57E301 
X-CRM114-Status: GOOD (  15.73  )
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

The SAI IRQ are shared, so the handlers may run while the device
is runtime suspended, when the regmap is cache-only.

Take a runtime PM reference with pm_runtime_get_if_active() in
handler and return IRQ_NONE if the device is not active. This also
prevents the device from suspending while a handler is running.

On SAI >= 2311 in slave mode, fsync lost/err detection is armed in
prepare() and only disarmed in runtime_suspend(), so it could fire
while the device is already suspending and stay asserted. Disarm it in
shutdown() once no stream is open. RK3576 (SAI 2307) has no fsync
detection and is not affected.

Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) driver")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Add a Fixes tag as suggested by Sashiko.
 - Disable FSYNC detection in the shutdown callback.
 - Remove my own Tested-by tag.

 sound/soc/rockchip/rockchip_sai.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index 866b68cc706c..5ed6eabdb070 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -911,6 +911,14 @@ static void rockchip_sai_shutdown(struct snd_pcm_substream *substream,
 		return;
 
 	sai->substreams[substream->stream] = NULL;
+
+	/* fsync detection is shared by TX and RX */
+	if (sai->substreams[SNDRV_PCM_STREAM_PLAYBACK] ||
+	    sai->substreams[SNDRV_PCM_STREAM_CAPTURE])
+		return;
+
+	rockchip_sai_fsync_lost_detect(sai, 0);
+	rockchip_sai_fsync_err_detect(sai, 0);
 }
 
 static int rockchip_sai_set_tdm_slot(struct snd_soc_dai *dai,
@@ -1353,6 +1361,11 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
 	struct rk_sai_dev *sai = (struct rk_sai_dev *)devid;
 	struct snd_pcm_substream *substream;
 	u32 val;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(sai->dev);
+	if (IS_ENABLED(CONFIG_PM) && pm_ret <= 0)
+		return IRQ_NONE;
 
 	regmap_read(sai->regmap, SAI_INTSR, &val);
 	if (val & SAI_INTSR_TXUI_ACT) {
@@ -1397,6 +1410,9 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
 				   SAI_INTCR_FSLOST(0));
 	}
 
+	if (pm_ret > 0)
+		pm_runtime_put(sai->dev);
+
 	return IRQ_HANDLED;
 }
 
-- 
2.43.0


