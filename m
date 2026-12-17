Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3BE606A321
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 01:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mZE6tgUp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HweV3JLo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pLGWsjeW7rcY6Uj7jDD9QqZx0AgrI280Qoto5ZSIrHI=; b=mZE6tgUpi4SAxSnYFo4GV/mlr6
	igtG+1Kw8vpYdzA7ZQQ5hNTuMV++z+2R9lTLXvSKsQT2F7DineYORJh7NqY++fvhjtYj+sClIgi2s
	MIij8QaPs8ggMSBOQjBF7z9cBGBM+rqfK+6yvXWH3yVVP9pZVRHb9DXfB9HkSyb398qQ9m9koz6uK
	lBQIAG7873QmrgX4DtxrFSOnGLxq7DFzdbJypWF91TnH/lK6S5znSbOxvR3wuOOLBUsrgfcaKqsYs
	wqjtXXL1F1Greokmg4PHhpTOKiOLD8FDe9mq/7t2psxQ3Vg2H2bU5VvoWszk8PYZg2Kt70/I/Q60t
	wSasaLJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0BF-0000000FTP6-24vr;
	Thu, 17 Dec 2026 01:21:13 +0000
Received: from mail-oo2-x05.google.com ([2607:f8b0:4864:31::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0BC-0000000FTNm-13KQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 01:21:11 +0000
Received: by mail-oo2-x05.google.com with SMTP id 006d021491bc7-7033e26cb19so83328eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 17:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470469; x=1798075269; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pLGWsjeW7rcY6Uj7jDD9QqZx0AgrI280Qoto5ZSIrHI=;
        b=HweV3JLo9cNZ0rRxCPzTHvPVdbQtOmB7PMvX65q9XE/Y+Gp9W+gYvQEt09vvf1jBgk
         2L94Hg3xB4S8b+Sn+bX3QrbLMiBg2mm0GOe6Dm2GNWTzGDx8r+74XtGdsQ0CToX8ZX1c
         nOCz0un2FTIW0HQvHQvo4TzIemiwsnilrl09NvhmC2g+EnDJ2SkNAEhlNsb0QutmQ2f8
         gaKMBkhzyYcNKeVUAHBvcH/op1xr6H+jAh1PB2/NjvfZ9k8BGQOga7PlZnm3XzZx3xi8
         01BY6BY93hMWm6yp+zGEvzO5eN/M1Lu6fe4pnyUpkFdVipt5k4gYmkLNafNut40M2lex
         MIig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470469; x=1798075269;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pLGWsjeW7rcY6Uj7jDD9QqZx0AgrI280Qoto5ZSIrHI=;
        b=GSLVHuIUlcRSLsFE/SUjdvSVX1bVERiDs0hKKQsF3Kk8ZXLyfHoVWO7fOK/NVLc3dm
         jJLDV38baTWrFQZeyH0s19LUDaeGb7gLsfW9JPsKzA3saarwjumFp5vMDJatTOKeolXM
         WDAMkqnxAtkezRqa9HePRkueKWEKbnvUHZLDLNctlTHJ+7Xy4MkYITpiEU3sMbWhNPDb
         iqxAHiZm68UjctYqeqzBDjHFaVa6/14T2scjySQTytvccRvS6WWru16uK4C+DWor6S10
         iAkI4LaPVYRCvc66933yes2X7FR/X+nhEWVVxNQQZ1MaWTgnGL/uUUir1fwYP+vmhn3K
         1gPA==
X-Forwarded-Encrypted: i=1; AL+hErH/phvZUU96I3W8eouhITvvim/jt4gcVZKiu+E96BPo04l7bQYsjqkjVmVGJbPeRjx9OJViWQjbGu2flnhl6FDC@lists.infradead.org
X-Gm-Message-State: AB4q+uGNapqjTRN836TO0lVuJSCb/QiEvIp6hGUZVGl/ZphSec6uQ6im
	qnGYix1GJGgZgxo1KBqcylrK5OaPQWYNlZ6TqKmYDBYfAJy+exNtAL4ss8H680qEul4=
X-Gm-Gg: AZFdTZfk2vJhNTVPIbFVv4uGLBNhK7gO82rrqihF45X02M62Un9U3S575zPwaRHUKmn
	zM9ApRDRxsMlVzqTGWxOQlnL6P+G+ZiJL0mmAbBjHM9MGFPVwek7H3FQ/oIcUm6yWKSjs4Dq+Uv
	ZZtQV/VjmOoT5ComutjNKEr76qoWcGqafs4q7NtW0fwsp/rkioJ6e5c6evmo+3PMfh9j/3fDFXg
	DNW27pRg+GZZgeqnshgYZ0usit2HEMeIoS2cT7ExDg0LgYgCMgU1Hao89E6WaAMA8rLFJJc5Zpn
	ORmlvL7xHpWsWtDQZlK2RXIfv4coWJaazpEZNGOJrTHPmvqHldXp1yyYNKiz9uSCRzgc+iIvHxp
	AqYYz5zEmsGqaNSHMZ5N7xmbPBfrfy28BNi1D7WpXhwMpGMf3diAaxIlnrM/8QZoLOX7hSTKoW9
	SUfZOLSmJXpmR7MXq6YrsSj6mTpvqpsh0YfjwSduBjLqWKsmUINxSch0b93VKht25eKUTrBMUML
	DkN5A7RoU4SriETTaHGZnYE0YrmvoLsu1P9Z3PylpQlJViQ/CRO1Mt9+qFtu1zUtzODMiq82PYH
	QVFwoDpljBYgpDkVmDCb21+EQBKntqplZuF4cgXd5k8J2g==
X-Received: by 2002:a05:6820:824:b0:719:1803:3134 with SMTP id 006d021491bc7-725d55312a0mr312076eaf.17.1797470468985;
        Wed, 16 Dec 2026 17:21:08 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::d500])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961a9568sm7073086a34.16.2026.12.16.17.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:21:08 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Wed, 16 Dec 2026 19:21:04 -0600
