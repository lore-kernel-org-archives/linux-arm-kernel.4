Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28C8606A6B3
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KoH8H5Np;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kj8TWLeq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nMOo+97cyxYYbD0aG9S5Q/yIjR1hc4mnuR5BJvF5ORc=; b=KoH8H5NpUHLUPt
	NbAGs8hNoJdWeaAvSbnKh/UJjBiNrijU0woqg/9UN+A+dDQQtTywS50ZhY0SJl3FwtxA2qTTZkjn3
	VPWAl3BUYYRAl/CpfoytX1o/xQdD6jZ8kmr2yYeL/Roqref6OvqgDXe+wosSyinnTD7me1wpfe6G/
	DXi0J+wKA1zmVdUBm2l3qxUUsNghebkKnIJIMzb7Lg3nVmijhqbpY703BjeAG8WNNIxZ03aoFZt72
	GtcTuwUhSK0DdRIUfUO+FaMtBFVQQzjobhkhJkkBZwv9JGErL44cotM4Wp1djpK7ubOZVPDv6yfQ8
	1zn8BRWGGFn0rMCGLmQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq5-0000000DUk5-40va;
	Thu, 10 Dec 2026 00:16:49 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq0-0000000DUav-0r0P
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:46 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1b5adf7eacdso187501c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 16:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861802; x=1797466602; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMOo+97cyxYYbD0aG9S5Q/yIjR1hc4mnuR5BJvF5ORc=;
        b=kj8TWLeqPmdDDnNp7h4Aa9/lk5ZGCmmQj0L5sPfsDNMex5gdqpD3Ubc1GDGTCyxXhy
         FGJJAv77QJUe957pVLIL5thr/jJQfupO3lXgGJ5tQQHPjhski/1oWJQr2shx//NmmpH+
         x/usuMyZXUxegxCGbIgNHlSATiWxTxHYXVyQKfMl8JU2DyGkX9Uq9DakSXqs3JpkCovm
         Ukqu+ZihryiswuWJTAMtQxY7a9O3wGye6ZZro9LwCka9sAa5G+pKPfd7VwTqj1nv0qdC
         0ZBmcfbj9SYzF1ZjpEDFaaD5e6sSfzN47FQJ+01riPzrZvWpXwa4Xos3XvL0q8BMwnou
         uv0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861802; x=1797466602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nMOo+97cyxYYbD0aG9S5Q/yIjR1hc4mnuR5BJvF5ORc=;
        b=QUbrnbSOhyUVbv+h2U9OnqbuWPSKgQ3nuBieJV0VLEqIdVyF3TxFXy9Iaso6HiTYCB
         NdvWAsJ168l1JfGFxR14LicgtFznUE1D46c85wfJFfS1T/CuBv2pHyvbvnFxrObK8dp7
         ls0Jb8R3MjzgJm/2LndjbGbTfnx6eoT9QGuVKLwXWhSONSV0hlS5aHS/7SNaj6e48Gn/
         GVIIwxop/nmrnkB7Nh+1TfaiBg4fodIIe+t9xd4A5Nn5VEevaBwQ9OYFAQTR56XmUd8q
         ZWry9jDZOkSQknsMQGW7HTFPUr/J2aBLG8MYy1g0po2vEkbjWDDS3qkOLi+qdTu+hY6F
         8HLw==
X-Forwarded-Encrypted: i=1; AL+hErFP5ltselcS4ndJlMBjwuEH8pUJ+bUKkltcPaZyehhcR9Pc0WBrvgO4kJR0JXxwMUXlU6OFtmFWL82KbboaDkZY@lists.infradead.org
X-Gm-Message-State: AB4q+uEfs4xRH21AWp2oxVJd7w7c5tHoC3+fsuzR8x4ZGef++yvoytc6
	Q45TXtacXd3CPdWSL52d+YSD7sl0mDp+AZ/sPl/Xf/ZQFTVZ4JbTIm/B
