Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1C0606A686
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 15:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UivczIUh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLSF941F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jLZxfWzy+mU+KM986fcKgzHtUsFQWFPVu0TH0mMT0PA=; b=UivczIUh2FmdCOTiJeLnlOz7ea
	S39cJQJUn+OPNs3aAFcJlPs9Mf++sIMKds6XrM6KyNIhs6sdbPuvK63EzYK7DE693645SHK1BmrM1
	xU28HWygwpcpBSvHjELZn+mQT47TngpGFLM1XJLSiElZIvZ3rGVjSjJ9JcTmObKQqsrCSCwgaIHPM
	AWLs2N4rQg2noHxpRYGI81SltToPFQs4NJ3CiJLvO7crEHBtHLawqHAaiwf8h9DaQ437C9SkROKSO
	ugCJW3oMcmH1rIzO9pP4iTVjBDmek/E48hhBjtMW2hr9nn2VkM9vfWNUI23WHNVqmUvpTfDGYkmBX
	u6i5W0mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivhA-00000005yYG-2OLl;
	Wed, 30 Dec 2026 15:34:32 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivh7-00000005yXM-3ryH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 15:34:31 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38d387cb0a3so3358363eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 07:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644869; x=1799249669; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jLZxfWzy+mU+KM986fcKgzHtUsFQWFPVu0TH0mMT0PA=;
        b=yLSF941FBNETNqFYw0XdL4V7JfD238uIJ8J+srME+Ybprk9JqXHEOLVpCTfzyNzEg8
         B8Ik0h8MFge5zN5NryWlp5c2wjOBVLYkJBJaYGdQ3e/DXXsHXyRHojwuxyLgMDpb281v
         ETAs5zPE6Hfm9ifnAr2vgYGOqeUtjT5jAOPACOB5dHRUh1oQeBRaa5StB3ZgVYdg7EOb
         RBP+6q3n9mR6hfzTXkjk3T9QN0/6VjREvomkHykBXjT4LizlTnCTjRf7cWw8PkXCqTiH
         xwYGPVFs1tUKrbM+o92lUkdRUfy3SoXF1MmQPU36x3bRllG0IpXaftbYOuYEcr8cl+Fm
         eglg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644869; x=1799249669;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jLZxfWzy+mU+KM986fcKgzHtUsFQWFPVu0TH0mMT0PA=;
        b=AtvBwpOdd1H9mQ76DkqR22KXn03qp5Yx1cXpmozHAh/VO0Fd058fI4NGxxxImWWVAr
         LlNJm+E7Fq15isoMa0Tn4xEVuU2ST4/kVkTCcq5t6JHyBqp+WNGt4UlZpEdGCwQJiAyM
         FZcKoLGm8FrtXDa1HPEJMaXtgiTb2hNKJIDxcqscKY1zvHoF10pQ8rrnt9QMbhM+l5PI
         JcU0QJFUiCNgMwZbXtA8j4RXsOPOZ++6tUD8Tjh9SByTSomwKnLzggLJvBxSauKdzQek
         WOG9iqs9K7i2u9Ki29HAe4Em0BaIgclFQ3QULijQYr9Twg8mzTb/uX8PqBiHgWzf73yH
         WQuA==
X-Forwarded-Encrypted: i=1; AL+hErHll4O10T707fw5qIXZl6k1PJRHawZqi9aISQ3oPc5TZ0ZFWT4EBJbQiNYqPysyUxzmGLuudhpnSsA8lI+nbCMz@lists.infradead.org
X-Gm-Message-State: AB4q+uFNM5cbHNqfLsbhNba+gsdTP0vJrKzXe0BsPMyyPRLID5d6qL4c
	QZYxAT3uHjJ0uBx0Ud+qO58VyJ9jxpr4Ss88s7Hn4k618gPUcBWxjRbs
