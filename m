Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1D8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gt019xc6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/p1GkTf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=309sgk6pPv6Hx2QMwiPr5yP7AsIFJb0KiSXq/9SMJTk=; b=Gt019xc6xVxPsm
	1sqdlbB5XPLoX0DKyOgl8ORYvOBA8r9p3ncwQEulIkyuiGzqVVtU5H7C3GkxCsB7KDdVNSry0+9kj
	cHS4KCHmlwC0u7K3Rz6MaXsA3SI+BxALvjG8DpFI9wFNGp6+iyIab5x8vA3zq4kxziT+HuHREcTYZ
	jNO3Q6a77+Lqnr0UVIC9a0BxZUUkEWf72GXwlMxB6XzUe6gYWqt21IyP4/DBEy4zpJAWjQEXVQBxR
	hXNbatBofYFGmbP/zJJsEHFe8oCnP+LLMXxrkcyZjSrp3z/bGvwuFFKwVVeyr8rrxJzIHQwzK913Q
	KpSbpn4FUuQZJ/PG7zQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2aK-0000000B2a0-2Qov;
	Tue, 22 Dec 2026 16:19:32 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2Zp-0000000B220-1V7c
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:19:06 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4efb90d8790so624264f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 08:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956339; x=1798561139; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=309sgk6pPv6Hx2QMwiPr5yP7AsIFJb0KiSXq/9SMJTk=;
        b=h/p1GkTfn9vSIZba04709SUgLVrIRrQ64Up+b8vAW1dCCjGuobKzOhfzjrsg5M1o+B
         tRnmY4UhgA9JTNGVwU5sACJWFubQjN9mfQIJWTdEAdhUyyfDH5UvJi0U0NXHid6WKns6
         8HEdUYlWLG3BdchgnXUhhy3K7y8YHid+nR9d57mbMDgvfquaD2KLuG731N45mGVXYCxd
         ZAQfsBRLBj7ISbyDOdQNinntekJL2L8VzBAAfbV52YsybnfBZH1f4cO5dZvHbv1k2Yj5
         Ur5vwDOUXh2/FKaOAwNglg5aMOxj58xBOVnM4yDeGzIcqmVdgRHRUJ82tDrSg5wkY48z
         WXxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956339; x=1798561139;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=309sgk6pPv6Hx2QMwiPr5yP7AsIFJb0KiSXq/9SMJTk=;
        b=KtLILO4JdAtjyfgoY042VoDriG7zp29tobrwFK5RR1P9IX5lmQkzHv3XazMFTe89iE
         /e3mgcGZurJeFc498v+VkwrVpT47WclySHIikRbqxO7yGtjA2m8jPXNqy8DUl9MN0SAl
         oFmOxQXSD9WBWYb5qi73wDFYU7J5rZpMIvgLsyNPvh0WfVcxVWGMDl2ItH4IMYMoaJuM
         jRQnR3n/EaNXf9MGJdxYu5mLChgIlc05LF1z7uWWpdy1xsN3rT228iatPKCqYsthBIbf
         rnOdKkNYGkC08MnSH5y5w8tCswP3psACtQ8EYU34BlRbEPu23eRqbAWQbceLD+ryvlxY
         B2hw==
X-Forwarded-Encrypted: i=1; AL+hErGzizJYQPcXDI4rxyvapzYY5aFJz4HCChwksTaoZu/6YdNUFCbzr78XGPOwMIobtx3LfH5zJ6u/WyK/DtkoxM9L@lists.infradead.org
X-Gm-Message-State: AB4q+uEcu+IQDJZ1aH6PztozEoWJTSqEN0+YnWRDPJRGH6pzVnBDawb3
	upMf/wpOJBD7FF1fI2yyQQkAffNMFkFfuYY2ufJpqep/Gvid1/TRbC3P
