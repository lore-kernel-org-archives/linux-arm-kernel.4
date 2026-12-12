Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590B960A263F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 04:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2DlahzbW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LppQEdiH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=31JCABIBA8WCz1zYHN2VS7RJhrQjK+fEqhAiPbSkX4A=; b=2DlahzbWKeYG3M
	q5W2PpV+JpaA8Q9hzY5I9zN0L6BxpxcWCLxzzKAkx2oEEXwy+Utvban1GpRfq4tkexy1OiHP+RuYW
	Lf0AG2omYQjbVdCfOK+niXup7HS8lLFo4nxpy+TUZwsIG2+JYczECl3gpi+B8IykzqqOyeg2Gvgjv
	pXludHUaUi//fEXvZdABBNz4Izo4GP/LDStxRiT7oOTtio0aMZUhNI92S/dO6O0NDFl/TLNlDRM1W
	wjNYP5oXU1bv0EV8haIxoCGknMzR4+fhbYaMYQO7IQ0A6FjELosyqWfY/DNd+yboXAR9bqP9ApA+8
	qRxQ9aQE0GTjbLWv2PAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF98-00000002Va4-0qyq;
	Sat, 12 Dec 2026 04:55:46 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF8z-00000002VSj-3y1D
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:40 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f066274caeso10843285ad.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 20:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051337; x=1797656137; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31JCABIBA8WCz1zYHN2VS7RJhrQjK+fEqhAiPbSkX4A=;
        b=LppQEdiHCRm/dg5HDRIBbW/i2//kIUJ8bHSzZbN4kv+aejBfZj7VpbZLreSKCryUwx
         iw1AeZxoSz61Op2FKYjUFYQk5MVN0hof5DifSgfE5m48k3KiuqrK3MsatfPnjZHi0NUG
         +Hym3Xj3674AYZNbxxXVpph4+ypPwAr+ypBd8nMMNO8vJDnxPS7lokQdFv/D/jQA4HZj
         AtDuAmCupAbcVPAsdAdIvfbQS9VBYeRqbhRWixQUAQ7BfmUnUO4M0uEg3Qi6gUFLDqSu
         gUa4ZxRg4k+NSeBJb979QyyYiFTHxHo9UjyUHs1Spc7Mm3rna7Th1XbadnFTk4VcdXx8
         X2vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051337; x=1797656137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=31JCABIBA8WCz1zYHN2VS7RJhrQjK+fEqhAiPbSkX4A=;
        b=F1coxRlAVGrh+pwIyj9z/xaO44k6x1YEjlcpFd6xKt1v+JJi0z4/SNWkP8AH5/SJer
         Y/Wp3hJTq/n27lnft46jB2U+39DkhtRtpyJ4i1+yVcJdPgnXGTtQEjIKeuECOJTbrzaR
         k62WaAznXeM4zvVyrq57vz9/BCSGvLsWJfGjwFddv08p50CGSYCKQzXYk9LKCDDg9TRb
         iihS/i8Da2+HBjfPmSoJ8ayykgLNL3afjgExZeWikOJ7i6KMnET9vt/b3QpgEdmMtByr
         kA2VejMpSNsRpeVy/3jS5KOK2DX1MgD6Yb0IH8VeAx3DYuuJKzuCN7FvrNZS7HoGcwGh
         TwGQ==
X-Forwarded-Encrypted: i=1; AL+hErHZAu62+15uUA8LVE6fiJK/aW8JtMVTAKAtMiRvSiCU3x+9Mpvv+wo+qlaxuVfxFzwr09jSwxYJ30fAvvpLle7p@lists.infradead.org
X-Gm-Message-State: AB4q+uED+enXtR4Tg5cCpz0w6MxI3ivrQpYjroWCycWTbnjLBkQ/2CyU
	Poth1+W7hGVlRO4a/lbZZk534JwjgX2T/Oo6a3Uc5yEBsPco4StapJ5k
X-Gm-Gg: AZFdTZdMYWdVkF5Xpz3ld3DUoQnBjYT8uIDtHBhweM5pmReuEx3amdeGEj4ruru0g2H
	S5nNWCYXqWNtCebBDVAzJwjiJdPfxE+duJ62CT+LTXeY4xQmkBT+tar4TtvuGL00SBOn1yNc0Mm
	PqKpHODtRzrF70Noxx9eTjfvnUlm6qHNs8qMH2nQhM81OXUzGarorTYBeoxLG0tohBaWwxDi6Lz
	21ClxdgsuT6jQ7BWdxVKc8oijP910toTN45i2WGv7FTF6IF5YcJbSmZIE1bGm1p2u2MsdYxz2pJ
	qywfrNuW+fgcXx0fFIXTSsv1zsc0DUM3NdxFXLzKTPG+2RoGaeOWnge5KWkrZw+3oiw2z4km3s1
	IJkGc/TwwMxJTxqsmI6rnJ+9/qfibSfd4Ae5KShfgl4LRlne2hoKrgXJtvq3rQ6HLhMvceoz8jt
	EXGbNGPkCpsM5/uXR3utgHwo1lVR4vGlT1KCNEIyoDwkFVRP2LCkjgTZoWRYZg54cVEBa4way3t
	apBMO67Q6GlNOLXmA+ElHqIt/vD2wVMpUbibI/xE1MEWgOScaQXQx9q+EK9wq0TXaWTYHEzo8x3
	Unjy+/4XYybQ1XKN2JiCZZZ2L3n9Tipa+x/GU9NqyPKxmzXNhVlXr6yrb/SpWlcQ586MYHyKTmb
	UZG/KKuypgc+RnAAeU5cZFEEf7abwGyYNZK4XWBStwU/6VlYGwy2ku+Yyak6WI231hIygXCkrW0
	jCGuG9Gp2QWKEtXipdHrLiS55c3re/KTix3qb4WY51Uera4qSvVlBhaQsuzeA=
X-Received: by 2002:a17:902:e882:b0:2f4:2a5:ddb2 with SMTP id d9443c01a7336-2f4a970c92fmr14265ad.60.1797051337035;
        Fri, 11 Dec 2026 20:55:37 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:36 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 01/10] wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
Date: Fri, 11 Dec 2026 20:55:18 -0800
Message-ID: <20261212045527.1437149-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205538_011593_BF3C3D81 
X-CRM114-Status: GOOD (  13.19  )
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


