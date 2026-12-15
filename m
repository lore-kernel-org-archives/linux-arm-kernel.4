Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E48606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0pGYJnFc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2p17lOX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=; b=0pGYJnFc8MO249
	giuwtMXCBMXB7ZWnHKeCP1m/9imYP4QzfoyzxbhwfV8i/pVjfF2ME27p+jrZD3idrIW5MTTBXgiLb
	M7JN0tZEOy+4mqZGEBkgnc9ihmN4wndyb7gxKzQDh0SgBr/7+urg8h2ZTaXMZ30XF4IHo5w4l4fsB
	rcu70mVEslI3DQHXVR6FyOGyXAMs9eGliiT+7i4WNILrVl6u6BLhbI5STdfPAmcVla4uwHHbarrqO
	WPztaaO7VS1W1zpiGK0AUrTtsvMQv26SR2zq+FkYESfUNVxkRifD+dOLH/GDVMnampbqh/heRD2GO
	zEReKcW8uFlNKC4Vgi8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCc-0000000AOd3-13XH;
	Tue, 15 Dec 2026 12:00:18 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCY-0000000AOa6-2DQ4
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:00:16 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f052ae3c86so3585355ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336013; x=1797940813; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=;
        b=M2p17lOXFNAPQ3AXJwOhU6H06ygc4o/m2ALtoiD2tE5AjjN4NKP6rLwNm5WBhnLKuG
         kqMVTKa1u5Fmx4a45/G3lK97M4lBK4GRO1/PFjtLUOM9aCmQUgNHITyqqxKmJYoF3aHb
         JxJgCnjrI+zyrzEDgdUtbIk7DLjp203OWKgL1Osq/kj6Qc3Q3uk+aaBEGgP6dLujQGFo
         vkeHCsEiz+nSIZB2zHG+a4U2FBBUdualdzANLCGF/aYr2OzBUypQ/WVlph/AoSQnLN1m
         f1ClsuSDFT8WkHhrixri7lXU1+5Y1zr1HRNUAoeliMr2GhroPtXUAqyikgk1Kh87WB3m
         hwMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336013; x=1797940813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=;
        b=qO0Bz6SR/GhnO+k4OIrNH1GtdIXDK//03/AxtNFqhNWiMVLFhKlvz1XDtVC5R603Cz
         eykkGtfEhWsiqKmKyr6d3Ge10pkXTq8xfDc4quR7Pb+gkW4oUFlur81RIi3JPFTQG2Wh
         mR9fqPMJEXi98q96eNLNb4LD/Xp+ExAIf6sFMzvtolKAFfm1AZttJPDTeG+o2efF2og4
         vhvBItMeptRC1DIvUwLALVunzYI5qXKmGRtBMG1Wv2Egcjyakfvd5CRmVKj//kWXAT9u
         lkoIHgtzZAq2bEbm3BoHPtTaf1WNZAwzV0x3ce1bcLGyOXuBjS4tu0BZFLO8dH87ZHmg
         UVRA==
X-Forwarded-Encrypted: i=1; AL+hErHRN9VK5tCRto5AX0oVmuWtPDBb1w1Pz3gHatx88SyeuILRCZFrvDxTp4nPgYFS3Vh/dZV13Ke9gOPZ8kJLkgNt@lists.infradead.org
X-Gm-Message-State: AB4q+uF2nwt/XJSVkWUjUuknr+3J2jYBS9N6a1i5buwsk/mhJAlo/0RS
	OVrbtvrYSA56f+GnsDFSqtws94RernIcxy9+WRbbnPc1CGWosKVHFK16sT33Qg==
X-Gm-Gg: AZFdTZePu85MrYqCrpXC7Zf5nvSkHr5s45+P+gdJxyXStlu5XScRIm3yqhAI8O2Q8jM
	9MDMlnKJ8AyRSFt8l5FRcaxALiNrFkpWCiyctGf7IuKcHEj2cgIDaJm321aGXhz/IyIR6tal3qI
	H4/3jCOw8ydsVlLSyn4B1/HA3OyOBUYg8XO3tBj63/Up3+MkuzVrYQV6+v97JLqbzq7gNNnQM/4
	T0mKzn+pbupm74DshbFeN/LUGMp620UBFndD0urnnD5yLFHkloaUikjQuGa4bAyZjv9b1MkFRZf
	lan5Zx8aNL748wxxXyXKc4w27AZGmfl04ZLbtmSaRufwguGHOgu9pF98WmwPDj6u1wqVz2VwTFC
	oLfHxY9wcTaTU7hvcfOajek1N3U4NO1+g4NzBCcL+85LM9HDkAOgexRxTwlGvDuwxZOfzChJCgG
	HkVGox/nFOmurkQEmWjuLQM2NIlo+QG26uBeq18BREjGuwLpABIRPoVV6D3kX228suS0ihxoiLe
	APGqem9s2GceeLyfdOHStPLpOoXdARH9qnsfsnV7Lof6+rVKsrrXWkUcuTyf4KKyanEIfRTkF+S
	IsCLc7WEpXxA2YFt0jFXDeoH1W4O4Fybmtek9cpBXjb+gr9KaABdtzam5g6JK70HUMQTi77IVk3
	Quv3pYbIWRylgBO+UoAjyiVvu9kXRxQxOQw984KyCdW6Z
X-Received: by 2002:a17:903:144f:b0:2ed:34e2:a997 with SMTP id d9443c01a7336-2f4a94f26f3mr84804915ad.50.1797336013619;
        Tue, 15 Dec 2026 04:00:13 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm17117205ad.16.2026.12.15.04.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:13 -0800 (PST)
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
Subject: [PATCH v2 3/3] ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors
Date: Tue, 15 Dec 2026 18:59:45 +0700
Message-ID: <20261215115945.207942-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215115945.207942-1-phucduc.bui@gmail.com>
References: <20261215115945.207942-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_040014_577049_0424DA9A 
X-CRM114-Status: GOOD (  13.54  )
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

platform_get_irq_optional() can return errors other than
-EPROBE_DEFER. Propagate these errors instead of silently
continuing, while treating -ENXIO as the absence of an IRQ.

Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) driver")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Add a Fixes tag as suggested by Sashiko.
 - Remove my own Tested-by tag.

 sound/soc/rockchip/rockchip_sai.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index 3fcb8cfa51e8..d0e6a1da370b 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1467,7 +1467,7 @@ static int rockchip_sai_probe(struct platform_device *pdev)
 				     "Failed to initialize regmap\n");
 
 	irq = platform_get_irq_optional(pdev, 0);
-	if (irq == -EPROBE_DEFER)
+	if (irq < 0 && irq != -ENXIO)
 		return irq;
 
 	sai->mclk = devm_clk_get(&pdev->dev, "mclk");
-- 
2.43.0


