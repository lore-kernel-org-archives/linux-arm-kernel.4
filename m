Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBA1606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wI3lKqpD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yisAFaTL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uy/lUZeoFIgsQekdEsCK0zhH31siz/VvEjgFY572J7E=; b=wI3lKqpDFYV/6R
	/kWMZxOiK4U6CvdAfOlude0gnvO7NBSPOolKZLiVRbD2nyY8+G2eGIQ2T1gOQ3n1BVOwUiTRCwEQl
	Lo+AbgXN8LRy3Rw4se51gsScROSmmCiY8nvIeDaQ9eydIb8UUWhL4RGxWHjMaFybpr+w4TCKw4vA2
	wxIADGf45Xe6GuKBKesHlFB15VLYh3AbMLDF6QQETSbmD3usSiIRvIUgVluWFY1dMqOai6+c4djxG
	qwzUk7wy31lPsH78v/eneze4YmfwCKODd2qw4ASZI8Sux2KMGuOJCm/HYcESgqmS9FstcpO+yggVx
	3qzdxi6Toit6ebwGsxQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavbe-000000098E3-20Tn;
	Tue, 08 Dec 2026 13:51:46 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavZp-000000097OF-361v
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:49:57 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so34187025e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 05:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737789; x=1797342589; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uy/lUZeoFIgsQekdEsCK0zhH31siz/VvEjgFY572J7E=;
        b=yisAFaTLSj+pCwRbb/3NQ6rVtfgkh20qGojq0tGVZ0rM6lHwZmO3aVBOoWJs6A4mf5
         +YriPwGqFHOEJRq67j03akLHPDJ2Ut6mQlhsHbmf+FxrY0V7hCtJfGw4TgmK5gaABa24
         43OB4JNcypSDAtzb0ixN0Y+k5ui3gig0wmJNPYMvboTdAn1p2VHgYUdwRbG2xeg5U6kb
         v9mxu0gR+wcDmPfGugYHkWOHD6EXmOC6oxD+WoZTFV1n5mnVlGOJkGYD897km8brQgra
         HDt9B6ncq81Cp0hvbpflzQn9be8RGRmZcQ8ls6z2Ff55mLHf/JKLzQcO/92yRcM5msp4
         oKKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737789; x=1797342589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uy/lUZeoFIgsQekdEsCK0zhH31siz/VvEjgFY572J7E=;
        b=o24PJp1gAwQnZ7MFx7sdVnA3A9US/OV/9XvOUOYsmEKru2InNh+fWP9M9Vu0AXrsyr
         wJn5eoh5J767VULl7HHLXllt6yHB6pdALvh0IMsrvxkrGQvtc5+qenqKjICss6yvwgK/
         f5g/S2T2a8cECWXI9AxN+6VT2A4HL2wH+kGxKg5ukfs6cT34vbfjKPN113S61BCpqfuX
         WfIei4zqCDj5Ljo40VZHumR+/5pog8xG5yLy1fI/ZxLAWMpG/YcULUk7n9RJ9kYvVFCi
         Mcs2c0S1+os3BT6rCKnvpfMCHPsQCXjjuQ37oMdqCrvAh4Mdcn/bV/Opr8QOEWj22tIx
         D8Qg==
X-Forwarded-Encrypted: i=1; AL+hErHImo9Pcxql3cbjOJZKMIyBN1XuD/0AiOmU3jlDwYoTBzsGENpAS2cmTvW/uPgJ2EDCLvc+mTauNMMs3yP3BLNN@lists.infradead.org
X-Gm-Message-State: APuU4Z/+EBSz3i9jO/C5WPlP5rR0H07EC2+W3YzWz/+hV1CE78EdreO3
	2a3yO5beFlR0tgMzTU2aWCNjDAVEEtI1+pjavnj7ORZKfYRmk25iPT91