Subject: [PATCH] wifi: mt76: mt7615: don't update the regulatory domain
 while stopped
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-rbrue-sheldon-upstreaming-mt7615-regd-suspend-v1-1-8d3cf7622224@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQqDMAwA0KuUfBuwSjvsVcY+qo01MGtJ7BiId
 x/sXeBdoCRMCsFcIPRh5aNAMLYzsGyxZEJOEAwM/eCt7R3KLI1QN3qno2CregrFnUvG/Xx461A
 oJ9SmlUrC2bk4jtPkF7tCZ6AKrfz9f8/Xff8ARB4TQH8AAAA=
X-Change-ID: 20261105-rbrue-sheldon-upstreaming-mt7615-regd-suspend-b55a33996c1f
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Xiong Huang <xiong.huang@mediatek.com>
Cc: Ming Yen Hsieh <mingyen.hsieh@mediatek.com>, 
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797470467; l=2942;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=+eJ9SMyOt2NH/gdN/a0Wrwm1pBMSIst3+Q8C1ADNOts=;
 b=Lalq599LDERebkb3IAF4k19oMC0f39qYbQEpSWx+X8hp3ENTKAG5GlvmPYbiljYxG2rYnF6O0
 E5XSWwytLjUBBKqZk4DOLzMXOdOn42WIp2CYV/ErwouDQhQDHhuGw2j
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_172110_305723_73F4405A 
X-CRM114-Status: GOOD (  12.08  )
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

On system suspend, cfg80211 can call mt7615_regd_notifier() after the
bus suspend (mt7663s_suspend() on SDIO) has put the firmware into HIF
suspend. The PSE barrier read after the first rate power batch then
never gets an answer, and resume waits on the MCU mutex until the 20
second MCU timeout. Skip the commands while the phy isn't running, and
send them from mt7615_resume() as mt7615_start() already does.

Fixes: 14a7ba034fcd ("wifi: mt76: mt792x: add PSE handling barrier for the large MCU cmd")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Tested on an MT7663 SDIO module (Fire TV Stick 3rd gen; v7.4-rc7 plus
the stick's platform patches and our other, unsent mt7663s suspend
fixes), Wi-Fi connected. With WoWLAN off and without this patch,
mt7663s's resume was still blocked when the 15 s watchdog fired, in 2 of
2 pm_test=devices cycles; with it, 3 of 3 resumed at once. 4 of 4 WoWLAN
wakes still work, and a trace of one showed both commands sent from
mt7615_resume() and answered. mt7921 avoids the same race since
d0a2bc5fe712.

This patch was developed with the help of an LLM coding assistant.
---
 drivers/net/wireless/mediatek/mt76/mt7615/init.c | 5 +++++
 drivers/net/wireless/mediatek/mt76/mt7615/main.c | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/init.c b/drivers/net/wireless/mediatek/mt76/mt7615/init.c
index e6685c51fa6e..9e47d09002fc 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/init.c
@@ -350,6 +350,10 @@ mt7615_regd_notifier(struct wiphy *wiphy,
 
 	mt7615_mutex_acquire(dev);
 
+	/* the firmware may be suspended; start and resume send it again */
+	if (!test_bit(MT76_STATE_RUNNING, &mphy->state))
+		goto out;
+
 	if (chandef->chan->flags & IEEE80211_CHAN_RADAR)
 		mt7615_dfs_init_radar_detector(phy);
 
@@ -358,6 +362,7 @@ mt7615_regd_notifier(struct wiphy *wiphy,
 		mt76_connac_mcu_set_rate_txpower(mphy);
 	}
 
+out:
 	mt7615_mutex_release(dev);
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index f526e86021b2..9c8b75ca1de2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -1334,6 +1334,11 @@ static int mt7615_resume(struct ieee80211_hw *hw)
 					    mt76_connac_mcu_set_suspend_iter,
 					    phy->mt76);
 
+	if (mt7615_firmware_offload(dev)) {
+		mt76_connac_mcu_set_channel_domain(phy->mt76);
+		mt76_connac_mcu_set_rate_txpower(phy->mt76);
+	}
+
 	timeout = mt7615_get_macwork_timeout(dev);
 	ieee80211_queue_delayed_work(hw, &phy->mt76->mac_work, timeout);
 

---
base-commit: 54916b1cd6f675f1161025f314e1323a36ff40da
change-id: 20261105-rbrue-sheldon-upstreaming-mt7615-regd-suspend-b55a33996c1f

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>


