Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5448606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 15:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U27AUuaJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJW+70NY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uPx550F2dhaRlFqOrjtU5knvzEB9Kqx9Yg4EAfjgj94=; b=U27AUuaJ8ChfEm
	83u7QLf9nddupD+nqSpVe8EhJ73jQgmPG0JKkgQsK7ZprYnmw0djolHV+m1mb8Jj5lXe/7rOqrLsI
	6eE/pq0DvUd3enyz2yqysni3F/akGrXcE4E+PcyL/bPBefgMHucjQg4PujkpEuOj+7WY5uERcqxSD
	r0IsaEESh+l4wddoyhvXUhHt0r7xh71GRVnNeTJg6x+S1RfFnnPiNzjukVlUmcIormFp25g5s5pHB
	14I9PPClCSTJHFDb8SmubkMsHakxn2EuAtTtE6gh0og9zb7V7M2VqbLhYj0v/jZhehSR2qdyL4eqa
	FG/FBGFIAXrT6pavk9aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ7C-00000004943-3TiR;
	Tue, 29 Dec 2026 15:27:54 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ70-000000048vW-0KjK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 15:27:43 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so54317365e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558059; x=1799162859; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPx550F2dhaRlFqOrjtU5knvzEB9Kqx9Yg4EAfjgj94=;
        b=EJW+70NYO4AWC7UzM4ZkASNUpz27kFP5kcp8H6EpnL+tf8lLe93AMlk9FCPeInla65
         BEvIKwLW2iStJ+tVnNX9rx7BjBz0oLLx7lqkzkzL48SEWYSUmbAx80jrUOw9LsPtHtjH
         j2US9h2YCdFAVbhLveMD4+4KNwAiqwgAnpAjKqsFIP/3v8MCdGSQUJW/e7x/MTqDMuU/
         onMhevR5ZtNjHv2wU7ZOpAxjWCscvL9Wo4BrYuPPmHIxs2/dy8yl75ObeOGLzbK0rhqw
         5p1ZX71NsNrv676gRjJf6NgNm1Gb2ezyxa3g1Cnl5yk0HgQY+jL786S3ntpD+ohNWwud
         M+IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558059; x=1799162859;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uPx550F2dhaRlFqOrjtU5knvzEB9Kqx9Yg4EAfjgj94=;
        b=LFkdjo6lw/e364wkzMZ28Ax9hrqTOg/Yu32O05AeZfEJr+3aG/veYSAQntjXXEBoYY
         uehMjjfm5aYMV/HAkFT8dSABsHw12j4okhkMy1GJsFuHtVR0oWsn38Zg1xVZW1NNVrZ3
         U1esS9qa46/kW/G/Eko3ZmIMRmvTeEGjMjL0U8HtHM1lz9E4T41NZ2jVb3z+UI7439R9
         QaN8h4FGXj1hGyXLTKwi43cNJEN+mFDjnTnnQLp5hMAdLOjcO09WYfFm0J6eafS3jMKf
         RUhoW792PMAeGqzDjmgNFAxrAg+sOCzcgM2S+75ogaykEJ38gYaTGLEWDOUwpsUMXNaI
         p5vg==
X-Forwarded-Encrypted: i=1; AL+hErHdBrAAQHK1jUWht9OlAbDJaGslyEk6Maxako6HfSp20nZJhImi/cknfXrAJbWnLsgMUy+ONeibC2kRU/DA8r2y@lists.infradead.org
X-Gm-Message-State: AB4q+uE5SwXXaCSLKu2Z1FcEPZjVimVbjdrMR+W4PLrEeIA/PS5XzQFq
	xwblPXNuqpqEutxPddjVE/hz0U8jq9VuFSQ+WrNMKTLycIQ1g3oAqao9
X-Gm-Gg: AZFdTZfvigWd8HEk0286NyAEr5Z7F8w+q5WgDb6oe+qBm3i1fvR4dMhOinI5AesPt5b
	foFDKLKJDhPhjTK4MFj5SKDGCot/AH2E25clbv6EZQjofYi8vvW8HU1PcMtnV0uA72OWprXZG8x
	hD4I3qb+P6qXyYtAL05A/S4qtFmnIPRZHrHV2McSlwdm461IaqVirbxMx3DGcgbpGYiINOVS9Cu
	faww/E3fjWAzx7ZBWrqUBAeR8XbPGWVFmrIJRn9nbpQvY93VrzjMMfclbU0QL2+dsxo3Mk5McUX
	wgtscYyPU8zi4MBek+Yz/6gqxfIhKuAgWbYkEFP9ev3I4+EPftnEGn+++/Z1jLOrkA3cNSmRVH5
	IJdhltzLP8fWH1ee56rqTHUwA12WhlM5PrYGhuW1fegKtg2qwiMmySkKAX04QN1M2j+qMwaG7hI
	9Cq00WwCWeDnl0+nReVAfJbTxKicMO4NJKlFAgMBPVL6LLlbi2hXYM29vtJXp4yPX5Ve3ISKjO4
	EN4A1coTxVU3iFR4lDkYmoRN7ig3JbX50QxA/dMvDVQqSrne1ef8G+2w+LZflq8mjgB+OTqfbkn
	dgr4qZYeXc/QfdVQmhcY19aXcwL4KBHa3zjr1702uPXrhyCgBtdNqgk=
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr378026305e9.28.1798558059381;
        Tue, 29 Dec 2026 07:27:39 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:38 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Tue, 29 Dec 2026 16:27:21 +0100
Subject: [PATCH 1/4] ASoC: mediatek: mt8188-mt6359: drop SOF links when
 there is no ADSP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-mtkaudio-v1-1-07b0e52667f0@gmail.com>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
In-Reply-To: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=1381;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=FGM291YKTUC4/p6ala86yCQ74yKRS0UypsUqZpKPHAk=;
 b=8vpE0oayZfK2pFOZ4tFLOw/e5bzcdrAjBuuhNYZtESVUSj7taxZCQ4F7p87W6KAiJGdvwJswk
 3vhxR7XiataAfkJzGXFitOmVjqoQucjyq4nXXyMBLHeUERKgJsUqVuR
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_072742_142178_8F6BA0E7 
X-CRM114-Status: GOOD (  14.43  )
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

The "mediatek,adsp" property is optional. Before the driver moved to
mtk_soundcard_common_probe(), the card was limited to the regular DAI
links when that property was absent. The conversion lost this, so the
AFE_SOF_* back ends are now always registered.

Their CPU DAIs (SOF_DL2, SOF_DL3, ...) only exist once the SOF driver
has booted the DSP. A board which does not use the DSP therefore depends
on SOF anyway, and its sound card never shows up if SOF is not built or
its firmware is missing.

Restore the previous behaviour.

Fixes: aad45b8aa973 ("ASoC: mediatek: mt8188: Migrate to mtk_soundcard_common_probe")
Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 sound/soc/mediatek/mt8188/mt8188-mt6359.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
index f07aeb637108..0406e3bcaa40 100644
--- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
+++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
@@ -1336,6 +1336,9 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
 	if (legacy)
 		return -EINVAL;
 
+	if (!soc_card_data->sof_priv)
+		card->num_links = DAI_LINK_REGULAR_NUM;
+
 	for_each_card_prelinks(card, i, dai_link) {
 		if (strcmp(dai_link->name, "DPTX_BE") == 0) {
 			if (dai_link->num_codecs &&

-- 
2.43.0


