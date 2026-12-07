Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA0A60A2613
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B5+cqduN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmN6yE5A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=; b=B5+cqduNQJEqnk
	d+BEuBh+qMoqdS2xnWZHazePiF46Hf8f+wabxO955XNg7zpzkU+75t7+9CuhQV96UTxnKV4ImTEpk
	Kp4xGrBjq1c67eGr61hdqkIwXvJBdHEMCfjznpzGwt1U/2UGrBetVqJ/mU5YDhKJhoaCj5K2ntmXN
	e9ZO+yegvxlWnNhis2YL6BWpqpSmOSgATdndB1AGl9cGI3XCwD93pV1Je/aT+gq/5r0B7VM0REpG/
	MxQj49pseq/jvz4We+y1Dsn6LbVGrflxnht/rHs5OEWt9woNf3YSmiMORtIOsxdSRAeq45cgdQ3RQ
	BSXq+n+kTfzqHkFtkFXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNeG-00000004KsJ-3GlI;
	Mon, 07 Dec 2026 01:36:12 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNeC-00000004Kn2-3vxj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:36:11 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so28457655e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 17:36:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607366; x=1797212166; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
        b=JmN6yE5AKZaEej55ubtCcVYobc2OqctL6tPmnEnHUSTikngFcgSr/uKTDB173KuOtp
         Vk63wgmou6U1U7xoX7Y20jDFT6ysAoJO6WDLhLAvHiZ43mOhso1zjPmRPeN8MaCqsKWl
         tLFr8wSIrhQJc9PLHJxjpA3P9MI9zfq3fIa+XP/wuVHZOh0vEYSNrIuQ7rhRZ4CKCAxn
         RlZhZlZCuvSKYGPQ79f02h83QtFAGhHZt67fQ+uhRnai5m89EL+KKSGtJyvLpgzipfLp
         W+4l+tfr4YPRH3qPromV62+SGhiLg7AditRh7/uEil0AV7c7iJwIx60k7pQa46vQJggr
         ui5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607366; x=1797212166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
        b=R7vsjcZOPiQgLVgXnyPZquHXMbKtDyLrwofA3awc0xJSE15Zq/6oe7MFF4r/EqX8pp
         SpE7JIlzD5MWWfK84kXXbHvbpbqxbvFKLFgJSg54UZA/XWQceqLdbgJy5gAhrC82uwNV
         xXLUWmAJOAsLEoAt3FdhPtYszebxB/ZjfmnVo/7/Oe5D4P0+OTuk+FA4adqwlbRVtmDl
         ibs/l85FpgYuZRXaO2t4X/Ry7TJwXbL1ZF6al1xDkygPYEAppazUsHhUCuFlGhB5ht/4
         uW2WmhIdN9sKWspC2oRvCIBsFAoVj/5gzlIh85zOiBDvHHtHUoxrFYzwaBJRP5zjW7g3
         Sa+Q==
X-Forwarded-Encrypted: i=1; AL+hErEVRlqlMSZ97WveUBAHcS7yXz/0sLO9QX3di4snRmSwwNIdOIIJRsySL9gXmXjEZX/8chrvLoZS5iEDbzUg1Ji2@lists.infradead.org
X-Gm-Message-State: APuU4Z+CCqAuXq1iBfd6cNZDP4SJGsYiinju5URvzy8ZKUNST9sqGBPO
	1hyhIH7a10Xb/eiA78zVi6/cHE20Q9z8nY2f9gkdcFDnSKgyxJfqF037
