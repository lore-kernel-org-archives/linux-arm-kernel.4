Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE63606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 01:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g3W/YppF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Nlds61kI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImnpjAY2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0WLoSOKVk8sYX+/sOw+0oerdFGEwHlyPHS/gwAQar7E=; b=g3W/YppFvTEXgt
	IOgURDyHWPMq9XjiSuvnD/LMC6jG6LFYrAUs4zZMEOkOvHJOpBKFa+gq3dc79U1mtEFP7Auble97i
	xce/fRM3f4vsW89TwMMybfPEXQLTPwgDvL3aBFetFBhfz5Ziu5PL+ru0n2R0LQZR7F/Kd5aIzsD7n
	vOdP7fhPGEBlgo7rbeNq8VpQl+XeVBtuZMl1dt2B8FfhsSzTqNIKfkoCypEJkYigVUZmKFUlfnV1V
	73Av5WrrFUyb3X1Z/VKNkI96pQ4Xeu+Hb+RvwIag8hhab/P2di0mvWtbvN7s6KVLKbzfBtCMXuXMF
	rP95LdyqJcCnBfY/sqJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjN-00000009pzk-38st;
	Wed, 02 Dec 2026 01:01:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjK-00000009pxf-2jVl
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 01:01:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=0WLoSOKVk8sYX+/sOw+0oerdFGEwHlyPHS/gwAQar7E=; b=Nlds61kIRq+OjZNd6OyXV9rzH1
	tDuWARYk5CbFLddBLD+0R9ZF00sxnS05bwadKeAmVYWewZMhevzPJldUI+wGjwdBfGzeVHFmmCuQj
	HfYhDsKLMgPPqQczlLxuVR2wGYauKXoJ8ODZI5E/NO6InSL4Ou5/1VF//zocVC6axjKdA0iFdpIhJ
	PUDCh7LCzPAsPj9MTqhvet9QoPOlrsB+mq0e6aHIS8triYXnrAlGog1OJqet0i0r2EKDCM3IPO9O+
	HVpWh1sv5JGYnbtSillu83EeXbjMH/MPO3zTRrQIhtSSrqizUfyWP6WWntbqlsIpHk+d+Uq6VwZwE
	qQkpNKqQ==;
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjD-0000000BfBN-3h7o
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 01:01:50 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-385c497bf94so572501eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 17:01:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796173306; x=1796778106; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0WLoSOKVk8sYX+/sOw+0oerdFGEwHlyPHS/gwAQar7E=;
        b=ImnpjAY2ixn/fMZESHTnvdulI6NKaYul187zwcMaEBY3ZNUnHBipoQdiBQPnTy52ol
         Yfsi30fFuh1IzObV1ZXm1NeRXuFO7IIP9iY7ormHnsEKSsRqiNaLvkLfJwbbC3Ug/8LL
         cP7bAG2NNwjl8ZeTW1e6LnPNHV33gEUCt2JtddrJUNs6oOSacNuH0otd0oQXWNoAssy5
         +9CJiyTzHRVPn2nHVneThfiRMff8jWqucQjtWs6ONaAAWH3msxcTbIV1k5IpASrC22V6
         K8fXKkM0Wt4Y5Ne2EbM3x5WT/Yn6CzB04Db5l1PBdtjh/PgEIzv6yoeuYpkyhQLsrzd8
         xKjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173306; x=1796778106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0WLoSOKVk8sYX+/sOw+0oerdFGEwHlyPHS/gwAQar7E=;
        b=ueqeBwo9lTjDcOHPbv44lzLHs4dFzZ+9napRuPAzn6IWE9Dq2QlAWynR9/IwyPszgU
         AeJgfn5tcstkjuWAlUwubjZ10syosb8HD++d1qdRYM06AY0TBfb0jSsktVnlVf8ZhSeO
         paKsmcEPZSJa9a4z5qVvxAs/uSGYJa8GasSr4kjWuPKwefYmWwEJ3zRovAe5+fPAe0R8
         rMgMYMzSFJU7rAhL+21uq/+W02FNZ76Qc8JxavtSNRp2w1Pq3eUHye7r8GDrP95CCGzE
         EHWKrq4tHWjgrpupDm7mv9DxaqFZyJDiAwta15NSKuznUhq7somuGEEz2fAidtuDpWaM
         2H0A==
