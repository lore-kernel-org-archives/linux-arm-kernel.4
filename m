Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA0B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 04:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w6F9Nd+Y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKSEH+wu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eX+XX0H4yV6RLRxRqUcuSZoLs5y0MUNGObvCKDZvIyc=; b=w6F9Nd+YXDFE7g
	mQAP4vrAYuswU9m/XXYMdJQT0bUGUt8ou0zJzrDxGra9/wa9lK3nbwrLvaNdnWyN7d7lOXVnfTNuA
	nyQ3hwp5kVyJt1B4lBUd7lwDuTBoTt2S149rbCe2t848ItkZ1OT081r6B/FoSC+e5FgejYHtwNIzn
	X2eKFRloYBQpcW867Hh/mjVfZfSpHCp3pHFQTDB6gsBmwMIKMzNe7N6ckDqMNk1iawdkZUCXOSWP9
	AL/uUVZyaPrnjYVpHnZuqcuXYFNLPtctn3DSZ7LIZB+uetYY2mBLhSFbN8PChLNxZAt1RWAYyYZIl
	X29iE4qxbitPyqHeXNuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF9J-00000002ViD-1Bpm;
	Sat, 12 Dec 2026 04:55:57 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF92-00000002VU7-1nkM
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:41 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2efddf749e5so6058035ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 20:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051340; x=1797656140; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eX+XX0H4yV6RLRxRqUcuSZoLs5y0MUNGObvCKDZvIyc=;
        b=rKSEH+wutDraN3dkREOKjubG4C5AMM+LcGoMosAiVq7pzBvH0sFV6tfsuA+KLzujga
         s5MEfR+s1MDX4cmrpH/F8l60zrVvO7vIaJpAgTUzKW2/fRhmeiwV59EuZkAKEtCMmqkz
         kiKQor4O4NxjbP39SLgRXcbUftjnRF78ZiomPxcL8jA6pQz+5YCyXMqLdBXCssMoiKiJ
         LL4NyxL5AxPmTtl5hXm8LhgDVvU61jqhEgKqMqUwrpMxPcBIbDy/1ujFw2adBBa/8klH
         LtOEZvC9ZrMi82eLURWuAP2dalpnCF5ssnN5jnq/6QS+JcO0g1gO3K60QVJ/zYc86yVq
         6xhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051340; x=1797656140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eX+XX0H4yV6RLRxRqUcuSZoLs5y0MUNGObvCKDZvIyc=;
        b=h4+7RL3ty9FdxztCtOS8aJbIEMjTM1/+HaGpeCJFtkFH4NllsYXOxQybg7OWiPcPsG
         RXyAP8TJkjloTP6Si0wCIjdWhuBYBVhgr0Jxj37wenpVymaHYTEXX1PZeDvBavCUkCI9
         WDa6sciWvh3gXI06lxGgAjXc9MRRYbblT10cLIdGXADMPj2fbA0mnSD021Ztvw08XVuM
         T+gt4bGBqeM5sXKVdYq3NopKmc67Zv5mR8vc+Kh5UAQwOdUOjQOy0E73ym1SVokn/+o9
         L7TMw1+QYJ66zip3sA/0TKdhQ+JKQLvL840OclqWFGMm5glRo39rGDe43vvCZjh6HRA+
         aqnw==
X-Forwarded-Encrypted: i=1; AL+hErEK8leynCKpJBfH0XB1+cM6Gz9JfHz7vgOf+DrjaHqzi/rWDSrA0/YWkZb/UCAAz4gt2WHcUABW8Y4+dvjm9V6b@lists.infradead.org
X-Gm-Message-State: AB4q+uEVB+7bC045ywdBwukZQB4k1aIFryahOae+D5xuujxAfDT3lS3m
	kBq8054yeFgcuaRBCAOfKE/2zBNk/6UIivFXekQLmFRF801Mc6QP/Zl8
X-Gm-Gg: AZFdTZcxaoefQ6nhQW5lmoTp8dDh/ICNDK16TYGEfv2sqkv6lpveY8l7mjdMt5S4c6M
	AT913fYDCF1idGelASRiMhfKpAafaKr3XQ+rILX59ZaVPeC5qqzhwcUuBGFTOeubCalyGbTKuUY
	noED9EdRs9P+ehBX4tfuH9gwRGXsPcFtys/Tg/AxugRdPb3huW/vDT57VZzwkPYc9P6ip0uJfoU
	cPes3l1xINVfmqiqQ6mj3GZ/pFp3vvCUYkZBNLA07yQtkr/LcUgispXQ9NDhIpGC+e9aRi0ZPBn
	MltQWL0QgNz8mxlXmsbpWS89eCuIae9JoFBoQ/rKI7jU2TgXeM8B6HJjdEoMDmf9Raw76wqknTj
	lsaUpKv0aWUGG5oPVL0sFNCvd7UTIldoOLZA03b+QqT8J3XjQBZYuHnabtAQzDChXLtI8NUgh/Q
	bNZAnBNn7kK4gu0ppqqMsTtLgDpXifJ2XpxIj7uBG5cQkI7LH3yw9jBFXNko7zsgbCC/khVjKx9
	iJL+HewEGj1KP/YE9o9mkM10S4iESuou0mP922h9lKcdomeG9/e4tCPK+CFib+T35vGAQo70iZ0
	cOZ1AicGVV/kBD+I29u3hskeMTLYX1bKXxI9xhypAFHHeyqptJX91arredsWwFUNs3bpQHS9zys
	sMGKA8aGNt5gQn6hVnBwkjaBvrZ4WcpWSdigHLHOOg4OQT+HPvHdfk9p59wTYhjEZpobZQ7AhgA
	OBDRVW2yMIazCzL3agxUWdOtvYWV2zPH9OwKapINcwTCUkk3C83MkfrhK4hkNneGwYDOu6Y/B6r
	tCWUO2D
