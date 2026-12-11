Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E57F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 01:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SwrtjdKJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i622TtmS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0Yhf9e64Tuuex9+n8fq0/CD0nTXr9WKgLGbUzrZvy2Q=; b=SwrtjdKJl9DU9C
	CeL+HPuijsRKds51Pkz/kxkOGZRgO1Xim9VVkBDMqxysA6kang2qSd3doCvdAmKs365iEkHVITwXA
	dK2AjyRooPIgcvYV0/IHXKiGlkRnD0xHLspYvCHnUZRqUO7OH5ZmOguSKTbYb9K3N8d+D0IffDyVG
	cJPmpzEt5WvDYPMuQcyf/G3tsPyyXYCyE20+NwzEBwcCZfnOoWaOTZ9GndDPAY0L71LKWWN0Ha0xF
	4f784dmP9U8O5GZzURiGn4hjJQOchj4p2lnLG8OJhTc4z8Pg/VopLcja8/vcEwfo8kz85vItZQoxw
	ntJlR9wfps8Pq3XmmzEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4b-0000000GxfF-0NjY;
	Fri, 11 Dec 2026 01:05:21 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4T-0000000GxX6-2met
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 01:05:15 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-ce14634f546so39237a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 17:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951113; x=1797555913; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Yhf9e64Tuuex9+n8fq0/CD0nTXr9WKgLGbUzrZvy2Q=;
        b=i622TtmSZ7+veeA6widMJTnE53ydS0Dqbe5QXGTEShlYGP+80E/dAcPy7e9G3byeE6
         rE30hYc0IWoSRW0j/WFXQjSB2lIhJccHL0njYj8Dm/Szyjs68XaYqEKpCw5CLZWJSh+K
         XMsbiCCJRPEJZm66avDQOdIueeXx2mh+CRDa6Ius3q9MsVQ3BAX/89CmcT74AXhl4p1/
         /Hx2RtJ+C8WbQ4EC5MMAEI1IxhoN9UnbxcaHtkP+YkxJqtyxA5iyqESdGWGMTeBgkOxb
         pF8zBcgSDEg+WfpDZDBm+A8S6OiL6Q30DRnNVf6jJJ2UzeH9NvjZUrKt+L9tWnYs82Jk
         GQ7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951113; x=1797555913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Yhf9e64Tuuex9+n8fq0/CD0nTXr9WKgLGbUzrZvy2Q=;
        b=B1v6BCic0AgNdY1+6zRgmvtbDMCbgbMBLKbEx5Djw1vRQUI69kdxEexfPgssoedTBL
         yN+iGnHshJ/pLOiOG8Hgmo8y9gQfFu7V7XzQvxRbhnkeiQbUKRNYdSVU8HyNg+ijzaQG
         XdylWwSmGmaFAVoQzojzqSBnM3W8XXgg1Z8NyMYhhAVzHHp1RdHXyjiNp3kzZk9uTa3F
         hgO8hYMBVFkeAXmK6qxWH82ZFQC07aecVESPcGwcergrm35JHfTBz0bTHukOJ7+LVMKz
         3fGCagNbkfgHt/XBFLlFLQgXYW1+ij4Gvkv18CcOhsJf3u4JtfXgd1L776R/KbRAV4Oy
         SlwQ==
X-Forwarded-Encrypted: i=1; AL+hErGdzCl79zDYHeI4oEzE/znUga7QoDHAtfWOTn/ElGYEVKQMeuqxIEbloJy0/iV4nJwKWaWfWW3/KbbdIGaHUkHK@lists.infradead.org
X-Gm-Message-State: APuU4Z/sXWmUrcyh73hON8SNbtLJfOJ3bwl8a8pAhOg7Fa/t743B8POk
	P+isXMFN0g4H8aoxMvk2n0KJKyxnD8Q+WE28rXZylbfSXGWR2l2rKmBEy/+bp05V
