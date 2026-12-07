Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D08F606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OyJ7Dhsk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H8/5VaHH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7b+BvkEG23Fx/TP/k3QkNgrzvPqEjUyFf6WVgJ1K1Ow=; b=OyJ7DhskhhPm+047KtR29r3vd5
	qXINejLnQVDiSLD/6sceI+C0WgEbqYVzBsSTC6U2wEnKhGT+Mhb1Pr8a9Q/YyA2NoPwpUG2X6esqB
	6ySczRmjn3MPVQOfioNmjByjEMRsxiJ4ki8GRIRxS8aCDqTH8bJG9vwUeGttFvWJhSHPG036ge6zm
	Lgq5fa0YXBThJrJxVKoZAhxSKZJUz8O/sXVTr3M5C/IPTIOISrY+VFVPMlW4P6fGfRRsXpKfo1H4g
	iT5q5fPzdIt9PmSMrmg4dMaOvACJgLMGbwTqIU76w25KxyRA88fH/JteP5Zmg7ibUx/61RRcXhAnS
	yH/pUVxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagnd-00000007Zyp-3hfL;
	Mon, 07 Dec 2026 22:03:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagnT-00000007Zqk-1QNe;
	Mon, 07 Dec 2026 22:03:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D5F1845636;
	Mon,  7 Dec 2026 22:02:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796680978;
	b=zcr0PcL205/VuCzmoBCdjb2FaIk3yuR0N8c/mAp2ZjKSzLx2fpOXR/NxH4KrUPm9yYl2
	 qt8z2EEMyICBo4pfbit74qnNTyBFE3NgaZaAF5EdB7YwEpY6Qy7gUag5M2woj0ikrSjwE
	 8wGSAM+BE+cIKw5KE4233BjOdI8n1ugkBfzvN+TFovAfH/cDRFYo86E93tGRqllmF2NVs
	 lpMSYS4jYLWidTqADdmN15HohTXJD+E8dGHnfv4oKHoZVo3+6CRrhR2Gmza3WpWW6Gavq
	 0TgGq3WXQBhi0FQ7LkkPBdVR3IYj6PiBOevun8QoIWZrYk0ZxiL3ZLGsMdmgp3W8vCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796680978;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7b+BvkEG23Fx/TP/k3QkNgrzvPqEjUyFf6WVgJ1K1Ow=;
	b=I2YI78ue3Xi8dxLIo3r9Qow/xbuYCx23Z7kERHIhBChmipubM3mdJBscptnmlH3GfdoH
	 2lqwbS15PY3dbBAGiVGaG/9ZzoBNhNuaU3Yn1R5WgCeK+pk/7VWV00PcU59VR9b3P/mmo
	 W5L+dRtXawsL6DdXfF6IqWcoUnqe2D9XINq1oeEOw8yFTC8XKPLD3xaQ5Y6MOIJJfdZj4
	 izdcJRdp4liU5saXtIC/W6Xm+csy+g6pU4ABJpQSUPFIc2upHCFgdCzUOjMNDQvOjY2xX
	 pS1VUXNgzclsOpAhJi/ChJ04X4oisrN91Ex7wxprg6P3PKltCI/4t39RK469RPVYQSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8BECB1F00A07;
	Mon,  7 Dec 2026 22:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680978;
	bh=7b+BvkEG23Fx/TP/k3QkNgrzvPqEjUyFf6WVgJ1K1Ow=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H8/5VaHHhHUv/z+YiMNtbvhH6LnZPUfArj1ZnQKA62kWxfdSR+YPssLjYC1xNq8WN
	 ef7iCtpkwOI6DCXpaGGuvs3yd+WvsjkYVvBD+3D9RcXodQSMntB8dOXIcKcorga1GP
	 j6Q2PXnCq8IlP7fCxzd4NFaq6dSZC2xcIvIHGhPil/r5+3GhpM86xCZLue+B59f9K8
	 2irwktYolArDIzS71wbCNg/SLb5FuPgXeO6TpdrhWunu3yaUr6e/Tryx0QghJQIVLu
	 eFbXax7HOmh2wkXN/HEWv1MUgyyoabqcHErg3KM59ngUrb8/zLb9rq404BiQhsxMvE
	 TkCs3bKSDV9uQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 181D550F53;
	Mon,  7 Dec 2026 22:02:57 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 07 Dec 2026 22:02:54 +0000
Subject: [PATCH net-next v11 4/5] net: phy: run a postponed PHY interrupt
 handler directly on resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-b4-phylib-mac-pm-irq-v3-v11-4-599e85d37092@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4982; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=t9M4wLSx9aIwPQtkdE6A9ec0UR3Y2/+YlPS73zeoT/c=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNniunwBOe+ifRa+ThF7oMjkXK3e2KvU1fzJn1/tjpWpf
 Xme88SOUhYGMS4GWTFFlgmHNG5lLLn619/D/AHMHFYmkCEMXJwCMBHTKkaGIyGfszoKxedlrIz4
 866PY0XEg3tfK/rSJB0mf+pe4JWozcjQ1KioxfvgrcGqgg91plVcQVosV2IPZbzleWZy7eh0Z09
 GAA==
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

