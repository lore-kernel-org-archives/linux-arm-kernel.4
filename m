Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF708606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wOC+dj2j;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YUjs2/Cp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=; b=wOC+dj2jbSeYs+
	q/NNRUms6KNUFKsnrzo5hXHBOIzWgsrmiz+CCdQflRqgAvYj0xZzcQjJD9d3ivXF2iIbEZjtlfpWl
	hM0pBrpiJaJBatPUwv6xPoN9dgybi4RpxPa7H/QMd5p06Mj32WjxBkMctOwUaqe8QMqfYqPlAe39n
	FFb6cbvPlzMIjuS7F6wG4enQHB/06aQBdX3iQ+2ROAT2bJfGfyx5jQoMxKnhSixR9Gulb9MzX8Rkr
	22qWVaHIPVCOFxw1iqMY/Vd7D7ebf0/p6l7Icx9k0CVD3xnBbPVercAnt+O4e6Ghm49iHdYP13hD0
	hdpZLOg3byf7cytdfrrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavZe-000000097Hr-1u68;
	Tue, 08 Dec 2026 13:49:42 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavZX-000000097DA-37LS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:49:39 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so6335625e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 05:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737774; x=1797342574; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
        b=YUjs2/Cp6vwf+OnYr37PS7rKn3vJR3rs3vf34c2tllOQbTGYDdpx1+IdkKv1TQbJXt
         ZU2alB2mydo/uUeBla0W+Y2/jPkuuqgMCHQRCsC5IEV52HC8XXLKof6sbfZMyT16Qjih
         UYK97j4M0A7W95lgmR3mx7Vb6gsk06seK8fQpKn8csixs5+qIMRrdrrlz4Mbys76Z8aC
         VdJA2Mq6GbhauPdz20mkw82cXI2GmZ+RFGzywwrzfY6mmFJ/hHn5Aa2TNFiqyQPpDIwc
         yVymbB8kvyp+hbCIw/aCuL0znP9xxZsho0j3i2BfqJTufKpwiBFtxB00FIKmdenVIfWM
         f2cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737774; x=1797342574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
        b=SpBXfGfAy4K8LQ+92kPTULFmz88peKxqX18L62XMhE20HrARkOhjRWp6nUGL257Hug
         +/l+x7+/bKZBsFRcMLpCnjjn6jt44YuzMqRACUB7L3WOb/UZG7WMTNMPoLdB61TVpkGQ
         hbQfWbr5BfXToq9pYeaL8L+I6RljBTbpmON0b/Xv+o1HCBK2jYSWHlU0jS9w3lfxl0Lh
         9f1EdW4Dt86pEFHznKdCumlN34CtQa6v/6Jjs/ub+yACBfYaf5NKK2FIU0jUChsfQo5+
         XrXepeEbH1vqOi/FmXhuZRqk2NChzLYjdD9cS0zB8QZKlLPCLxmW1yCnU/Uyjq5saKRA
         kXOQ==
X-Forwarded-Encrypted: i=1; AL+hErEhJv2gWmNxUMK3IS9om8ItiYibdyv0vxAsGrJziSfcRmb3extNoRIQd7m19UwmtK5iKiCWK5W07aNT1wPiKFWR@lists.infradead.org
X-Gm-Message-State: APuU4Z9Cfis/bJG5DZu+oBs3jM5qDopGeD2tbITjO7WM1Px5OmaKswlw
	oxxXPYCtsCMclYs85BSbHjh+Hx5SN1/aIMujgeHgdNSELfVdgZZYfC4x
