Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365BA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 04:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U0RfWrQV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SFFdW/CU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UrHI7YNNvyDaOaRWyodE/ptH+oc7j8656A6Z+TXL8U0=; b=U0RfWrQV8Ev+kE
	r+EnpvwLQljQ67MEh0KQd4dU0CAvRMYnJi32c9LBMnjWlif5eB85Jz6jbPayFQhjpT894YL6/SlYw
	irQRu/saLVm4rQQzCfjNBIIY5UEFyYJMCghhva6R3Qv/ggecL/t+Thz0EbDO7aYQ7ugOH/VUNRT6i
	g8QR0+IRvqcGdKewoiokU0e5hIq500E+vdVuf9skVO9OEG6W9x/dLBDG26FWN3Fl+2+KsEi9xDOZX
	H49Fjm3IRw++g3y/7alNcPU7O9/pu9pYZoyfCdGVlRO8e5dvy9MAXrd7MX0Ac2Ria+4mlkcTp+3Rc
	xwh4/L/3ixreb0ieCisg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF9J-00000002Vim-3zfQ;
	Sat, 12 Dec 2026 04:55:57 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF94-00000002VVb-0tHJ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:43 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f020d0169eso7883925ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 20:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051341; x=1797656141; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrHI7YNNvyDaOaRWyodE/ptH+oc7j8656A6Z+TXL8U0=;
        b=SFFdW/CUImmm5kcxkoIN1yXaSaY6JN1x2+u3r+BVD2WfdYW6csfyP9vyWQJRQEszyM
         OWumQks7Y0vPuDoJzWhQUqOcNUTCoWP9O4jHj0mFr9kyfjV6yNSrMGQfueeZ9eKjUmgj
         oWaNyZSl3foJ95S6UxUquG5mSr8ZGYwEr+IQKl3Zt6uzhhM6xyakH4ORWZyXErTCXqt6
         Bf3jv/0I2CDwJc1HwIpVeXMQsrws7xUEprbFzU4jBToKyvYlSl73DkjH66hUMGlpyEOw
         ZJlks3FkY1gwBbwez8hp8/Wgm+Rp40s4XXN+5MwW8P6WN8ldMLp26fSd3x4pn1EYc3Yx
         IbmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051341; x=1797656141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UrHI7YNNvyDaOaRWyodE/ptH+oc7j8656A6Z+TXL8U0=;
        b=crPnf09tCw3fdL2S8Vm4AHG9jy9IchBpRm4WsMgDtpPAvgXCNmeEIMvaZPJgpFfy8P
         vY/CYkTYuQhrzfSr3X4/cNMix9Kp49Emr5WI62j04Is+ml2hK8Z15JDP2w+YVIsoEDhr
         JXnoGDCU23B8yuQ82eqpuv5nnZMSwoqv6WegvlUVeuZ3OURJLaYk4MgGHSdIRgCEuXMI
         KHpQIenyYphEUiq+YfMuSPqQlMadLtm4vcRM73rmYx5mtCjeDufiF5Qt8zCuf5iOMytw
         1eEPK35TxGTW53z4fyekEVZww/jF2wlvdl8r7uGlS+hyOKLeLKscgx/ySzCUkQIKdA8n
         OJSw==
X-Forwarded-Encrypted: i=1; AL+hErGwS1a1kS4AFPEYHXYdDjePmGl3nMpAckBSoYVftT7OL1Hh+bbQXaQ2U+PD2ZQ+sl4WtX+q5s2ACiW0wcdrx+K2@lists.infradead.org
X-Gm-Message-State: AB4q+uEc90qXmwgNr/39cRkPsAjlC1HYXL0rrUXkWzhqOsy4rk08+igD
	RXeGabK+lx4tTHvLpgLwSlKiyfeBkAmsMGfKJLuQLlSoLD3zm5OHdEcO
