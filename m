Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57619606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TPmJ6t2T;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFSdvb07
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=; b=TPmJ6t2TbYFd2w
	S+ovJr3i/HEUPMjS+bifi++yonsrUa/vlFveXIHvGkx6YMT2Qy02iS+cv9vU2grflBFBXUoeq2sS4
	YZ2xjuiGD5KzbcIPvOp5ZbFqRQkAc3/9xqnLPVc+QPp1haCqlbG5gTCSZaMCTpR0dHek5/khBzqaX
	nMZ1BYszbotHlSOvFY7RTNh6crFwP/vE3ZZg3Pc7/faReGNoNr3JTdjC3/2yf2qoRdZLTAslKgBBg
	H8mK7hD8q1seN76hfsmGa1msuQBPxQ2vih6qd6aFRhJtJ4cSgaPBcJt6V2lLiv3Eoj4i7xyKYUQYv
	35Bh8xqM0do7S3BC1yIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJm-0000000D6x2-0NYH;
	Wed, 09 Dec 2026 19:27:10 +0000
Received: from mail-wr1-f50.google.com ([209.85.221.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJb-0000000D6lw-44Zj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:27:04 +0000
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1134150f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844417; x=1797449217; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=gFSdvb07aV0yyCqBWzwHppl55KydBRUvirupCQC7iFJnjMPLm7/1DnXq2mw1FsqT6z
         4g/qho2JB+lJ7Oi8IN+vThek1acFFQlzHsWHb2yCYkllCspDKBSnago0W54Jnhnntezu
         /stW0onxMuEvl22SpRA7mhz8XCt/7WLuauqqKMkhr59p1VyFLlA78cbe0XuUwyk2H+Yt
         5HSvwCjyzVr/M4sdtvmrhMO408LjjNFJh51MJJqgQq1RXhhAfI8Mp1On7F45GQdbtH6r
         Y+35vC58DF62t+rJQZgBhmmJuBbmyz3F4ok56V8BLZUpY5mpdE2QvJx6/yVMMmxAZP86
         T3wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844417; x=1797449217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=p1CGVTn7OOQYJov4BHFeL1s0X7vTceiY+V28Caw1OGvc2cfCe22NzPxbS830NetdHw
         EC0xumUN2Vb8TbMmni65mnsxJzxasTrvQ+J9tt4Fl51Jp2fhfsFIueguWt/RPieSl6aR
         0sSrdG+2Zf8yhLwy0en6fL7I8Em0UPG0zoREV7UZhPY8NE6bZqtHxLxkedOvDeWUE7xT
         tbbjK9zqsNJzJdMBgHgAdVVw539lzDuoPTJGYJBf0da8c9bi57inU8yr5Ny1Oup873N8
         45VqaI4n3unaAyED6CdEkS9gPjHje/4Z66Wv/ccB3bwl6etf1Z6S875dBtz4f6eEM8pG
         carw==
X-Forwarded-Encrypted: i=1; AL+hErEtNW0rRI/WZc8baZcImAwco/ZeMyD3qdOVM5ICVJ98Y0M1E3U91dxHUxZFweGsa63cn0aU0lIKIy2vlAgI/m+M@lists.infradead.org
X-Gm-Message-State: AB4q+uHFikDd+hmpgCcpSdM6SZwF+CQHJYFC4s/fyOHKd05gvILPehCV
	znh94tZMeMf+RxgmT+bLuXJZYlrAMWlxSYc5xKoyVNmh6vXBVy2tR0PH
X-Gm-Gg: AZFdTZd+R6stmoeXdimTIaQRMq7FKx5Y+sWGd1dNSocUpMwsCqdRJBSpwuXMO2Olymf
	154CvvRHImOJZuGAXud7Okpsh+se9B+sKwJBFTbfGFa6RdleCeJbtXy35tMBoEWpJ7z9WW7cPGG
	z3iMhri/Nn+QUlwbRDEE5Ax76J6qJhEhHZHzNbwsQ2BG9lyQr5tMXRa4lTgiu58DMAlIQHA3/UH
	eIHblXvI26poiBS9Iev/cK3a3Pi8xekVy7lFQ2HMr7L9qlnDnFq3/KkksVokUzUI3mQkeP69d+M
	zw6zayNV5afFkdv/VqIeZE3xzoTpkPHIoyvTdKoC2q06KoRr265seWM/AI2WQ4yF9lciRTswo52
	6VLDhccHsZS5GeCPabbKBKjA5x9c1wdprdnJJMpeOWpALUmxgE7+bWB1vRBCkXsyeuE5ClRSw98
	eqjpQEE/bYiCO9p0ih4qXCbSE0njcowlUMax2Zncnl+65X1NgqLtpHmv66MzXHFoTIenwzeSCPk
	WqtIVmKpiavxAUiMzu6JObRCG4w3R4gQuXT9+fzPTjfSUPg/g2sTxHy6TyakOFxUyFWEtn/VGwh
	OK7UYNWWv8lVqG8va63xDW0sdTxqH15iQutzvHwudNWYa6qFH7mX5Ys25vlL1ZziMc5eV5Hh5WS
	9tYbuP08uHyFx7leaKXOVAZSXMz31e1LlxBI=
X-Received: by 2002:a05:6000:3101:b0:48d:fd4d:7fbf with SMTP id ffacd0b85a97d-4e03fc97ad4mr7661883f8f.4.1796844417469;
        Wed, 09 Dec 2026 11:26:57 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:57 -0800 (PST)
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
Subject: [PATCH net-next v25 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Wed,  9 Dec 2026 20:26:25 +0100
Message-ID: <20261209192644.816952-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112700_051816_9F5532B6 
X-CRM114-Status: GOOD (  21.13  )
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
synchronize RCU to wait for any in-flight phylink_pcs_change() calls,
even if phylink_major_config() already cleared the association.

Conditional RCU synchronize logic is used to handle case where a PCS is
not used by tracking the RCU state for the phylink instance.

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 32 +++++++++++++++++++++++++++++---
 include/linux/phylink.h   |  2 +-
 2 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 030330a5c373..479ae87d2daa 100644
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
@@ -45,7 +46,10 @@ struct phylink {
 	struct net_device *netdev;
 	const struct phylink_mac_ops *mac_ops;
 	struct phylink_config *config;
+
 	struct phylink_pcs *pcs;
+	unsigned long pcs_rcu_state;
+
 	struct device *dev;
 	unsigned int old_link_state:1;
 
@@ -1240,6 +1244,13 @@ static void phylink_pcs_neg_mode(struct phylink *pl, struct phylink_pcs *pcs,
 	pl->act_link_an_mode = mode;
 }
 
+static void phylink_pcs_clear_phylink(struct phylink *pl,
+				      struct phylink_pcs *pcs)
+{
+	rcu_assign_pointer(pcs->phylink, NULL);
+	pl->pcs_rcu_state = start_poll_synchronize_rcu();
+}
+
 static void phylink_major_config(struct phylink *pl, bool restart,
 				  const struct phylink_link_state *state)
 {
@@ -1295,10 +1306,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		phylink_pcs_disable(pl->pcs);
 
 		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+			phylink_pcs_clear_phylink(pl, pl->pcs);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2070,6 +2081,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 	if (!pl)
 		return ERR_PTR(-ENOMEM);
 
+	pl->pcs_rcu_state = get_completed_synchronize_rcu();
 	mutex_init(&pl->phydev_mutex);
 	mutex_init(&pl->state_mutex);
 	INIT_WORK(&pl->resolve, phylink_resolve);
@@ -2157,6 +2169,15 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
+	if (pl->pcs)
+		phylink_pcs_clear_phylink(pl, pl->pcs);
+
+	/*
+	 * UWait for readers that may have obtained this phylink throug
+	 *  a PCS while phylink_major_config() was clearing the association.
+	 */
+	cond_synchronize_rcu(pl->pcs_rcu_state);
+
 	cancel_work_sync(&pl->resolve);
 	kfree(pl);
 }
@@ -2621,10 +2642,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
  */
 void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 {
-	struct phylink *pl = pcs->phylink;
+	struct phylink *pl;
+
+	rcu_read_lock();
 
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


