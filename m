Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A496D606A698
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 01:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rrwXVZbE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Of8ULvaA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x5kVuTZtc7tIiB96rGU3AzYh+whRSd0x66HCqC9b90U=; b=rrwXVZbEey1WUc
	LtOVi9pPQe/zThuUww2QbeDBiyEXYeJmht+YZxa5sP1hJT3UG/AIIIZu8JrT9zOKDvKBQcr7K4h6e
	6d6i7Z8xEyDdmHItSAVZfKKYVcqqILQlXz18m6RHhPS1QeUYssBLjypfFNV0FDDACWhngUTkuE7sb
	NboyXMEadQiOFNnDYtA/UpaQ70u6wwX/fp1DR/z5w2geZ5lv/Yre18G3A+GYqbk7UtDcLXc/WMzrM
	RPdVmyq9pytw+w+JSdudEmp70JSPGbbo3kDJDk4WLJlCB9YCnjIhlzFpYDhapcFMgaPKb6cU9D0ro
	1bAa7vAZPvW/CGbBD0Dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4b-0000000GxfR-0nPz;
	Fri, 11 Dec 2026 01:05:21 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4V-0000000GxY4-0A0E
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 01:05:16 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-ce14634f546so39245a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 17:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951114; x=1797555914; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5kVuTZtc7tIiB96rGU3AzYh+whRSd0x66HCqC9b90U=;
        b=Of8ULvaA+zJiRtZzfKvczhOfW0An04PdnVHU9P8M5pn1zys6ab7jwZD/6x+1EggA6w
         Zb77VXHZgIBHKjipEJPEBvoVW+9sgq6HhId48BpmLOEeiqVUg/QvK+uIaKlwWIFEAWk3
         cOfL8iMMBoKOAXz0W2DCMgBUDROMaQnGm+SqlkbOFolbn5Cd5O7Vo+8z1BmkYWzjcbmv
         FKQhe9d9KpKiOLslzrajKPrj1xnR9cSqaAnPDi7bld6wnP6FKQjGK7Gfp/tsE24chWpE
         +stNiXJ8BqG3pj9hnUT/W+X62j0HZrCuzuRxW/x0c+0k92zgEtY75ROnt3bU9CGcvF4q
         sOxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951114; x=1797555914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x5kVuTZtc7tIiB96rGU3AzYh+whRSd0x66HCqC9b90U=;
        b=PZBIdPUAIZFQn81U8LP8T7uZiZYMZQF5I7YMC+05cfvyEuJFDJmN32pdebOz6v4mIe
         Y5SAJJjbMAAo9B17MLLNf8YoJ7nCpo7Pn5iVSYsTmCOvO73BNndtIaDFD9n+nCkUqvy0
         pSfA6KDR+UBTv9p53NDuDfNBFcBQaTPSV8SL+6ge6nXXg+tXMATDd/a+Cp1nJMtbtObn
         IQdc9ohwwW92nQuzMf606WEkQegSJMkEu0zh9xkZoknbvOsaYBOxHEnotHTAMw1Ok/br
         msXZdXZ/ShxxzuQIUm2pIeBSoIYoPEuGL7XEiwEs3tNzkMn9N1kWLcM9tAuxYfuvjcHM
         ZEUw==
X-Forwarded-Encrypted: i=1; AL+hErEyyjV0bB4EzN4ESw9RtTRakMV5Loe1rDxUJTIn7DSmAyUzNoKat4hWvze4xqS4Yj5sofvdwdoW7TH6WDWJxuU1@lists.infradead.org
X-Gm-Message-State: APuU4Z+4ljiwAiwfENsXEgmsuOnVmiK6uDYhAG3vKc0EH2EJnkjsenvJ
	6b9jOdwPvUO/R9XnY38lscuwvmftugdG1GJtn5yN/97iGlShHbzb72a3fixDwf9A
X-Gm-Gg: AZFdTZc8R73dJOzyRDX2YyySj3VTZbxINIA2B4hydRAxqSYFpLjfQr1x0gwO7tmCSgT
	RCSIn/ZVV4TmtCJNgwD2mrTrmZtB/jUX/mr0ei6hOOzuLV8EuBdXIcppc0t3dg8ZhY6zAt+ezDZ
	ImME0jNzsF0YgsaehqhwDt/0o4g6VfNJXUrywOe1QTjnTQGsXC8SD4kFLZ/hze7hL2nmk+ptse8
	FJqmVf0sVjbRvKYh32UD1R5JvRRafZKjWIv2LtyzHjT9qY+spnS1NhwzbdTgkwo2vCtMsA2EELw
	B++OgCq1ixZ2mtS3wVyk00M6+3G9W8Z9YiudssIwHxczgXe4OrSgJHjh/oLqoQfQds+sDRdovpk
	/SRwm9srOCSQ6JN7TE4z/LmIfrWRoyKGPMnQIHxgsvIxUz8G9b+u4zb39BCiHgTOEybFIr31CjZ
	MF4gDeJ9Nn0RnL9YodNp1FOeP6WXMdQjTYEEoYIysTlRDHf6jWTKjw0CcxlWOHA0hrqIwTlCniK
	fTI98NZHTKdg5uA4XSkqW4y7TRdzQSucm+0OLuhVws/Z2BcGNyGSs8FOJ1kKWXAsH6Yc5/QCYaW
	8s+8m2mErPx/pXz7ydYyva8sZEmJXpd2UbMJna1ev/6IgS4i5Eu2BXV4i9zZGGD58dkUUdZta2U
	smyfXo1XZM6If1kbGS6NCFgf3qch+cIIqEZ8C2fuzlh9ZoNxav14zyY/zIeKRu5PTvIVxeBvB6S
	SOdq931Qg/hg0EACVnjORDas3ZMb6MBV/eMK9Pwg==
X-Received: by 2002:a05:6a21:3b94:b0:3eb:9c9f:8b8e with SMTP id adf61e73a8af0-41f346b73f6mr800017637.92.1796951113898;
        Thu, 10 Dec 2026 17:05:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:13 -0800 (PST)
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
Subject: [PATCH mt76-fixes v2 2/8] wifi: mt76: mt76x02: report TKIP MIC failures
Date: Thu, 10 Dec 2026 17:04:59 -0800
Message-ID: <20261211010505.625785-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_170515_314373_885089AF 
X-CRM114-Status: GOOD (  16.44  )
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

A station never transmits with a group key, so its group keys can be
removed from the hardware without that risk. Clear the shared key slot
when a station interface's group key is removed.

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
 drivers/net/wireless/mediatek/mt76/mt76x02_mac.c  |  7 +++++++
 drivers/net/wireless/mediatek/mt76/mt76x02_util.c | 10 ++++++++++
 2 files changed, 17 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 619b9afd160b..73d2677f9af9 100644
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
index e5d9d1bc9415..0ae32a151ee9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
@@ -459,6 +459,16 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 			wcid->sw_iv = false;
 		}
 
+		/*
+		 * A station only receives with its group keys, so unlike the
+		 * other keys, they can be removed without frames going out
+		 * unencrypted. Do that: a stale key left in its slot keeps
+		 * decrypting the frames of the next network that use the
+		 * same key index, which then come in with cipher errors.
+		 */
+		if (!msta && vif->type == NL80211_IFTYPE_STATION)
+			mt76x02_mac_shared_key_setup(dev, mvif->idx, idx, NULL);
+
 		return 0;
 	}
 
-- 
2.56.1


