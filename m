Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D248606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LPgu8DAk;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hGuZKBfH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cVwx+REo4oP2hUQJEGirJO3Ud/RFSvEUaWEM/krdDAM=; b=LPgu8DAkFsQyHt
	IDF6GH6Jn042AC4YlOinzcJJwkLS5tqQgF7zk/Trg6r8h80epNTmLFIMZxQTIEES1+UO37/pITQH1
	JR8OX5EY/Ob3bUahEOm0rKCsshnGejHuX9E80Zx9LO9KLJfs/Hxsy/0H4cjuoPAjTp0Y7h3GCIQ4v
	/Mb5u3+1qkCsHmQTgit+JQU1HWDW3kkhxKsA5rIJpjIAIX6h78pn4nEdZElZco0UWlINYCsJSnOvr
	6hyHnFafx+3W23jySHbPontlWc7vyl8V/9GYoITm5yoC6xF6ctykDEau+9vf5yoesgHUqLPtwLB9w
	our33Ik5P8j7hWOw8LnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn00-0000000DWlD-0cv6;
	Wed, 16 Dec 2026 11:16:44 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzq-0000000DWaY-3RoU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:16:36 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c5336a723adso117874766b.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419792; x=1798024592; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cVwx+REo4oP2hUQJEGirJO3Ud/RFSvEUaWEM/krdDAM=;
        b=hGuZKBfH84IJECpan7Th8YfemkNIKSyomzJGYaggmr9K7OrQIqSA68vMyU3R5PYEzC
         LlE1cV/JojGgoevnh3Fc+r52ojc4KvMVeXPfs0i2uczvfQfoIrikxxuqP4wfDXtJlGoJ
         ptAdIkuQhv6wX6Ma/aXpiNoYuW8BihMVWW1kxsuPmZ/i/yLUBX3JkrmsdUT7VFuwBQ/t
         DRmyisklTYbMOSnzC7lygbuc7AS/KxIXuXmWforzbn9YmIZofuVBLzW4w0PY0HTjwrVl
         RPodwv5jklx4ePk8uNd+Ii6vN/D7isB6vQvUmfcj5UREzjlqlZmL1piQyG8W8dXoMHj6
         pgrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419792; x=1798024592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cVwx+REo4oP2hUQJEGirJO3Ud/RFSvEUaWEM/krdDAM=;
        b=keegPPYUMJErYBH7P+0bE9iHz+D7AMnQyDVZwgMgYUiV3QXehJQ8ubQkb/cfWd6cMn
         jFOTDwwC+PO32XnuWVcwxt95F+9+Oa/tJhuTWNqIDImoW/ifbTmloFs9MXKqiKt/3X0S
         9B9q5Gh90qD3mXzNvBeYYsmL+S2wzTSO7w6IgvBjkAxATdQ+PJMM8SNeZlVbxvisaGlV
         21F6dripbiypOhiLH5NcrZvzCFK3BiSh59kPcC13vo6PqDswMaHjQ49snIyeP8M9TOs0
         c3v7vu0Mfg6z9HmlH6AzM8jOfvrAjsUa9xj3VTv129A2RAdUZZHsuCsYEVMg/im3yiH7
         s8+Q==
X-Forwarded-Encrypted: i=1; AL+hErEg0OkvllFQhpWYJloOOiwBgD7oEh4HUwqi4Eo9LjqpivqqbMYxeF4aQ/fVBKryrey7cBHfuW08cFLcZlSx2Sy+@lists.infradead.org
X-Gm-Message-State: AB4q+uGfkJwlbV4ddwrHKxtOvDt4mkQCPRtSKoHhA984PrNGSr/YnyVp
	JS0ysUl3+npz8gVGKWvKC0vteYNpL3d2bHDYLacIp73QNxfOmtFZxdvx05URr6IrA3c=
X-Gm-Gg: AZFdTZdxUviHDpG/ja4zvnTRKcucNVn9OzSupwFp8W5vqRidZvO/J+s0wi0Xl5e2ZoM
	OEI6f4jSG7+34NFP+SpbRopGVga+ab0NfJI53r4oAZVvASUrCXm5WkId40hvSmj5OjsaFpNsCod
	bSH7lGiwUEVciYJeL0VyBRAn5WCRZgssesVrn5zElKjhAxb+07FEs/WKSrcb8wbfrFoYhQWXUQB
	MwB6CfAkeNNJYSvQ/3zk3hexV7sa4ZBMpCgGXxGYdIzjIla2otmAoN3DKmpcsO1JkbTvOyI0fJP
	iNM1L04cISYu1RrIC+9E3uPMCjgzgnhsOktIqDNXlzq+Lvzp387Cg5iyOxgMDAUJeYu9dPjjcsm
	WCp45Ts+FjLFmXGectldP/DFRLjkSvEETq2G7fTtJc2S/vaubGaOxQaduiS7xvVJriUowdz4Lz9
	tOG05u8qs9nRiIRhQvAPmWTj8BEYHvEGIDaDnVmHDbAleEt+VC9nrN/YZ+Y81NEZPZlejiTXV64
	+pxH/nfwGJsKPbFBMhUSz+QM+09l7ShtKzFlh6mc6SNQ4hd93b+w+2LHqUmcOg91aaTOMLbcDi5
	Pl1cpNEsGDwLBCnFTCBwN6mGiZun39s/V34NBgH5AUb/fUA=
