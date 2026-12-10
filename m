Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9959F606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SVrk1V8T;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KMS5ZbEU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UoctgUNN4o2oC5iEmcIym2mjQ6E8km2j4F0uJyE2GCQ=; b=SVrk1V8TPfJNha
	4aqCb47KLOJo7Sh8vQSgGgBRfM+t5GSkFtWt6fH5UgJWjOgf/a15iIIillU/3TsBK3ntyo3Cf7lG/
	N8jZYkwGuDH+1gDBGXJKwlj5vzpjI1ebphS+nEuzHeSZexOTSLUHwjZ6UgPHeSSnPsZl7Ruxsaghg
	F+SLopTKDTzg57rPBZM/zCHpdwcq43MCMSPRoJOQ4Sp7Fay4Xbs02buszylkfrWBtYmLiPWfTRSgo
	Y69TlwDAdtqZqZLUSixDzJps7YggHlsiRce+n4UlePa8SY6OyvZ4UFYvMsMk39e7HXg0xgZW8PGae
	dtPPaRrV0n3UoWGPTy4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq9-0000000DUpX-2WnA;
	Thu, 10 Dec 2026 00:16:53 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq1-0000000DUeq-3gG2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:47 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-385d8a00598so2236321eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 16:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861805; x=1797466605; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoctgUNN4o2oC5iEmcIym2mjQ6E8km2j4F0uJyE2GCQ=;
        b=KMS5ZbEU4akISY3+Nzz/mPkKvM0V0nC22UouyiMbbI8ovM9QZ/HN4QAHx+WP1dq36V
         /N5MXISUpu52LDQLKN9D6hOzkiS+KgVr9FfuO6c0T6WOCpJGQbVHa9vSzI+4P1NBBkvk
         tscpJzfQFXUbUUxuG1BhPielBsdCrZzpXwh8xSyQx4K4latrM18ppgFM8FuqNOg+gE9j
         13cQlmf53hdwHZbWC4k8v6NLckHNq7zyNOP71kiZPoj3uzQ++Yx4wtR4WB9VPLqIxsCE
         iLmnVx8TN1uKEU3Jcemb9h7zhAHHy8zxDJKn849Angql7l4kqOsxnW8wLGKO07xcvRNj
         XOVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861805; x=1797466605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UoctgUNN4o2oC5iEmcIym2mjQ6E8km2j4F0uJyE2GCQ=;
        b=jmfyaEs4EG68qvFxwTXJfrL4jBejrtFW8HxxDNNFnJWGUjejor9yVZPkFRudnDbcUI
         7A1Fh+Dhn53vAa8mSdYZ0pKz1bjbH1Iif9wnRxdFfoLU+tBiT2KRlvzjGzSGqrKkoMv/
         Z9pSnemaVf90fwEuYLrBjVmEw+Bb4aihgIbVfzBRzZo2zBklhirsAdt24ZOpxjmKE3jj
         iifR+jWIVHA+ahoEHVcK/xdeofPoPWqmFfrKTAqsYCPvFAPNdYrDfBVjNVmxwPQeljz7
         CZHEHR6ruj2e8wcU6t9zzU1tOrsmxI7HjYY4FFJrPxwqSr4EYBVEBFockUBN1Pjnu06S
         GIyg==
X-Forwarded-Encrypted: i=1; AL+hErFxt1eul6E2AcaN8KxbCJp2o2YlgrCpcl1kXZNOOxNoobOLkKCM1bOdnPgR/lXekjZpIOfhM1w6D2I7CdyVz/nm@lists.infradead.org
X-Gm-Message-State: AB4q+uFPWbPrel/BfBDCvwSEEQNstULT/IIUHQlKay5/qRiUds6sRYO1
	l20AZPUW7du5t3umD2aQ6Pa/DR96IvxHpHL9A3DKJlVvnibHFhhOxvue
