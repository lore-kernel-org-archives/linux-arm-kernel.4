Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B83F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 01:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GXbL9DlK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ARlNgVTU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQGAULa+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=juAcgo0P2p+XATq8AImJ4/2EmWJGI4YsTUIxozQFTcA=; b=GXbL9DlKH2Y/MF
	hSGYRqKLCzO0SXgYpa9V1hAr2rKVQ7+0mak8tV51YaYnhNsetOW3gkJa8lAKLcyvBZoRT4j4bkLoK
	lOH5frgcqPc+xSP8QG7ZAui4DYBG+F19qjjKTgjBjLBX43vmo96il9oPDcWNywKsLH0327rNnuNVh
	4Pu9dqmBxN3ca0lD3qzEy/U6mOGP0C1BmJjcJ5pAhf+0LvOmeilq8YkRdlgV5axBMJX5gBdE5mE1u
	JyMjciviIBd6wUaQ1yf2vVg2LojC0eWKtInkcfHB0N/WfvSSuMmch/iw1UQl7siwxCl6jG/eufnbf
	P+mUPloeBL/nm038q/mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjN-00000009pzM-2dlU;
	Wed, 02 Dec 2026 01:01:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjK-00000009pxe-2WQA
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 01:01:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=juAcgo0P2p+XATq8AImJ4/2EmWJGI4YsTUIxozQFTcA=; b=ARlNgVTUBZclGd07g6VYO8DYyK
	OnUVXfqJPQaGOdGlyil71RDcRmmprNcCScR1JyeQWIclfFb4dz0R1dR4ArGrVvHtj5Lv5GjFP2R/I
	UEgO2+iMTiZbcfnHWCvflWnFktnh3q1tGq/Yl6h8poxw2lXdIdZY9proUWFwcn/zHZHEQTh31/ZZD
	3zHI5ZV6vwUODSdtbdAv1A1DYg/qDAKiGNXEhtRxM+KqoxMGnqNd8mGJD8uHS22ixQpxSbqLq5Ezy
	ih59qhTgLSyhhR+xp+kxSL6Ivl/JyYEJmnm1aNCtA9PNifqFW0OU2Q2biDH1NTaBIjxGs+d3HWiVb
	mOy8bw+w==;
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYj7-0000000BfAk-1WhN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 01:01:44 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-386ab9ab619so18799037eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 17:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796173299; x=1796778099; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=juAcgo0P2p+XATq8AImJ4/2EmWJGI4YsTUIxozQFTcA=;
        b=jQGAULa+JkxcNlsbwBc1aLogABzOH2bWI5lIdDhJGsfstGUWrGfIOaccYwvQCB9O1u
         p9TMyWdVaVZzQwSOyTiew8bXlor4lyytueLNj7LEfBRvwK2nFB3he61rIBhYvad1T6Bq
         0vz0XqqipT3Ze5sz6uiEVj8gzskb3xwjDni3PeAmJC9aKwurXchbGbWpP3Mf1IDBCEc3
         9K5fk2db+1tLP9e1Iwdx/x006ZQC0EKoa5uQTgBCUIj+sLk+l/GqvmeTP4dnY2aD5XGn
         WdvjL3UwO0k4yzmxiA0JULgcGLfYby8tkAEOXiaKt71GGFO3nWx1Zd5wq883zsU+5MV8
         DP0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173299; x=1796778099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=juAcgo0P2p+XATq8AImJ4/2EmWJGI4YsTUIxozQFTcA=;
        b=cEFtnQygaOTnWfUKNmEwRZ2wh5X9e7TKZ7Rqc6ChbhYOyFRhYTvdIvPKIVZxXn4+R+
         0ICumnwqKpwmDOtN/7zxi3EZ6edFwXyPzz1P7SOtLYTTdGseFMtRJW6Yqe9hjsKUy4Hq
         rI/6YddHHUbxdIxGvqM4Od7oIuct4BEAeYzW2+pLxgq3GS4jCq/yFqYjmrhS/Sczlwr1
         pzjA4mz3H6LtWqNatEs4h9julmWFnd8CrmsAu7FRztWSVM1ZczJAwh7jOiLu41n2zlZ1
         kYqsxVPdRMJBJ3LkmhB8NYLlfS0p/Xi0aPY4eDNPjFJeCSDL/6mwjddPc5JRak33EcQv
         gX+g==