X-Received: by 2002:a17:907:e113:b0:c55:8a3a:6410 with SMTP id a640c23a62f3a-c566e4ef363mr166792666b.12.1797419792450;
        Wed, 16 Dec 2026 03:16:32 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:32 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:20 +0100
Subject: [PATCH v6 2/7] ASoC: meson: build gx-formatter as a separate
 module
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-audin-v6-2-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2235; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=gp+vPFwKoObTRx5uxmOtEsBDwa0AS9lRbJLhcbnAOLQ=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdzCGncqm+fufvrOenq8nD5r4N62vbXHXRt/Cnpee
 H3/hXtCRykLgxgXg6yYIgvL9Hu/C0rVHhonnCyAmcPKBDKEgYtTACayqoqR4Uz/j3jtCd+KFdfF
 emcwcQW/XPJEKMB2oun/TqFQBf0L3xgZlr7LiD512UihcGfec16nYJUbhW7BNgGn8zY7zfvQcky
 JHQA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031634_990332_BCC00CC4 
X-CRM114-Status: GOOD (  10.61  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instead of including it in 'snd-soc-meson-aiu', create a separate module
for it. This way it can be independently selected by either AIU or the
(upcoming) AUDIN.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/Kconfig  | 5 +++++
 sound/soc/meson/Makefile | 3 ++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/soc/meson/Kconfig b/sound/soc/meson/Kconfig
index d9a730994a2a..4c40bf60dc4e 100644
--- a/sound/soc/meson/Kconfig
+++ b/sound/soc/meson/Kconfig
@@ -2,10 +2,15 @@
 menu "Amlogic"
 	depends on ARCH_MESON || (COMPILE_TEST && COMMON_CLK)
 
+config SND_MESON_GX_FORMATTER
+	tristate
+	select REGMAP_MMIO
+
 config SND_MESON_AIU
 	tristate "Amlogic AIU"
 	select SND_MESON_CODEC_GLUE
 	select SND_PCM_IEC958
+	select SND_MESON_GX_FORMATTER
 	imply SND_SOC_MESON_T9015
 	imply SND_SOC_HDMI_CODEC if DRM_MESON_DW_HDMI
 	help
diff --git a/sound/soc/meson/Makefile b/sound/soc/meson/Makefile
index f9ec0ebb01f0..1b1fbe8a0458 100644
--- a/sound/soc/meson/Makefile
+++ b/sound/soc/meson/Makefile
@@ -4,12 +4,12 @@ snd-soc-meson-aiu-y := aiu.o
 snd-soc-meson-aiu-y += aiu-acodec-ctrl.o
 snd-soc-meson-aiu-y += aiu-codec-ctrl.o
 snd-soc-meson-aiu-y += aiu-encoder-i2s.o
-snd-soc-meson-aiu-y += gx-formatter.o
 snd-soc-meson-aiu-y += aiu-formatter-i2s.o
 snd-soc-meson-aiu-y += aiu-encoder-spdif.o
 snd-soc-meson-aiu-y += aiu-fifo.o
 snd-soc-meson-aiu-y += aiu-fifo-i2s.o
 snd-soc-meson-aiu-y += aiu-fifo-spdif.o
+snd-soc-meson-gx-formatter-y := gx-formatter.o
 snd-soc-meson-axg-fifo-y := axg-fifo.o
 snd-soc-meson-axg-frddr-y := axg-frddr.o
 snd-soc-meson-axg-toddr-y := axg-toddr.o
@@ -29,6 +29,7 @@ snd-soc-meson-g12a-tohdmitx-y := g12a-tohdmitx.o
 snd-soc-meson-t9015-y := t9015.o
 
 obj-$(CONFIG_SND_MESON_AIU) += snd-soc-meson-aiu.o
+obj-$(CONFIG_SND_MESON_GX_FORMATTER) += snd-soc-meson-gx-formatter.o
 obj-$(CONFIG_SND_MESON_AXG_FIFO) += snd-soc-meson-axg-fifo.o
 obj-$(CONFIG_SND_MESON_AXG_FRDDR) += snd-soc-meson-axg-frddr.o
 obj-$(CONFIG_SND_MESON_AXG_TODDR) += snd-soc-meson-axg-toddr.o

-- 
2.47.3