X-Gm-Gg: AZFdTZc7PKyXY1gGOVpwKBN+o7ZrTgU0tZ0AGqpx8vqva/VoMgfHKwOmIF8Mx2B28Ie
	KYcWY83vsov8K0fCW57r3bUZs0QV4VwcSy0H8x+JjF5in88uXfLJAIcsaxeOFOmy9JlvZjkYufD
	Y+dawoe7VdCyNwGODFiGgBQ6wzBa7CKCCLraeu5uxPlkG/gZ0e4JtJSAnPOYNKJVHaU/iHciBG0
	cYFSmQmJLdOXsFSDmq0FxD/VV3RjCJPculBgTpaGLN6Pz2GchpMnmF1KQVQKATsuPWCsR/CMO96
	Zc14Ii46ixI/4H5ftbgfXQqThdB0npmZfAFMeyGrddVAB7z2ca1YJnBCyw4CGdy0pNdzkX81BuQ
	//lnZ+UdGMNFBvxsdl2SDjPHzM1YWZQdZfepPDeBfT8tZtGWsGCEjns2aR7u0Ps19kZftrJqdq+
	mfglgDPQ/HsLqTABf3KVdDMplRcTbzqOyl0V/bP6LMeyWQJdtMmmAOLpb3JgLUvavINWbhYj76y
	OnkPO+E61M3phM4u8QXm61lnCGHKpu1qSVbJ7dLDKVmq+DEvoEYIS0n5zevmgN57dXBSaSNoBIB
	VuZKy9oUHsMVf8ZcrRpFvnR4JPz+XxTFI24=
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr47079021eec.2.1798644868812;
        Wed, 30 Dec 2026 07:34:28 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm60205079eec.2.2026.12.30.07.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:34:28 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	=?UTF-8?q?Andreas=20F=C3=A4rber?= <afaerber@suse.de>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Cristian Ciocaltea <cristian.ciocaltea@gmail.com>,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-actions@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: ethernet: actions: fix remove drvdata and teardown order
