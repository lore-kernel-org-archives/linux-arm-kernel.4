Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96882606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EUmoXCQs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2UbsQY0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NrqpkqOsy8u7h4DK9weZM6b1lKdfpAYTb73oxCZ4U0Y=; b=EUmoXCQsuRV1MI6iCSh9gjoR/s
	J5CVw+YHzLLLMlZLSbBrjNTdNioqix4G3DACn41LQ1ewOnEe/yzqXrNNpHWccVpfhpGg/iq8hqXvB
	baUtRo0hI2izlOlj6U4wGY6/3FC9NDnlPW0vtwZPrGiJl9fRAsqvrtN51FpOZ1EAJSpqASf3qHgWq
	Z/EU2hGnerFetJl1y0vU2A3iHh5kqfq1p6ofMKHPl6tPSVuTBeULCaJPLXiG7eFFSza9nSD4Vd0nP
	iIx3vzjzq8EHFucWK7VPpsJIIlcaSkEZsmFl0/1Pg3y67xpiyouD+D9hpZKKi3u1g1Q7lsnvjcznw
	pKsERSMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagnW-00000007Zrh-1aQz;
	Mon, 07 Dec 2026 22:03:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagnS-00000007ZqK-0brN;
	Mon, 07 Dec 2026 22:02:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE610402A9;
	Mon,  7 Dec 2026 22:02:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796680977;
	b=wbE2HbrO5TlnCDlCBgawoeg4tZ4NoBW7zPqYKrbFeZ3KZO5/5GeW0uiAhArNQHUrMK8a
	 Lo3SNw3km5R+ErKHkiJQHQQVAeAwVLpM1Lz5yue1t7tFH0PXzHluWm284PIy8m6fAeifY
	 89NA0CcFqOSCAdnGPaPTeUob06LEiQyyiA2QNcmyKWpYdRTa8hQNaQSxyHSrfU6Mr0DaI
	 TSMszkOmTCYOrsa9XXZlABfLBbkpq/6IqO8kKu3w8WmETueD6ryPhM4HEF1v4BNg6XXcL
	 wDZLtA4ep/eL1lhpisjCMyItKkmy2gr2M9a9l6e/apcX9oxUNpUiQhqgI8l3pktk8Og==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796680977;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NrqpkqOsy8u7h4DK9weZM6b1lKdfpAYTb73oxCZ4U0Y=;
	b=tqpngjULZ6l3IUUCzO+lHJVsy26zKjOwjt9Nz3jxh1ZNGL68xa5qnXha85YgaiZlqGAh
	 1WJecbKGtS4O9ufQqH6bNjDODSZF/AUeV/pE4sDVQgvfF6ADVLuzDoitqmOC4qQHCslHZ
	 i1tevZ3zWOLu98Vlo6W7oDuyJxZdrm/XTCcWfPxXGd5P8dSiIn9yJELMQoDn7ZkN3Jc3q
	 1RzvRUoxh/ClAdg0roIk4HWS7p9YusqlQDnwrMJQsVLM/M64RgCTIo0v5qGlLZMgHkfNT
	 qaJOkuZhVoiTSmclo590+UbehDMCS2Kvkm9jfJToT7dS7c4tX8BUsKDTJg6N5QosRog==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F156B1F00A04;
	Mon,  7 Dec 2026 22:02:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680977;
	bh=NrqpkqOsy8u7h4DK9weZM6b1lKdfpAYTb73oxCZ4U0Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H2UbsQY00kKChT4HpYcuaYbCuaXRsHiPeHGOiZta99aCRTexueY1gZprXDoAXdWj8
	 6v51VRx8JqQprm5fA8+vrO8cGFihWikETWNlHMzb9+EOC18shxKsoR/87JP0395jZv
	 U4GxFdM5PEXaADiDWzf1a2ATM84pj1nYMtWKXH2DEuiVKfWamvpi7rqgSXqNXD+Ut1
	 cURIiRkcGb30tcJUAhoC3Q9ya6I+FyJwQQ7FvSacdwRqOikpN8PGBPxb2/H9fSeRHa
	 3JOAO4+fPJThq9inzyrESX4E+s+tqTdYmj4ucDlFFerQV6hh95i6aPAHGUvkkJSgJX
	 G6km/Gzlvy7tQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 805F850F47;
	Mon,  7 Dec 2026 22:02:56 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 07 Dec 2026 22:02:51 +0000