X-Gm-Gg: AZFdTZelsrRk5Qaelcy2m4jJjsgQqaocCh4VVLbcH0CdSP3mZ0RmgaoYqRqEoeqSYH9
	24hmvCsVQa5ka442J+cnYczgfOKTEpSf4RrPDvzB1BM7RFA2zsk37AoZuSnDA46ZgGyiuNQ4GL+
	V0pKVZ8+1xapIAljJ6031mFaQPWuoKP1WAWBN6Qe7mBIMPL/8Uadp6aBwz+0K/RUAPCc7/7FsTG
	Dfd0/BCO/TVTTTtwrx/0r+nGt/k72GI0e4gnW9rDDNnZAN0kWM6WQ3MaEabE8zHZR9vnYih9r1a
	ysMVfNrtXkJUwitzNLHt5JiHyrGKtHdfK1yA0ZXWvYcuVNcdd62OTnCf5Oz3g47MbLEZRay7K8T
	dzj2ovfs9LXu+tgAg2rO6liSHf1VMHNscYOhCjAOKZ4ZZrk8PS7x33bNzUWT/Yx4sidT8hQG1gQ
	hihPx9ufPb/2Tt89oRPzjyRAufjorUn11DTI9ErLLcd5e/MQQaRkdpR82ZvoEkDJIi3XYKYOup8
	x45yldktupk+/Ukx2uILV7BIIJ42Lux9NSsGlHUrEDmqrgSkC5u+pqPsm6MEH0vf7+1W1qz2M1N
	b4oKlRmKzG6tm/Sv/8ankm4OBi3KS1EpBBGdn2LQ+4VEKqY89E6pOT/vkHHP4fd109SJfIKO8RQ
	OIj2JnNn0NKMhg1byIWrppaCppxeMzYygehRvqOBRq6ofTftPxrVBYu1ILkLuWISfdh/WiYWtEU
	hL4aNvl1q7mWwiNPNJmyoFt70=
X-Received: by 2002:a05:7301:1f0d:b0:386:3817:354e with SMTP id 5a478bee46e88-389bc3199a0mr5676641eec.9.1796861802327;
        Wed, 09 Dec 2026 16:16:42 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:41 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 2/9] wifi: mt76: mt76x02: report TKIP MIC failures
Date: Wed,  9 Dec 2026 16:16:12 -0800
Message-ID: <20261210001619.110708-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161644_297417_2E96D021 
X-CRM114-Status: GOOD (  21.00  )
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
error bit is set alone. And mt76x02_set_key() ignores key removal, so
the hardware key slots keep the last key programmed into them. When a
later key with the same index falls back to software crypto (CCMP-256,
GCMP, a group key in USB AP mode, ...), the hardware still decrypts the
received frames with the old key. With a stale TKIP group key, the
broadcast frames of the next network then come in with the MIC error bit
set, and two of those would start TKIP countermeasures: the client
disconnects and ignores the AP for 60 seconds, on a network that doesn't
use TKIP at all. Clear the hardware slot when a key falls back to
software crypto.

On an MT7612U client of an RT3070 AP, after a WPA2 network with a TKIP
group key, no MIC failures are reported on CCMP-256, GCMP and GCMP-256
networks, and the client mode shared key mode register is cleared when
the software key is installed. As a client of a b43 AP, no MIC failures
were reported either, over WPA2 networks with TKIP, TKIP group,
CCMP-256, GCMP, GCMP-256 and CCMP keys in turn.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  |  7 +++
 .../net/wireless/mediatek/mt76/mt76x02_util.c | 49 +++++++++++++++++--
 2 files changed, 52 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 2a9b51c8e251..c25c4616f1cb 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,6 +809,13 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 		status->flag |= RX_FLAG_IV_STRIPPED;
 	}
 
