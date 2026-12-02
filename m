Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A3F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 01:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TSFE+VWl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=i8blVhJS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ey2SJTfw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r8fmjW+LzFouUh5KTovYS0ixgH3MdELEA3J4gb1cKqs=; b=TSFE+VWla663zG
	W8uVdNmt1XECYukx92FSE6YrTVlvUivxy+nm92hh5HeqHZBYqde/u9fK1a+wIoJKzfawxAMaujHfA
	XMfOW1jh9Mh/i3/22U070EotIsXIJoTa8lta+ovbO3L5O42VvsFDXUVligbuhkjFErO9bdHTjC2M1
	xKdGD6Z+O4r9HLVnEDYMLh8ydoUCWvMbZ6+SERlppbDt5qWBuVbWScYhf00dQ6TPTCfEsmvFzra01
	7bH7TJHsSCsOE62pYwDJwjYzfwV8WubGuNfOjs46ZdhoeaG/9upuLn8bpYaEqZUzD43OfhFdIak1J
	y76dqwdDaAjqvKxWv/9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjN-00000009pyy-0pOF;
	Wed, 02 Dec 2026 01:01:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjJ-00000009pxc-1DQH
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 01:01:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=r8fmjW+LzFouUh5KTovYS0ixgH3MdELEA3J4gb1cKqs=; b=i8blVhJSxgtWwT4SBlilVvaEBc
	yhCyIgylssQIcx5BMXW+0haXvZVswG5y8KRl67Mt0b/B9n/vy9Pt4cuu+qGeaSQVxDJFfS9j6Fcat
	9iQSwITTFYfa7UohbX/AYrBY0hvjnzVihrmUVuL3F4JNpoOA+n16OrU70lYPc/F6daKDR98DfnrVN
	O/CbPZSa44kIrmKwUZ7BpMDiq4ad2Pv3IBrFm6AXSpJIfLhnFyBY0O+tJHkbJ5lcdC3kzSU6IHGF0
	J5wQdxcYFh3VrnSCDYrF0X36dHjl0hfAhtOn3KpjdAds06CQ+uoM8S423tOudADwiNZLwyr7US5dw
	VX2zwGLQ==;
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjA-0000000BfBJ-34lB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 01:01:49 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38644aedba1so20996274eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 17:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796173302; x=1796778102; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r8fmjW+LzFouUh5KTovYS0ixgH3MdELEA3J4gb1cKqs=;
        b=Ey2SJTfw2DWVP7yRkGfJjb8lbCYtFIWI4nk/vcOGea+JoADjJdTj2yanHqwOK01EdF
         iotg02RvnnhpB2/n0W2ZZHjFUPyWnLqvg+UowhXPphyQjpmbMiFVY/AU59pqHgm8dzmW
         xUhuHzcY1167By389YGtJH/40bwUfF0lCVS/asntWRiPZINO4hEERri0QVZJSkgXEyVG
         Lu9MuSpI3v1V//jJ2WZ/LnlmbdS8WY94iMIHOhve+YcKiq/SHw+65gBxfkFJ+VaXAcfD
         vt+aY6YetEV9/zlfiTQ59csuBwHrILf56e1fu3XUFDyQKfz32I5cmTp6EXiDo2o3YXeq
         ZQuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173302; x=1796778102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r8fmjW+LzFouUh5KTovYS0ixgH3MdELEA3J4gb1cKqs=;
        b=tprjojwUU8It6r2RmNhB+eVYBbWC1MqGH4SoWFvQ4a1bLbn27QnzUyQP7Qqfp5pxnZ
         3XHePEM69EltjhQYAq8jAMvWwaajWBeDa3v7pwv82ry5gkdxw5qzAi/jNoA2aYl3QI0W
         akTzfXYZVQQ0SdqLODmcRK2M6x3/ygbjavuV1myh3OcjJHjvBobtXcNmXCL5yYDv5c2C
         JTGSmjkXFvbj2hidV4g2ZuT0UKj1yqjUYfM6uBVBCy1k0MSbWW65cFcta+Wke15HCrf2
         D+ldyygCnsjAlA5XB1WEATa3x1/s+3maV626JpvRHsDznAkRw8KYKk3lhfkjCifc2pml
         ipGA==
