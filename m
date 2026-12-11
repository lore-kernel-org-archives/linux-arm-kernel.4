Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30ECB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 01:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IoKtVv+s;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cjgau0/n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=; b=IoKtVv+swGb8E6
	IxCAenSvrUuLNjUcIJWqVERZynzcLLXoQ6vuxfHHQ94lH3TGA4o978pOFD0wdN41lieJp0Eugl9tn
	vRWpS5jhzQatH7fsARf4p64B4AHqmNP9jYg8+Eeqdhb26FWWkQoj7YlF9Qr9W75Sfcs3zzqYfsnBV
	h54ZYuXd73COnCn569I57KpxqKmhdGvhEajPvrJHp1G+jNTnrMO08HEIkj7cmhthLgoSjqmC9pwGz
	IzdDMwvKgoPDgUOrGGyDM9Ulg5INPxCwmkicfl1mlU279LH3/e60+581jfq5BC8uReAlmXdoQhQMT
	BCFIypsNsGgrGMYJXasw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4w-0000000Gy4B-0DmO;
	Fri, 11 Dec 2026 01:05:42 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4c-0000000Gxio-46mv
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 01:05:25 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f402a5e13bso2311665ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 17:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951122; x=1797555922; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=Cjgau0/nKZrc7eBbRXuSM/+agfua460VLMHKLgX2EdWeK0zIa7qJLHdspu88v4b2+Q
         auTJRI48LVC1+o7lwziJC0PxHbcsuyv04dd5yH9mUCjLUSxTNFAC2vipeefsegNHZ026
         LcUinJk9PM7EgxTfw91v8kN0n9EJxAVm8H0oOkVsppwE1BfskuFgmVebcwOJKwgul4T+
         xxFO6W6sFvjxu7R1SmPgKi9dOIy6NJ7Mf92ocqkxdasA29zwBn/SVEjNB7c+8iCbFSts
         mZv8WdnuKd2BC0w8xN2tDkxsR/pJg6WmIGjWSyeS1tagdmO8necwEapTFhhNYcL6LDQf
         zxYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951122; x=1797555922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=YJuRHVzNe1IJU8H9RdgRMjNDKmffYGkKJSissEBBDW41pKOwIXq64z/YhSKq6Ie+h8
         9OpGqS2xXfSkfqDRv2JWwIRJxyPcDX+7vj5lsViyNOmgHE3501hr/Qca+qBlyqxbXfw3
         sC/pYg0RFu/4w3EL5iUrE9O7BbtV7Y8iwiVnYr+nt6Ih8ZWEcF4xYxFDf043Z7My+9Y8
         l2IDfo+TrSOPLnJ+4zWhSk3dL6K0S2v2AK1Us55z71GYFfYDi6F0JY5cVlWB+GCFaCFz
         ADUE8d+TOSeWCvRu/5z7qSSihdogNV0MNbnhJ5zwuXK3/wy2/YQeuPuVuHEs6H84Ydtq
         6RSQ==
X-Forwarded-Encrypted: i=1; AL+hErGnz5dH2Kpg7tsCEIGMUYz3rqLlG08YDOTkCW6BEVaeePecfL1jOFysdnotOOjwSrXtQ3pPIpkEW6eG4JAlud6t@lists.infradead.org
X-Gm-Message-State: AB4q+uGzA+BPI93o7qoHY9wWJn/nfPEk7yHl+sLY+DTdgDswUe1ILK5N
	lZQgxP/bgrklBSqusMuQrtcH/1aOY3g48lvJVG8OyLFWCSu5CGezAXc1
X-Gm-Gg: AZFdTZcNZu+iM5Vel0qpAES4UOS6Yq0k9NoelCvH6XcW+eqwiRiuvpGX1GG61bP/TS+
	tERFirNvns9stFrIbuBAINk6pqDwTKnFXoK7C5pu4LSVMLPVMqsXDsxzkQWIdBU4cKzT4oUqGhT
	8TRuALgBpND6iDi6RmLUoNcL7/MYnEi70pE4M6QukZ3eRbMle/6Wka1QF9/Tg3E3muyJHmqw7m7
	Vk8J2LxuQogdBdJB9Bh+XCQSs6Y6eeVb3c0VuhKjALSZj4BE5hYZgL1Q/r+b/zQ7IwPSyQcOn9f
	MufdkJ0Xg85CPKC0YzyUisGzCFDdmrBjxOjM5trmdTkJGCRkolPfx28TAsJOsZ73Y+BXnYzNdCt
	aHadc/HCEIW8W+94an172hfnu1qjtbf3B1zpb8Fkp45/apFHK2Usqw6Exu6QJi++wsGYOF9ZZvd
	eZldrvtkTJs9VTwmC9EGc1bTYgS76p4gWv80WI81k0KHOT3L6eGJvfGOHU5Al4l6QzJY6Cj++v1
	U7LWFXpcr7GmM8thngPgPocGKCqIvKdpS16QelzXzsOWjW5Bl9yjnaqaVecAamuJwIAuvNF5bK2
	hEHzKc98u0X7PiKP6OTwWzr9ag5dlQXieGg6h+/F7d5eBpN1x9XjuCn/bc/JDJARyoiL5Ps5KdU
	n5wZwDniSj/fgKeNwC15VjSaE9F7z6Rmemlt5/fFJReLCtZljUCIbHT73XM/rAkbGra/2GKI+bj
	aRuO8tdf6E3Jryjj3EC39OO35e82rQKmVdSvYitQ==
X-Received: by 2002:a17:90b:4a03:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b8ba6d7c40mr811618a91.14.1796951121959;
        Thu, 10 Dec 2026 17:05:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:21 -0800 (PST)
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
Subject: [PATCH mt76-fixes v2 8/8] wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit
Date: Thu, 10 Dec 2026 17:05:05 -0800
Message-ID: <20261211010505.625785-9-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_170523_842231_6B9B6FB6 
X-CRM114-Status: GOOD (  17.87  )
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


