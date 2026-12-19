Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AAB606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 05:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jc0bsgUP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wu9S8XB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=95m+XULWvYVdHT7N+NKxegyKiGGgMcgI26U4qmGyvgY=; b=jc0bsgUPWv08yI
	4sKlAr8fKeJvPeZTK0/YYBa6OcS1JyXPQqvYq8tI/Ap0nLE+eeKMVS1zG0pP7rCfX066Z/DMyB/zr
	hRiQqEQZTg3EeGbHj1SmaHyAoQhhHNcNE6HrSnaq8rtahKoTnDjEvu0QFEOnxO8gnHBfk5/J1q58D
	LbtEddim6NQoxFbhP6m6Dzlp/RVnsNUnseXUK8+t31bJZgBbui47IGwqmwRlSAqUw2IEKf50/SJLj
	IuYAIkRU8KQ+TQrJ496YByGGmctGs14P77eUhMbHlwBQw54gqy09tAwfcbbTgqeXQSeyG1N46ajwp
	Miz1CKZzhEsRkD/89hxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen1i-000000045u9-11y7;
	Sat, 19 Dec 2026 05:30:38 +0000
Received: from mail-oo2-x0b.google.com ([2607:f8b0:4864:31::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen1K-000000045iP-1MNi
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 05:30:16 +0000
Received: by mail-oo2-x0b.google.com with SMTP id 006d021491bc7-71baaabbbb1so863499eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 21:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658213; x=1798263013; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=95m+XULWvYVdHT7N+NKxegyKiGGgMcgI26U4qmGyvgY=;
        b=0wu9S8XBTtf3+lHlFjb29jecllhOLxjEWKDKU971jsmkAm9uHRTTeAQJzsNLiOEmqQ
         dAy1Z+v78YoVLSWTwfDABQiE2yH8SVkFyXNtyf0cnwTPoJmO39c+QxGAmkBaa/LwKQti
         V7kAhLISRVSPE2uY7aL3iS3OKumrRvTPBEwi1CXbytTkqsYLymlxVkaR6MLoCCLjLGJe
         SgJ3S17nIE9XtgXK+8UwqNRMF2ZTrJqhNxxTICEj7r3XCxUnbFohdz9kim1VkI6MoGhE
         tL17jzIaYhcQ2bcjYutovd/b5CEoIQ3J9pD0nSTBbU8kJD+DtZ+4UVFT8DOwuuNVyh5b
         j5/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658213; x=1798263013;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=95m+XULWvYVdHT7N+NKxegyKiGGgMcgI26U4qmGyvgY=;
        b=A8tOvrJIfN6FBO978i8Aeb+FIjiFzOnvc/JQEFKmESGl4YiyhrQlaG7eMMup55ydED
         3taaOiQeTkx8hi4ZxjhMVPKD21Z2/tDgbdS+6cZEcmwFjWvTQJ79n49WcC04YNgdo8Bx
         fdBqt56CuysltIsxhc/PpgGgXUm2V8RrXQkAzNeqwzDg1hb7CDryOiJ3+ZVTcttfarSF
         tjWSBKGoI9wYdoyPsInp1VgQ5/ER+s3FLKDi1wsQ27ictT34vrOMLfVzueDn+GWRAezP
         vfpS4SK12cceBMThrBJfOXFb4TAUV8W72BezZE+Kf2F+LTgvWr7NMIi+qzUwejG1taPb
         XBJQ==
X-Forwarded-Encrypted: i=1; AL+hErFrEq7BZ3Ea9+xL1a/3WoCnAgaynRBHH64ohpKTQVqk1O8yjZd3byrywIrSGl+DSpaQVX7RhLkxZkmXA+CnP8ny@lists.infradead.org
X-Gm-Message-State: AB4q+uExD41/ZBDivLVHLRaO/HFqTLGOPsyyXEw31PbUCVOHZCoCgBoR
	MvRGGgKOgRV5u5M0/eKEPH4FtDBnFyOvoAKXLDjtuAf0MfVleadw2k4Q
X-Gm-Gg: AZFdTZephryBVHJJii8qtOT/3PpVA1d1jC2w51WGOvoqYW7bpUN0AzDVU1ZxjgSHLXR
	NO0/DGDYF8Hka+vwqmwHIDD23Iu+vf7O4f70YPishZeRsWf9U0U1ewPICimu7uM98u16TtDoRhn
	uYDNjirghEXS/gMTfBWUtuYajo/RaO6RyBh+UoHPYNc0MyxeeN6/ori8uEdFntWQbowL4LJRTWb
	hjAWz20jFD5FpMLcaH1Oj2GjwbapTMuXIuH8GQ8VXBPBYJlByidQn7ZNjbETDQs9mtIdSjkZbJK
	NKLKfUWaTH6YPQ04AFJ6Gknci7rWYisb66IERM6uUkl3OroeFK8umRTDEuHJj9Uo4nZyFQohd27
	KBsUMO2APpRdr2nF9Cwjz/IypUId2Fz++hif1hatmTbdHwV/M3HTOsQRk8PNoE+iDsfMeNPsOH5
	iG6hKyDXZZco6V7RxudauOXUwtEkZf/j5Mo05i00sK0YAcEiREjBA6IkR3s3RzlYCay9BwyaoAK
	l0F/Add9o2r+vdWfxDdxRazydFMY5wHbvd3E7UpwLXgo12Fze0egyZs/jJiDGV8WmnI3avdOcCD
	+suwRwxdoZUaovgM3EiKCZMndx23PPV3pE+cAPe0q7N0hA==
X-Received: by 2002:a05:6820:2d09:b0:72f:5928:e2fa with SMTP id 006d021491bc7-72f59291b7fmr115849eaf.38.1797658213550;
        Fri, 18 Dec 2026 21:30:13 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e5827905fsm817844eaf.0.2026.12.18.21.30.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:30:12 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:30:00 -0600
Subject: [PATCH 4/4] wifi: mt76: mt7663s: re-enable the stat worker on
 resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-4-096e614051a9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658200; l=1108;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=/eVtvAwUgb6Xu2GtiCHb0vlhhrfbh+GzShuPgxUXVIA=;
 b=M5KnmTnvrXndZCZzfhTaDnh/64/Qo8ZDIMTIVuQbsiKl2FlrFw1zt4JlbRKMZMgmzEOy3ZCsl
 dKELO4RDjKJB9Bqclu/f0hd6qRK67ae5ZSzms8GbkCCUCjDqEWV/sNA
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_213014_401725_E1F9E915 
X-CRM114-Status: UNSURE (   9.72  )
X-CRM114-Notice: Please train this message.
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7663s_suspend() parks the stat worker, but mt7663s_resume() never
unparks it. After a resume TX status data is no longer processed, and the
next suspend warns in kthread_park(). Unpark it, as mt7921s does.

Fixes: 92184eae1d5a ("wifi: mt76: mt7921s: fix workqueue problem causes STA association fail")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index 3b40c4be089b..1423d00b1fdb 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -243,6 +243,7 @@ static int mt7663s_resume(struct device *dev)
 	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
+	mt76_worker_enable(&mdev->mt76.sdio.stat_worker);
 
 	err = mt7615_mcu_set_drv_ctrl(mdev);
 	mt76_worker_enable(&mdev->mt76.tx_worker);

-- 
2.56.1


