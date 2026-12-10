Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966C2606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uCqva9wH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHXEOMr7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=; b=uCqva9wHDG1Pml
	J3otjj2W5K0t3NW4NAAGfjSUn3NVEDIsdWZzoAEuwhGlycF5VKoEOKnMxoJUACquyiT2FdQ44A5ZP
	RLdU0OVSejZhBClHcg3h/CMo+06YKHhhtymCN9s6ShXBDijciqt179Zjvhp/FDEKt0JupkooaO5fd
	zvbHPoDb7o51y6Y/JLbY6fLn7wipvhtb+JhK6cn3Jp1OBTZ9xu4iAKvjYz/58/A3RVrY3RKYyZdec
	EOgIvaE0oESWN3ZAL+55a8tsRVlu06evR6QCFAWQPLQUijh6SU9uECS329Qr46xLDG7UAzGKsIrMU
	hlxVmEHVhYmy7AlY2TZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRqT-0000000DVCr-1zyS;
	Thu, 10 Dec 2026 00:17:13 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq9-0000000DUo9-19rS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:55 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-387609bc451so388659eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 16:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861812; x=1797466612; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=cHXEOMr7hMHbQ/GzF+kIUVjCteU3hM/JwIaMpuPuFT1l+8ovmdCyAQmjHtMu8363Sv
         Hp2sOzqu0ZhOkk2x/BO35Nqu0E86VrjuSPUjUy+byYB4VCy8JCaKtimAyDmvQb6wMeBT
         1zzWycThb4G1Ar+Fw8KsLVgjxFnnoc5pXWvtfR70ciBZ2SKkowzHVkhtmeEKI2AP19Tu
         8mmNLqGImCCReDdllRSf5QG6v8ozz5tGQy7XJP8cm7N+BuxNjgmRhcuYWrUb9anM5XbV
         JCAa3R8KgcDASvLK0JTmznxHafNSY7Unwly1iLElO0W0k1oGfYEpvb4DKpVvp9pbJlHT
         y2tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861812; x=1797466612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=BR4672X5NDuhcBUVdfLJkcMd9Y/XuPKxWvdfWwMII6Q0fI4rcfxonirCeyy6tnCTpD
         SW7/LZYL+acbtGQRo6SldayVeeFWnaweN2h4WIGZF6Qb1G3ZxiWNW8QPiPLr9GcECrco
         QDFOs0loTz40xiw13N+Q7RbUKW7vrnQD5MC2WHmS4W1yIWkqPJPHKPkrgNNr9xOys2j7
         t+6x54yWzmF6tVKTU00gRbs3eLGF4sQ/Q1ST+pFaw6uWKor6rxwFpqZY8Pq+q1nXeOun
         PsD/JPoUw+q99V/4pNENSMI/r3i7HQUpxNthn3ZL0twaj+lf5IjX4Fz2RwM/eYto3c+B
         vytw==
X-Forwarded-Encrypted: i=1; AL+hErHMozRKK+yJJyMqJkHCXdaqxwxdQUIL33cYmKlwkkRgfMo2o1o0CNUGpdpR6hyMJkoE8fSXAd+8qN5oAosMn9nk@lists.infradead.org
X-Gm-Message-State: AB4q+uHuQ+2Sfuz1mzAF/tT23eAX4QmtivtVNUkM5JZhNQFu7Oybq0WT
	tXLqAe+ULV0B9uBNT45xKokr3MqnUfasq4ES39t0NH/CGPbRHaQwjcpA