X-Gm-Gg: AZFdTZfyRKARYVioBeGkEta9M5kq/9MwNJYkn2cKffBjwxR80JxxEqZfDWxQ7h+H4WG
	uV4W174B7UUr9xILWfkAFAAyGKraP7+nJXtGK35EF0MGdObgPD/YNcTqp4gVmMNGfrUEwt1/uha
	HI0Yap0hDtkQ/uX080fe3lwohl108XU2oi9lfUMxRK3UOu9s1TwNw7KtKu8LX4BrHSIQDtaeyxY
	jqqnEgldo/7ypAWcvK6IGSp0JRpo3r76leWuVI1bHY0FsD8JNeScMt6JkFyyDT8nbbDBquTdhiK
	FjNdQ2LG8vORhOFF0S5kC9tH3GMpbMaeB6/kLu/b+TYULw8aDRgpBobcrKpkDEAm9SrN14/UHae
	rm5qHezwX9Y9BIu9V6SolYS3O2ZBVuNodZYlXMa5px2MgXn+h84+RuIkE1Q7IA164DIyc0LFhfB
	vk1/nAs4ax7hd4XSz2UEtA2aJ2zYGPl2iO/Faxfo0xCHw4r8z28wpAwpNhZ6zzSwNqiQK8bet54
	2AAoJMyFkuladw4RFb+4s8jnrQCBe9CBHNY/BBb/Fe3Ne6e2BDEAIdlDW0JtF96y137XrnAxYZb
	8wNGhGPtqt43fVmklWmQYdjD86qsMnBBvLP1PbhXb3nRBnHgfJlULvESxZKaWllI50Bw64Bm468
	ZKdDLhA3Tn9QZfjTdN1nOmJp5grBbqW7LGUBk5sUTOJzLUAVSJ1+737fSk2qwlTRJ6MPbRjrrQg
	+V148YodRCNGBxo9qflkHO4Y0=
X-Received: by 2002:a05:7300:6d2c:b0:386:b0ea:327d with SMTP id 5a478bee46e88-389bc22a2bfmr5777834eec.5.1796861805095;
        Wed, 09 Dec 2026 16:16:45 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:44 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 4/9] wifi: mt76: mt76x02u: stop USB register access after bus hang
Date: Wed,  9 Dec 2026 16:16:14 -0800
Message-ID: <20261210001619.110708-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161645_985656_55B125EF 
X-CRM114-Status: GOOD (  20.63  )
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

When an MT7612U stops answering control requests, mt76x2u keeps issuing
them. Each register access then fails only after MT_VEND_REQ_MAX_RETRY
tries of MT_VEND_REQ_TOUT_MS, about 4 seconds, and the driver never
gives up on the device:

  mt76x2u 2-5.2:1.0: vendor request req:07 off:1718 failed:-110
  mt76x2u 2-5.2:1.0: vendor request req:07 off:1798 failed:-110
  mt76x2u 2-5.2:1.0: vendor request req:07 off:1134 failed:-110
  [... one every ~4 s for as long as the system stays up]

The periodic work keeps the device mutex busy with these accesses, so
the disconnect that follows blocks in mt76x02_ampdu_action() while it
holds the wiphy lock:

  INFO: task kworker/u129:39:9567 blocked for more than 122 seconds.
   mt76x02_ampdu_action+0x74/0x1f0 [mt76x02_lib]
   drv_ampdu_action+0xba/0x180 [mac80211]
   __ieee80211_stop_rx_ba_session+0xc7/0x1a0 [mac80211]
   __sta_info_destroy_part1+0x59/0x580 [mac80211]
   __sta_info_flush+0x134/0x270 [mac80211]
   ieee80211_set_disassoc+0x801/0x8f0 [mac80211]
   ieee80211_sta_connection_lost+0x5b/0xe0 [mac80211]
   cfg80211_wiphy_work+0xce/0x1c0 [cfg80211]

Every nl80211 request for the wiphy then hangs too (iw, wpa_supplicant,
NetworkManager), and the desktop locks up until a reboot.