X-Gm-Gg: AZFdTZdYsMGjbYYbYP+0PVhtOH7D28+TD6ciKoXaLC7BaJZzvLktzQtH3hPnQB34KX1
	KpRZXptolj64yVoNsts3C+Nf/ctv9mW7L4dSHRoKWIMVPFA3uvfHctQdTZSOI3DorqkBVn/GFCI
	z4O0ghqu2BSazMKTkWVnVzXf//iFV63q2xVsTR58W3k3NVvuiH0GcyQnSIuQKmov7ltzb5/dL9p
	GNiedgM2ov5NumqbRbJHV/x9B3hxaMZZtJHYiJ6Nrfz3a3sAPqFbovMkoHc26hcYn3MmPrOTYuZ
	k+8LUPywMPXAizuRzRQq45GOvE+qAwydhbZT3ZSSWcevuEKd4w7vtDmKN/sxFf3aTuYfsovjffD
	L9WtYSTuI57euoY7PypxXN3uDJjEOi1yLMe+7HCNQJqt4c+L9RgVjRVGwWpoWFw2+umJ5lQk0Gr
	xN9LgFhMZDBLF+OjFMRZt20LqTy6t8KMoOsx30PECml6zIeBUfybPR+digDpUmeWGYbNwuhHZiP
	aBOQ6FgeTCOz/bblSMpFGtcJ+RuXHjqi2k6sW9ePsC0yXrWBfTxb5an4llbW1lh5x1GxvCDq0+x
	4ZuiI+uF+hSfp4JTGmmYxpZnA4fBk7+TefVQiSkzc/a1GWJC6V2FK0wWMGWP4432/ufOvekFyhW
	7SXlCU2T5O6cGaG4snS8DOjp4IPf6ElCyALPL7Q9HqEh/67dccrRbB9U8U/RKn4pXUSq2gKCQ7d
	9rW1+EsuN7H5frXjCYszeUjnS2Q6CiDkBoYCzX5JvAtiVZCApIQOrBOdTUXXs=
X-Received: by 2002:a17:903:41c2:b0:2ed:69b:9e76 with SMTP id d9443c01a7336-2f4a92b99f2mr91005ad.28.1797051341161;
        Fri, 11 Dec 2026 20:55:41 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:40 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 04/10] wifi: mt76: mt76x02u: stop USB register access after bus hang
Date: Fri, 11 Dec 2026 20:55:21 -0800
Message-ID: <20261212045527.1437149-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205542_270864_90512E4B 
X-CRM114-Status: GOOD (  25.76  )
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
or drops it if it is gone.

Like mt792x, the handler also switches the register accesses to ones
that read 0 and write nothing. A failed control request reads as ~0,
which sets every status bit: the tx status worker would spin on a tx
status FIFO that always looks valid, and keep the reset from unbinding
the driver, and the loops waiting for busy bits to clear would each run
until they time out. Also fail MCU messages early once the bus is hung:
they go over bulk endpoints, so they don't pass the check in
__mt76u_vendor_request(), and each one could otherwise wait up to two
seconds for its response. The handler is set only after the device is
registered, so a device that times out during probe still just fails
the probe instead of being reset in a loop; it is set under
usb_ctrl_mtx, as control requests can already run then.

Tested on an MT7612U AP sending TCP to a client by making one vendor
request report -ETIMEDOUT: the device was reset 0.2 seconds later and
probed again within 1.5 seconds, no iw call took longer than 0.25
seconds meanwhile, the kworkers stayed idle, and the AP worked again
afterwards. The real hang did not happen again in 40
reassociations under load after the adapter was moved to another USB
port, so this was not tested against a real hang. mt76x0u is not
tested.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: ff69c75ee539 ("mt76x0: usb files")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x0/usb.c   |  2 +
 .../net/wireless/mediatek/mt76/mt76x02_usb.h  |  1 +
 .../wireless/mediatek/mt76/mt76x02_usb_core.c | 86 +++++++++++++++++++
 .../wireless/mediatek/mt76/mt76x02_usb_mcu.c  |  5 ++
 .../net/wireless/mediatek/mt76/mt76x2/usb.c   |  2 +
 5 files changed, 96 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