X-Forwarded-Encrypted: i=1; AL+hErFeeNBzUyxJqOGKz4X501xjkl5hAE4g0lpLA1Gjbcz7e9sDSiSRYi2b+fzCT0el2lqTRwIx38Kjxg1apI7hifAh@lists.infradead.org
X-Gm-Message-State: APuU4Z+agTb6TNuqqm/eq6dotXi0wBTzCVRm1ULnyr8j5L1ugY+ZVkRV
	ZowwtbW6h7z4Y83l8yM3x/+OfrSibocJdsxwqeeG+qfMPdnLbZwsDHty
X-Gm-Gg: AZFdTZdumugBgnBaMITb8HoaZhyMdGsnFSMSjp8b3wyX3tV7ySYra8kcZQFEn9XGCNX
	GRKkj1bsbWkw9n2xgqcYivXPQDbRTjZrKepOrdukLzjxxUOt/9oGtuzVET10q++Pzc3gisXiPq1
	+WF+NLWYntaG5lp6FwQuJEHODJiiWsLowovrLETPhJhzaf2dbEaQbp8mdQaIiGwZttXLTnnwgeM
	nFTcN/aAXbCtLzvjiow3O30B/WzCTKYQNQETmYmFcXTJ9MZaCpJqMf9yXazXuPZd7Tr6342AVcq
	EgB0qX7c+jV4FvtVBNghC/AcAJ3itMcA10JKnXAvH7kTI+mq1eL1EVFensgZ0PqFn/Pay9Ftx5H
	Mkb9kTmvqWhh1uaAp5o7z/0h3ZyyKfZeyFcJSvdAupNrp3txyJxxmvsgkehxnEMMVC+dLoyQPmv
	nE+R46uKDwYDXBQ5jpbUqw4nvNJ5oSyaYIbVINLRpG6A8tZ7IdVCRgw4wVB13GIR3GqBIEqLMSz
	26weBGTxcQOveRnmlABHH+fX6LMDgl+siqTxICjUHpFVzUksD/lIqBFJ3idQddMLpNruCV2DxD1
	LoMtkruAk7K9bd5vWQJGXVFPx0FBKN6snRk2Z43MLLkmWJnRyBDIkw==
X-Received: by 2002:a05:7300:d401:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-38569256f32mr34296719eec.0.1796173305073;
        Tue, 01 Dec 2026 17:01:45 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm138917113eec.10.2026.12.01.17.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:01:44 -0800 (PST)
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
Subject: [PATCH mt76 3/3] wifi: mt76: mt7996: fix out-of-bounds read in mt7996_mac_add_txs
Date: Wed,  2 Dec 2026 09:01:30 +0800
Message-Id: <20261202010130.442099-4-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202010130.442099-1-maoyixie.tju@gmail.com>
References: <20261202010130.442099-1-maoyixie.tju@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_010149_395969_9FCC4153 
X-CRM114-Status: GOOD (  14.17  )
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

mt7996_queue_rx_skb() walks the TXS entries up to skb->len. An skb of
several DMA buffers from mt76_dma_rx_process() is not linear, so
skb->data only covers skb_headlen(skb) bytes, and the loop reads past
the head buffer of the skb.

Bound the walk by skb_headlen(skb). For a linear skb both lengths are
equal.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/net/wireless/mediatek/mt76/mt7996/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index dfce362a0cc9..7a33f5ec0551 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -1715,7 +1715,7 @@ void mt7996_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 {
 	struct mt7996_dev *dev = container_of(mdev, struct mt7996_dev, mt76);
 	__le32 *rxd = (__le32 *)skb->data;
-	__le32 *end = (__le32 *)&skb->data[skb->len];
+	__le32 *end = (__le32 *)&skb->data[skb_headlen(skb)];
 	enum rx_pkt_type type;
 
 	type = le32_get_bits(rxd[0], MT_RXD0_PKT_TYPE);
-- 
2.34.1


