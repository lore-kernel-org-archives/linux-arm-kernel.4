Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A237606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 05:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SgUzFsCH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdbHMAgV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EAuTJHLBp4dzWwfiTUePZ4rMDHaoWzWYvjfZyv9x4Rs=; b=SgUzFsCH4ij11z
	rnAckjzIzIab0P7xf9pM2Xoo6QyYQf6jopNVzQiB4YcKjbbL21HeOg922keEGjX0M7oASSY8KW7Zh
	+NpU85grlx27t6akLATAiPthEtvUvFwGXp0z6rUQECUvEK4chgnv4YMeP2ZmTypUQtJ6s1Ipf4Hl5
	ESbEkD5L/NbR0pcIHHn8/keFfhSsY+BsmoiMfqHBJ7KPc9IQMxx2dagAOSmvb6NE023tdZ5WcPGp5
	J/SAUqr6nzb9zQGaRlM/izSGRiTbMbZ6s3guPrPz+QQfqBYTbvl74xzGm0Wm7/FyvyNObAs1Rzm1G
	oIMcGJrhkxiiZ4Fmro6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen1W-000000045p8-1LNs;
	Sat, 19 Dec 2026 05:30:26 +0000
Received: from mail-oo2-x0b.google.com ([2607:f8b0:4864:31::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen1F-000000045fN-1EZd
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 05:30:10 +0000
Received: by mail-oo2-x0b.google.com with SMTP id 006d021491bc7-71baaabbbb1so863480eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 21:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658208; x=1798263008; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EAuTJHLBp4dzWwfiTUePZ4rMDHaoWzWYvjfZyv9x4Rs=;
        b=BdbHMAgVkktNJU3JxGZw/jwdzUkPTkeNeiNJIGBEXzSL4hM+4ZXoBUFzNFm5UyLiOF
         L2nVnVfBOjKt2DjtMD+kyk8WzHbDxD5z+4aMQwnBNsCjb7z5YxFQwjQYmjdK2uCKuoQe
         FV4LksW1nYQeFRf4iqbB5l/ebToqh/EyLD7T/eKA+26t0bjH2UC7ecSOHMjvr5S83i6g
         NAtEDM+1vr74O0H174qzzG9MeIiN7K05U05fc1z6BEuG/nUVkaZI53+DhL3Rmw7v90TP
         gTiZq7rPMtSjy0khPkKV6Hs7DKuLQ7cTppCd3f6RGhXiicVuLDiGsvEVr6C/BUtCCvLS
         U/7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658208; x=1798263008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EAuTJHLBp4dzWwfiTUePZ4rMDHaoWzWYvjfZyv9x4Rs=;
        b=CsyE8EAXX1Q3H9FMNLg4hYv8LheeXUQpt6++4V+CyK13D45hM1aXy4L4gxnEO4fNzS
         nlmvw9EOSLOJj3JGPKoO9JCrgbkuxvXacBG0bGIsHAILlpb1c2NmTX2x1pNtbVdXxE5b
         GqosAH4uBgg94HFOJYJecESo8id3yxzBCDlx/mSik8QYVoK8px83qXhXNKtCrXm3OnLH
         jLEyrrOVt7t8yMWn9piL2J7yIpkbW4utxK52sTeEqBBXvUhywUzw3t78G/egaDBmnpfT
         QBgx7WWvwCrfBFK/DeudyQKIvzm24CLAruabBAP4fqqlzbrJ1GXD2RMxQl2rxqH+vhpT
         m/Vg==
X-Forwarded-Encrypted: i=1; AL+hErHC58HvFrQjiiu/0JhorMbEvz6XeO4tMlASd2llcmvbas1B/+t0Ze6znAvIZZncmsJWEfLrdQ94inK3L84b7k70@lists.infradead.org
X-Gm-Message-State: AB4q+uFfBepd/hQ4sHZDxLYMq/SU3U59fYh511fWdPwoNhplypkVa0Pg
	Xp9FBHiO+I2v7lohHCtuGkFPEQY4XajQxeDjZw4+v6qSv5cwxy18qyi5
X-Gm-Gg: AZFdTZecc3YR4/zrk32GGTUX+A9asudbl29iiOQf1MYTpMap4gwbmdE7zPM0X4x30IM
	YlQ4MhXbeK2U2WWqPwcpsz3Nx+bOFGPixFNrBb/PJL2BMl6t9CYzVya/+4SR/11gEbeVrZ2MIK/
	OIgtpSYtSGftHJ+iX/50y4daxFAHogPVV2eaGJGft0GU5uuyjeUuMBGYtbPFv5dz8BCqg6T/1Aw
	qLy2ka4B05+Lyr5v/8aHpFZefZLmzHRMspfG+HyfPysBSXedlorrUl7nJHzACTB6Y69kcxjgtQp
	K6XMDaeCbfQ7oCTnVXwRpCK3KpT9vDTCtt3RY/d/rWsGZT8nMhff7RNZThVYVp4JKRddoeXg53O
	wT+tqUSTw7E/hXOLJzn9prnMF8d8ZnUGalaUCtfVogLtHrXFxHdQkevtARSR4Ajp07mVPidz3m0
	ymgEp4ztqWtvFIBtnsfphfd8VcLWd37q5GvUm2NuLv0b70xDrSR5Zv6O0nc4Dm4Y4ajoVt6V68G
	6spNYYj8T1gy1+fhOQlvtwRyoHaLcIUfC+TVQCi4HDK7JCMFE/cwdFvLchWcXpxDOZFMolno43i
	qo6o49hG4Ug9YKMfj7YrndXrcvi2ZVA/yf4Q16+AOI9t6A==
X-Received: by 2002:a05:6820:1356:b0:71a:e7ba:8aef with SMTP id 006d021491bc7-72ebd12d446mr398410eaf.13.1797658208576;
        Fri, 18 Dec 2026 21:30:08 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e5827905fsm817844eaf.0.2026.12.18.21.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:30:08 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:29:58 -0600
Subject: [PATCH 2/4] wifi: mt76: mt7663s: park the TX worker across suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-2-096e614051a9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658200; l=2062;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=IVZlCbmujJGQqUuAcJaehYMvnLIig3+M9MhUx9M8p3E=;
 b=JttQUdY83oZgcSMvNPEioJyZ3L9x6N2UCRLCJGc8my8opPVdVxc+ky2MyFTEf5Uzzw+oVPc7P
 +42ldA6kbhKAZ8YvIJfSlLkt5iUPuxlvW/z4cD9QucS1Hxd0uzUpZKS
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_213009_391131_31EF9719 
X-CRM114-Status: GOOD (  13.31  )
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
index 51cfd5951cc5..3b40c4be089b 100644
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
@@ -239,6 +245,7 @@ static int mt7663s_resume(struct device *dev)
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
 
 	err = mt7615_mcu_set_drv_ctrl(mdev);
+	mt76_worker_enable(&mdev->mt76.tx_worker);
 	if (err)
 		return err;
 

-- 
2.56.1


