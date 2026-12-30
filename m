Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D768606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NSmUhh0V;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0VRnlxMm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=; b=NSmUhh0VcfGKGf
	SZcUANdhtNt23eCFj5WWunClGjSa2X42IHLuiefKsRhBn0S9/1rNAcugIFLMeFSrG3635fuV61BxM
	54rXi/aERUT9/uB0m4YwefhC5kmb9JMxkAgH1/hbiPp+/ZdPgVt1N98Tg00vDeeCcLNCarHckiyy8
	MpP3zS8appuopwi3XK15SdbvHbmPKYTOQmr1+rMltjtvQC5lZdWPeK6ZYkNrdAuTZfliQNLgugYre
	eBi0an/1VuXwmKUjJYatphiy1wXBOCj3ghuymizE8f8D0hSa8w8fchCcqblU4WpInXnn/pwjPvQzE
	Pn5ERB//gk67WeFroIPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipIF-00000005GJQ-1yWR;
	Wed, 30 Dec 2026 08:44:23 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipI4-00000005GAS-1tkD
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:44:14 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so50439865e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 00:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620251; x=1799225051; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=0VRnlxMm5+MEEqVx3hZmlElYIJw7mUxNgFR6K7X+L0t3QEvWaMYulK1qTsI0UItN2a
         0SLDCItUAW5n9ttVsJurhD6tbojKYHfffPxKkISmFNYPafpvaeNO+eSJ1cFEcasyIftI
         IaevP2n7MZSprTffh4ITJppOI48cKU4YKuZe+aj1qdcgBIswD4Ifmr0uNmSNn/fXWrgq
         4GUiQMwz7RWbZoJkIJgvZOfUyT1gbqVLiU5FDy3WyNgPZj29lhCOPyoeyBN5uB4vSmEl
         u8+JwG879EZmwfK7sPcCnsQ/4xezeWV2Kf8ehtY/cccvljOxFCMjRWvMURCg4l26aif8
         KEkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620251; x=1799225051;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=IqFL/jF2uLRxwxFF6tu1LceBiaKztFl4YtWjRhffMbvlFPW3h6gyut7NKVeie7n3Ny
         CM7DktAdPy7fKkcxltSGhVzb+Ne31U8Dx6gYhJUGyp/XZ9ax9sNuDuZDRTgO6P2X595O
         6t2plkcxZ90Ji3/iDTjLYjjcqmgsp7vZU++Gy9H2Fbezt/ICjTOduLkiOP5IpkBsy020
         1FL615hPNsbT4ad3YmjyMs6EKXq1Jr2b5ZWmGSCwpd+C7UJqQftwulk3wd033GXYtIQi
         gM9ItOzIQiEu7KlPWGs3qsaPwNltvOWl1wIUJnTnqz2fA3dBshWVwDjTAVlUkTo5wPyA
         MnwA==
X-Forwarded-Encrypted: i=1; AL+hErHgqKVmbKMppE/NQ3csU5d+w59ESBT8xjjzKJYzMcBb4CWcQuMaVtf6EKy1mYkxjQScL17IWkNidZ9p1k6QVp+q@lists.infradead.org
X-Gm-Message-State: AB4q+uH18iyLgCFFD8cKnCB1/HJ2Fo4zev8hyB57BgzsuxSMkQ3CO5DD
	bl28QuOraomIUQ1LXRKcFke8dkBCQMmLXdcSBP5D7CLAbhnVrB5dIkdK
X-Gm-Gg: AZFdTZccQVb59XAKmFuo4saW8j6RkoqgqE9hewEbiM750xfdLDNcd91xXM1TbqHwvV8
	2BWDnmm2PKZ4LMbDBVb7nkOqZd2raRKBqJZWoVOKvJIM+oTpiOcinVcm40/Hawro5nWs1UjuY/L
	dXBDMtbJZu6riXTTJHUhVevPWxMxxdHLNynqgYreOEcHAoyo/mQmG6cV+xUsLR/NuhAQm7h0pHm
	1RWo19AQNBSVDXVu/OpmhOSjhWPHIawTnag0klvlZyCz/9tIjlD3+s6zMYgpg3o3YeQfdK+vlBt
	y1/JpkKr5Ffer0BdEgh0kXIjKpC2DlxAga7osz4rlmtkHH3qUH/VxfLWOWM9a874v2ygTswWfRE
	DuLhO/8gL/SZbu0si0wutRrnuFM7SukpuU1KPeCsn0Smvjwx1i08odE7arEtmMSyyUwCkLfEoKr
	lsGiItYWqq6oqQqI1j2lDFkyhApH8KsheyXVItGi9gO2eDd/qP9LFmhwT6SGW2gw/McZCjVbwg3
	M/W4pRAp70eFvDl8moMCBrtBN3lLZn9IF30e1FhBI0WVc+7o49JwhhXwVlJUbQCMcSeg/aGu/MR
	Vt9GENT6wvFOX6CqYNYDHjo81oPXetgLwq/h0G1Ehp4o1A7jNS9Eiw==
X-Received: by 2002:a05:600c:46cd:b0:4bd:d4b0:c688 with SMTP id 5b1f17b1804b1-4bdd4b0c6e3mr464689045e9.8.1798620250835;
        Wed, 30 Dec 2026 00:44:10 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:5f3f:9d9e:f00:5c36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm693728185e9.7.2026.12.30.00.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:44:10 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Wed, 30 Dec 2026 09:44:04 +0100
Subject: [PATCH v2 1/3] ASoC: dt-bindings: mediatek,mt8188-mt6359: add
 WM8962 sound card
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mtkaudio-v2-1-ebe7539ac293@gmail.com>
References: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
In-Reply-To: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798620249; l=1117;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=KsOCGNB90cUPFZjCNjwE3Go7gSXUGjCiCDklkTgVqjE=;
 b=aGs+wLG1P9+0vQTirJslXFrdF+tz02F8OS45Iog6+OWkySVgylr32he1ggnY2I3M8iYceMIqr
 0piszllzf80BAmp/J86H9cgKSpiZrSydliFOMWhHswMBIDJYPJrs/MU
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_004412_552985_095B17BB 
X-CRM114-Status: GOOD (  11.45  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the "mediatek,mt8188-wm8962" compatible for MT8188 family boards
which use a Wolfson WM8962 codec over I2S, such as the Tungsten510 and
Tungsten700 SMARC modules.

A separate compatible is needed as the machine driver has to expose a
different set of card controls for this codec.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
index 539de75eb20d..9e1da39dd03c 100644
--- a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
@@ -20,6 +20,7 @@ properties:
           - mediatek,mt8188-mt6359-evb
           - mediatek,mt8188-nau8825
           - mediatek,mt8188-rt5682s
+          - mediatek,mt8188-wm8962
       - items:
           - const: mediatek,mt8390-mt6359-evk
           - const: mediatek,mt8188-mt6359-evb

-- 
2.43.0


