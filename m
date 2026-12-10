Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EEE606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dkaZxI3I;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdAHNzVv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YtbUHJN2mLZrnU7P09BkqIjXJfoit5tRld8kCzr+Bek=; b=dkaZxI3IfK6mQ0
	8wq2ymIlMA2+pujuaSxtu3CFvAhG1c2HRWJnI4rRkCul1UzUuhh/UZKntSnBa0OI85r5cngrB5Rlb
	nYVMIzWLySrHZj51o7cenycQpgyA3a5IIojA/NFem8+Fdw3CbG6raeYilvydnlQwMR0V8J88bqAZf
	WdNLQtyxlfTx5kDXVSytaqURg8MITKZpmImlHfsF3Ohn4pORvO2xNTgKdJn8ceu51O8ukNn8N+pQc
	GBvvoo4JO7WNCLJc9gt6/syzqF43jkm9T0mQ/JXrFKe4L+J9Y1K13KEjDc9XSQCCeTnLRWG/p94ox
	TBSsfAbORjl7xoAQfupg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq9-0000000DUoz-1Rta;
	Thu, 10 Dec 2026 00:16:53 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq1-0000000DUdG-0MhZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:46 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-386d1859e1cso355031eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 16:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861804; x=1797466604; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtbUHJN2mLZrnU7P09BkqIjXJfoit5tRld8kCzr+Bek=;
        b=AdAHNzVvVzY+Fzdcow1wroe5EWJNJf1/SP6e0VCP0xXB98SMURtro9s23Tk+4YSce0
         rkjKjUraVTCYIW+zmNNMicFbgEJ1pdmpbJjCSy0L/WkQ/Lqi3p4HX/WPDcJo/wTO1IsY
         xDrIVisTkiF3yD2RjiJTMwHnUMKtXH5IKaD0msW6UEs9TJcm+hboD7USbrno12jKsFND
         SrLSCOXf1cTURYBLXjXN/dOVixda1p2dq2aW4jFJvOxoECBDgJLion4Nz4Jg8fg6Ma8H
         hIGZ9Rwcl5P6dzm5d0vFnIZFXSdeB0+vPpnOFOUtgYG3ELb2JU5Hje7w8vJX++yam88v
         oc5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861804; x=1797466604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YtbUHJN2mLZrnU7P09BkqIjXJfoit5tRld8kCzr+Bek=;
        b=lvJZrWXkSbJu9iE9Nxh6i3zwr3tGqdW3mmU4InDIEhdhv+7s5a0ThbT6fj2P+3e1Du
         lT+enAC61DpwA8txaEtEpdlvrBGa4U0wao5WokBjuWqpmxYYZdneTJtyOMIe/e3n1+QS
         3E+a9oOqOURNnBQa9owPlZRanWXoatXMY67/PvRZFt1MTv+OVwD0CJYXxO3NBdn3KmWG
         UCS0xfyLFi4gemPmjDYLxEJkLPnL7PZOyZxPmu654u6lv5XfhHBL/m2pgdysY58gRjW9
         q2vFO7fY36wE8KSpYNzQEVGmtg1bm3vzTE5sGQ+e+ucbNbUUFAQ0GMEo88sVV+qMXTO3
         1WJA==
X-Forwarded-Encrypted: i=1; AL+hErEY6vO4wMjtmpzwzIjOCQNUSwzn59E265UzpDF3pqcM/PPDih647KfzEeEtBXa47YnS1JD9Bqi765825YpSf/io@lists.infradead.org
X-Gm-Message-State: AB4q+uGzTK4IG3e2idsfkwxXerC90MyCFi6Bl2E7UVJU1r6Aw4Y4E/Yt
	SsDmIaN1C9BkTD/5n4/ZJ0/M6xzQUigDDw6UaSdu7eOLlMcgXNEjDn/G
X-Gm-Gg: AZFdTZeQmor+pXmM5h6zVD74MyMVVqbcOxZAoJi1tE9M0vOyKCJv4e8cuIgF5k2k5GJ
	0sCk/Q9g8FjsLVREHiHM1rJxX+IYyfYD/LqoR0kxEjcIuoP+TYYrCCmJC6h6yHsN4Jn5nmt4s9Z
	O3cbT6dF9zuSvUGpG4xCQoztijZO1+bXuPX1XfiMC99ycjyriD7zOK5UiDufRb0ohu6Hg5+D+/j
	hARyc4Atl/3S9fMeezGUEeu9w/0b0pCyu51nhnH9R3fuSBS7XIBbl/UWPTC+MUf2ezIau3bEHU5
	53wbVsOT7yzaddove6eWNbSQY8dE4txSIf05T6BczfU457wLnX9hgt7YXEajNM1EinWgINLmxbi
	hiOiBHGDRslT4xlHW2xVDUb3WJT75lEoq65MjfHsEhSprEb021JtpOulVuuPUjqbiFzKtbaeRgI
	3/XrRUrYRCN4w476M/w7EbsuUBFxnre19mqCxoHE0Kp7Xjz+4hVC+Ln6Kav4aaDL2u+dd0rR1T9
	pe4tZwYFCjcCD7grvcNXaoE92CixSBiCLYAYzSXoWOZft74zg5N6vfxKf6wgtCggr0gdAY4dDiO
	7rZFTWtPbgCiD/b4NKM9Tv/+uTsRTMshWyRcqTzyZwpu0C4Rh14YNjHQbZnkooB/igUzftTgCdO
	bp1dZt1eNu3Bz8mzGiylqInuR4ymQW6IO5paLbmRG3d06PoMO5W4atvqAtyWsG9aLxpviTkcaU0
	Y0C6myEzyGOhis6W2/7JBPaaM=
