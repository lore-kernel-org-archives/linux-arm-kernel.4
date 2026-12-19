Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F95606A331
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 05:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=amZswzzN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CWUKW/c1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OTbmcNqxm25RnJHwwQXO0dSr8GxxqWERUtZPdq3BRVI=; b=amZswzzN1a+B+z
	q2cXOMWfpjfZV1LyoNTjxy/Bjl/0fP1d8wu2zKms2KvQ68KIj7pVQWjzBVAIz9RfO5eqJAClUdibw
	kvbv+GBHYMHLLhoG3p2GEpOns5bwEDWBj+hV2jXvm76mKkLsUxuqdKrxpX/hyvavOYPvJfW+p2qMg
	XSscz6Z2eam5x6C5jXg9Bwg4qMpws8gu4x1fRn6tfuKh52+n4YXrhIsVrGdhZbJ/waZbXYI8DaoRp
	9ixgKo7SORUXfnWSKCanorY/YpvfWEYZ8mL2Pu9okGl2J4AVETPaGk6697DT7wQfL4BbC8ImamQ2w
	wg6BPJpRcfq82K0xuDuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen1h-000000045tu-3zVR;
	Sat, 19 Dec 2026 05:30:38 +0000
Received: from mail-oo2-x00.google.com ([2607:f8b0:4864:31::])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen1H-000000045gh-2cPT
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 05:30:13 +0000
Received: by mail-oo2-x00.google.com with SMTP id 006d021491bc7-71b2862dbeeso725917eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 21:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658210; x=1798263010; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTbmcNqxm25RnJHwwQXO0dSr8GxxqWERUtZPdq3BRVI=;
        b=CWUKW/c1IjyJxkDXAysf0c6IwskueYE4SwSeZcHw4uIXh/m3achRbylDy1cJ4tZoib
         W0U0ooO2XPQtWUJtmowYi0isEJOlOSpJ0GUglXQO7SnUVpFgKhUPITI+0kM2WlgK0ULi
         0+74As92DatQQmzwZ+eUP8EJvlEyC7fvm6zWoyTXutP+goiwgomm8tJ21AhjGRBBLfw/
         kXsmJ2zwDB1LHebDFPR5d0+LClx8CYxXL3aSCwjMu+gL8w7CwyL0c6ZQ40jhSgGt5c55
         4i15VEUCE+EPoDH6vV6cg/nsuIOYSqxZKnX+NuUnfJaQorwST3JH0r/Rs0/RRceYiQ5T
         eFyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658210; x=1798263010;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OTbmcNqxm25RnJHwwQXO0dSr8GxxqWERUtZPdq3BRVI=;
        b=UAQVY9hVMfm/Up2WX4U/r8rFJysuyswoZHrCSvi5yWAm68smNdCLu9WPd+wZ1wzMTx
         rjLbDjhUGuH9MnZiz9sl6e59WgWu2jtoc56ggsK32riiAKWVtFWIDyek9zOW2rEqcyIi
         yaYQ66teH/xWzjXdnKz24LWVZDsLcXtm/zGavzzPldbxvZUzIAWm1smdaxIniOmMwrv7
         jL8A2qTHXWUJNLT78Mht3MmyvuGUns0YgSV7QpK5nodcUYE1NJuI4TOObv2wG9a6CELR
         HoEZ9BhMb2c6Y+vzIcHL+WVxgQRm7ac0t1TFEo3mLboEjLKjhfyLAfXMfGV+Nx47xSw4
         8wpw==
X-Forwarded-Encrypted: i=1; AL+hErFMVs6mlsQlr9A3xnRECA5buk4SbjyY5JuyY27k1ukfaIvZBzYIjbDc30JHd/lSN1dzATtYKpdXkbDPP9OLY1Q/@lists.infradead.org
X-Gm-Message-State: AB4q+uE9JJ5NgAtls/9OYNDzFndbd8vWOD87/JWt6QQ7SvAT/ymmhWFU
	Oozkc2ayFwRe7GY2XKda2QZiIIpeca6EAqp8oDz6uMuHQ8WuZREcPMiE
X-Gm-Gg: AZFdTZd7p/dvYcGVfR4NQ9WsgcYAteeKnPnhCLlQ0GCzVxnOskWMc57iw4I3DqA1D4+
	VZCivF96DduP/Jo9JhQl6OgdS2DWY0nNR9HmVW5DFe5snTnAj+jeetWF4kNigen/bbBSkxrYZ7t
	e3eSsdMBDRit4XtEsgALWLcDA2B9vOlUV+hKgsdog5De9PLZvv4tiJjZ+ne0K9BBKlCL2SRehUq
	GjrdtlqGzX/QhN151cI4ALt+uB1/vefXc8ghorcIlGR64iLqrQ3THCgrAwQ3NLBLidHBsdMEGRc
	BznzmtAketUSxy3/JCDTPqtcGLMimnnY58F1fG4Jsw6Qpi34kRGZjXk05pH1zPZ9DZmJNz8ecIl
	ScnbSVjSOAh20bTP+w5x6WhHofT/x71XdX0iplGWFoj3H+ZNFC/sEJgEqgYHNftm9CeSLGf10Wb
	cHj+jxe4gRNkS5DG0OoLoyzUwcdZM3i5sVgWhpCQ4AhzY3FQ/0+2SIBcJqaS+gI9Ebf3Q2VfbDv
	Loh4g+f2IWe7jqIwTEEEfkOhOu9xU8LNpdUgLezuxh2ac+PTcsSCzY95BMVIGRQ8hG5d8qJmST+
	05cCrW8M640VYXzpj4PYR4n1fWQ+U6owZstgoIL91+fhQpU=
