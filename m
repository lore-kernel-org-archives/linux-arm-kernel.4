Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD0C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 14:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E5/oO4uc;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Ad0icyop
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cgb63J+QzAjxo1jPzlMe2BlTUEy16fYOdSyQEWtb26A=; b=E5/oO4uc1GrFtZJflyEqBbS88n
	zYszQoaOh3cmq/mpFKNEkBgRJO2jwZFtY2jjCfAQnq3V2s32M1ItVfbDbBpFciqj8/uWPo3c3OL3s
	CCeTbaXRMlQrxTfbhYOXnLorRREKwQIFJDy4g8OcPBSKIiMSpDWfyNHBi9UrhIwaO82sR29KqoC0h
	Qih2ljW+ZTCfUTV7xQvBEoFjLLF4XSrIO7uCRxBKGpDLz3XihD0IvxRArcq5eM7COW4xmUpBgVjc7
	LdIOz2UXKWzFu4fJuf9YI5W/Ezux4pYtB7PjL4bJhX5rvndm/xcVSecZIWcaPxAlNf7Ip26a3FZ9S
	wOpzeuog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpeV-0000000DzsH-3pm2;
	Wed, 16 Dec 2026 14:06:43 +0000
Received: from mail-43166.protonmail.ch ([185.70.43.166])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpeM-0000000Dzpv-1oFy
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 14:06:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429981; x=1797689181;
	bh=cgb63J+QzAjxo1jPzlMe2BlTUEy16fYOdSyQEWtb26A=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Ad0icyopjyVJ/bljEibrKHrZ1mQjDljHoYACN/mJTtOpRQY637UGYpMMsVSWvVHFY
	 Z843emDbwWEV0wcdYeIryJ9ugpuYl4I8MYIOUhQfh2mWq9MEb6BOalPEs4wKMWiP/l
	 lSkanZJsNobpPhuQJhzVtguuaurEqXV8oq1S7ZMGkVQMw1HZRADbEaOQ1V/np4d8C9
	 6hRxNtwo8OBVtjI82J9UHosV6f3Vd+wwyOsZb227rqiSn4yzGQ5fUOHC8tDLHmIUeS
	 6BW1UL1bEIrD+4OgrdGaE7qqAWhJUnzPBHOemeZEwizFestXzBjk5nHnmQnF/e9YmX
	 orxNCOBaxDlYA==
Date: Wed, 16 Dec 2026 14:06:16 +0000
To: Daniel Mack <daniel@zonque.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: Haojian Zhuang <haojian.zhuang@gmail.com>, Robert Jarzmik <robert.jarzmik@free.fr>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Subject: [PATCH] ASoC: pxa-ssp: Disable clocks when DMA data allocation fails
Message-ID: <-tP-mx594ZzL8JiNBcrqXPnKSoj1edywGcDPuhfqhl5sHYv2ZOzjHfcy5UcqY11X0Y5LVJhKCoiEv4EIwKHB0GOywwyeZRo297u1yQ8TC5w=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 7c7422c687ed0350ae566898fb1dbb03d1cca586
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_060635_850785_D4EF556D 
X-CRM114-Status: UNSURE (   7.84  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PXA SSP startup enables the external clock and may enable the SSP clock
before allocating DMA data. If the allocation fails, both clock enables
can remain held.

Disable the external clock on failure, and disable the SSP clock only when
this startup enabled it. A QEMU KUnit test checks both counts.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 6d3efa40790a ("ASoC: pxa: prepare/unprepare clocks in pxa-ssp")
Fixes: cfe9ee5f2b78 ("ASoC: pxa-ssp: enable and disable extclk if given")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/pxa/pxa-ssp.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/soc/pxa/pxa-ssp.c b/sound/soc/pxa/pxa-ssp.c
index 53682c9f2ccc71e83c94577faef3557484ab518b..d777b91ac8314df2cb873b9c849=
b90f717dc3737 100644
--- a/sound/soc/pxa/pxa-ssp.c
+++ b/sound/soc/pxa/pxa-ssp.c
@@ -87,13 +87,19 @@ static int pxa_ssp_startup(struct snd_pcm_substream *su=
bstream,
=20
 =09dma =3D kzalloc_obj(struct snd_dmaengine_dai_dma_data);
 =09if (!dma)
-=09=09return -ENOMEM;
+=09=09goto err_disable_clocks;
 =09dma->chan_name =3D substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK ?
 =09=09"tx" : "rx";
=20
 =09snd_soc_dai_set_dma_data(cpu_dai, substream, dma);
=20
 =09return ret;
+
+err_disable_clocks:
+=09clk_disable_unprepare(priv->extclk);
+=09if (!snd_soc_dai_active(cpu_dai))
+=09=09clk_disable_unprepare(ssp->clk);
+=09return -ENOMEM;
 }
=20
 static void pxa_ssp_shutdown(struct snd_pcm_substream *substream,

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