mdio_bus_phy_resume_irq() reruns a postponed interrupt with
irq_wake_thread(). A PHY behind a nested threaded irqchip, such as an
I2C GPIO expander, has no interrupt thread, so the interrupt is lost
and the PHY keeps its INT line asserted.

Call the PHY driver's handler directly, as phy_interrupt() does, and
only for a PHY that has its interrupt requested. Track that in
irq_requested: some drivers set the interrupts flag in their resume
callbacks. irq_pm_lock covers the call, and phy_free_interrupt() takes
it, so the free waits for the handler.

Found by an AI review agent, not reproduced. Tested with the series on
Helios64 and ODROID-HC4.

Fixes: 1758bde2e4aa ("net: phy: Don't trigger state machine while in suspend")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/net/phy/phy.c        |  8 +++++---
 drivers/net/phy/phy_device.c | 13 ++++++++++---
 include/linux/phy.h          |  7 +++++--
 3 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index 85d1b7e10d51..48c3dc87291f 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -1495,11 +1495,13 @@ void phy_request_interrupt(struct phy_device *phydev)
 	mutex_lock(&phydev->irq_pm_lock);
 	if (phydev->irq_rerun && !irq_has_action(phydev->irq_rerun_line))
 		phydev->irq_rerun = false;
-	mutex_unlock(&phydev->irq_pm_lock);
 
 	err = request_threaded_irq(phydev->irq, NULL, phy_interrupt,
 				   IRQF_ONESHOT | IRQF_SHARED,
 				   phydev_name(phydev), phydev);
+	phydev->irq_requested = !err;
+	mutex_unlock(&phydev->irq_pm_lock);
+
 	if (err) {
 		phydev_warn(phydev, "Error %d requesting IRQ %d, falling back to polling\n",
 			    err, phydev->irq);
@@ -1523,10 +1525,10 @@ EXPORT_SYMBOL(phy_request_interrupt);
  */
 void phy_free_interrupt(struct phy_device *phydev)
 {
-	phy_disable_interrupts(phydev);
-
 	mutex_lock(&phydev->irq_pm_lock);
+	phy_disable_interrupts(phydev);
 	free_irq(phydev->irq, phydev);
+	phydev->irq_requested = false;
 	/* free_irq() shuts down a line left without users and the next request
 	 * resets its depth; mdio_bus_phy_resume_irq() enables a shared line.
 	 */
diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index ca9b7bc4e06a..328a3c8c47b5 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -355,12 +355,19 @@ static __maybe_unused void mdio_bus_phy_resume_irq(struct phy_device *phydev)
 	mutex_lock(&phydev->irq_pm_lock);
 	if (phy_interrupt_is_valid(phydev))
 		synchronize_irq(phydev->irq);
-	/* The PHY may have fallen back to polling since it disabled the line */
+	/* The PHY may have fallen back to polling since it disabled the line,
+	 * or freed its interrupt while another user keeps the line.
+	 */
 	if (phydev->irq_rerun) {
 		phydev->irq_rerun = false;
 		enable_irq(phydev->irq_rerun_line);
-		if (phydev->irq == phydev->irq_rerun_line)
-			irq_wake_thread(phydev->irq, phydev);
+		/* Call the handler: a nested threaded line has no thread */
+		if (phydev->irq == phydev->irq_rerun_line &&
+		    phydev->irq_requested) {
+			mutex_lock(&phydev->lock);
+			phydev->drv->handle_interrupt(phydev);
+			mutex_unlock(&phydev->lock);
+		}
 	}
 	mutex_unlock(&phydev->irq_pm_lock);
 }
diff --git a/include/linux/phy.h b/include/linux/phy.h
index 4d5063aeb17d..ade07860644b 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -654,6 +654,7 @@ struct phy_oatc14_sqi_capability {
  *                 handling shall be postponed until PHY has resumed
  * @irq_rerun: Set by the postponed interrupt that disabled the line
  * @irq_rerun_line: The line the postponed interrupt disabled
+ * @irq_requested: Set while the PHY has its interrupt requested
  * @default_timestamp: Flag indicating whether we are using the phy
  *		       timestamp as the default one
  * @interface: enum phy_interface_t value
@@ -678,6 +679,7 @@ struct phy_oatc14_sqi_capability {
  * @lock:  Mutex for serialization access to PHY
  * @irq_pm_lock: Held where the PM callbacks and the requesting and freeing
  *               of the interrupt test and clear @irq_rerun;
+ *               protects @irq_requested; taken before @lock;
  *               phy_interrupt() never takes it
  * @state_queue: Work queue for state machine
  * @link_down_events: Number of times link was lost
@@ -736,6 +738,7 @@ struct phy_device {
 	bool irq_suspended;
 	bool irq_rerun;
 	int irq_rerun_line;
+	bool irq_requested;
 
 	unsigned default_timestamp:1;
 
@@ -813,8 +816,8 @@ struct phy_device {
 	struct delayed_work state_queue;
 
 	struct mutex lock;
-	/* Held where the PM callbacks and the requesting and freeing of the
-	 * interrupt test and clear irq_rerun
+	/* Protects irq_requested; held where the PM callbacks and the interrupt
+	 * request and free paths test and clear irq_rerun
 	 */
 	struct mutex irq_pm_lock;
 

-- 
2.43.0



