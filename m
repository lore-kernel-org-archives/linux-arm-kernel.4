Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE591606A332
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 20:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4auvCbv8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYVEdhuG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZUkxj060fNSRzkGNIQMGtir7UuqMH4GvHsp5MU4Rvxc=; b=4auvCbv81Tm8vYbaBi/AQmqlAy
	76CFzIHjr2HhEdMsItv492HmyS47tVewsXVcVDD5rOO5t4CUCQtSxqjILSAweBBLXV9kZjoAHEQxV
	c2psLISledEuB0wMDf+EjY/N4hqGHQ7NPFQrJ3hDmhc0IVo+Re8jo/kFNsIzmzGHBbjG+RlQpSeGo
	nFYFo2+CHQ59sjE7RMBbv+JBhe95Wab3w7YgNmeS4QfS2VbdL4OnlaVP5rf3AB52vBjqnWBbdVr7r
	pf4vq/45+cbgpSIu/fTXbVCD6cwTwdU0z9h6TOZnRuogR3Kzx6A1O77kJWxapgKv2+Q0z2qPUbtAd
	lsJDy00g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqkb-0000000ChR9-3jTw;
	Wed, 02 Dec 2026 20:16:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqkb-0000000ChQn-0oIj;
	Wed, 02 Dec 2026 20:16:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F005E44104;
	Wed,  2 Dec 2026 20:16:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796242583;
	b=COBjoC+v3k5K/fqmSLA8DvxT+Un0SDJUeY8MUd/JNcGW5fwttRDghjWVaE/aB7LRjBvk
	 rVPgS02CW210DhFrSzsFcyA6/1oQPQ0JbwkHyG0ZAxl3v5wARxcQxc2rWB+QpI6WdKYU/
	 MmPwnziUEoNgeX9HTo/+emPQWjp7lWEqPHjcxE+h/t+xZioh5U7qEknGOiGN2hrxF6PH9
	 5j7z3IgpXHauNJFOwmM4Xu3hoE4htapCjpXFNd6wk9KuT3bYvRgu0FUx/Cg4iFd5kVitn
	 QxGRx/EAIT8KSgIc0ebg2ZRSU9mupnRSv1PXaPC4K9kl5k6rHgDSVajFE21gt5AXEXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796242583;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZUkxj060fNSRzkGNIQMGtir7UuqMH4GvHsp5MU4Rvxc=;
	b=okvCikjxY+EIm8YnxkOVkr1U8FpQHQF6uXibEJ+bu0QMHDDe8I7vSY3AN/E3uf8gKxDh
	 t0rjg50K9mdGeIXPe3QaKYaIfSWBBwADfomWQZrx7UCw7iIK24owFwbi8zG5FcuxP3uw/
	 LEky5DydALkKZr+MHCYT5Y/dr0SaUwVU5Il79HfedXuGOZ4+5tPkI/NhASMNzv4xGE3Tl
	 ZE9orC+P0+UXbh7LP6jJxVqtRb4lk9ow5tYwo3g47Jx2H+ipnM8BystIyTZpTcnRKbRJ0
	 eir9lG5Vjg5K6+aVwDVVzWC1wi9gsCNerCvSd+wZFMigltwxLAzp/smcOERA4vfP3FA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2EF781F0089C;
	Wed,  2 Dec 2026 20:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242583;
	bh=ZUkxj060fNSRzkGNIQMGtir7UuqMH4GvHsp5MU4Rvxc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WYVEdhuG/zLdcpk6Y36VGxymdK3/qT07/DLdfd7f3vBBMxEnYG/zgCWb6LUHlWwBX
	 byvgQxD4WkrGRaLonUDEBegl+Q5HsVdAAu377X5zKoePGd6Dz2KvBE3sqhgqzkevla
	 5hKBKcJP7s/KcQ1hEIRwyeyKEcSAipFHyZJhTxC/HjNHWY2nFURN6fqC8M6KsdEDmq
	 ctl/awPN1FkSahB3fx08hhd7gtiuLnQEh7NUkkQnGcfURTSFDZix5XsxDUkeKPiqFp
	 qj6YtLQMqfxc7jVTT5vJ7j+9RRbERDSzNYNfO5nLF6E+CXjnRjEHRSQLngImnInnCb
	 UfGGSmN2XOxeg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B112E4F63B;
	Wed,  2 Dec 2026 20:16:22 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 02 Dec 2026 20:16:11 +0000
Subject: [PATCH net v10 1/5] net: phy: move irq_suspended and irq_rerun out
 of the bitfield
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-b4-phylib-mac-pm-irq-v3-v10-1-2f938d473f17@iav.lv>
References: <20261202-b4-phylib-mac-pm-irq-v3-v10-0-2f938d473f17@iav.lv>
In-Reply-To: <20261202-b4-phylib-mac-pm-irq-v3-v10-0-2f938d473f17@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3402; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=1XHRI0Nw53btbb+MtVePkDjlCIGcBTaEMAyG/nk44DY=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkCNZMSRfmEYlpsVnbO35+45caHv6dLqiPq5PatWtCuk
 7vp7tc5HaUsDGJcDLJiiiwTDmncylhy9a+/h/kDmDmsTCBDGLg4BWAifccZGY5rx+v9L3R48KH6
 y+aiWT81Hx3IMVmnU9nMwfd4//e6/SsZGebwPujOK9CZ+i4ho6VQc/uu2jlSDdNYzMzy5vl3BS5
 /yQ0A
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

irq_suspended and irq_rerun share a word with link, autoneg_complete
and interrupts. phy_interrupt() sets irq_rerun from the IRQ thread
without phydev->lock, while the state machine writes link and
autoneg_complete under it and phy_request_interrupt()/
phy_free_interrupt() write interrupts, so one read-modify-write can
undo another. A lost irq_rerun leaves the PHY interrupt disabled after
resume, as phy_interrupt() has already disabled the line.

The last patch of this series sets irq_suspended for PHYs whose MAC
driver manages PHY PM; with stmmac that happens before the MAC stops
the PHY, which widens the window.

Taking phydev->lock in phy_interrupt() alone does not close it:
phy_suspend() stores suspended in the same word and cannot hold the
lock across phy_may_wakeup(), which may take it, and phy_init_hw() and
mdio_bus_phy_suspend() write the word unlocked too. Locking every
writer, MAC drivers included, is a wide audit, and one missed now or
added later reopens the race.

Make both flags bools.

Fixes: 1758bde2e4aa ("net: phy: Don't trigger state machine while in suspend")
Tested-by: Haoning Cheng <Haoning.CHENG@cn.bosch.com>
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/net/phy/phy.c        | 2 +-
 drivers/net/phy/phy_device.c | 6 +++---
 include/linux/phy.h          | 7 +++++--
 3 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index fce9bc7be330..9af303d60bd6 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -1430,7 +1430,7 @@ static irqreturn_t phy_interrupt(int irq, void *phy_dat)
 				pm_wakeup_dev_event(parent, 0, true);
 		}
 
-		phydev->irq_rerun = 1;
+		phydev->irq_rerun = true;
 		disable_irq_nosync(irq);
 		return IRQ_HANDLED;
 	}
diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index b39e945cebd7..1791d578f4dd 100644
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
index 21afc2082b17..23539e90c987 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -726,8 +726,11 @@ struct phy_device {
 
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