X-Gm-Gg: AZFdTZcKK6vVxKsrB+dTmbF5gChkcTn3/OSboSMvEpbS+PV0bpxrqdn4VT1l/mh6+M2
	+PU6K0jBIyrKKQzp3cenjw47tMH1Ph3Mrr7Zg+TiNW+yRoeVwgRRPxSD0eA++2JDK5+SnSrn21i
	va0BqcS3sRcMDOWjYtTJEMlOrNL0RUMLmzQ/ltE3PybGsFiDgZE2ZpTcGYZjdzkeCdE+D85ImgO
	2uF2aytjx3/jZHk1/N2D4o027nSRnO/gzL9jJ004F0BTg+5juIHz7xfG+9B0B2p3U6KUP2zK5cR
	phfRRo3BWGJ1+EW7ur6ACHBzUZz/Plmm6SWN27XJ+o+7TOgXtO5ZeIDNs2yJaffUcbhhWwtQqV+
	8GOqKzKvX65PUsrtcDljNYjrWza4kyZgPIWRQIe03kDY6IvpyvbHTAUdalotX/dC4BxvMGO/8le
	BgcXWC5k5kR3uF/RP9NVHZ9nZZP/5JnufJ7GcFUjQ+kjGstL+nArYEcOAJgpyTdgAECPYzhbx2+
	WD5jhAV7/sGUwl5bZncPhUsjdfcipwcycGNq647iLhRyKt/sZUfc7lhcMHfCb1fYyKGnfJGJlux
	5HefVA2h/dmcVL37lnPxZzIZUgJdXscUbXZG6xDIZ8Eder1uoGNRTpHr8IRNcF2+Viyo9DrEgDH
	7RAlwbtbAnbomKFn6otDuWa5+a4WLdir4iqQ/oloXTFHyKx3KnNn8VOjrBp8YPht65cj7ogJHUq
	VrIx/+yivHISx0E/R8dxjHrB5Fy+eLCRjESBF556M=
X-Received: by 2002:a05:6a20:7491:b0:3f9:20d7:984a with SMTP id adf61e73a8af0-41f2ed7c86cmr949626637.13.1796951112482;
        Thu, 10 Dec 2026 17:05:12 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:12 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v2 1/8] wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
Date: Thu, 10 Dec 2026 17:04:58 -0800
Message-ID: <20261211010505.625785-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_170513_706355_05E8AA6B 
X-CRM114-Status: GOOD (  13.42  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Frames with a bad FCS are only received while a monitor interface asks
for them (FIF_FCSFAIL). mt76x02_mac_process_rx() flags them with
RX_FLAG_FAILED_FCS_CRC, but it still assigns them to the station of
their WCID and marks them for block ack reordering. mt76 reorders them
before mac80211 sees the flag, so a sequence number from a corrupted
frame moves the reorder window and makes the good frames after it look
old.

Don't look up the station for frames with a bad FCS, and don't mark
frames without a station for reordering. Clear status->wcid for them
explicitly: on PCIe, mt76_dma_rx_process() stores the DMA descriptor
info at the start of skb->cb, where status->wcid lives.

On an MT7612U AP at 5 GHz with an Intel AC 3168 client, adding a monitor
interface with "flags fcsfail" made the AP lose 3.3% of the pings from
the client (about 30% at 2.4 GHz with a b43 client). With this, no pings
are lost. With a b43 client sending 40 Mbit/s of UDP at 2.4 GHz, 0.7 to
3.3% of the UDP packets were lost, and none with this, while the monitor
still received about 3000 frames with the bad-FCS flag in every run.

Fixes: aee5b8cf2477 ("mt76: implement A-MPDU rx reordering in the driver code")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>
---
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 158aa356b710..619b9afd160b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,9 +809,20 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 		status->flag |= RX_FLAG_IV_STRIPPED;
 	}
 
-	wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
-	sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
-	status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	/*
+	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
+	 * interfaces. Keep them away from the station and its block ack
+	 * reordering: a sequence number from a corrupted frame moves the
+	 * reorder window and makes the good frames after it look old.
+	 * status->wcid must still be cleared: on PCIe, the start of skb->cb
+	 * holds the DMA descriptor info that mt76_dma_rx_process() put there.
+	 */
+	status->wcid = NULL;
+	if (!(rxinfo & MT_RXINFO_CRCERR)) {
+		wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
+		sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
+		status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	}
 
 	len = FIELD_GET(MT_RXWI_CTL_MPDU_LEN, ctl);
 	pn_len = FIELD_GET(MT_RXINFO_PN_LEN, rxinfo);
@@ -847,7 +858,8 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 
 	mt76x02_remove_hdr_pad(skb, pad_len);
 
-	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL))
+	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL) &&
+	    status->wcid)
 		status->aggr = true;
 
 	if (rxinfo & MT_RXINFO_AMPDU) {
-- 
2.56.1