X-Gm-Gg: AZFdTZe6RoafQrYVgI2MiW0F5uE/mics+IpKaKLU8fTq0OnUQHL702s3l3efVHfTLJ5
	V4H26CcjPddBRuLq666ybd2cDvzyflnmchnpkIz6YHR0ZfveorFSVV14/2RP1dPbUtGgZJz5HZy
	iZhD+jF3JZR3Sbk9QsEGEmlrrxx2iW6vYbkdWqF78my04JVBNB+bJsHbpA3sprD9xGUlXWdpi0d
	GhNxo6lZRCy4xq9s4fvY6SlHdSrrwTfWCvc804T1Fn3PgJyywHypWq+bUlDdIXcgYy6Le9Nm/Ry
	XC7uAxEZZyic77ocwzWHXKGm1eRgUprrQhrYRyEIUMXrlx3Cagv7pEwF1+DDuZnISR5l66uU23j
	NLzxHKVkMIFs/c3fZ4BBSsNYCtv9gOH3R3aajHp8uDkgR3SLR9UWaE9lKY39ihKqILcEEIaPHh3
	j2B35VcGWJfY40m/KWuEycZx0j+UlnQVjftwT3l0m9zx1Njs54IjrGEZ7G7377H1/Tbcp2kNvKB
	d/mWHZLkSmRbDzMQH78sbNaOYl8WJACH8isFfMJn0gPc+mkeESdswSdyoIF1pelc9OrFdBi3jWX
	GMh3K0DUPDSSVDlJcom8yT8D9TXz8vNHmUrh4hlxypFZb7OuR+gZoIX++oKj3hR8JN+MnEt0LDS
	A+J9QhlvCcEKe5qXW1ihuz1f5
X-Received: by 2002:a05:6000:43d7:b0:4ef:82e:c82a with SMTP id ffacd0b85a97d-4f00ba95d90mr4147327f8f.15.1797956339476;
        Tue, 22 Dec 2026 08:18:59 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:18:59 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:05 +0100
Subject: [PATCH net-next v27 09/15] net: phylink: support late PCS provider
 attach
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phylink-generic-pcs-v27-9-b8ad23a7bcc1@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8188; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=9Wa1QFPKpIxqUcAGVA2gnsnVIyCWv6dFhYuy4ONK2AM=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLBpAhL6bYE8QO8Ox1hcc2gcvYBzZWq13j74
 DVMIdlk85OJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwQAKCRCsAB0Jrb/q
 11vAB/9Z2fDsHFWlUAEdln3yTrfCIfYh4L1smwcOl+wZnPfE7lCTOEY5pAWW9c/E7E4G1HgvQtd
 fIvp+fYVBclEH7DnoDwQ+LvIaXbwExBef8OvuDPQtherxO/MMzAK+7tzcUNhoQrkk0H9T6xy5WQ
 UBA81UtDacUbzLqjYgacNmGLzBILHMIaUxk2oomkDil3ZFmS2cPvxAJTfua7ylpNg9rrAWoCfN1
 jC38vX+gL9onSGpNH7J/WcAl8CLHGpcX5ZC6OiHSt+t6CZwft+aslfHos2VDIRnwMEwpwGEkLXs
 8atjUowxkta/1t8VHaR+0uQUslInH75Mg3F4pc8YvlPGlUEB
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081901_474124_17145FD6 
X-CRM114-Status: GOOD (  25.90  )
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
 drivers/net/pcs/pcs.c            |  4 +++
 drivers/net/phy/phylink.c        | 64 +++++++++++++++++++++++++++++++++++-----
 include/linux/pcs/pcs-provider.h |  4 +++
 include/linux/pcs/pcs.h          |  1 +
 4 files changed, 65 insertions(+), 8 deletions(-)

diff --git a/drivers/net/pcs/pcs.c b/drivers/net/pcs/pcs.c
index bddb08adcbac..b18ced144c22 100644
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
index f98ef1e4e4b1..2e6a43e279a2 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -2728,6 +2728,21 @@ static bool phylink_pcs_changed(struct phylink *pl)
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
@@ -2737,6 +2752,7 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 	unsigned int num_pcs, i;
 	bool removed = false;
 	bool added = false;