X-Received: by 2002:a17:903:120c:b0:2f3:fcc0:24e2 with SMTP id d9443c01a7336-2f49a8cc3aamr9638605ad.9.1797051339772;
        Fri, 11 Dec 2026 20:55:39 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:39 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 03/10] wifi: mt76: mt76x02: report TKIP MIC failures
Date: Fri, 11 Dec 2026 20:55:20 -0800
Message-ID: <20261212045527.1437149-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205540_476477_4339A22D 
X-CRM114-Status: GOOD (  21.92  )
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

mt76x02_mac_process_rx() ignores the TKIP MIC error bit of the RX
descriptor, unlike mt7603, mt7615 and later. Report it with
RX_FLAG_MMIC_ERROR.

That needs two more changes. The ICV and MIC error bits form a two bit
cipher error code, and with both set it means that no valid key was
found, not a MIC failure, so report a MIC failure only when the MIC
error bit is set alone. And since commit e6db67fa871d ("wifi: mt76:
ignore key disable commands"), mt76x02_set_key() leaves removed keys in
the hardware, so that frames still queued with them don't go out
unencrypted. A station's group key then stays in its shared key slot
after the station leaves the network, and the hardware keeps decrypting
the broadcast frames of the next network that use the same key index
with it, even when the new group key is a software one (CCMP-256, GCMP)
or sits at another index. With a stale TKIP group key, those frames come
in with the MIC error bit set, and two of them would start TKIP
countermeasures: the client disconnects and ignores the AP for 60
seconds, on a network that doesn't use TKIP at all.

A station never transmits with a group key other than a WEP key, so
those can be removed from the hardware without that risk. Clear the
shared key slot when a station interface's non-WEP group key is removed,
and clear all shared key slots of an interface when it is removed, so
that an AP's TKIP group key doesn't stay armed for the next interface
that gets its index.

With the IV stripped, mac80211 relies on the driver for MIC failures and
skips its own check that drops frames an AP receives with a group key
index. Any station that knows the group key could then send unicast
frames with a group key index and a bad MIC to start countermeasures on
the AP. The RX descriptor carries the key index, so don't report MIC
failures for unicast frames with a non-zero key index.

On an MT7612U client of a b43 AP, over WPA2 networks with TKIP, CCMP
pairwise with a TKIP group key, CCMP-256, GCMP, GCMP-256 and CCMP in
turn on the same interface, no MIC failures were reported, and pings
went through both ways (TKIP loses a few percent with this b43 AP, with
or without this change). The shared key mode register held the TKIP
group key while associated, was cleared on disconnect, and GTK rekeys
every 8 seconds caused no loss.

Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 15 ++++++++++++
 .../net/wireless/mediatek/mt76/mt76x02_util.c | 24 +++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 619b9afd160b..de6c7be49ef1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,6 +809,21 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 		status->flag |= RX_FLAG_IV_STRIPPED;
 	}
 
+	/*
+	 * ICVERR and MICERR form a two bit cipher error code, where both bits
+	 * set means that no valid key was found, not a MIC failure.
+	 *
+	 * A unicast frame with a non-zero key index was encrypted with a
+	 * group key, which only the AP sends with, and only to group
+	 * addresses. With the IV stripped, mac80211 can't drop it like it
+	 * does when it checks the MIC itself, and would start TKIP
+	 * countermeasures on the MIC failures that any station knowing the
+	 * group key could send. Don't report those.
+	 */
+	if ((rxinfo & (MT_RXINFO_ICVERR | MT_RXINFO_MICERR)) == MT_RXINFO_MICERR &&
+	    !(unicast && FIELD_GET(MT_RXWI_CTL_KEY_IDX, ctl)))
+		status->flag |= RX_FLAG_MMIC_ERROR;
+
 	/*
 	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
 	 * interfaces. Keep them away from the station and its block ack
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
index e5d9d1bc9415..42fd7a94a936 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
@@ -342,6 +342,16 @@ void mt76x02_remove_interface(struct ieee80211_hw *hw,
 {
 	struct mt76x02_dev *dev = hw->priv;
 	struct mt76x02_vif *mvif = (struct mt76x02_vif *)vif->drv_priv;
+	int i;
+
+	/*
+	 * mt76x02_set_key() leaves removed keys in the hardware. Clear the
+	 * shared key slots of the interface, or the next interface to get
+	 * its index keeps decrypting frames with them, even with software
+	 * crypto, and gets cipher errors for them.
+	 */
+	for (i = 0; i < 4; i++)
+		mt76x02_mac_shared_key_setup(dev, mvif->idx, i, NULL);
 
 	dev->mt76.vif_mask &= ~BIT_ULL(mvif->idx);
 	rcu_assign_pointer(dev->mt76.wcid[mvif->group_wcid.idx], NULL);
@@ -459,6 +469,20 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 			wcid->sw_iv = false;
 		}
 
+		/*
+		 * A station only receives with its group keys, so unlike the
+		 * other keys, they can be removed without frames going out
+		 * unencrypted. Do that: a stale key left in its slot keeps
+		 * decrypting the frames of the next network that use the
+		 * same key index, which then come in with cipher errors.
+		 * WEP keys are the exception: a station also transmits with
+		 * them.
+		 */
+		if (!msta && vif->type == NL80211_IFTYPE_STATION &&
+		    key->cipher != WLAN_CIPHER_SUITE_WEP40 &&
+		    key->cipher != WLAN_CIPHER_SUITE_WEP104)
+			mt76x02_mac_shared_key_setup(dev, mvif->idx, idx, NULL);
+
 		return 0;
 	}
 
-- 
2.56.1