X-Forwarded-Encrypted: i=1; AL+hErHn682iooHbU6FUzuxoqDhyeKFkUkjnWbQDrgsUtBWDZeI3oXh8BsCinDpGRbf2PF6+cMC1dO4ZlA1x+rwj13LC@lists.infradead.org
X-Gm-Message-State: APuU4Z8BnbyX6uTagmHdQ2qv2DgnXGDDsNShotVwO7HWdDAOnjXXbtr+
	dvBa7gebqWW8P1rGo2s2Yf5FFox5Q1vFsDftFlJ3kOOPiQBph3e0L1cR
X-Gm-Gg: AZFdTZdf5V9NQ/PhIVN4mrFi6IKT1hBZm0wdwnor4pFAYWBUhI2xZYcWpZpfhNft/6X
	g00qrxm3Bwv3BZbCisiU1GseoBDJg+aRJFxzRHoF1VWxV2bBE/ycsYXHNv4whcG7QdeN4D+04mg
	VEcTYnyB0bIavmMAZEhlgFfPf+s0svL5LNyniGLOXDmj57pgzxtZhHEfD4KlnONZU98gUy/4yRE
	aFK66vMleoVTbLTZCNTBdUmJbIYe/tJNXb2BuaIj1BBOk/O5kq16711Rwx80ILkYECRkh518Hf1
	7NFfqjB4212PfKibpe7zL0sUbGHWzZvSWebIzD7qbtutv/OnOlvaOBIVew7m32jBpawX+hOk43Q
	Le2PNpI+X+TLwCsTrNyWMlu4Y1DGr/j9vP8U6T9uHEIPJt7PJutAlAkBetYNDj0iuecZyq/2eNQ
	LCNNzUPV6O4q0+9GToQX9Cj+7uQQLZnFuTh5iURoJ3E/0qfeDuIMYdx3IovCvCLbZ2NuGCJ1cYT
	n7qr76vOKBrBYXTD874yFtZQNUldKucxAQoX912nO5Z4natvfqE+SNp12zeFO1PELugozxEmfmH
	pSBC5dhoTizTxPMCvAgayXPe7jTHD4r/oYS7EtbP0MU/Gysi/mOT3HY=
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr28074326eec.4.1796173302001;
        Tue, 01 Dec 2026 17:01:42 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm138917113eec.10.2026.12.01.17.01.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:01:41 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76 2/3] wifi: mt76: mt7915: fix out-of-bounds read in mt7915_mac_add_txs
Date: Wed,  2 Dec 2026 09:01:29 +0800
Message-Id: <20261202010130.442099-3-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202010130.442099-1-maoyixie.tju@gmail.com>
References: <20261202010130.442099-1-maoyixie.tju@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_010147_496785_401753BF 
X-CRM114-Status: GOOD (  13.81  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7915_queue_rx_skb() walks the TXS entries up to skb->len. A frame of
several DMA buffers is not linear, so skb->data only covers
skb_headlen(skb) bytes, and the loop reads past the head buffer of the
skb.

Bound the walk by skb_headlen(skb). For a linear skb both lengths are
equal.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 3de4cb175656 ("mt76: mt7915: add support for tx status reporting")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/net/wireless/mediatek/mt76/mt7915/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
index 334af60f543e..2265f9adb336 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
@@ -1060,7 +1060,7 @@ void mt7915_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 {
 	struct mt7915_dev *dev = container_of(mdev, struct mt7915_dev, mt76);
 	__le32 *rxd = (__le32 *)skb->data;
-	__le32 *end = (__le32 *)&skb->data[skb->len];
+	__le32 *end = (__le32 *)&skb->data[skb_headlen(skb)];
 	enum rx_pkt_type type;
 
 	type = le32_get_bits(rxd[0], MT_RXD0_PKT_TYPE);
-- 
2.34.1


