Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F013606A693
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 18:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KUlEjKJF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHDC1992
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hKgOy/2FSPS7QI4PcFexi8U6LQfwCuae6elCO/nUQ78=; b=KUlEjKJFxQBnSo
	o5107HQIHeKX4eeMpDMW3oW3i9iM/oHR+vEVfSWVADaSyLOJ+JlGPOjHBmgsN/646kzlN+11WO+Zw
	/wbBban+/GzutxGIDpUqbb0mK/flWqUfzYEreixfW9LET0V7p2mPEdUZb8rRbEieRyG6CI4hBTLJ3
	QnYhDLvA//eKceO9840HjRgWdpmkhzh4kAVKrny5JU/b6egms6jK8OtzJmYJLMBihaMCLk7WfadO7
	pBGdHKIH4QORfiER++piMZSTwYpN4X9jjKH8PzqVW21jOPZQ3r2zxsECo7znokN1xGjYjenyf2Rw4
	UZk5kvuvbK2UD8mKSWuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnnE-0000000Fcw7-2AbQ;
	Thu, 24 Dec 2026 18:44:00 +0000
Received: from mail-oo2-x0b.google.com ([2607:f8b0:4864:31::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnmx-0000000FclV-1z1E
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 18:43:45 +0000
Received: by mail-oo2-x0b.google.com with SMTP id 46e09a7af769-863208c7496so1162954a34.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137822; x=1798742622; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hKgOy/2FSPS7QI4PcFexi8U6LQfwCuae6elCO/nUQ78=;
        b=zHDC1992iHIX1/yyDmbZrC1wYCxdh6KwjJcL3CSOwCILyB35WP2KwTWCfhf0ItKUqA
         Sjc3Hd5QaE3rXWLMo0C8D5DBUEV7uwksVKwzn2nqh44klRqON0O/gEY+AgSHu/QM4F66
         VpI4L0LLb8o/S1PRT+Tvv+CxdE9vQ1IwqPVq/YUTPMOgcLuVPk651ZIQbAMnzoNqtRUA
         Ee3aL6ofvzhMkDR25iIs5vm5t+Kdn6GPp1YLBgSt6xyMQhIfrwxvIXqdBpq33ADoucqn
         /JJFZ0o36Pv9LNUWLh9tpZCgv/QwH5C49UaBOYz8j26HeUnHL7BW8ZnsQbn5yvrIp+gY
         Ahhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137822; x=1798742622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hKgOy/2FSPS7QI4PcFexi8U6LQfwCuae6elCO/nUQ78=;
        b=B0bO3gwcKYsA6LWeKkOgCnYLTIQB+mA93aAYa18qV5tg35ImT2Mh+6OdNIuaXksUbe
         T3NNVZbBndGUGSGEhvCkF4OoDIMbo+pssW/HqBmwuebj4USwXydlEbTR6X0fRL8jqAFi
         BgQttCdHMCJfsqv0ySARwx2+2tRFX6ZXbwBk2xs2ITlb5yAEiAVXYVvCVnhpVQJXsYjZ
         SgSRlAo1e6SPgc5nFeiSeqLhJsmBDwQYpJDlOZMXsOPIuF+gay4NZ4A0F+wIJDppkhzQ
         q1HB/Y2AHD+nZfS6tmqTfQjUo2xt7gAjJ1NFetNXYgyp3sn/PcV6jn4+YmYl2ei9UdGo
         eixA==
X-Forwarded-Encrypted: i=1; AL+hErHOIdwQPHsaKjey+BKyh0NrdwjcbQaxNErpMB58czMyC5LSPnsP6T7To5uxjB4m+ABrplhtJvxFnxwfiWY6XcFb@lists.infradead.org
X-Gm-Message-State: AB4q+uFTOFDf0VawqARxHaHLSONzMW6L1E71i1mwhRHWuCk4TYp+tvxs
	DJjnKeg0KK+eWPQXBdK60bqx+H+KTVvLp/t+yzZuLYLgr7PvrjiHNtiX
X-Gm-Gg: AZFdTZcYiNbImyQHLzYNoEAT/gvrisgC7s5NJlIGBTrNIe6kFDWz6XUTwweTjZxmovu
	vRdPFk1iZ6M523bpZAhb90m8mAV/rR/Du23CutDxXp9cWl0FT2cupCaCq91+FtTChXwD6Nvv1Xi
	K5zL3sFgDFD4VSLqoJhu920ZWxmGVYCeWLrU3YKbU3UyCSJPgTCB0/10PzPIXIdqfl7fzsKhQHy
	LNbqvdf9FEDd0KeEC6PUMa83yN/yeNgzzB9X7xZWt1Hb1WjhXrJQovYzgmOc4AohowjhYgC7wzE
	D6bVXaf9oaAk41NIrzto7ahn7N9iM3rP8Nu9pDWyeY73vKTcUP4/m0dfHdZfIVkQMX7eebIFv+r
	b+T0jDcoOmcdHtw5y9ifB9jRc/TF5vZAMUSRX2yExBafNqlDu6UgtMQcMJv51HsbBcibUxAspNV
	1301dGG7BfxFpKg1zIzlTryUkEG8UYQAlmlgbpiHZC6/oZ409LPux6U7ong305wmzLZO16VYkOc
	imn8yqo5sz1rBWjaFDB612Dznw8xtsXns5YCOpjNKbHDg9VYyXkuj7iGW+ax9qD60RabiLfEZ+7
	/HLUD3MAW2PaM3lUzlh6Qok6iMR85HbSpHC40FIMM/FrhEC2Izl1zuY/
X-Received: by 2002:a05:6830:25c2:b0:866:1217:169c with SMTP id 46e09a7af769-8668402647dmr8367697a34.5.1798137822263;
        Thu, 24 Dec 2026 10:43:42 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:41 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 24 Dec 2026 12:43:34 -0600
Subject: [PATCH v2 2/4] wifi: mt76: mt7663s: park the TX worker across
 suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-2-1ee107d895d8@gmail.com>
References: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
In-Reply-To: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=2164;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=CS0E25tj0qZPEjtbXNIhf0HA6BHkeBLTZ7Q31PhuuZg=;
 b=1MDA1TJak5wuaaMsDsnTXvH/BVx5b8Lc4MX9CptTZVlnzmZopC6/NGUkxBa5xmkls/mwOJN7h
 64QRvCiIAY/B0zdGTt+T0x4Eky6ANTOJQYLutTiQ4w9hSxFO1Cpt5sy
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_104343_556006_ED51FFDE 
X-CRM114-Status: GOOD (  12.42  )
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

During a WoWLAN suspend the TX worker keeps running and takes the chip
back from the firmware. Every MCU command in mt7615_resume() then times
out after 20 s, and the resume hangs. Park the worker across suspend, as
the mt7615 PCIe driver does.

Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index 51cfd5951cc5..c4806723892f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -201,20 +201,21 @@ static int mt7663s_suspend(struct device *dev)
 	struct mt7615_dev *mdev = sdio_get_drvdata(func);
 	int err;
 
+	/* The TX worker would take the chip back from the firmware. */
+	mt76_worker_disable(&mdev->mt76.tx_worker);
+
 	if (!test_bit(MT76_STATE_SUSPEND, &mdev->mphy.state) &&
 	    mt7615_firmware_offload(mdev)) {
-		int err;
-
 		err = mt76_connac_mcu_set_hif_suspend(&mdev->mt76, true, true);
 		if (err < 0)
-			return err;
+			goto restore_tx_worker;
 	}
 
 	sdio_set_host_pm_flags(func, MMC_PM_KEEP_POWER);
 
 	err = mt7615_mcu_set_fw_ctrl(mdev);
 	if (err)
-		return err;
+		goto restore_tx_worker;
 
 	mt76_worker_disable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_disable(&mdev->mt76.sdio.status_worker);
@@ -226,6 +227,11 @@ static int mt7663s_suspend(struct device *dev)
 	mt76_tx_status_check(&mdev->mt76, true);
 
 	return 0;
+
+restore_tx_worker:
+	mt76_worker_enable(&mdev->mt76.tx_worker);
+
+	return err;
 }
 
 static int mt7663s_resume(struct device *dev)
@@ -234,6 +240,7 @@ static int mt7663s_resume(struct device *dev)
 	struct mt7615_dev *mdev = sdio_get_drvdata(func);
 	int err;
 
+	mt76_worker_enable(&mdev->mt76.tx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);

-- 
2.56.1


