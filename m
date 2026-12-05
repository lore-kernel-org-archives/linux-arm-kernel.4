Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82BB606A335
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tRpuErIF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoV629Mr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cf0EggvPvuas3MhDk7ychANpYolebQ16TLXEe7u0cR8=; b=tRpuErIFQIYkFi
	g2Pe6WSn5C3hrWi6tJCdxnQXOawbjX9fGekeewaNdOH5HCx+wSrhGBZaD5Lmnoex7VJXDbd/uG1jg
	caimxs6d2uni0rXttbb3+kLFqs6e6jtBDfskJI194TAmoPhTi8uCWljqTRVZN69T5VXQot5pOE5BO
	wzBhSqRdC1ucz4o8jqBnaxn9XnuvfOa0tCecCx9EwHYKGTKg4RttKLdJKumWcQO+cIR3wZ2oIrMDA
	NHL3BhtRrmktduOfInSbSXfONVPJwHOpe3pKxmuvIIhxmBSYhQXhpkW4qOmEWAvcx/KAVqKK2S2mG
	HOEqY7qf1dbHc7dJo6eQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTA-00000002gtZ-2ZC0;
	Sat, 05 Dec 2026 17:22:44 +0000
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtT5-00000002goZ-0CvC
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:22:42 +0000
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-cded3aee68bso1120465a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491358; x=1797096158; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cf0EggvPvuas3MhDk7ychANpYolebQ16TLXEe7u0cR8=;
        b=JoV629MroVCdyElT7mBpYC8KqvjOq4wfjUKEWKyh8b32gG3C+Vj3MxwwyowFDlKnJ3
         RO1H9FUKj84DtUpYADxSR+ahhhHr8LD9SdrmV7+xjwoUFLYzWaTug/I9D4KYfsAeyeih
         Jy0r9y4F2fWYr3QdswnIYmEgqtdoEBd9xZnmP34HBptPg9rozfa2Ri6XPzcDOJabNloN
         XVFzWsETVYIibErBBvFU+cCOyYiOhUUIyPHZCLaJWVfhpD4tY/vdOh7H7pLBsPYVRsFK
         3VSqWUY3eIbnfhnLc2TvRrJMiOtEJdTwEvPHU3YsEZGIknq61zpMgzQe/EyjdtlukZ3j
         KulQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491358; x=1797096158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cf0EggvPvuas3MhDk7ychANpYolebQ16TLXEe7u0cR8=;
        b=2trs6tFroUpqzQD9oCjcXa4f3nrgtA6wnTMZvGlK1N5dV717YvbhNuMQJ+wsEa91wk
         7GbNyyeI88YKsRXWM0ZfBMq7/ycl7OzLoQnLAyOmN1q1mXF5v2/ts8uFR7xlbsBdio76
         DrRaBHIguQkSuQRzcvJ7JIsw6UQhHQeRie8w1KWq7qrt+BvztMczdy77GDhGGKqsgqvv
         zYoCotCfMTWKvY8jhuF23TYioEAOQ5BL5TTyv43E8Gc9giu6sdDwmieOCNXIxg/YCSys
         +Ezn/wW6a9xUxKErv99x1F20xbpjxilyzZgkTb9qLmPY0R3gJsN6cR0vD+OXSWaUTf2G
         wGhw==
X-Forwarded-Encrypted: i=1; AL+hErGI9vvGbtNAbfpLrGro9z2ASlmqachQWlM2nx/NzgpRlO6/jsoTadwiQtRn/lyTFMqTQ4izgrbgGRb2gmAGRRbq@lists.infradead.org
X-Gm-Message-State: AB4q+uHPL9GNj/UA7LCbJXo/h4gB/Q8Fo7LqonaYZrOoyQdzAzgzG37l
	KkY1X93LZDfJyTl6miovU2Ec6P76h9u4Vlg/ms22utjmMw2AHwK4rPAl
X-Gm-Gg: AZFdTZc3ARZwNbbeyzpji8NPdsncygOeDpi5DfTPCgMOIk4MR4QVLcL/mCkprSaW5mH
	DdpmMUSxM8Hoyxvi9DxkAEAqIq4Z8pgdQahGExzbSJXueKi+D0T+TY4itSDucfwSD7UhPS6AfOx
	28dnNiH+TJ+2/sF3kSJdz2LMM9EWJkOlhKcereNOQcBhllJLMjADU/6AgcyhbNmhnP4Z6psSt6f
	t1sY7B5FXJWep3nbvB8VBZ/P6p3Xv77bZJTwhR5sE7OMDZJN+Y7sig39upDMfWPqr3cu5UTSg/M
	XaokSJyYnn9zVv2JECAFP3II7EVjvr5qSB37l9RsYW2qgM2RLEZnWzSMQ8KcEoEtz4FD/FlVxsa
	qG7n0TL0iR0TbBghEp1nS0uYJ9EooeO+9gOtN2NE/P7rSRhx6n9FDNdnga2qh/uuLrrhn9Afh6e
	p2Nz+aTRrf2U9+4bFsqzqWtzQASOskdKWusIiciWoMklyypxHSRjruL2fd/RjZdeH/qStz/Mywt
	+4ry9/DaQx6A7pClknN0y8xZJ9O3fklGhA8UHTvIPVHWjOUHahuw/3Dz06/MulJo80dOEfk5hSL
	Qkt/UE+tnTl+8tFJDXZ4oUy/7neGu3dubazqeZnCcmydpBvxJ8tN8IF/SkoHGLU2mLcvZy79iqO
	A4x/J0oBWlJSJpPpeZSo4ha791SrzRVgR7SPlpkgwDbDi
X-Received: by 2002:a17:90b:53ce:b0:3ac:b6eb:e0de with SMTP id 98e67ed59e1d1-3b5e05490a2mr3716826a91.4.1796491358097;
        Sat, 05 Dec 2026 09:22:38 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:37 -0800 (PST)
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
Subject: [PATCH net-next 04/13] net: ethernet: mtk_eth_soc: complete PDMA TX on the right MAC
Date: Sun,  6 Dec 2026 01:21:43 +0800
Message-ID: <20261205172152.3142989-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092239_099297_3B8A5D5E 
X-CRM114-Status: GOOD (  11.61  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare for RT3883, which has two MACs. mtk_poll_tx_pdma() completes
every skb on MAC 0, which is only right on MT7628, as it has a single
MAC.

Use the MAC id stored in the TX buffer, as the QDMA path does.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index a52f6a57ee..4099d7c426 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2541,7 +2541,8 @@ static int mtk_poll_tx_pdma(struct mtk_eth *eth, int budget,
 
 		if (tx_buf->data != (void *)MTK_DMA_DUMMY_DESC) {
 			if (tx_buf->type == MTK_TYPE_SKB)
-				mtk_poll_tx_done(eth, state, 0, tx_buf->data);
+				mtk_poll_tx_done(eth, state, tx_buf->mac_id,
+						 tx_buf->data);
 			budget--;
 		}
 		mtk_tx_unmap(eth, tx_buf, &bq, true);
-- 
2.53.0