X-Gm-Gg: AZFdTZdo+ThmozOQDhbLzBGxQMbRuEPIGYbMiEZmG9Nu1PD1zqcVdMrIxRBiUBmeF5j
	TRqq1TKbrBF6fEgfmNYd1VMNcGKoHWkq99/TBY2emntQKR9VLKdzmiiqCqywDFQrhizQOyx/XQR
	CuNAt0V79ij06kKYeVGjgYTQQE+RQePEveZ9EVwykB/OmP/2wEECo0hXJQ8WqK9Su1MCM4PXf3H
	g9Ye7jbOx6518RuxQ55fD/v2AjoW8s78EwJ8lj62khduEX6SwsEMzjalOUWSSHMxAMRlp29Cx/T
	pMXcQN1SXYY1l8IT3l5cdltBZdUVCR2grNyth6bsOsu9yjhnIaQHdZS2iQzy7i710mXfFPAxUnz
	hrD6M8mbwAnCyOcQa4j4bm9ViGSfrEsLVozq8x/L0AQ3zzXN88/Xb/lvUfq9dcR2NoNt0sZCSFn
	q3OPVvyt20mZYGti/NNly27aFb//jyZIKzgnKt4nO0gXr/PcIOB59i6OqyHH/iXgwZqNBa6BBsb
	fKwRphNBLK6tlbE1/KkRlr7KLGqcWxB60idMm7eX1+qb5VzjYuWO+NHhphyzMh1sa4z6uatdbRt
	vX6/wYOhpPQrR5sK9Cm+qR2nOeIrr8QHMFxj3+CrC6vK4176Ea4v38D+YLJ98JsUA4ZI3hOG5mz
	AZfaY0AyNZ4ErEocwbQ==
X-Received: by 2002:a05:600c:8b5c:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bbeb8eb2abmr277476365e9.27.1796737788954;
        Tue, 08 Dec 2026 05:49:48 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:48 -0800 (PST)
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
Subject: [PATCH net-next v24 09/15] net: phylink: support late PCS provider attach
Date: Tue,  8 Dec 2026 14:49:03 +0100
Message-ID: <20261208134922.236684-10-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_054954_217458_036C7F53 
X-CRM114-Status: GOOD (  26.26  )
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

Add support for late PCS provider attachment to a phylink instance. Add
FWNODE_PCS_PROVIDER_ADD to handle the case where a PCS provider becomes
available after a phylink instance has been created.

The PCS notifier emits FWNODE_PCS_PROVIDER_ADD after registering a provider
and releasing the provider mutex. Call fwnode_pcs_add_provider() and its
devm variant with RTNL unlocked since the notifier can take RTNL.

On the add event, refresh the phylink PCS list through
fill_available_pcs(). Attach newly available PCS to the phylink instance
and refresh supported_interfaces and link capabilities when the list
changes. If the PCS list changes during creation, finish any pending
capability updates and SFP retries at the end of phylink_create().

Defer optical SFP insertion with -EAGAIN when none of the module's
interfaces is currently usable and at least one requires a PCS. Retry
deferred insertion when a PCS is added to the phylink instance.

If major_config_failed is set on a running instance, the next phylink
resolve retries interface configuration and reevaluates the autonegotiation
mode for the selected PCS. A follow-up resolve checks the link state with
the new configuration, allowing a link torn down by PCS removal to come
back up.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/pcs/pcs.c            |  4 ++
 drivers/net/phy/phylink.c        | 63 +++++++++++++++++++++++++++-----
 include/linux/pcs/pcs-provider.h |  4 ++
 include/linux/pcs/pcs.h          |  1 +
 4 files changed, 63 insertions(+), 9 deletions(-)

diff --git a/drivers/net/pcs/pcs.c b/drivers/net/pcs/pcs.c
index f04888432a42..6e7df0c792d0 100644
--- a/drivers/net/pcs/pcs.c
+++ b/drivers/net/pcs/pcs.c
@@ -71,6 +71,10 @@ fwnode_pcs_add_provider(struct fwnode_handle *fwnode,
 
 	mutex_unlock(&fwnode_pcs_mutex);
 
+	blocking_notifier_call_chain(&fwnode_pcs_notify_list,
+				     FWNODE_PCS_PROVIDER_ADD,
+				     pp);
+
 	pr_debug("Added pcs provider from %pfwf\n", fwnode);
 
 	return pp;
diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index d25bf602dcc2..1a0fa33c4368 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -2618,6 +2618,21 @@ static bool phylink_pcs_changed(struct phylink *pl)
 	return true;
 }
 