X-Gm-Gg: AZFdTZd3A7Zwiiiaw7ZGna/X2w9y2lyWj2XdCK3Ci9fY3hk3iXqfi+nSORWkTpt2Pcv
	fIM48EpM5GWVMWd/DyzxqVFqYjNOGqQOTxaQNb1wfXfYka2eGhDXFqqxVi59cCWr5D1c7wB2lEf
	6q4y9QzfgrOp7ho/zJEAqMW/Isv36BwjnU+2b1YtTK6TIU2Mk6RoZu1FBhK15RE6RKCRrYqSIBd
	t04tXL524KghFN8tO5iJOQl7dPpXhHF171F11jB1sOhQPzlEIx9vVwRzos5U3sCJQ1Bxzllk0If
	LZBNI9whM9HkOCPM9INyx6awBTpjMIxnCaDntMS9xrXGnyT566fcA7RBH2q27KGwcDY+ipovuEq
	/PGKikHEct6TLUf9UPn/aiN1J6HqILWXI4SXEVg/2/vA18tDN3e0nub4iLnEqKBk0XfR9AmDUnE
	M3TSJnFLfT0/eKIPDQgouOtBlJQRjPFiUocwzroVkJEo+kgNB5ddA+ozwYis52+T03JDJ1p3y+o
	jcy0EHmEiWVm6TZ1VbR6mMKgFcA4dyroii2MY4UCMJRiipUa0blS0Yh0Y3XtEdIsFzMrmCLLSMP
	WfVp3jMaTfZf5GnapvB98gkmOaGY4ehA1Sfj7kBn9pPe9euIL8uV0yjYZrVSWq+5Ua7tdGMoZPi
	j0FodVKnz2b8N1b1mNw==
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bbeb876ff4mr263516715e9.7.1796737774018;
        Tue, 08 Dec 2026 05:49:34 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:33 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH net-next v24 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Tue,  8 Dec 2026 14:48:55 +0100
Message-ID: <20261208134922.236684-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_054935_809231_F0E8BFE8 
X-CRM114-Status: GOOD (  18.30  )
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

In the context of phylink_pcs_change(), phylink instance is dereferenced
from the pcs pointer present in the phylink_pcs struct.

There is currently a fragility where this pcs pointer is never set NULL in
phylink_destroy() and would reference invalid memory after phylink instance
is freed.

In this scenario, if a PCS driver calls phylink_pcs_change(), invalid
memory can be dereferenced and phylink_link_changed() is called on freed
memory.

To address this, make the phylink pointer saved in phylink_pcs struct RCU
protected and access it under an RCU read lock. Use rcu_assign_pointer()
to update the pointer in phylink_major_config().

Also correctly reset the phylink instance pointer on phylink_destroy() and
unconditionally synchronize RCU to wait for any in-flight
phylink_pcs_change() calls, even if phylink_major_config() already cleared
the association.

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 22 +++++++++++++++++++---
 include/linux/phylink.h   |  2 +-
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 030330a5c373..b2cef28367b1 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -17,6 +17,7 @@
 #include <linux/phy_link_topology.h>
 #include <linux/phy_port.h>
 #include <linux/phylink.h>
+#include <linux/rcupdate.h>
 #include <linux/rtnetlink.h>
 #include <linux/spinlock.h>
 #include <linux/timer.h>
@@ -1295,10 +1296,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		phylink_pcs_disable(pl->pcs);
 
 		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+			rcu_assign_pointer(pl->pcs->phylink, NULL);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2157,6 +2158,16 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
+	if (pl->pcs)
+		rcu_assign_pointer(pl->pcs->phylink, NULL);
+
+	/*
+	 * Unconditionally wait for readers that may have obtained this
+	 * phylink through a PCS while phylink_major_config() was clearing
+	 * the association.
+	 */
+	synchronize_rcu();
+
 	cancel_work_sync(&pl->resolve);
 	kfree(pl);
 }
@@ -2621,10 +2632,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
  */
 void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 {
-	struct phylink *pl = pcs->phylink;
+	struct phylink *pl;
 
+	rcu_read_lock();
+
+	pl = rcu_dereference(pcs->phylink);
 	if (pl)
 		phylink_link_changed(pl, up, "pcs");
+
+	rcu_read_unlock();
 }
 EXPORT_SYMBOL_GPL(phylink_pcs_change);
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index a7b6294cc4a0..27515d0bc57e 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -494,7 +494,7 @@ struct phylink_pcs_ops;
 struct phylink_pcs {
 	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
 	const struct phylink_pcs_ops *ops;
-	struct phylink *phylink;
+	struct phylink __rcu *phylink;
 	bool poll;
 	bool rxc_always_on;
 };
-- 
2.55.0


