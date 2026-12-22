Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EAB606A688
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yAeFELZg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/giimlr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uwmZZAYHf8XStuo3pZ6uTxYyRI8OnyvRnXSTS9dXbGM=; b=yAeFELZgw/74yS
	pS3w+d9ZdrbmS7cBRH1vgzJfmezS0XNAFlFYIJ24XMz+0fg447nwAoF7i/kEw0XMOaTprMpiAshPY
	b8f797VW7vmC/V27OdalahMJqcQvdisyWgVUBPb7tsjV4aVmQTz6eBMmH2JmbW5rtzIHf/apCvW4O
	g7Q0aXOjHalGRRohEIz8IdMZyZ+ffoQBWTqgJm6WLoXlZ91aMYiWu+4Q3KzTjcSXHidBnb2QET0sv
	iGJ6VbuhuP4KoUKKmR/O+MeB//TkUNivjB93cmfQCZdcs8yncASMbRWuXyAPMrhAWyz1jtvn1AwKb
	39VHmaJDBr2HFjv6uVfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2ZL-0000000B1fM-08gZ;
	Tue, 22 Dec 2026 16:18:31 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2ZB-0000000B1Yj-0pKs
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:18:22 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso456018f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 08:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956299; x=1798561099; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwmZZAYHf8XStuo3pZ6uTxYyRI8OnyvRnXSTS9dXbGM=;
        b=q/giimlrVwrg48asDJCpIUvkKNnw3I00ZU9RAQx956QzmFe66ApYiCC1GkLLWz5MgU
         QlIC+CnEBq777N2WLQzHKB8AnEsisigsZCukSCvIB2oeiECaFzsirj0U04lFzyTKL22N
         EE8d/jjg2nRvbJmwDW6rPcPyUFAg9H8+7d/2n4EOJJMaOgWhhHJZw+Um2rsxMaaA35hP
         hZ4AaQRkI/wI325C/3Q4Ro/KRve901dgRDNL2X6zO2SP/XwUVGBp2W5CxBjztOUiMnq4
         Q1X6JoKw9BU0EoeDEARgR6uYJRPQHbCk9yuy1DISlS6klqTiLcSZBra/QYJA5UNSPYim
         Kdwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956299; x=1798561099;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uwmZZAYHf8XStuo3pZ6uTxYyRI8OnyvRnXSTS9dXbGM=;
        b=cTSVMmSDzZNg0trUUNk/sGPNeDIv2Efb5gSYlFYI7Hjwjb6/sXhYy7UAEZ4dNsOxIP
         CRLRRq9dHigUdB1AO3wujlyWSMCko9ord2N15HOgFwDjF77Q1Ajwoy/lNYTM2lkoH/ps
         27ECjDNPNQIU76XC5AswKKMfbobEfkHAmUhgW8f/plo2b7p1zFc4CB7SnIE5uTfpmRep
         /zMFNsDsmHgq7lDhKSGOCyq2peuN4BuPKEySnLmYjr9qHj/y63lXRi66RteqntM9e6sw
         3Xu0N6+xJk+ez5j1rjCLCIVRePRIDcS1Mag+Kb23304MeCTV93l4COShQyeIly9LuS38
         Ubtw==
X-Forwarded-Encrypted: i=1; AL+hErEeUpU1zTGOp8/0ydKQr4rv6JrCLuAoxGdPaWcPnz4ermhq9FJ560Ezym8iVDn+7Kpf8p1trSC7yrd0z/U6sG+e@lists.infradead.org
X-Gm-Message-State: AB4q+uEkvPmDikCspGo0vtsK5Nb5SXuIKP+sQgkrVHbKTxtPEPBb/bCV
	LY+8HAijoC9QXChqRcT3Ypu8ex32n8RYSoN9HNa8yULztr+sfhqc2i2Y
X-Gm-Gg: AZFdTZfToXKj8pHqMp4F4G2jDH01uoD2BEPfvfUlis4vhyMk4ebSBcG1lR5jJbK4Y3h
	PyupvrElbxmL1ZqK/S4jHLDLETAVc3tv1/BSiVVaTKXs3YzmCtRHRfk/jAWjnzqq9SnBoSzSyb7
	NMzTGOjH0KctKoc6KpTH1t8CPWromPUVNo55v9z4+gofOEbVfLF4FlHQz8P8qjXwh7EUgUw4pcF
	+GQURuWPshurGuGln6OqNg+TTz8o0peJnObmVwiZ5QdmPkuPXn/ZoR033BC5E9RV00+XuOdkEVC
	jNruNediCNaJzkDfgImfEWD7tqpoUxs/S4eJcjVY8W0XvSThtiufv1k1DFBhEbHrCQPkiMMcykk
	A5MK8UxoeHS71bqvrMV7kXoIlyt+LTEb3+UyZrbqWdn0QDq86oozv1SLoJxIg32cdD6qfN0vnmX
	U/3miZ5Q9CAahObpHW6ErY7RhyyzgdwdYOU+PeNDKeZpmm6kYRPUMwF51YADHRediFupjBRkfJ2
	y/kOoMWCcBdRmPC24Ba9Bxh+Q7uaFu390trGi25COvJ5B4ORJaUuczu9lg3HY8C5FaZ8owSomfm
	8no0dsu8eovkfDpJkL5Vw4O3YLJ2BoUSbUZbLVKYjdmXJNipQmONGZ27da5bP06dTP1Y47xHAWd
	KfNGwyAD2U36EqCsEKC7QvOPv