Subject: [PATCH net-next v11 1/5] net: phy: move irq_suspended and
 irq_rerun out of the bitfield
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-b4-phylib-mac-pm-irq-v3-v11-1-599e85d37092@iav.lv>
References: <20261207-b4-phylib-mac-pm-irq-v3-v11-0-599e85d37092@iav.lv>
In-Reply-To: <20261207-b4-phylib-mac-pm-irq-v3-v11-0-599e85d37092@iav.lv>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, linux-pm@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Lukas Wunner <lukas@wunner.de>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
 Wei Fang <wei.fang@nxp.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 Paul Barker <paul@pbarker.dev>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Doug Berger <opendmb@gmail.com>, 
 Thangaraj Samynathan <Thangaraj.S@microchip.com>, 
 Shenwei Wang <shenwei.wang@nxp.com>, 
 Haoning Cheng <Haoning.CHENG@cn.bosch.com>, 
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2878; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=dzsaX66ufKaiScilyOalRZ9gYc9ydF63xcRBErHoyfs=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNniurzWW12tmk4cWSb0sCyH99cjZq7ib/x2bTO7prNvE
 4uU+BLXUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACYyo46R4faN5BqnNKcFZpdv
 +iUb8qkrdoXw1bdeeC4QH3Vi/a9UFob/hfEycxbH/Xzy7+eS61l9/AparFpPT0vIBygXerUnvdr
 CCQA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

irq_suspended and irq_rerun share a word with link, autoneg_complete
and interrupts. phy_interrupt() sets irq_rerun without phydev->lock,
while other paths write the word under the lock or without it, so one
read-modify-write can undo another. A lost irq_rerun leaves the PHY
interrupt disabled after resume.

Locking every writer of the word, MAC drivers included, is a wide
audit. Make both flags bools.

Found by code inspection, not reproduced. Tested with the series on
Helios64 and ODROID-HC4.

Fixes: 1758bde2e4aa ("net: phy: Don't trigger state machine while in suspend")
Tested-by: Haoning Cheng <Haoning.CHENG@cn.bosch.com>
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/net/phy/phy.c        | 2 +-
 drivers/net/phy/phy_device.c | 6 +++---
 include/linux/phy.h          | 7 +++++--
 3 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index 079c53516f42..4c415766f7ba 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -1437,7 +1437,7 @@ static irqreturn_t phy_interrupt(int irq, void *phy_dat)
 				pm_wakeup_dev_event(parent, 0, true);
 		}
 
-		phydev->irq_rerun = 1;
+		phydev->irq_rerun = true;
 		disable_irq_nosync(irq);
 		return IRQ_HANDLED;
 	}
diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 60440b62e6c7..0ace770f24a6 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -344,7 +344,7 @@ static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
 	 * has resumed. Wait for concurrent interrupt handler to complete.
 	 */
 	if (phy_interrupt_is_valid(phydev)) {
-		phydev->irq_suspended = 1;
+		phydev->irq_suspended = true;
 		synchronize_irq(phydev->irq);
 	}
 
@@ -394,14 +394,14 @@ static __maybe_unused int mdio_bus_phy_resume(struct device *dev)
 		return ret;
 no_resume:
 	if (phy_interrupt_is_valid(phydev)) {
-		phydev->irq_suspended = 0;
+		phydev->irq_suspended = false;
 		synchronize_irq(phydev->irq);
 
 		/* Rerun interrupts which were postponed by phy_interrupt()
 		 * because they occurred during the system sleep transition.
 		 */
 		if (phydev->irq_rerun) {
-			phydev->irq_rerun = 0;
+			phydev->irq_rerun = false;
 			enable_irq(phydev->irq);
 			irq_wake_thread(phydev->irq, phydev);
 		}
diff --git a/include/linux/phy.h b/include/linux/phy.h
index f1b1ad1dd82f..37196eba7173 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -727,8 +727,11 @@ struct phy_device {
 
 	/* Interrupts are enabled */
 	unsigned interrupts:1;
-	unsigned irq_suspended:1;
-	unsigned irq_rerun:1;
+	/* Not bitfields: a bitfield store rewrites the whole word and can undo
+	 * a concurrent store to another of its bits
+	 */
+	bool irq_suspended;
+	bool irq_rerun;
 
 	unsigned default_timestamp:1;
 

-- 
2.43.0