+	/*
+	 * ICVERR and MICERR form a two bit cipher error code, where both bits
+	 * set means that no valid key was found, not a MIC failure.
+	 */
+	if ((rxinfo & (MT_RXINFO_ICVERR | MT_RXINFO_MICERR)) == MT_RXINFO_MICERR)
+		status->flag |= RX_FLAG_MMIC_ERROR;
+
 	/*
 	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
 	 * interfaces. Keep them away from the station and its block ack
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
index e5d9d1bc9415..52dc596343a1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
@@ -403,6 +403,41 @@ int mt76x02_ampdu_action(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 }
 EXPORT_SYMBOL_GPL(mt76x02_ampdu_action);
 
+/*
+ * Key removal is ignored (see below), so the hardware slot a key falls back
+ * to software for can still hold an older key with the same index. Clear it,
+ * or the hardware keeps decrypting the frames of the software key with the
+ * stale one and flags them as decryption errors.
+ */
+static void mt76x02_clear_hw_key(struct mt76x02_dev *dev,
+				 struct ieee80211_vif *vif,
+				 struct ieee80211_sta *sta,
+				 struct ieee80211_key_conf *key)
+{
+	struct mt76x02_vif *mvif = (struct mt76x02_vif *)vif->drv_priv;
+	struct mt76x02_sta *msta;
+	struct mt76_wcid *wcid;
+
+	/* management frame protection keys have no hardware slot */
+	if (key->keyidx > 3)
+		return;
+
+	if (sta) {
+		msta = (struct mt76x02_sta *)sta->drv_priv;
+		msta->wcid.hw_key_idx = -1;
+		mt76x02_mac_wcid_set_key(dev, msta->wcid.idx, NULL);
+		return;
+	}
+
+	/* don't clear a group key that is still in use at another index */
+	wcid = &mvif->group_wcid;
+	if (wcid->hw_key_idx == (u8)-1 || wcid->hw_key_idx == key->keyidx) {
+		wcid->hw_key_idx = -1;
+		mt76x02_mac_wcid_set_key(dev, wcid->idx, NULL);
+	}
+	mt76x02_mac_shared_key_setup(dev, mvif->idx, key->keyidx, NULL);
+}
+
 int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 		    struct ieee80211_vif *vif, struct ieee80211_sta *sta,
 		    struct ieee80211_key_conf *key)
@@ -422,7 +457,7 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	case WLAN_CIPHER_SUITE_CCMP:
 		break;
 	default:
-		return -EOPNOTSUPP;
+		goto sw_crypto;
 	}
 
 	/*
@@ -434,7 +469,7 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	    (key->cipher == WLAN_CIPHER_SUITE_TKIP ||
 	     key->cipher == WLAN_CIPHER_SUITE_CCMP) &&
 	    !(key->flags & IEEE80211_KEY_FLAG_PAIRWISE))
-		return -EOPNOTSUPP;
+		goto sw_crypto;
 
 	/*
 	 * In USB AP mode, broadcast/multicast frames are setup in beacon
@@ -444,11 +479,11 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	if (mt76_is_usb(&dev->mt76) &&
 	    vif->type == NL80211_IFTYPE_AP &&
 	    !(key->flags & IEEE80211_KEY_FLAG_PAIRWISE))
-		return -EOPNOTSUPP;
+		goto sw_crypto;
 
 	/* MT76x0 GTK offloading does not work with more than one VIF */
 	if (is_mt76x0(dev) && !(key->flags & IEEE80211_KEY_FLAG_PAIRWISE))
-		return -EOPNOTSUPP;
+		goto sw_crypto;
 
 	msta = sta ? (struct mt76x02_sta *)sta->drv_priv : NULL;
 	wcid = msta ? &msta->wcid : &mvif->group_wcid;
@@ -481,6 +516,12 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	}
 
 	return mt76x02_mac_wcid_set_key(dev, msta->wcid.idx, key);
+
+sw_crypto:
+	if (cmd == SET_KEY)
+		mt76x02_clear_hw_key(dev, vif, sta, key);
+
+	return -EOPNOTSUPP;
 }
 EXPORT_SYMBOL_GPL(mt76x02_set_key);
 
-- 
2.56.1