mt76u already has a way out: when a driver sets usb.ctrl_timeout, the
first request that times out on every retry marks the bus hung, and
later requests fail with -EIO at once. Only mt792x sets it so far, since
commit e137e5fd245c ("wifi: mt76: mt792x: stop USB register access after
bus hang"). Set it for mt76x2u and mt76x0u too, to a handler that queues
a USB reset. The reset unbinds the driver and probes the device again,
or drops it if it is gone. Also fail MCU messages early once the bus is
hung: they go over bulk endpoints, so they don't pass the check in
__mt76u_vendor_request(), and each one could otherwise wait up to two
seconds for its response. The handler is set only after the device is
registered, so a device that times out during probe still just fails
the probe instead of being reset in a loop.

Tested on an MT7612U by making one vendor request report -ETIMEDOUT
during an iperf3 download: the device was reset and probed again about
5 seconds later and reassociated, and no iw call took longer than 0.4
seconds meanwhile. The real hang did not happen again in 40
reassociations under load after the adapter was moved to another USB
port, so this was not tested against a real hang. mt76x0u is not
tested.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: ff69c75ee539 ("mt76x0: usb files")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x0/usb.c    |  2 ++
 drivers/net/wireless/mediatek/mt76/mt76x02_usb.h   |  1 +
 .../net/wireless/mediatek/mt76/mt76x02_usb_core.c  | 14 ++++++++++++++
 .../net/wireless/mediatek/mt76/mt76x02_usb_mcu.c   |  5 +++++
 drivers/net/wireless/mediatek/mt76/mt76x2/usb.c    |  2 ++
 5 files changed, 24 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
index 2acce121fb14..e4df8f1716d7 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
@@ -279,6 +279,8 @@ static int mt76x0u_probe(struct usb_interface *usb_intf,
 	if (ret < 0)
 		goto err;
 
+	mdev->usb.ctrl_timeout = mt76x02u_ctrl_timeout;
+
 	return 0;
 
 err:
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h b/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h
index 49ab05c1fe73..29de4be6fbc6 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h
@@ -22,4 +22,5 @@ int mt76x02u_tx_prepare_skb(struct mt76_dev *mdev, void *data,
 void mt76x02u_tx_complete_skb(struct mt76_dev *mdev, struct mt76_queue_entry *e);
 void mt76x02u_init_beacon_config(struct mt76x02_dev *dev);
 void mt76x02u_exit_beacon_config(struct mt76x02_dev *dev);
+void mt76x02u_ctrl_timeout(struct mt76_dev *mdev, int err);
 #endif /* __MT76x02_USB_H */
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
index a2e54a9abf4e..e65092f9c9c8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
@@ -253,6 +253,20 @@ static void mt76x02u_beacon_enable(struct mt76x02_dev *dev, bool en)
 		mt76x02u_start_pre_tbtt_timer(dev);
 }
 
+/* Called when a control request has timed out on every retry. mt76u has
+ * already set bus_hung, so further register and MCU accesses fail at once
+ * instead of taking seconds each while holding the driver and wiphy locks.
+ * Reset the device: that unbinds and probes it again, or drops it if it is
+ * gone for good.
+ */
+void mt76x02u_ctrl_timeout(struct mt76_dev *mdev, int err)
+{
+	dev_warn(mdev->dev, "device stopped responding (%d), resetting it\n",
+		 err);
+	usb_queue_reset_device(to_usb_interface(mdev->dev));
+}
+EXPORT_SYMBOL_GPL(mt76x02u_ctrl_timeout);
+
 void mt76x02u_init_beacon_config(struct mt76x02_dev *dev)
 {
 	static const struct mt76x02_beacon_ops beacon_ops = {
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c
index 6f931d483bd6..8a729569e99c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c
@@ -79,6 +79,11 @@ __mt76x02u_mcu_send_msg(struct mt76_dev *dev, struct sk_buff *skb,
 		goto out;
 	}
 
+	if (atomic_read(&dev->bus_hung)) {
+		ret = -EIO;
+		goto out;
+	}
+
 	if (wait_resp) {
 		seq = ++dev->mcu.msg_seq & 0xf;
 		if (!seq)
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
index 3e53b357858c..2809dbf18faa 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
@@ -102,6 +102,8 @@ static int mt76x2u_probe(struct usb_interface *intf,
 	if (err < 0)
 		goto err;
 
+	mdev->usb.ctrl_timeout = mt76x02u_ctrl_timeout;
+
 	return 0;
 
 err:
-- 
2.56.1


