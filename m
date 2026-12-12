Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F304A606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 04:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ghSOCwqV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvJ22ml8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IarYw9WhX6r2vhjBLm3Y2xWJ/ipNh2O7mc50mujokwo=; b=ghSOCwqVO7j6F/
	WVJ8rvCvIwkSUlbaTSsmY+Kf54GWJ1VkRmJWUblsnmG0y2HpTB3D5F17GXu8mPZmeQnVIPMhjJlPE
	+oZ8tNRK1/yroWh1HmDC1XlPfaMWri6FOJwG/XM+AVoefotd8MUSdCDQRSIobJfm0Vt9+5VrsY67b
	lMiPpE737TkK+qHsKqOQ+iauLNn6plMAmGYjG5OGNzthTkg4Wmve1Zuf2t1d9562u+wrIAH0zUEcU
	SPGasLrdUckyO6HdaBs2kUDAvqOVFp+5OaJ2gvHtBroZSSA0NedaAaxProOD6TGu3Wf4Z5PHHV3V6
	o6dEsOM+CQwtdw25RyKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF9L-00000002Vmg-2Rcg;
	Sat, 12 Dec 2026 04:55:59 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF97-00000002VZd-3Hph
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:47 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f052ae3c86so9641815ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 20:55:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051345; x=1797656145; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IarYw9WhX6r2vhjBLm3Y2xWJ/ipNh2O7mc50mujokwo=;
        b=CvJ22ml8EsgF8eACixaZXDNXgDjAhY63rYeAEhurtILiZveUJauTnXes/taXh/kULu
         0dse830yWeBEj5PrJBfwjHPyfsklBKP510NAWhFHeJQDHvjG0Y1xKc0rndtDk9h+Rq5q
         9d7GWVUxlkiE9KBoAUt25AkztiJlRDUagxPpNObAi9B2FdUYMs7SdjoOMEuSN+SYtzES
         +4Q6qyJnfCJZmp44OXITefkJqf59SNEh0C5gqQFn1dzuMDE1yl7u3UdOAdwajVSbRUVK
         Fmkq6hVXCD2689r0O4xCRsQhxEFHtokHd+zqgUTzC8+8pnYTIAsA41AHxb4CKWQ4DVjU
         yY1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051345; x=1797656145;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IarYw9WhX6r2vhjBLm3Y2xWJ/ipNh2O7mc50mujokwo=;
        b=J4aJhXQevisTu4FhJp7eXw4nb5h4CAq0ZdYwxMUj2TGxBxqnDxukHeB9ZcxuVyeYD0
         F6kiX1oyyC7WKb2tTgodat3OBAM4rZImxwNt3kRcHGQc3Q1XEtmcGxFOxuUgB/87pwAo
         2GEqZ6RIO9IsIBi5Bwl2YNg97KtrEW9xD5NnGVEmVtE4KRj9jEiDB4mZWCJCQhZxumzy
         S1WCK+o5Jg2rcdSTASQV0zlITta8cuQZIemQzbALYpdB1Zuw1pa0A/hQKYXR7ih5x7vZ
         DO2VXvD/csfB45v28hjjV2zI1A/b1xa6xwytnvvYZgcrr5rMBMg2gBeTpUCO3KP0Owe3
         oMoA==
X-Forwarded-Encrypted: i=1; AL+hErG21oGDedKhPW62aaaAw7sBU0X5/pBO9wQM//YLNo2sdkqcsTi27Dk01bWhz3iT38O/s3XHRdTqkSbouitqCOj9@lists.infradead.org
X-Gm-Message-State: APuU4Z9EUhCe1zoy7LPvo5clwkQBICxZp917yBj1CCXy7MD8y3ugHDO1
	onZANbcRPU4V119KjgyfwwzxUqRKEtBg3v1CqwGAFke1sAC325rZlaRD
X-Gm-Gg: AZFdTZd2Jxgc2tUk8ZeiwdgKvXL7SSQ/wVtBJpwdeq5SgjLVQ5MTjIohVrsFU+PXlKx
	A0mWq2RY+4yd1XoCSA6gxgIy4xafl9IROhvAwRLUbFuk/c5X7E3SWlPp8kHa/+J5Z+Z8gUmCNbm
	5G8A/W4x2U8x3SZSVJO3SNsmLCpUP4tGEhhXFinrNDufLDEPyHe/y9ln5bo3KysA+bh0iwub+r1
	MvavYCWE7mnyK9uOHz5CDNWTH5T6Jb9fNMDjsDJU6MboWUI8aB3w6V77hrt+3P9GXmhLvsFCel1
	Z50hblwX8k/j3mykpfWcWG6mie07STDZmUJN8tLRCNTZtJ2NAR393Mmyb1vbpVnBFHaFfa/zxw0
	kes9eq57eGZEfitCon7js7J7lMctAtEViLmFuHE6hhC+uzcYPS+ysiQChnMZNL8ALhkn4Vl5aJ8
	ahx6LN7JVWjyXpWQ1BWsGskKP4Bl/bafD/58//88mNOLlqhZExS3Qi4Tk+B0GL8ZfdTXMXcV66+
	YofwZm4Q8rIZPU77342NqL9wvYyGGXG2gkpVmxdkXMdqMdW1qvqlsnC7F3cwDcD2b0ltI00zsUW
	SPM7fvVHU7K4In1bWvBJBJ2/LrKqdzmmeVP7ESM0WLxhm64GYeHvKxlcx+ixkhW11GFa9qCxWPG
	HdkiN9Ptk78UKCXzcqUPAaeE5HuH4KHq5sRWOT/qmG2cl4df5AhG2NdXA3wiFTJKp8qHIl0QnsS
	pA8IrT4sfFxY13fokGyL0xQHvx7pE6h36ccq8bJwC4AjwmQ5kcKj1txdJXNhl5+4ekkDg2iwRTv
	ovZVU9u