Date: Wed, 30 Dec 2026 23:34:21 +0800
Message-ID: <20261230153421.1756984-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_073429_967192_F9476B21 
X-CRM114-Status: GOOD (  16.28  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

owl_emac_probe() stores struct net_device * via platform_set_drvdata(),
but owl_emac_remove() casts platform_get_drvdata() directly to
struct owl_emac_priv *. Since priv->netdev is at offset 0 of
struct owl_emac_priv, phy_disconnect(priv->netdev->phydev) dereferences
netdev->name as a pointer and netif_napi_del(&priv->napi) corrupts
struct net_device on every unbind.

In addition, owl_emac_probe() registers the interface with
devm_register_netdev() and requests an IRQF_SHARED interrupt before
enabling clocks and adding NAPI. As a result, owl_emac_remove() tears
down NAPI, disconnects the PHY, and runs cancel_work_sync() while the
netdev and IRQ are still live. devres then runs unregister_netdev()
after owl_emac_remove(), calling owl_emac_ndo_stop() on a deleted NAPI
and NULL netdev->phydev, while owl_emac_ndo_tx_timeout() or
owl_emac_poll() can re-queue mac_reset_task past cancel_work_sync().

Fix owl_emac_remove() to retrieve netdev and netdev_priv(netdev), use
explicit register_netdev()/unregister_netdev(), move devm_request_irq()
after netif_napi_add(), free the IRQ and disable mac_reset_task after
unregister_netdev() before disconnecting the PHY and deleting NAPI, and
serialize owl_emac_reset_task() under rtnl_lock() with a netif_running()
check.

Fixes: de6e0b198239 ("net: ethernet: actions: Add Actions Semi Owl Ethernet MAC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Based on netdev/net.git main (a522a9955927). Compile-tested on x86_64
  gcc 15.2.0 (CONFIG_COMPILE_TEST=y, CONFIG_OWL_EMAC=y, make W=1,
  0 warnings). Reproduced pre-fix general protection fault / KASAN
  crash in owl_emac_remove() and verified 10/10 clean iterations
  post-fix in QEMU with a DT-overlay harness; not tested on physical
  hardware.

 drivers/net/ethernet/actions/owl-emac.c | 46 ++++++++++++++++---------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/actions/owl-emac.c b/drivers/net/ethernet/actions/owl-emac.c
index b8f3040..c464acf 100644
--- a/drivers/net/ethernet/actions/owl-emac.c
+++ b/drivers/net/ethernet/actions/owl-emac.c
@@ -15,6 +15,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/reset.h>
+#include <linux/rtnetlink.h>
 
 #include "owl-emac.h"
 
@@ -1200,9 +1201,13 @@ static void owl_emac_reset_task(struct work_struct *work)
 
 	priv = container_of(work, struct owl_emac_priv, mac_reset_task);
 
-	netdev_dbg(priv->netdev, "resetting MAC\n");
-	owl_emac_disable(priv->netdev, false);
-	owl_emac_enable(priv->netdev, false);
+	rtnl_lock();
+	if (netif_running(priv->netdev)) {
+		netdev_dbg(priv->netdev, "resetting MAC\n");
+		owl_emac_disable(priv->netdev, false);
+		owl_emac_enable(priv->netdev, false);
+	}
+	rtnl_unlock();
 }
 
 static struct net_device_stats *
@@ -1508,13 +1513,6 @@ static int owl_emac_probe(struct platform_device *pdev)
 	if (netdev->irq < 0)
 		return netdev->irq;
 
-	ret = devm_request_irq(dev, netdev->irq, owl_emac_handle_irq,
-			       IRQF_SHARED, netdev->name, netdev);
-	if (ret) {
-		dev_err(dev, "failed to request irq: %d\n", netdev->irq);
-		return ret;
-	}
-
 	for (i = 0; i < OWL_EMAC_NCLKS; i++)
 		priv->clks[i].id = owl_emac_clk_names[i];
 
@@ -1566,23 +1564,37 @@ static int owl_emac_probe(struct platform_device *pdev)
 	netdev->ethtool_ops = &owl_emac_ethtool_ops;
 	netif_napi_add(netdev, &priv->napi, owl_emac_poll);
 
-	ret = devm_register_netdev(dev, netdev);
+	ret = devm_request_irq(dev, netdev->irq, owl_emac_handle_irq,
+			       IRQF_SHARED, netdev->name, netdev);
 	if (ret) {
-		netif_napi_del(&priv->napi);
-		phy_disconnect(netdev->phydev);
-		return ret;
+		dev_err(dev, "failed to request irq: %d\n", netdev->irq);
+		goto err_napi_del;
 	}
 
+	ret = register_netdev(netdev);
+	if (ret)
+		goto err_free_irq;
+
 	return 0;
+
+err_free_irq:
+	devm_free_irq(dev, netdev->irq, netdev);
+err_napi_del:
+	netif_napi_del(&priv->napi);
+	phy_disconnect(netdev->phydev);
+	return ret;
 }
 
 static void owl_emac_remove(struct platform_device *pdev)
 {
-	struct owl_emac_priv *priv = platform_get_drvdata(pdev);
+	struct net_device *netdev = platform_get_drvdata(pdev);
+	struct owl_emac_priv *priv = netdev_priv(netdev);
 
+	unregister_netdev(netdev);
+	devm_free_irq(&pdev->dev, netdev->irq, netdev);
+	disable_work_sync(&priv->mac_reset_task);
+	phy_disconnect(netdev->phydev);
 	netif_napi_del(&priv->napi);
-	phy_disconnect(priv->netdev->phydev);
-	cancel_work_sync(&priv->mac_reset_task);
 }
 
 static const struct of_device_id owl_emac_of_match[] = {
base-commit: a522a9955927556602df5ed2d8be68cd72531f16
-- 
2.53.0


