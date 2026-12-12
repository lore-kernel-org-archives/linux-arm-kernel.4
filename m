Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76A6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 04:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FwmW7RnH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WgYR95zK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=diASjjddd9tt0e9/29PYAcrUOI1u3XMT84OjUpPH3kA=; b=FwmW7RnHyKVBZa
	u4Dgxqj9sYKPXd0GX9kT4JUb2ca2w61bdyGIz6TbuZ6YtUV2wahqZbohcXjflCG/vbwiisw11AJKH
	cgVsHlj25BnEqjMAAEG+UpqUb93Fv1uHeFw766itWQnoAaH+v7wmI5Fe8h6AbvFZkN8xCkRayT3KZ
	pF65gFpBpzKH6bmFFUh5ECJWRzzzdjmrpoBVupEaa3zESYJe+CVI81q9RrGe+p7hNMjsNzvA2WiAU
	6CHctNfRoQqc7NijWTB2oJ/GxbGNFGn4MHJafuqTz4V5K55fTezrxTPAFx0qEVDyEzIJnGXHHP32B
	UTORGfupbOMzyRoFwqaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF9P-00000002Vvg-1sBd;
	Sat, 12 Dec 2026 04:56:03 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF9B-00000002VeH-3PM5
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:50 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f47a869962so6693995ad.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 20:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051349; x=1797656149; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=diASjjddd9tt0e9/29PYAcrUOI1u3XMT84OjUpPH3kA=;
        b=WgYR95zKFV0tByTjg61v9W45DaGcF7VHD8XxWSi2tXR/ediIFyjvptqliN5OP7RWKI
         yet5X5npXgToeiDuuZCKpJfj1lXT6vMWE4oGVoKN8FpI9WGnOwfan7l/bdlRd73WP6Nc
         58umhsCRgVBDbuzZyB2xjg69NFc2XEz+IlLZSK614oqM7IByeXz3skL4+RVKOpPFDjBe
         0JFpG88hJtv+QVQdDTfURYAyNMTmzIJXCyrLTsTLc1oEsR5OHhp7lXvB2BQ1j+0Liv4Z
         HimYGRP5an5MJmGzJBnVRNeoZQXE2MYsWg9R0zEHT5T2pT8LykK0SfI90pKpuEE4VdrE
         hQuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051349; x=1797656149;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=diASjjddd9tt0e9/29PYAcrUOI1u3XMT84OjUpPH3kA=;
        b=ldMU+M0wPqtivDpkx1Cil1NrhAQY0b+0lbsl6ovyoEXZSSKjufAmQ5ZfbuSueGOSIe
         31Gcyf/oFsfo2RCr/MAklQa0BYyh3Fp5gcsAB97Zbq+KxTmbNnb9bvX/X0WTO4wCTEdn
         TNaNGfcMuFyrRPRrZVxz+QrXOS19C0koPJ3rn/mzSU4cpoPRFAlEijdsHLOEKPH48BgI
         comr2/mubsCq6yD6dBGmp7maKLJmB+pSC3Z7rWitBzPPQO7qb+A+R8myMj2/rulclJBl
         HFrM+MyLCINaSBjxqkFAu0UnIVZN5lp0t3aDwAniFN7ceAMBToDAFYplYmMu1B1G+yrg
         4JWg==
X-Forwarded-Encrypted: i=1; AL+hErE5TNhzguBIC4qy7yuB0GR+bfME+v4oROXNCe9szXEQ9hiSyX/frdXYAs6MF1PXXfjWs48OC3bYSq62kXFM4mAY@lists.infradead.org
X-Gm-Message-State: AB4q+uHzph2GArxYVHA/BCXZuaKWa3Zt8p/w8dYBsO2ArhEtdNSLfMqQ
	el+z0JqgjPDwuFh2A3Si+fb2a65Pch2vi6rNzjvOfEVYSsIYA5FeMO2x