X-Received: by 2002:a17:902:cf42:b0:2f3:c6cb:2484 with SMTP id d9443c01a7336-2f4a92cf77fmr67465ad.27.1797051345166;
        Fri, 11 Dec 2026 20:55:45 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:44 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 07/10] wifi: mt76: mt76x2u: don't calibrate the channel being scanned
Date: Fri, 11 Dec 2026 20:55:24 -0800
Message-ID: <20261212045527.1437149-8-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205546_023768_93F0EDA5 
X-CRM114-Status: GOOD (  19.44  )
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

mt76x2u_phy_set_channel() clears channel_cal_done and skips the channel
calibration while scanning. The calibration work runs every second
regardless, finds channel_cal_done clear and calibrates the scan
channel: it stops the MAC with mt76x2u_mac_stop() and runs the MCU
calibrations, about 1.15 s on an MT7612U, on a channel that the scan
leaves again shortly after. A single-channel off-channel scan took 2.8 s
instead of 1.5 s because of it. mt76x2u_set_channel() used to cancel the
work on every channel change, until commit f4fdd7716290 ("wifi: mt76:
partially move channel change code to core") moved the channel change
to the core.

Cancel the calibration work when a scan starts, waiting for a run that
has already started, and skip it while scanning, without queueing it
again: mt76x2u_phy_set_channel() queues it on every channel change.
mt76x02_sw_scan_complete() queues it to run at once when the scan is
done, which does nothing while the work is still pending, so a pending
run left over from before the scan would also have delayed the
calibration of the operating channel by up to a second.

With this, a single-channel off-channel scan takes 0.77 s, and the
calibration work runs right after mt76x02_sw_scan_complete() (traced on
an MT7612U).

Fixes: f4fdd7716290 ("wifi: mt76: partially move channel change code to core")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../wireless/mediatek/mt76/mt76x2/usb_main.c   | 18 +++++++++++++++++-
 .../wireless/mediatek/mt76/mt76x2/usb_phy.c    | 10 ++++++++++
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c
index 57550ab3b7da..cb5653021972 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c
@@ -89,6 +89,22 @@ mt76x2u_config(struct ieee80211_hw *hw, int radio_idx, u32 changed)
 	return err;
 }
 
+static void
+mt76x2u_sw_scan(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
+		const u8 *mac)
+{
+	struct mt76x02_dev *dev = hw->priv;
+
+	mt76_sw_scan(hw, vif, mac);
+
+	/* Calibration stops the MAC for over a second, so it must not run
+	 * on the channels being scanned. Wait for a run that has already
+	 * started, and drop a pending one: mt76x02_sw_scan_complete()
+	 * queues it again, and that is a no-op while it is still pending.
+	 */
+	cancel_delayed_work_sync(&dev->cal_work);
+}
+
 const struct ieee80211_ops mt76x2u_ops = {
 	.add_chanctx = ieee80211_emulate_add_chanctx,
 	.remove_chanctx = ieee80211_emulate_remove_chanctx,
@@ -108,7 +124,7 @@ const struct ieee80211_ops mt76x2u_ops = {
 	.bss_info_changed = mt76x02_bss_info_changed,
 	.configure_filter = mt76x02_configure_filter,
 	.conf_tx = mt76x02_conf_tx,
-	.sw_scan_start = mt76_sw_scan,
+	.sw_scan_start = mt76x2u_sw_scan,
 	.sw_scan_complete = mt76x02_sw_scan_complete,
 	.sta_rate_tbl_update = mt76x02_sta_rate_tbl_update,
 	.get_txpower = mt76_get_txpower,
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
index b63dd7f3ee80..6a70f7575172 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
@@ -45,6 +45,16 @@ void mt76x2u_phy_calibrate(struct work_struct *work)
 
 	dev = container_of(work, struct mt76x02_dev, cal_work.work);
 
+	/* Don't calibrate the channel being scanned: it is left again
+	 * shortly, and the calibration stops the MAC for over a second.
+	 * Don't queue the work again either, or the immediate run that
+	 * mt76x02_sw_scan_complete() queues would wait for it.
+	 * mt76x2u_sw_scan() cancels the work when a scan starts, but
+	 * mt76x2u_phy_set_channel() queues it again for every channel.
+	 */
+	if (test_bit(MT76_SCANNING, &dev->mphy.state))
+		return;
+
 	mutex_lock(&dev->mt76.mutex);
 
 	mt76x2u_phy_channel_calibrate(dev, false);
-- 
2.56.1


