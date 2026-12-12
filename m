Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDB8606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 04:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=33FEzzn/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WKewG2+z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=; b=33FEzzn/fF3egj
	Abz0lGdNgf4f6AHmGfz7S+Mi5bcvIiwsYro7pWg069dH7ksLmxm/Dy98hn+SXEJE9zKldjbXsQYDh
	XVQgRSSX/HycQxJLcrkvSjqawan9mzXSrAI7IuI7M7m/jbP3jPHfZiZ21vtWCSCO11lp+Am8tV0c7
	cv1+2tkYV7E6uZqFZBj2fK91qZUKeYxSd4t7uC5vLx8vnNdul0/VCkBoCj948vVKuop1P4HZbz3A2
	DW10edbcgNNKi/tdB4y0XRSicyf4LELOS0LhYMzsBhg/TItACr7u1FGE4E3ptMmwGqA81uD0Jlfm0
	2lN4wAEVJQm2cKGJ5sog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF9N-00000002VqV-0Rjt;
	Sat, 12 Dec 2026 04:56:01 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF9A-00000002Vd1-3UZw
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:50 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f47a869962so6693895ad.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 20:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051348; x=1797656148; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=WKewG2+zXSOh/iJmjJH6TNUI6r8g6nI/jrTtUwpzjI8WHisu5ddsyGAO3epT8WDa6f
         MZTdYNhv3YVCt6mT36CRYNueqIwWNpgqkvxsu+zeYPxrqr6XezJeouYhsuihld8IGod7
         ixAatTLIgxgfzbxcKd9aa1bJ2JQ0+tOVfGFcmYhZCEH3YloifrFmBNd6XPaOxc8i24wv
         +0iKgs1qchxeHTiJKdKAPTpHxGuSFojhAe74W49TGFXpvKDmDrA55E2f6uaO9/taEGdN
         ev8JiBU6Y5oIqddMckBFlhOno5I60lwNbMnAuw8Q5ywjpnG4n6FWMBoZabkki0k2cv1J
         wiWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051348; x=1797656148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=mbEQkM5pDQb8lTKXYNpAZmrRfd/8eAjmbEoAm+/U7f738HA0DbDE3D/TYroKsTsH/R
         /oI9doY7BuFf1ykr89cXpZn5JDkM4KyMzM3fqLhQH+qmfw/oTXhAe28/G1jpLSej3uhx
         Zq3QGMIro7F4DB6ZngAeekPiRlxcUCuFy2ck1Zid44qWsD6hjG7OZWoGvMhkUIghgF9s
         cOFw4kK1ciCyc5EbRaggBQJ8Mg6aa1fz8+TPDgkRCZrpFZ+8vLLxtYE9VLVnCQTk298F
         Vdgzx5EDD12LwCfoC5C+mzdpArb0iedbYWjQQcO6VMZhrIvStag6MrEXQgGFFndBhOkC
         GeXg==
X-Forwarded-Encrypted: i=1; AL+hErFAvao5zmbDP+V3q/zH4E7gGKmuQT3bo9OXyQlvZV1sOp2H9I/hesBaiqqExKW5ZFPssPluX3WuBQoL2LBkFve+@lists.infradead.org
X-Gm-Message-State: AB4q+uGSif7gW9yvwkZ7ktn5RXkwe9Ky0CI/3MfvJ6wilzp80w+Xxjmf
	M9s/atsSx3tIC+kYDb+PvfW+eERRjv0sJl/rKzL0pE1Ol0r+X5WgWNy3
X-Gm-Gg: AZFdTZcA08XJSgAc7jflSQ0lis8osX/HLvVN+8CxkpyyTFxIW1VO4ZuQfEDXjdWEkZI
	cu3c5abE8qQXVD4keAznQf1tvXdaJkGg1C1NXtel8ICxhXO2BvwCRt0SZOPSdxEWf7M/qY9bQyL
	4yjDWSFJXf9mxBJSLyqngPgAMX7R+xm5SwbEr8qpQ5REBwr9jlJL8ZJSfDbjxCxcb4bKK/pjlqu
	zO5GQHj9A6GLme3jCZdVv/vgdKXqSWOOVduYhLH59+/ciTlJU1KQwTN5pZZ5VUvi5x8WMsJR1tO
	c6vLIAZK76qDhpcJmWs31YFhcghwLgs2j35R6pjpc0XkUg7LKlv/Fh267Rl7isRtF0CtKVZTO0z
	1CD/rDzZROuO1X6NjX5vRLUK1hHMM5brga0MBxUUQCFyCS00TK/D81Qpvw0S0u+m3rKUxb3q4Cz
	5Wd7D1SO8ARIbWhpz9fmkjRbfJut8ocj8aYxwjql6gy7m4+g4YBTRrpRrJfvbQywl0D/VfIRx6p
	nSOkqLZYC4yIFUmokONk2H2dSVWuAQAF3Ysdk9WYpTWA9P9yU3oI/ozYuzFZ2ElU9DuxYE+cLet
	hF9xtNgMfWqja+IbCUg48QXU+yUsjX99FaB1pwqkna5SEYfgN5kmvrHdeX9vTX4kIddaeICvn/Y
	7q4iWwLSE+UCbV9HK5S+/zngz1dnTtKlXKjrChsE7DFee1PHvVNyDbmv4dc+FPmkQ4P1HoXriGo
	+nam53WkZU8Ko0uTaXp4nWaIJU/bO1XSZe++DnwPp9t5f2SQsghxEfwzvg6ek=
X-Received: by 2002:a17:902:ecd2:b0:2ef:e20f:3edf with SMTP id d9443c01a7336-2f4a929a2a7mr103265ad.13.1797051347822;
        Fri, 11 Dec 2026 20:55:47 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:47 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 09/10] wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit
Date: Fri, 11 Dec 2026 20:55:26 -0800
Message-ID: <20261212045527.1437149-10-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205549_029645_E8A58029 
X-CRM114-Status: GOOD (  17.53  )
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