X-Gm-Gg: AZFdTZcGEOOHsfXbw9LZoTViFqYr1J+4CIIPOo4QYpc5spQ7nwxeOxRsP15jBcEaSzF
	RD+Eo6CvNUCkzfsBqHf8D9Xy6tmAkNfsRpFtj9OZIcLaPfU4Ci9HddToTrDBL87e22VlMkRjJAJ
	sPfiRv5J255wB/QLYoov40sPMKVgDJnYhbg3QIKv4x90Cd5GrDqe6E2MMIy+/DysjyX7r6TfnmF
	VQ1hqHmcuOrRWjTnH6S/90incle+x20U41cYkRmXAgGbgmZA7vUof5lXM507TN0TLsO4M1os/z5
	9NxChnW9HnTE4yQZIB501apBzcNaxfncZ0tADDXxSYoVoe5FSv3CrctCB/5CHfEXRDZFYI6Yoid
	ttNRILl1zI5LVWzAmTS5fYYLT59Hf3H4QFSOaAmjBqg8sR/Ez3TSYloF0ejKSygLer7dBemn07l
	5ucE0mfaPYCGhuT2WjDur0ISYMuWRV9jYx/R+JE82aQDnsa8rsJt9Eofo8DTRcamFfrk3cIAuh8
	5QAgfz/Kr2SfhVV7ODr1zBFilnamLn4WFN2VTeisvzVK/lrPmBD0GXEr36TAt43oUonw1mmLcpI
	+3LO29zKAz4x69wzAidnKnMbKVqqBzIr9616JKZHQ3ZpdC1dZchjI4VCeao3Ko63pRGhHc2xo2d
	FIWq+lNrnbnpqomZsQKx22jxyRHpPeyXA7o7kUNMw7b9y29fviiQpjhl8GoMyLDYQAYSvKoJf+I
	dm3TjY7Ari7iE38QcleyXMX2SkBVD2mWF/G3DsoE+h/VNFhHMzz1xQORpWB+o=
X-Received: by 2002:a17:903:3890:b0:2f4:659:860c with SMTP id d9443c01a7336-2f4a92993f7mr101715ad.12.1797051349189;
        Fri, 11 Dec 2026 20:55:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:48 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 10/10] wifi: mt76: mt76x02: do not send a CCMP PN of 0
Date: Fri, 11 Dec 2026 20:55:27 -0800
Message-ID: <20261212045527.1437149-11-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205549_931771_F3EDF1FF 
X-CRM114-Status: GOOD (  14.31  )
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

mt76x02_mac_wcid_set_key() seeds the WCID's hardware IV with the key's
tx_pn, which is 0 for a new key. The hardware sends the IV it holds and
increments it afterwards, so the first frame encrypted in hardware with
a new key carries PN 0. A PN starts at 1, and a receiver that checks it
drops PN 0 as a replay: mac80211 counts it as RX_DROP_U_REPLAY. The
first unicast frame from an MT7612U AP after each association is lost,
usually an ARP reply or the frame that answers one, and the station
waits a second for the ARP retry. The software IV path takes
atomic64_inc_return() and starts at 1 already.

Seed the hardware with the PN after tx_pn. A restart, which reads the
hardware IV back into tx_pn first, now skips one PN.

Tested with an MT7612U (mt76x2u) AP and a BCM4331 station, WPA2-PSK on
channel 36: the first ping after association was lost or a second late
in 8 of 8 reconnects before and answered at once in 6 of 6 after, and
the AP's first unicast CCMP frame carries PN 1. WPA2, PMF, SAE and PTK
and GTK rekeys pass with the MT7612U as AP and as station.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x02_mac.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index de6c7be49ef1..63210b4f2f63 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -123,7 +123,8 @@ int mt76x02_mac_wcid_set_key(struct mt76x02_dev *dev, u8 idx,
 		mt76_rmw_field(dev, MT_WCID_ATTR(idx), MT_WCID_ATTR_PAIRWISE,
 			       !!(key->flags & IEEE80211_KEY_FLAG_PAIRWISE));
 
-		pn = atomic64_read(&key->tx_pn);
+		/* The hardware sends the IV it holds and then increments it */
+		pn = atomic64_read(&key->tx_pn) + 1;
 
 		iv_data[3] = key->keyidx << 6;
 		if (cipher >= MT76X02_CIPHER_TKIP) {
-- 
2.56.1