X-Received: by 2002:a05:6000:2c0b:b0:4ea:3377:7c98 with SMTP id ffacd0b85a97d-4effbcc8808mr5245245f8f.31.1797956299345;
        Tue, 22 Dec 2026 08:18:19 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.18.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:18:19 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:17:57 +0100
Subject: [PATCH net-next v27 01/15] net: phylink: make PCS phylink instance
 access RCU protected
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phylink-generic-pcs-v27-1-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5548; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=8K0gDbPeNhbY/zxY5eorge6m98LDYFWaIvanuJka6UU=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqK/RU9UdYr4OZb8h11x1/wye6lqXkP2/VnEN
 xCWchEFGBmJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqivwAKCRCsAB0Jrb/q
 1+W6B/0V4ni3R15Pj1yavyHubzqI9rnBHbTzuX5a2vzxXltduhGBYJuNCZcp1qs7xk442di9fQS
 Mgq+wseaA6JKPxKAgCXCWDILXtAKO9SNq2Meds6lqC3rtxfsEcKSTm3HE4fhJwvbo24PO0uVzvb
 A52XvL+2pFnlneakIBAJNRrP8cHa302wSc6KEGz5atmi0xGMq3OPfaS85ImVvfgfYwBILjeIvfK
 221q5wDz40+NGIY4bBzG8ojfAK2AuxvMT8GObspdGdLnNsN9G4hcHlnFy6/BZ7XsTaT6BRiHjLZ
 WZIy/MUWgys+1y3u2q62sdtW24tCLJA52Itb+WWXAqDa4Tk/
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081821_282327_D733B182 
X-CRM114-Status: GOOD (  23.90  )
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

Disable resolve work in phylink_destroy() to prevent the PCS association
from being restored during destruction. Clear the association and
synchronize RCU to wait for any in-flight phylink_pcs_change() calls.

To avoid introducing an RCU grace period wait for each port during
multi-port device teardown, also clear the association in phylink_stop()
and restore it in phylink_start(). This allows grace periods occurring
during netdev unregistration to satisfy the synchronization required by
phylink_destroy().

As a result, PCS link change notifications received while phylink is
stopped are ignored. This is safe as the link has already been brought
down and link resolution is triggered again in phylink_start().

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 47 ++++++++++++++++++++++++++++++++++++++++++-----
 include/linux/phylink.h   |  2 +-
 2 files changed, 43 insertions(+), 6 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 23a7479e37cc..cd23743c71b3 100644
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
 
@@ -1240,6 +1244,20 @@ static void phylink_pcs_neg_mode(struct phylink *pl, struct phylink_pcs *pcs,
 	pl->act_link_an_mode = mode;
 }
 
+static void phylink_pcs_clear_phylink(struct phylink *pl,
+				      struct phylink_pcs *pcs)
+{
+	if (!pcs)
+		return;
+
+	/* Ignore just detached PCS */
+	if (!rcu_access_pointer(pcs->phylink))
+		return;
+
+	rcu_assign_pointer(pcs->phylink, NULL);
+	pl->pcs_rcu_state = start_poll_synchronize_rcu();
+}
+
 static void phylink_major_config(struct phylink *pl, bool restart,
 				  const struct phylink_link_state *state)
 {
@@ -1294,11 +1312,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 	if (pcs_changed) {
 		phylink_pcs_disable(pl->pcs);
 
-		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+		phylink_pcs_clear_phylink(pl, pl->pcs);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2072,6 +2089,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 	if (!pl)
 		return ERR_PTR(-ENOMEM);
 
+	pl->pcs_rcu_state = get_completed_synchronize_rcu();
 	mutex_init(&pl->phydev_mutex);
 	mutex_init(&pl->state_mutex);
 	INIT_WORK(&pl->resolve, phylink_resolve);
@@ -2159,7 +2177,16 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
-	cancel_work_sync(&pl->resolve);
+	disable_work_sync(&pl->resolve);
+
+	phylink_pcs_clear_phylink(pl, pl->pcs);
+
+	/*
+	 * Wait for readers that may have obtained this phylink through
+	 * a PCS while phylink_major_config() was clearing the association.
+	 */
+	cond_synchronize_rcu(pl->pcs_rcu_state);
+
 	kfree(pl);
 }
 EXPORT_SYMBOL_GPL(phylink_destroy);
@@ -2623,10 +2650,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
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
 
@@ -2663,6 +2695,9 @@ void phylink_start(struct phylink *pl)
 
 	pl->pcs_state = PCS_STATE_STARTING;
 
+	if (pl->pcs)
+		rcu_assign_pointer(pl->pcs->phylink, pl);
+
 	/* Apply the link configuration to the MAC when starting. This allows
 	 * a fixed-link to start with the correct parameters, and also
 	 * ensures that we set the appropriate advertisement for Serdes links.
@@ -2742,6 +2777,8 @@ void phylink_stop(struct phylink *pl)
 	pl->pcs_state = PCS_STATE_DOWN;
 
 	phylink_pcs_disable(pl->pcs);
+
+	phylink_pcs_clear_phylink(pl, pl->pcs);
 }
 EXPORT_SYMBOL_GPL(phylink_stop);
 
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


