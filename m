Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E48B606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nOBY+nH3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z01UqRyt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CFtAbBiCKf5vzzpTw9U/CWh4J5YFdfajGBX/BYMFpmI=; b=nOBY+nH32QkF2w
	i0rllmBeqhbI5sUSR2vV84U6Ofwghf5mly8cR/OTZ9KJrxDQRxn1CEzQUROeoGE1CTYp44/BX/x9x
	Wr3p3ueZVArYyUOm8PRpMett03izZcq55FgXT+tVT2IofCMNP6DJkUxtsUqniVTgJEQ0p0CLDAI+Q
	FmgwVn7tAjfjV+gaXCbjZNUfIwOpbs2naO6PahGaotTRaRlOwRXqi/JA4/Kzmd1pO/tRbXg8pqG1F
	sn8o60p5F2803XksJAJ1cp3E/bNTngTYwPP7RguZRRNeu3mxtxZCpcQ7sPW6rSZA6ZNgUGJaLjMt0
	aqFSPZKLp9I45S24O+2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5Hi-00000005UH8-3AG5;
	Mon, 30 Nov 2026 17:35:26 +0000
Received: from mail-oo2-x02.google.com ([2607:f8b0:4864:31::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5Ge-00000005Tha-1GMl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 17:34:23 +0000
Received: by mail-oo2-x02.google.com with SMTP id 46e09a7af769-849c2965b9eso1919422a34.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060059; x=1796664859; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CFtAbBiCKf5vzzpTw9U/CWh4J5YFdfajGBX/BYMFpmI=;
        b=z01UqRytds14SSzuNTEOf2LD2UfBMDt1HOMm2AoksJk8J50s5vDYsfdiIkWh5+wjTH
         XzS9ecwdm1/DjXicZ80KOR4MiIeCZVQvjLgMFB0yYGyTiueHahOPwjv+4FbebpJVkiBT
         Gypu3F82ij7IWWLpGNm5jbF+yfIE7ur/COErPJ7M3/FrgtOIpFeSdWlct6H6nlCupn3x
         qdxJLp/IoEAhzjC/2+sK2+EtsHf2jR7s3QyyfDTrBcMJOtplDtu+RKsdaS8pF/gLA06W
         dueffS/tUxfCEFfCwdF3GiRVl4KsZ2uDymvj7kvO9lNIFFQTQvvmijnlvthJI+Eqsako
         fFaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060059; x=1796664859;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CFtAbBiCKf5vzzpTw9U/CWh4J5YFdfajGBX/BYMFpmI=;
        b=ypWUqyIwpmg1aUC8MCccWcjjcbbvCNeCAywuwHi+WbA/9xRIFSW2izh/uePvHRVQVI
         GH9ztWUiznf3fFB0+ou5ZQ0eOiN3DHfyttqRYKQsMZL3IlQJ8HaWBHAZmHnvCX5Milh2
         cfBtBmPDx2Xiu/KiSg+HfIcRqa0EbSqJmlOL8f2yehZw2/htgMgVEhfaP0Or6GjLne1r
         uLbbVNLYPECn7NbA3v8hrZQqRgsDD7ELjfEwrKhek+fU6HR8rNpGOZOPs+iyqvngZCNA
         s3kH0CJ6zM+sPF9T9RihpntL4Clit/zPiKJ49FAFhOPRMJ7Zc4YV6AgyriVLQuvlWdce
         Lo7g==
X-Forwarded-Encrypted: i=1; AL+hErECw3EO2CfwidpD2Gh3WBZzcopzwvVrvp7YFs9dgnW5cYI+WoqvHP+JouSEc9gtmQIpw8dyIXdJ7NfVGqLFO928@lists.infradead.org
X-Gm-Message-State: APuU4Z+fYmE533h9PqsYgbrIKgCsB9dS7WX1XMzhj86y9RQFJMGCY+3C
	1i0uD5VJ6mzJSoY7g+5ygjWRsb9C1iQMRlkNxP0xy3uTelSfdkV8h50h
X-Gm-Gg: AZFdTZekEJQ98pq9ejKCOfUVRBmzwG/ZPMib8+DeZC4n2ZjxmT7f6v+uydEwD/ZgeBA
	qCVol+llbxwLykT3PX7vPVuKrkRI/OMjLufD0VjItVXkWOlXF7FLADjzTn72MnvF3SiprL06eUC
	BNoOC+yPMgeD9vtYDcIb3LrfJ8EySGdRKkF0dG9sdO0URTNonXFwznAdbDNFmV9pNYl4rZzMFUl
	dXfg3z7yXkq2ArKcnwyPpvtq/YXAr1x5vhEiSBOiXbkTITAEvzOdU6TazH7eYnNn2V1xDgCsCkI
	yuqceWYJnd5LuPubS0PM5/wWQjic3JjIVN6ZCVwfkXVL1GVLC3+FtsUKhCHYWpLxcYLkMJ4JBxF
	t/3irPZ97CawAvSJjuT2c+lg5LO7t8qEJ2B5ANuiQLAnWnMuzlTkJGR9KGSn3hlpgnArxU9iHjU
	uuM825Gt1SK/IcDHUlD418MK5kDXwvrwPULiX9Rkbozn54OwA5a1fumzaBiOAzyaLGZYDSEqNRL
	nXh3OKxwUl8GLvTB2iZp7VBr/fKr0GNpAdgmYr9PDlzYW5gJcSXkNDxfWa+lcq668KdHwUuSkUT
	uOVV7NuuvuFOBsqrotNyF6/S2O8NInU3Nyjnh86U6j29URVYYATnj+JgKRkpI1sqJYolC+usljS
	FzO90xEd3cMOa9SeJ6SE=
X-Received: by 2002:a05:6830:44a7:b0:845:8d86:9f7f with SMTP id 46e09a7af769-86315622239mr35669013a34.8.1796060059168;
        Mon, 30 Nov 2026 09:34:19 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm26121126a34.8.2026.11.30.09.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:34:18 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Mon, 30 Nov 2026 11:34:13 -0600
Subject: [PATCH 1/4] wifi: mt76: mt7615: count beaconing interfaces again
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-1-a3eab86bbd8c@gmail.com>
References: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
In-Reply-To: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060056; l=3523;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=vEfV8jYCfFc9oBilrGG3/rdMQR6LCyEizqvSS/796xQ=;
 b=ImIFuR0BIgCKo38hloICDhBYkAk51zVMrQTuE7CgVpzVnNnpKznI8EPc2WsRpUJQcqDRdQ2Ox
 jrlfymuDNgLBSvO1WFw+IJ/HOK3ji9VOC4kQ/p5fJzRPEuUJvL7FGIx
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_093421_829660_C3859AE3 
X-CRM114-Status: GOOD (  14.51  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

phy->n_beacon_vif is meant to count the AP, mesh and IBSS interfaces.
When a station associates, mt7615_mac_set_beacon_filter() leaves the
firmware's BSS power save and the other-BSS beacon drop in MT_WF_RFCR
off if one is up, and debugfs refuses to enable runtime PM while one is.
It was counted in mt7615_mac_set_beacon_filter(), called from
add/remove_interface, until commit 4bec61d9fb96 ("mt76: mt7663: fix when
beacon filter is being applied") moved that call to BSS_CHANGED_ASSOC,
which only station interfaces get. The count has stayed 0 since: with an
AP up, debugfs turns runtime PM on and off freely (seen on an mt7663s
with a NetworkManager hotspot).

Count the beaconing interfaces in add/remove_interface again, without
the beacon filter MCU command that commit moved away, and clear the
beacon drop when one comes up. A station that is already associated
keeps its power save settings until it reassociates.

Fixes: 4bec61d9fb96 ("mt76: mt7663: fix when beacon filter is being applied")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/mac.c  | 15 ---------------
 drivers/net/wireless/mediatek/mt76/mt7615/main.c | 24 ++++++++++++++++++++++++
 2 files changed, 24 insertions(+), 15 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c b/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
index aad232c5a6fa..3d7128cdca8b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
@@ -2273,21 +2273,6 @@ int mt7615_mac_set_beacon_filter(struct mt7615_phy *phy,
 	if (!mt7615_firmware_offload(dev))
 		return -EOPNOTSUPP;
 
-	switch (vif->type) {
-	case NL80211_IFTYPE_MONITOR:
-		return 0;
-	case NL80211_IFTYPE_MESH_POINT:
-	case NL80211_IFTYPE_ADHOC:
-	case NL80211_IFTYPE_AP:
-		if (enable)
-			phy->n_beacon_vif++;
-		else
-			phy->n_beacon_vif--;
-		fallthrough;
-	default:
-		break;
-	}
-
 	err = mt7615_mcu_set_bss_pm(dev, vif, !phy->n_beacon_vif);
 	if (err)
 		return err;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index 175e847f49ef..a7ffb3af9b9a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -176,6 +176,18 @@ static int get_omac_idx(enum nl80211_iftype type, u64 mask)
 	return -1;
 }
 
+static bool mt7615_vif_sends_beacons(struct ieee80211_vif *vif)
+{
+	switch (vif->type) {
+	case NL80211_IFTYPE_AP:
+	case NL80211_IFTYPE_MESH_POINT:
+	case NL80211_IFTYPE_ADHOC:
+		return true;
+	default:
+		return false;
+	}
+}
+
 static int mt7615_add_interface(struct ieee80211_hw *hw,
 				struct ieee80211_vif *vif)
 {
@@ -237,6 +249,15 @@ static int mt7615_add_interface(struct ieee80211_hw *hw,
 	}
 
 	ret = mt7615_mcu_add_dev_info(phy, vif, true);
+	if (ret)
+		goto out;
+
+	/* a beaconing vif wants other BSSs' beacons and no runtime PM */
+	if (mt7615_vif_sends_beacons(vif)) {
+		phy->n_beacon_vif++;
+		mt76_clear(dev, MT_WF_RFCR(ext_phy),
+			   MT_WF_RFCR_DROP_OTHER_BEACON);
+	}
 out:
 	mt7615_mutex_release(dev);
 
@@ -267,6 +288,9 @@ static void mt7615_remove_interface(struct ieee80211_hw *hw,
 
 	mt7615_mcu_add_dev_info(phy, vif, false);
 
+	if (mt7615_vif_sends_beacons(vif))
+		phy->n_beacon_vif--;
+
 	rcu_assign_pointer(dev->mt76.wcid[idx], NULL);
 
 	dev->mt76.vif_mask &= ~BIT_ULL(mvif->mt76.idx);

-- 
2.56.1