+	bool resolve;
 	int ret;
 
 	lockdep_assert_held(&pl->pcs_list_mutex);
@@ -2752,7 +2768,9 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 		return ret;
 	}
 
-	if (rescan) {
+	/* An add notification can fill the PCS list before the initial update */
+	resolve = rescan || !list_empty(&pl->pcs_list);
+	if (resolve) {
 		rtnl_lock();
 		mutex_lock(&pl->phydev_mutex);
 		phydev = pl->phydev;
@@ -2796,10 +2814,12 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 	}
 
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
 
@@ -2869,13 +2889,15 @@ static int pcs_provider_notify(struct notifier_block *self,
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
@@ -2893,7 +2915,8 @@ static int pcs_provider_notify(struct notifier_block *self,
 		 * sure to remove any PCS provided by the provider that is getting
 		 * removed. Signal to user and forcefully remove them.
 		 */
-		resolve = phylink_remove_provider_pcs(pl, provider);
+		if (val == FWNODE_PCS_PROVIDER_DEL)
+			resolve = phylink_remove_provider_pcs(pl, provider);
 	}
 	mutex_unlock(&pl->pcs_list_mutex);
 
@@ -2906,6 +2929,7 @@ static int pcs_provider_notify(struct notifier_block *self,
 static void phylink_pcs_finish_init(struct phylink *pl)
 {
 	struct phy_device *phy;
+	bool pending;
 
 	/* SFP module callbacks can run once the upstream is registered */
 	if (pl->sfp_bus)
@@ -2916,7 +2940,8 @@ static void phylink_pcs_finish_init(struct phylink *pl)
 		mutex_lock(&phy->lock);
 	mutex_lock(&pl->state_mutex);
 
-	if (pl->pcs_state == PCS_STATE_INIT_PENDING)
+	pending = pl->pcs_state == PCS_STATE_INIT_PENDING;
+	if (pending)
 		phylink_update_capabilities(pl, &pl->link_config);
 	pl->pcs_state = PCS_STATE_DOWN;
 
@@ -2924,8 +2949,11 @@ static void phylink_pcs_finish_init(struct phylink *pl)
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
@@ -4978,6 +5006,7 @@ static int phylink_sfp_module_insert(void *upstream,
 {
 	const struct sfp_module_caps *caps;
 	struct phylink *pl = upstream;
+	bool defer = false;
 
 	ASSERT_RTNL();
 
@@ -4987,11 +5016,30 @@ static int phylink_sfp_module_insert(void *upstream,
 	phylink_sfp_clear_capabilities(pl);
 	/* Start each module with a fresh advertisement. */
 	linkmode_zero(pl->user_disabled_advertising);
+
+	if (!bitmap_intersects(caps->interfaces, pl->supported_interfaces,
+			       PHY_INTERFACE_MODE_MAX)) {
+		bool needs_pcs;
+
+		needs_pcs = bitmap_intersects(caps->interfaces,
+					      pl->config->pcs_interfaces,
+					      PHY_INTERFACE_MODE_MAX);
+
+		/* A late PCS may provide the module's only usable interface. */
+		if (needs_pcs)
+			defer = list_count_nodes(&pl->pcs_list) <
+				pl->config->num_possible_pcs;
+	}
+
 	/* Keep interface selection available while waiting for PHY probing. */
-	if (caps->may_have_phy)
+	if (!defer && caps->may_have_phy)
 		phy_interface_copy(pl->sfp_interfaces, caps->interfaces);
+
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
index 67664b747842..ab327fbece07 100644
--- a/include/linux/pcs/pcs.h
+++ b/include/linux/pcs/pcs.h
@@ -6,6 +6,7 @@
 #include <linux/phylink.h>
 
 enum fwnode_pcs_notify_event {
+	FWNODE_PCS_PROVIDER_ADD,
 	FWNODE_PCS_PROVIDER_DEL,
 };
 

-- 
2.55.0


