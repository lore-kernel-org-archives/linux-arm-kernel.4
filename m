Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22051606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xUELlYSF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z05RmYnP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nzL1bR4mvr1PX/KH4uQDg+/LklnlZh40Fvc0cW8Lhlo=; b=xUELlYSFqVYNJf
	FIAXyA9VWLSOPgzMzc9gz9zkdtHxYUEWBKdGosr7YmkoxfceU9hzjH0Q5yUeIT/jlLZvrf3a+01Hq
	QQRg2t8JRgJdEZ6Vq2gzerbAwHxzi9oSnpSRQ+8QrCi2Rr9w9Q5gr1L53c5yJNnXCSlDS1BwZ9o1c
	21C37SyAJd1GJTgWw5PEsWpeSrVfV01No2plW9hDCCkIpqI2zP4o/ezZEplLiLa94A9UFNE6PPSaR
	dMM1vK+5051v8TWwf4uZUKSVWaezn6ue3t3VscbRqBfPNHvKTWlryA6IbsSdPqoH4oZr2oqMiifDv
	vrLw4W68pAEGpPNn+2Lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtSu-00000002gfw-32Sm;
	Sat, 05 Dec 2026 17:22:28 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtSo-00000002gcF-3czn
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:22:26 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so1316876a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491342; x=1797096142; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nzL1bR4mvr1PX/KH4uQDg+/LklnlZh40Fvc0cW8Lhlo=;
        b=z05RmYnPA4Y6sE+aBBnQt3yIFMfeZ5FN463adCKXsSSkH5QFr5ACvqTJrdkLj7EBWN
         R3S0XRgzL4lw0M3G8o25Ow+uirFOn5GlkJD8hIFfa5XY2gEiSPxqWJJ4mK9amJsUCP/J
         hIkiQH/MIT7djLFx8DXNP/xpKAAH6utjkQGmI0jSfyslAD3Se6B0/z8CVL6ArTSgw7nP
         hIPuj/40wTGe8fgd6i57PTZ73LzC/akPljMa99OFhDSiBeA/xkWPDyfC1ig69tgqvJOG
         gDpTGL3rCDIBd8wJ+dSVPQPoamxtV1JyFwny/ynflmT20ZoqZSO1b8fXZFwwtRiJ0AbH
         Y/pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491342; x=1797096142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nzL1bR4mvr1PX/KH4uQDg+/LklnlZh40Fvc0cW8Lhlo=;
        b=ftbghCywQQnw/OUyiu9tjCeUVcTJCERxeyD+D99xodAYhzC2MzCPPc1PK20KkZRu3H
         m514ST1QfYVuZ5N3NGa0ePvHaEuz4TsHvQ1WmiH0OqlT7Aj3oKXoQLJmFkA6BGdxXEhO
         eOofFrb14wgBF0LJzKr45dK1jFeRdgkB5qKnpSaMSA7LYgHMAWFC76R1wykpz/cS69ca
         HjpxiajNrwBMVFRJQOPRV+iAhk5LY4B9kTJu/3kcD9zCeQxXQWaJLcgAadQUc75TIPBs
         UZcMtgvIzV7qKyleAAE+ZRY9KHafwMbfam1v2q+SDEk3kc4chRY/Ysu7Q/hT8o300c3z
         XWBg==
X-Forwarded-Encrypted: i=1; AL+hErGLem9w4jkiQ1DfxIksf3k0Q2gLvDG16SO+km5uQy6fgjpaElb4PoF4cgRCggK2YsMMBF2W1VkFtl+0zT5gdQoM@lists.infradead.org
X-Gm-Message-State: AB4q+uG/Tnn7sHf5lgHuyyLsQSEaKnY9xvE7rFGbPlqB5jTn/j6W7KTT
	16P6i2fAKUH6fPvr1dsrOPFikKnino/jzHNajqsYQdvB+N51Fgl+VivJ
X-Gm-Gg: AZFdTZcjyrW/Uev7BC9jvj/cO5wVyX15X7z+K3CaDLDzJKtV610ym+H1yuBJJQCqLPc
	iStji2H1c7nieXgk94ZHUohZs1AYJnGyRzjIPrQKBLNJl8uqTRV0GdiY4wzqhlatfw5P7Ucbeyn
	4q2A6NMhHdpMD3x99p3lk8DN5dQBtrgYnj98gpZuFwQsFb05p+Ic7LdjDhzhpBpH7LsJzwQYnca
	fBudk3KnHPIW6UdNVYw5+hBFHo7DAeiDGBM3ucKwNj+oRXfBpAMn1coAwksX3HU03+NVFD1661c
	6fVucs2nXcgIBmUpjMmvvtxUetXygrknFZSwqKFV9b9P+fiI6PJtvcQNCMF8pDCGMnqY5rZWe/l
	clTYU4/jcAbo2JhcVQGSnimbnGX5nd5sI41pJiFflN+KLlnG5fRVvYZEKSk7f1MtkpsJCJKmHJL
	ovrjQ9AO/775vTYwKBkpR9UZWKu1LZPIACYDOeRcyIGTGyBQuimQ/KlNRyNu6qmZyolujMS6EfC
	rvNtmJONFficr4fIAHExMsiErmthKda/Hb1v5UOU/vqHJ7ay5Goq1Fp/zeeszD3rj6T8kh7AP8x
	BOitzckVw2fQu0KD2rJxwVU/vL8QcqlE38Lx9zO2B96p1o9NsT8KFbx4ewuBRwVqNghsTrzUBL+
	nI7t/DeN4MFz5mD0urxghXvEDpN9r6vLUue4+iF2dARrn
X-Received: by 2002:a17:90b:1809:b0:3b0:9317:5842 with SMTP id 98e67ed59e1d1-3b5e06978aemr5711420a91.48.1796491341794;
        Sat, 05 Dec 2026 09:22:21 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:21 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 01/13] net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring setup
Date: Sun,  6 Dec 2026 01:21:40 +0800
Message-ID: <20261205172152.3142989-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092222_936710_1E724403 
X-CRM114-Status: GOOD (  11.32  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_poll_tx_pdma() resumes from ring->cpu_idx, and that field is only
ever written by the poll function itself. mtk_tx_alloc() resets the
hardware CPU and DMA indices of a new PDMA ring, but leaves the software
cursor at the value it had when the previous ring was torn down.

Start the software cursor at descriptor zero together with the hardware
indices.

Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
Link: https://github.com/dormancygrace/net-next/commit/c865cc487e7008aabd7a6616be5515b7541a657d
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 21abeccfe0..e4b703a79d 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2749,6 +2749,7 @@ static int mtk_tx_alloc(struct mtk_eth *eth)
 		if (mtk_is_netsys_v2_or_greater(eth))
 			mtk_w32(eth, val, soc->reg_map->qdma.tx_sch_rate + 4);
 	} else {
+		ring->cpu_idx = 0;
 		mtk_w32(eth, ring->phys_pdma, MT7628_TX_BASE_PTR0);
 		mtk_w32(eth, ring_size, MT7628_TX_MAX_CNT0);
 		mtk_w32(eth, 0, MT7628_TX_CTX_IDX0);
-- 
2.53.0


