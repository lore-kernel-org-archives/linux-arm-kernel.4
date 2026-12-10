Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591F5606A684
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KMwKEh/1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHlRShBM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VBAnN6+lbvZqBzlH4PmUInGxbxL8f9rFFKm82tU+9ig=; b=KMwKEh/1p/37Oy
	AUAHhsVDJ1qv9Y/xZerG1gTm3EjoGD6xALwNMSdf2YXKHM6roPiZpS5x5L2BijZmad8BUH9eaPf0i
	JsXEuKSTz9AX7bbiFvvplMpiwvDiu3MwGnOI62JMIUVvyuPD6+0GQ/C3F+wSejJbYOKk/vqa9F16J
	n+6Ni3SeGJurKfTpEkAfMo8Su9gd6XU2CDdEVM6Iea4OdY6fW3xHbWBzHgNE1df7LzdSoOsiydMIH
	kgDhsx/oR/Fuu5NSfjZlZc/VXiYbQIO7rYlMEMUkNZ2+HTyDCPZboCK0n6xwRmFKNrmAAj6FPw1+0
	feb0hXhPrQbbeIbLBXDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq0-0000000DUc5-14Py;
	Thu, 10 Dec 2026 00:16:44 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRpy-0000000DUaK-0VZ9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:43 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so154544c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 16:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861801; x=1797466601; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBAnN6+lbvZqBzlH4PmUInGxbxL8f9rFFKm82tU+9ig=;
        b=iHlRShBMeYphLjvAayp3awTWGoZpAn2PrMnVUjWPEDJdRWNJd6jaNdV8s8iVUk4RTM
         skBLGkUbS5/egACzADJ/6OL8FOZT8GcWv/7xcv2MjGCNybQ5HwLcQlSkbSZ+jas9IrAn
         rpU2syV9zMCUSdrThg37DD3lBdWhG2D9QJ0PgLcOsW9WUMegvlZg/bbonTQpNKyCGCCr
         lcp88BbSxbVUkGtoIKyjg6qto+4H1eQvDIcxOJ4f6klYRps1BZyiS3kFY7aZdIuyfV9j
         K/JRWxC0eoz730MNzeDSFMF86xmxEg1A0Kx6yu2F75CfGz1MI3FwZOGh3HiAh1faSWna
         Yd3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861801; x=1797466601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VBAnN6+lbvZqBzlH4PmUInGxbxL8f9rFFKm82tU+9ig=;
        b=ShwZcaxo35P7BLo/b3zp7e1eggDIqNH6vlQNuZgRUujiCc1W/eAXj1uZ/a+6fcpAL5
         j69IerIBg84rTXAuLIQn3Jv3/dC4CCaGqR3bKaqgJMTItiQ0ks2T/KojcINuFPly1maA
         fHLBXh734aAQ5qcFtvnIrTHIinyrP3kuoYedVDZ5N3jxycjznnYMZjisGWO5HOTLQZaq
         xXzFQn94tRKLuBKhtilvEwOAOX3VCXNeE/f4epf+2WZdpKrucO739hOidjLMflqe/1yy
         BTvrc8klrnYNsGysOQOpdsrh94brcizDQx6ylclQpvhuAHc8WIwRwnP0hElR+g8Ep58a
         +/Fw==
X-Forwarded-Encrypted: i=1; AL+hErFXIP+3byIBS39gQ6S5dOOfACZMgthFlfsuqvbgwJXmiymymb8PmVhHT4cu1+Q9kFAyyWwNkHcQFFmWXO+Y1KbP@lists.infradead.org
X-Gm-Message-State: AB4q+uEsB8Q/M/89OjQLDu3ZTIfL5JeaNhbWHxALbqV7+b3+r5LyfsB0
	QB3U9KupagBCJOpNRuNcQmFSMRNjIKT7cLpLn/a9P/L0a4kGaVhXMszr
X-Gm-Gg: AZFdTZels8bmgX1NkV6zXjo+y9ri5hpV8Rygmp5wiSWVwvvRX9X+EHg4qZLGlTHRuj+
	NB563+ny+A3BURNFzao2Fskq3xKEgjkHhZpTGPMR5IL3OG5U2l25Ro0U13KwqTX92AMgbtlf8M/
	7jxvFHCCUZDltihcq4al+E9mgQgx1F69X/mBkmogrKLvJZDreVLFwo2SuPYGN3l5WwUKQff2A6H
	3mPac4KCe5kwBI+CTbXum48zBkvsPfDiCVJsVZ/0mrXqThIeC7DgpPkpa+T4rf2ZgQmOS7LZkEF
	tX4eFmqcYond8aC9c92nvy6QBN4IkDjY1XhI8x+uNJp23dW7hH24aQI8tlQtNDc52onNnB7emCB
	RS65Om0eZ6Y1fflIa6LmCGLhuJgsX+4B7FHl77dJuLFmoAeI3X2JpKkBh5GaI2rkn65uYO0m1I8
	B3gNbITubXwA1MolXkVo0y0WBP9TH0md5r/YXjEi1N2RFC0j4xjJ4l5GV/ThT5EKZc3+7E5DYrA
	1wUaIpDvuMj5HgGy7YM9cLRUCkblIf5BNNiuQM7Sprv2grVT6q/rWNvw5cDk2eC0EBd4h9P3kQx
	aWqGEpJX2VGrFrpgNRT482KaB3wj+tsrnI311RwJo5ZSHs6INHXR3X+e7Nr54+POKzcFHN5+r15
	42lp3F3zFTe2OpIQL5+fxCecLM79nvhGtDq43+cGLf+Uz/BIHz6Ee8WLtagcIn4hxCot/cx8VLJ
	fgZSQzZFpi9o0zscvHD6faF38=
X-Received: by 2002:a05:7300:e9d4:20b0:378:1191:43ca with SMTP id 5a478bee46e88-389bc57608fmr4429475eec.18.1796861800963;
        Wed, 09 Dec 2026 16:16:40 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:40 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 1/9] wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
Date: Wed,  9 Dec 2026 16:16:11 -0800
Message-ID: <20261210001619.110708-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161642_166577_8A427202 
X-CRM114-Status: GOOD (  12.68  )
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
frames without a station for reordering.

On an MT7612U AP at 5 GHz with an Intel AC 3168 client, adding a monitor
interface with "flags fcsfail" made the AP lose 3.3% of the pings from
the client (about 30% at 2.4 GHz with a b43 client). With this, no pings
are lost. With a b43 client sending 40 Mbit/s of UDP at 2.4 GHz, 0.7 to
3.3% of the UDP packets were lost, and none with this, while the monitor
still received about 3000 frames with the bad-FCS flag in every run.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x02_mac.c    | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 158aa356b710..2a9b51c8e251 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,9 +809,17 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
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
+	 */
+	if (!(rxinfo & MT_RXINFO_CRCERR)) {
+		wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
+		sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
+		status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	}
 
 	len = FIELD_GET(MT_RXWI_CTL_MPDU_LEN, ctl);
 	pn_len = FIELD_GET(MT_RXINFO_PN_LEN, rxinfo);
@@ -847,7 +855,8 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 
 	mt76x02_remove_hdr_pad(skb, pad_len);
 
-	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL))
+	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL) &&
+	    status->wcid)
 		status->aggr = true;
 
 	if (rxinfo & MT_RXINFO_AMPDU) {
-- 
2.56.1