X-Received: by 2002:a4a:e907:0:b0:71a:17b:11e0 with SMTP id 006d021491bc7-72edf2c8a85mr310644eaf.42.1797658210634;
        Fri, 18 Dec 2026 21:30:10 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e5827905fsm817844eaf.0.2026.12.18.21.30.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:30:10 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:29:59 -0600
Subject: [PATCH 3/4] wifi: mt76: mt7615: keep the rate and stats works off
 a suspended chip
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-3-096e614051a9@gmail.com>
References: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Deren Wu <deren.wu@mediatek.com>, Wang Zhao <wang.zhao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658200; l=3112;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=Zjb5iSQnP0G6WKzD8ParRo/U4aCt1pfkIaSZOM3r8DU=;
 b=XPCdc4qTQWW+zwMuYnjsgAwKIVeOBij3buIhVHpO7FHKCVZslLAZ+0JjlkG0bGzdJu5TZRSpB
 NuRBDakSfgYBtik+eJPDDEha5EP/N0yZTkrPCyZ0rUlUbET3FwegCyo
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_213012_038320_A8B4E31E 
X-CRM114-Status: GOOD (  14.95  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The firmware doesn't answer MCU commands during a WoWLAN suspend, but the
rate work and the SDIO stat worker can still send some. Each waits 20 s
with the driver mutex held, which blocks the resume. Skip both while
suspended, and clear the flag if the suspend or the resume fails, so that
they don't stay off.

Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/main.c    |  4 ++++
 .../net/wireless/mediatek/mt76/mt7615/usb_sdio.c    | 21 +++++++++++++++++----
 2 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index f526e86021b2..f6b92022937c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -1288,6 +1288,9 @@ static int mt7615_suspend(struct ieee80211_hw *hw,
 	if (!mt7615_dev_running(dev))
 		err = mt76_connac_mcu_set_hif_suspend(&dev->mt76, true, true);
 
+	if (err < 0)
+		clear_bit(MT76_STATE_SUSPEND, &phy->mt76->state);
+
 	mt7615_mutex_release(dev);
 
 	return err;
@@ -1319,6 +1322,7 @@ static int mt7615_resume(struct ieee80211_hw *hw)
 
 		err = mt76_connac_mcu_set_hif_suspend(&dev->mt76, false, true);
 		if (err < 0) {
+			clear_bit(MT76_STATE_SUSPEND, &phy->mt76->state);
 			mt7615_mutex_release(dev);
 			return err;
 		}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
index 9525d8062b44..2a838eb30dcb 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
@@ -128,6 +128,11 @@ static int mt7663_usb_sdio_set_rates(struct mt7615_dev *dev,
 	return 0;
 }
 
+static bool mt7663_usb_sdio_suspended(struct mt7615_dev *dev)
+{
+	return test_bit(MT76_STATE_SUSPEND, &dev->mphy.state);
+}
+
 static void mt7663_usb_sdio_rate_work(struct work_struct *work)
 {
 	struct mt7615_wtbl_rate_desc *wrd, *wrd_next;
@@ -145,9 +150,13 @@ static void mt7663_usb_sdio_rate_work(struct work_struct *work)
 	list_for_each_entry_safe(wrd, wrd_next, &wrd_list, node) {
 		list_del(&wrd->node);
 
-		mt7615_mutex_acquire(dev);
-		mt7663_usb_sdio_set_rates(dev, wrd);
-		mt7615_mutex_release(dev);
+		/* MT76_STATE_SUSPEND changes under the mutex: check it again. */
+		if (!mt7663_usb_sdio_suspended(dev)) {
+			mt7615_mutex_acquire(dev);
+			if (!mt7663_usb_sdio_suspended(dev))
+				mt7663_usb_sdio_set_rates(dev, wrd);
+			mt7615_mutex_release(dev);
+		}
 
 		kfree(wrd);
 	}
@@ -157,8 +166,12 @@ bool mt7663_usb_sdio_tx_status_data(struct mt76_dev *mdev, u8 *update)
 {
 	struct mt7615_dev *dev = container_of(mdev, struct mt7615_dev, mt76);
 
+	if (mt7663_usb_sdio_suspended(dev))
+		return false;
+
 	mt7615_mutex_acquire(dev);
-	mt7615_mac_sta_poll(dev);
+	if (!mt7663_usb_sdio_suspended(dev))
+		mt7615_mac_sta_poll(dev);
 	mt7615_mutex_release(dev);
 
 	return false;

-- 
2.56.1