X-Forwarded-Encrypted: i=1; AL+hErEbmLwcq/8OafCWQaQewjWrqD9dWOASASpdd4xsgjv+oJMR4KU0LAKsWqAmMTY9pWcm18nYab1t4DZjQCfp2ThB@lists.infradead.org
X-Gm-Message-State: APuU4Z8xXXwNkrGSpH+cdS09it6YOQVvNrV0Mn2yrqHyAJgybjWjYug4
	A4ZYHX5z+o6Oyf3ODzeqkfyi5nXN/Roc4AU1HdhqqU40KH71o3fymVZz
X-Gm-Gg: AZFdTZfUB2sN+hoNq0AT2OYGtURSGz6or24caEXhpAcv3SQ2hGPhoO/gqyz25FiR5OD
	ApE3QwSRh74q8DMznvwsTjcBVN3QPs9olnHZwpl8IQxBXPfRQI4zX04+4O6CORf7f9/0sYTxlmF
	lyqca/1MyN2m3Ot5GNad7vZWg90hhiy6iIrXcXuY/NJUgBfOwJQfBSA+0T7TkDGz9P7muBWZSHC
	bwBON/ktjxeQThBzBm51nB0DRLayxfaQu4B8xpHFDHdeYjY4l3ic9tF9Nc5n0wxmJy/YYOIP9wU
	JsOLudZLI6+RB6jZ9K0nYV4xZ5oM5DRciKsxlhsNB4FyBERk3ZzKdm8jeun+22XZIpyTyQ9QqCC
	WuhFM/w3NFvZ6xYO5TH3cPMi5UdQE3l6MVX11mLJjNQqjLmkW/WfiEJEEX2gmrmm2uQBpGH4Npe
	V9olWl5UN1qjaOJfZRw8wR9fi4L6YUw/8GPEhyKjgmdz8z3v3Qy3lgBmA1XyPhQFUW9bl3AVy/n
	ZYH+GvYv8CfqjAzziH5sXxe3fboAgWDFS0PG61laGxI9mdYRVekhDgm8GUYe2Oey/0+m9UKX9Tk
	NJTzlA9ohZ9vDwtTzsZ3nmKbe3+P3LUCRRB49idzWV/2U6m3XapF2A==
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id 5a478bee46e88-386b1004ac7mr32610045eec.11.1796173298858;
        Tue, 01 Dec 2026 17:01:38 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm138917113eec.10.2026.12.01.17.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:01:38 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76 1/3] wifi: mt76: mt7603: fix out-of-bounds read in mt7603_mac_add_txs
Date: Wed,  2 Dec 2026 09:01:28 +0800
Message-Id: <20261202010130.442099-2-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202010130.442099-1-maoyixie.tju@gmail.com>
References: <20261202010130.442099-1-maoyixie.tju@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_010142_390200_B2FE8BEC 
X-CRM114-Status: GOOD (  14.13  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7603_queue_rx_skb() walks the TXS entries up to skb->len. A frame of
several DMA buffers is not linear, so skb->data only covers
skb_headlen(skb) bytes, and the loop reads past the head buffer of the
skb.

Bound the walk by skb_headlen(skb). For a linear skb both lengths are
equal.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: c8846e101502 ("mt76: add driver for MT7603E and MT7628/7688")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/net/wireless/mediatek/mt76/mt7603/dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7603/dma.c b/drivers/net/wireless/mediatek/mt76/mt7603/dma.c
index 491c8c937031..b7cddd3e56d8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7603/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7603/dma.c
@@ -113,7 +113,7 @@ void mt7603_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 {
 	struct mt7603_dev *dev = container_of(mdev, struct mt7603_dev, mt76);
 	__le32 *rxd = (__le32 *)skb->data;
-	__le32 *end = (__le32 *)&skb->data[skb->len];
+	__le32 *end = (__le32 *)&skb->data[skb_headlen(skb)];
 	enum rx_pkt_type type;
 
 	type = le32_get_bits(rxd[0], MT_RXD0_PKT_TYPE);
-- 
2.34.1