X-Gm-Gg: AZFdTZd6XXMX3u7IxN5Ds50+WxKEN8OGXc8P/J3kmjYnFH1PHWUOsIjFcoHzPYnkQBq
	3N0Vcmjz7TdB81WrKTltAwC9D+omzmcuzPfWjy40/IkA5II5LnKNT7bt1TeOZvZr2PkoaCr7VWg
	lmmf3/uYxjJmcZv4Nz4rfto96O8QU50HgzWNzNYlieay06sP8Fr3tW795hTP7U6BDqFsp/TZy0H
	AON3KF1/S0MY0Leh2QxdXkXvbpVga5Acp4yMo1j12QNExteZhmrsPGhwVhZyGoN3C7KKhWUfZcO
	a+sXP90xgkNauMAN1m0uzNkIuSKQQA5AjlWF3hD9pKpqk5B81Xn/mwidwVmExOSGxIvrXaOy5A4
	C5M9B7r2UtQHVbpmVOnVCK8FzfMZACOCdlUjTY8yxV4PAslUj57oDt+yWkk6BH8gK0K/jO3EOOQ
	pJ8E+bd3h0u3XzE91+5IN+UpIecf8+9JbMV75kORWUQ3dZlCVwu93SCnoOGBhYQR5Yhj9VEKmj+
	e3cXe1CrmeLt0krmINL6bJH/2rnZR4l6CHXmGePZUm+YRIvMQRV3U4/w2Q8XVvDs+QLJJsF+BIQ
	uAmXxuxXtdoCKMuDipprin3CvuCoZBJL5kJrivDKZ6981c4RE95aycwjhtJ7LOKXeMwi+eweU7b
	jW0NgiZYB4s5aUmSV5A==
X-Received: by 2002:a05:600c:1da5:b0:4a6:4d6b:a840 with SMTP id 5b1f17b1804b1-4bbeb8c8ccdmr204398435e9.31.1796607366016;
        Sun, 06 Dec 2026 17:36:06 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm20367225f8f.19.2026.12.06.17.36.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:36:05 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v7 1/7] net: phy: mediatek: export __mtk_tr_write
Date: Mon,  7 Dec 2026 02:35:29 +0100
Message-ID: <20261207013537.329845-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207013537.329845-1-ansuelsmth@gmail.com>
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_173609_917709_FFEF8862 
X-CRM114-Status: GOOD (  11.38  )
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

Export __mtk_tr_write to directly write to debug register.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/phy/mediatek/mtk-phy-lib.c | 5 +++--
 drivers/net/phy/mediatek/mtk.h         | 2 ++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/mediatek/mtk-phy-lib.c b/drivers/net/phy/mediatek/mtk-phy-lib.c
index 4c4eca870bde..3e4fb899a85b 100644
--- a/drivers/net/phy/mediatek/mtk-phy-lib.c
+++ b/drivers/net/phy/mediatek/mtk-phy-lib.c
@@ -36,8 +36,8 @@ static void __mtk_tr_read(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		*tr_high, *tr_low);
 }
 
-static void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
-			   u8 data_addr, u32 tr_data)
+void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
+		    u8 data_addr, u32 tr_data)
 {
 	__phy_write(phydev, 0x11, tr_data & 0xffff);
 	__phy_write(phydev, 0x12, tr_data >> 16);
@@ -45,6 +45,7 @@ static void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		tr_data >> 16, tr_data & 0xffff);
 	__mtk_tr_access(phydev, false, ch_addr, node_addr, data_addr);
 }
+EXPORT_SYMBOL_GPL(__mtk_tr_write);
 
 void __mtk_tr_modify(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		     u8 data_addr, u32 mask, u32 set)
diff --git a/drivers/net/phy/mediatek/mtk.h b/drivers/net/phy/mediatek/mtk.h
index 79e09727b81b..3565e39b96a8 100644
--- a/drivers/net/phy/mediatek/mtk.h
+++ b/drivers/net/phy/mediatek/mtk.h
@@ -72,6 +72,8 @@ struct mtk_socphy_priv {
 	unsigned long		led_state;
 };
 
+void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
+		    u8 data_addr, u32 tr_data);
 void __mtk_tr_modify(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		     u8 data_addr, u32 mask, u32 set);
 void mtk_tr_modify(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
-- 
2.55.0