+static void phylink_sfp_retry_module(struct phylink *pl)
+{
+	struct sfp_bus *bus;
+
+	ASSERT_RTNL();
+
+	if (!pl->netdev)
+		return;
+
+	/* The SFP callbacks publish the attached bus under RTNL */
+	bus = pl->netdev->sfp_bus;
+	if (bus && bus == pl->sfp_bus)
+		sfp_upstream_retry_module(bus);
+}
+
 static int phylink_update_pcs(struct phylink *pl, bool rescan)
 {
 	struct phylink_config *config = pl->config;
@@ -2627,6 +2642,7 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 	unsigned int num_pcs, i;
 	bool removed = false;
 	bool added = false;
+	bool resolve;
 	int ret;
 
 	lockdep_assert_held(&pl->pcs_list_mutex);
@@ -2642,7 +2658,9 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 		return ret;
 	}
 
-	if (rescan) {
+	/* An add notification can fill the PCS list before the initial update */
+	resolve = rescan || !list_empty(&pl->pcs_list);
+	if (resolve) {
 		rtnl_lock();
 		mutex_lock(&pl->phydev_mutex);
 		phydev = pl->phydev;
@@ -2687,10 +2705,12 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 		phylink_update_capabilities(pl, &pl->link_config);
 
 	mutex_unlock(&pl->state_mutex);
-	if (rescan) {
+	if (resolve) {
 		if (phydev)
 			mutex_unlock(&phydev->lock);
 		mutex_unlock(&pl->phydev_mutex);
+		if (rescan && added && ret > 0)
+			phylink_sfp_retry_module(pl);
 		rtnl_unlock();
 	}
 
@@ -2763,13 +2783,15 @@ static int pcs_provider_notify(struct notifier_block *self,
 	bool skip;
 	int ret;
 
-	if (val != FWNODE_PCS_PROVIDER_DEL)
+	if (val != FWNODE_PCS_PROVIDER_ADD &&
+	    val != FWNODE_PCS_PROVIDER_DEL)
 		return NOTIFY_DONE;
 
 	mutex_lock(&pl->pcs_list_mutex);
 	mutex_lock(&pl->state_mutex);
 	skip = pl->pcs_state == PCS_STATE_DETACHING ||
-		 !phylink_has_provider_pcs(pl, provider);
+	       (val == FWNODE_PCS_PROVIDER_DEL &&
+		!phylink_has_provider_pcs(pl, provider));
 	mutex_unlock(&pl->state_mutex);
 
 	if (skip) {
@@ -2787,7 +2809,8 @@ static int pcs_provider_notify(struct notifier_block *self,
 		 * sure to remove any PCS provided by the provider that is getting
 		 * removed. Signal to user and forcefully remove them.
 		 */
-		resolve = phylink_remove_provider_pcs(pl, provider);
+		if (val == FWNODE_PCS_PROVIDER_DEL)
+			resolve = phylink_remove_provider_pcs(pl, provider);
 	}
 	mutex_unlock(&pl->pcs_list_mutex);
 
@@ -2800,6 +2823,7 @@ static int pcs_provider_notify(struct notifier_block *self,
 static void phylink_pcs_finish_init(struct phylink *pl)
 {
 	struct phy_device *phy;
+	bool pending;
 
 	/* SFP module callbacks can run once the upstream is registered */
 	if (pl->sfp_bus)
@@ -2810,7 +2834,8 @@ static void phylink_pcs_finish_init(struct phylink *pl)
 		mutex_lock(&phy->lock);
 	mutex_lock(&pl->state_mutex);
 
-	if (pl->pcs_state == PCS_STATE_INIT_PENDING)
+	pending = pl->pcs_state == PCS_STATE_INIT_PENDING;
+	if (pending)
 		phylink_update_capabilities(pl, &pl->link_config);
 	pl->pcs_state = PCS_STATE_DOWN;
 
@@ -2818,8 +2843,11 @@ static void phylink_pcs_finish_init(struct phylink *pl)
 	if (phy)
 		mutex_unlock(&phy->lock);
 	mutex_unlock(&pl->phydev_mutex);
-	if (pl->sfp_bus)
+	if (pl->sfp_bus) {
+		if (pending)
+			phylink_sfp_retry_module(pl);
 		rtnl_unlock();
+	}
 }
 
 static void phylink_detach_pcss(struct phylink *pl)
@@ -4844,6 +4872,7 @@ static int phylink_sfp_module_insert(void *upstream,
 {
 	const struct sfp_module_caps *caps;
 	struct phylink *pl = upstream;
+	bool defer = false;
 
 	ASSERT_RTNL();
 
@@ -4851,11 +4880,27 @@ static int phylink_sfp_module_insert(void *upstream,
 
 	mutex_lock(&pl->state_mutex);
 	phylink_sfp_clear_capabilities(pl);
-	/* Keep interface selection available while waiting for PHY probing. */
-	if (caps->may_have_phy)
+	if (caps->may_have_phy) {
+		/* Keep the module interfaces available for PHY probing. */
 		phy_interface_copy(pl->sfp_interfaces, caps->interfaces);
+	} else if (!bitmap_intersects(caps->interfaces,
+				      pl->supported_interfaces,
+				      PHY_INTERFACE_MODE_MAX)) {
+		bool needs_pcs;
+
+		needs_pcs = bitmap_intersects(caps->interfaces,
+					      pl->config->pcs_interfaces,
+					      PHY_INTERFACE_MODE_MAX);
+		/* A late PCS may provide the module's only usable interface. */
+		if (needs_pcs)
+			defer = list_count_nodes(&pl->pcs_list) <
+				pl->config->num_possible_pcs;
+	}
 	mutex_unlock(&pl->state_mutex);
 
+	if (defer)
+		return -EAGAIN;
+
 	pl->sfp_may_have_phy = caps->may_have_phy;
 	pl->sfp_port = caps->port;
 
diff --git a/include/linux/pcs/pcs-provider.h b/include/linux/pcs/pcs-provider.h
index 368c8bb1fd1a..78849209b1d1 100644
--- a/include/linux/pcs/pcs-provider.h
+++ b/include/linux/pcs/pcs-provider.h
@@ -35,6 +35,8 @@ struct phylink_pcs *fwnode_pcs_simple_xlate(struct fwnode_reference_args *pcsspe
  * A PCS object belongs to one provider and must remain valid until that
  * provider is removed.
  *
+ * Call without holding RTNL.
+ *
  * Returns: A pointer to the registered PCS provider on success, or
  * an ERR_PTR() encoded error code on failure.
  */
@@ -76,6 +78,8 @@ void fwnode_pcs_del_provider(struct fwnode_pcs_provider *pp);
  * the PCS hardware inaccessible, use fwnode_pcs_add_provider() and call
  * fwnode_pcs_del_provider() before shutting down the hardware.
  *
+ * Call without holding RTNL.
+ *
  * Returns: A pointer to the registered PCS provider on success, or
  * an ERR_PTR() encoded error code on failure.
  */
diff --git a/include/linux/pcs/pcs.h b/include/linux/pcs/pcs.h
index e7d1fcd65357..6a5f0b6858ab 100644
--- a/include/linux/pcs/pcs.h
+++ b/include/linux/pcs/pcs.h
@@ -5,6 +5,7 @@
 #include <linux/phylink.h>
 
 enum fwnode_pcs_notify_event {
+	FWNODE_PCS_PROVIDER_ADD,
 	FWNODE_PCS_PROVIDER_DEL,
 };
 
-- 
2.55.0