X-Gm-Gg: AZFdTZfhdhiMrqfeSMnS9B2WfS6o5Zz0hp4/xwgzxiHbmtnZQsrwc0prsyOy0R6aLVX
	WaHpjy83A4poXCkhnhrM3yTs3vz75bo4HDiLyd9Y18BVHfYrz7DCJ2xPPgqo/xNvbL+S+ecpTRr
	NabbCs+SX5dmLa+xWuAPhR1qJTRHTNvPV4c/PCzHI8EpcXamB4i2gnOfobQSZyW4EAYwtN6At/w
	b+xXKfqjb7P1+YkZCu1Eqdq+9+va2aHtsmAke3rEKZDNrOy621tWLmtlQUuEqZNz2SwNV618apt
	HG6IWy5i712NBHcEoVUtGyv0G6k71PlvqR+wEv01gNKD9DKDFBRL8XLOcZvvP6k9rzN8RwgbRh2
	UG36xgcYcIugqkjfHcW7rCVrVsK24qElHDIj3XqA/a+C3G4PTqMQbariqya+RYGC8ijbz3PWY6M
	Mp5LEO06yiY8z3lV56KjAeGtAOppC/Y9cvNgRk2GeqMMfeDSLZX76daMp7qrXPur2Lj8zbO/+40
	BGE5IQT13K9dD+nU41S/WzdEHSFz7o4QbT/VHUAeb2npt+DyBJ2EW91INA9iMwAwANQLg82phXr
	O/I0x+pC5OhqrnPjkcNYOsslwCv2+AycRUAw8GWJ6RGEdbcUJVzlnXxu6MEAeHwHijch/4z5hnp
	tt5JPKZLeHaU8BSwXDVhnLvqUC5L7Zo9l2OWDKmeq4k7Ke+b+CuwAqicOFFKT8bFmc6pqEKB5p4
	9Ynw==
X-Received: by 2002:a05:7300:8cac:b0:386:b8a7:a195 with SMTP id 5a478bee46e88-389ccaae50dmr1528217eec.2.1796861811986;
        Wed, 09 Dec 2026 16:16:51 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:51 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 9/9] wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit
Date: Wed,  9 Dec 2026 16:16:19 -0800
Message-ID: <20261210001619.110708-10-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161653_317862_07F29CBF 
X-CRM114-Status: GOOD (  17.58  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On parts other than the MT7612U, mt76x2u_mcu_load_rom_patch() takes
hardware semaphore 3 before checking whether the ROM patch is already
applied. When it is, the function returns without releasing the
semaphore, and so it does when the firmware request fails. The
semaphore survives a warm reboot, so on the next probe the poll for it
times out and the probe fails:

  mt76x2u 2-1:1.2: could not get hardware semaphore for ROM PATCH
  mt76x2u: probe of 2-1:1.2 failed with error -110

This matches the report: the first boot applies the patch, the first
reboot finds it applied and leaks the semaphore, and every later boot
fails until a power cycle.

Leave through the label that releases the semaphore, as the PCIe
version in mt76x2/pci_mcu.c does.

Only build-tested: on the MT7612U the semaphore is not taken.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Link: https://github.com/openwrt/mt76/issues/471
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c
index 9102be1803b7..ceb8896a53a2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c
@@ -59,8 +59,8 @@ static int mt76x2u_mcu_load_rom_patch(struct mt76x02_dev *dev)
 	bool rom_protect = !is_mt7612(dev);
 	struct mt76x02_patch_header *hdr;
 	u32 val, patch_mask, patch_reg;
-	const struct firmware *fw;
-	int err;
+	const struct firmware *fw = NULL;
+	int err = 0;
 
 	if (rom_protect &&
 	    !mt76_poll_msec(dev, MT_MCU_SEMAPHORE_03, 1, 1, 600)) {
@@ -79,12 +79,12 @@ static int mt76x2u_mcu_load_rom_patch(struct mt76x02_dev *dev)
 
 	if (rom_protect && (mt76_rr(dev, patch_reg) & patch_mask)) {
 		dev_info(dev->mt76.dev, "ROM patch already applied\n");
-		return 0;
+		goto out;
 	}
 
 	err = request_firmware(&fw, MT7662_ROM_PATCH, dev->mt76.dev);
 	if (err < 0)
-		return err;
+		goto out;
 
 	if (!fw || !fw->data || fw->size <= sizeof(*hdr)) {
 		dev_err(dev->mt76.dev, "failed to load firmware\n");
-- 
2.56.1