X-Received: by 2002:a05:7301:f30:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-389cc94a3bamr1087891eec.0.1796861803764;
        Wed, 09 Dec 2026 16:16:43 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:43 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 3/9] wifi: mt76: mt76x02: don't send rate probes ahead of the queued frames
Date: Wed,  9 Dec 2026 16:16:13 -0800
Message-ID: <20261210001619.110708-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161645_156305_16AD3938 
X-CRM114-Status: GOOD (  16.38  )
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

mt76x02 puts frames with a tx status packet id that belong to a block
ack session, in practice the rate control probes, on the management
queue instead of the EDCA queue, so that they aren't aggregated with
other traffic and go out at the probing rate. They then overtake the
frames queued before them, which was meant to be fixed up by the
receiver's reordering.

That only works while a probe overtakes fewer frames than the receiver's
block ack window. At low rates, and in particular on USB with its deep
hardware queues, a probe goes out more than 64 sequence numbers ahead of
the oldest queued frame. The receiver moves its window to the probe and
drops the frames that arrive after it as old, answering their A-MPDUs
with empty block acks while the hardware retries them until it gives
up. TCP sees every one of them as lost.

On an MT7612U AP sending TCP to an Intel AC 3168 at 5 GHz, HT20 MCS 7,
an air capture showed a single frame at a higher MCS (a probe) every
few hundred frames, 80 or so sequence numbers ahead, followed by up to
half of the block acks being empty. The same client got 53 Mbit/s with
no retransmissions from a b43 AP in the same place, and 7-15 Mbit/s with
400-650 retransmissions from the MT7612U, with 0.5 s ping latency under
load.

Keep the probes on the EDCA queue. The TXWI already sets a block ack
window of 0 for them, which stops the hardware from aggregating them,
and their TXWI carries the probing rate either way.

With this, on the same setup:
- HT20 to the Intel client: 38-41 Mbit/s, 0-1 retransmissions, ping
  p95 under load 49-69 ms instead of 270-600 ms
- VHT80 to the Intel client: 124-151 Mbit/s instead of 35-68 Mbit/s,
  ping p95 15-29 ms instead of 300-1100 ms
- HT20 to a b43 client: no retransmissions instead of 300-430
- as a client of an ath11k AP (VHT80): unchanged throughput (255-272
  Mbit/s TCP up), with no retransmissions instead of 60-130

Only the USB variant was tested; mt76x02_tx_prepare_skb() for MT76x2e
and MT76x0e had the same condition and gets the same change.

Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c     | 4 ----
 drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c | 3 +--
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c b/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c
index 301b43180006..3b40a8ff587a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c
@@ -142,7 +142,6 @@ int mt76x02_tx_prepare_skb(struct mt76_dev *mdev, void *txwi_ptr,
 	struct mt76x02_dev *dev = container_of(mdev, struct mt76x02_dev, mt76);
 	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)tx_info->skb->data;
 	struct mt76x02_txwi *txwi = txwi_ptr;
-	bool ampdu = IEEE80211_SKB_CB(tx_info->skb)->flags & IEEE80211_TX_CTL_AMPDU;
 	int hdrlen, len, pid, qsel = MT_QSEL_EDCA;
 
 	if (qid == MT_TXQ_PSD && wcid && wcid->idx < 128)
@@ -163,9 +162,6 @@ int mt76x02_tx_prepare_skb(struct mt76_dev *mdev, void *txwi_ptr,
 
 	txwi->pktid = pid;
 
-	if (mt76_is_skb_pktid(pid) && ampdu)
-		qsel = MT_QSEL_MGMT;
-
 	tx_info->info = FIELD_PREP(MT_TXD_INFO_QSEL, qsel) |
 			MT_TXD_INFO_80211;
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
index 3a28a8cc1338..a2e54a9abf4e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
@@ -69,7 +69,6 @@ int mt76x02u_tx_prepare_skb(struct mt76_dev *mdev, void *data,
 	struct mt76x02_dev *dev = container_of(mdev, struct mt76x02_dev, mt76);
 	int pid, len = tx_info->skb->len, ep = dev->mphy.q_tx[qid]->ep;
 	struct mt76x02_txwi *txwi;
-	bool ampdu = IEEE80211_SKB_CB(tx_info->skb)->flags & IEEE80211_TX_CTL_AMPDU;
 	enum mt76_qsel qsel;
 	u32 flags;
 	int err;
@@ -91,7 +90,7 @@ int mt76x02u_tx_prepare_skb(struct mt76_dev *mdev, void *data,
 
 	txwi->pktid = pid;
 
-	if ((mt76_is_skb_pktid(pid) && ampdu) || ep == MT_EP_OUT_HCCA)
+	if (ep == MT_EP_OUT_HCCA)
 		qsel = MT_QSEL_MGMT;
 	else
 		qsel = MT_QSEL_EDCA;
-- 
2.56.1