index 2acce121fb14..8b7a5d883551 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
@@ -279,6 +279,8 @@ static int mt76x0u_probe(struct usb_interface *usb_intf,
 	if (ret < 0)
 		goto err;
 
+	mt76x02u_set_ctrl_timeout(mdev);
+
 	return 0;
 
 err:
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h b/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h
index 49ab05c1fe73..df612b38884f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h
@@ -22,4 +22,5 @@ int mt76x02u_tx_prepare_skb(struct mt76_dev *mdev, void *data,
 void mt76x02u_tx_complete_skb(struct mt76_dev *mdev, struct mt76_queue_entry *e);
 void mt76x02u_init_beacon_config(struct mt76x02_dev *dev);
 void mt76x02u_exit_beacon_config(struct mt76x02_dev *dev);
+void mt76x02u_set_ctrl_timeout(struct mt76_dev *mdev);
 #endif /* __MT76x02_USB_H */
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
index 3a28a8cc1338..3a3c5ad5b57d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
@@ -254,6 +254,92 @@ static void mt76x02u_beacon_enable(struct mt76x02_dev *dev, bool en)
 		mt76x02u_start_pre_tbtt_timer(dev);
 }
 
+/* Register accesses of a hung device: reads return 0, writes do nothing.
+ * A failed control request reads as ~0, which would set every status bit:
+ * the tx status FIFO would always look valid, and loops waiting for busy
+ * bits to clear would run until they time out.
+ */
+static u32 mt76x02u_bus_hung_rr(struct mt76_dev *mdev, u32 offset)
+{
+	return 0;
+}
+
+static void mt76x02u_bus_hung_wr(struct mt76_dev *mdev, u32 offset, u32 val)
+{
+}
+
+static u32 mt76x02u_bus_hung_rmw(struct mt76_dev *mdev, u32 offset,
+				 u32 mask, u32 val)
+{
+	return 0;
+}
+
+static void mt76x02u_bus_hung_write_copy(struct mt76_dev *mdev, u32 offset,
+					 const void *data, int len)
+{
+}
+
+static void mt76x02u_bus_hung_read_copy(struct mt76_dev *mdev, u32 offset,
+					void *data, int len)
+{
+	memset(data, 0, len);
+}
+
+static int mt76x02u_bus_hung_wr_rp(struct mt76_dev *mdev, u32 base,
+				   const struct mt76_reg_pair *rp, int len)
+{
+	return 0;
+}
+
+static int mt76x02u_bus_hung_rd_rp(struct mt76_dev *mdev, u32 base,
+				   struct mt76_reg_pair *rp, int len)
+{
+	int i;
+
+	for (i = 0; i < len; i++)
+		rp[i].value = 0;
+
+	return 0;
+}
+
+static const struct mt76_bus_ops mt76x02u_bus_hung_ops = {
+	.rr = mt76x02u_bus_hung_rr,
+	.wr = mt76x02u_bus_hung_wr,
+	.rmw = mt76x02u_bus_hung_rmw,
+	.write_copy = mt76x02u_bus_hung_write_copy,
+	.read_copy = mt76x02u_bus_hung_read_copy,
+	.wr_rp = mt76x02u_bus_hung_wr_rp,
+	.rd_rp = mt76x02u_bus_hung_rd_rp,
+	.type = MT76_BUS_USB,
+};
+
+/* Called with usb_ctrl_mtx held when a control request has timed out on
+ * every retry. mt76u has already set bus_hung, so MCU messages fail at
+ * once; switch the register accesses off too, instead of letting each one
+ * fail after seconds while the driver and wiphy locks are held. Then reset
+ * the device: that unbinds and probes it again, or drops it if it is gone
+ * for good.
+ */
+static void mt76x02u_ctrl_timeout(struct mt76_dev *mdev, int err)
+{
+	WRITE_ONCE(mdev->bus, &mt76x02u_bus_hung_ops);
+
+	dev_warn(mdev->dev, "device stopped responding (%d), resetting it\n",
+		 err);
+	usb_queue_reset_device(to_usb_interface(mdev->dev));
+}
+
+/* Set the handler under usb_ctrl_mtx, which control requests run under: the
+ * device is already registered, so they can run concurrently.
+ */
+void mt76x02u_set_ctrl_timeout(struct mt76_dev *mdev)
+{
+	mutex_lock(&mdev->usb.usb_ctrl_mtx);
+	mdev->usb.ctrl_timeout = mt76x02u_ctrl_timeout;
+	mutex_unlock(&mdev->usb.usb_ctrl_mtx);
+}
+EXPORT_SYMBOL_GPL(mt76x02u_set_ctrl_timeout);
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
index 3e53b357858c..d92c6f3be983 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
@@ -102,6 +102,8 @@ static int mt76x2u_probe(struct usb_interface *intf,
 	if (err < 0)
 		goto err;
 
+	mt76x02u_set_ctrl_timeout(mdev);
+
 	return 0;
 
 err:
-- 
2.56.1


