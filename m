Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CAC606A689
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TffAN1vn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bi5MvdS5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O9vHUQWouopqqZxORgubTX8nCsn0ubLPm8o1MiKi3Ek=; b=TffAN1vnKu4qF7
	IJohWVgE2QI3wS+j6u372vQJoLaAh9QXUHm5GTg//ekkte/AJ8DJczVakok2zv/7xMUyQwuaCOa9W
	VMic5p5m6c8y909JAVLfGJAq/nwx7nBwzRP1qm1LGCUbPo/hLwAVKAEBmS+j4k0yJxhWfzmSz/Mri
	Z/YRKBxxyvYMq3/0kaPBany+MREMhd/2hfqbZBeQCp68aku1Qrk1fgFF0otFddNFnxoPY+gnnNHA7
	eJc+Fw7KuyyRGhwUj7M6BT4ZySnlVC7M3/9miWA7gyLqAGfJah6+TqGc7lnVUd75K+alyWS6oHKJi
	V8AuhqT0bN4rENsLPyOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2aA-0000000B2OV-0KYi;
	Tue, 22 Dec 2026 16:19:22 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2Zg-0000000B1uT-0fXk
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:18:53 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso509256f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 08:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956330; x=1798561130; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O9vHUQWouopqqZxORgubTX8nCsn0ubLPm8o1MiKi3Ek=;
        b=Bi5MvdS5Tn9jX0a3qSwFiOe2NJVuV7MCmJg+Wkm0VzpXK8xF3hFkM1xRil5yqB6Uby
         IwGSeXoQbzCKv0RRyln+LN/kO36TMySBwQO+mNeFjSOTQoOfduRio44D1L1QDmfMAwyO
         YhJMkuSFGvj+hjYsODxiI06Qabrd7z16bh5xVXzg7dFDKMYod7uPnc8i8fqd1EnDipxd
         OLUAjIAUmIGlcBptkD/Uwcg9JW886CCIsFCzlBsR9UzpZn06Yj3qo2cSvdOQ8CpDOe+W
         HI27a6EXH7T5VrflG4jL6RPQZTtzDEo9jG3tQJsOm+Tp+wx3XfhOxb1Dj94NH4j710QY
         Ksrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956330; x=1798561130;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O9vHUQWouopqqZxORgubTX8nCsn0ubLPm8o1MiKi3Ek=;
        b=yMMGkKoMH+aP2pM7uIGwCWDzViUmzkodOa/X+ylZxAn5/HVOnTdMNosyzH8ZdkSHkU
         cKd0PLwsVfb0Yy+Cl2P3W+ZVC4rlyZirw2dCo4ozNT9mQOzBc6/ZsNSgKAri6eHTi5R1
         OrubbIkJm8QMMGa6xM04b/pzQKgqo+t/drJjwk+DgGTJou+6zKAEX/U6kP54J4DfOCzq
         BuxZ3Wv/IgaA0KlvQn99C8Xt8TbX9PTxANYo2kUHs9q8Xb1CGTk6Fm4uNWeEXgxjSq6t
         gP88BKJBFG5gPB5y5gjoN1d8fptCaDnwH38/J8rqYv6zHv1LDOc9dFxb+D6Ogsv0DP74
         crPw==
X-Forwarded-Encrypted: i=1; AL+hErFILNXHByYJ5+qS/aoDOrFFiWZ1i+WSlkOR7xjR3agF02HI4SAzX7F5o7F/f77au2DlnV7ST9PGfEXShjTG7dLt@lists.infradead.org
X-Gm-Message-State: AB4q+uFX02DVVNHTL/ZTxZI4eKrzXmQcFp6MTg2LVzP8YRRwt4rDomQZ
	GxJXB/8ucxBkIaEAcpF7B+us1O1PpFn8PI0fyCE8P1oj6/GaVcjGmjOu
X-Gm-Gg: AZFdTZe+NsQMhVzNSfnf63vcqYCWzq6YmycXGUPnMgv+0L99u2BYw27bL0yHlUP9eko
	mFXD9akU2WfWI7osl6qF/Lelf/ozbE2rduAlWHdCMOSk19mqPiNXYF5rDnX10J8Rb7Au8TZG5nw
	cbHcO4CE6equIG0LVqB8n2E65rfdp3vEQqlX9YmBBlnQtNOon0vOnbNzG0BGfwNBVA1mLRMtxgE
	6r56lsk0z1vMCHa+IVqMT8bk10gsvGDFHpDGKj09+rSpYMV+4KsdZsEyJuWx/hTkKcWkp9XF1uU
	FoQIKPUid15mosi+743BWg2+tLpYW65GNUk/DwGY2ZVNRHaRo73DQYYJPrTXq5qTP0ChBHtZykf
	SUvjwN6UP5u2s8XP93dG6mJTwXAYrzk3h09cQLSMMfDPYXyElrRWNi8PnPAAl8Nr6KWGf13L6q7
	Fk7dV0G6U0scTq5hc1sj2htOucyPIeB9gloWMp1+6hPD8hFchFU2eO+Rkyl6dABO5rCydzm4ose
	JEJ4HHIpQCPkWR6VQ/xWOz6OLeCeKGuqxSvcKVbpWGU0hVFOEOZ++jkFBRkTJwY3+8Hldl39hgK
	EA/1oIkPPenxH+B1+FmbaRB1pHmAVtM4um41Oh8us+/X6LOrn+tDMkolt6Oa8/Tb7c/nXc7mKhh
	GKxhr6mRtCaZ+WDuUCzJRO11m
X-Received: by 2002:a05:6000:1889:b0:4a6:60b2:afed with SMTP id ffacd0b85a97d-4f0066a8a8amr4776356f8f.11.1797956330445;
        Tue, 22 Dec 2026 08:18:50 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.18.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:18:50 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:03 +0100
Subject: [PATCH net-next v27 07/15] net: sfp: support deferred module
 insertion
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phylink-generic-pcs-v27-7-b8ad23a7bcc1@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6105; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=IpRI5xtKm6z8dPfIUrucczUi0e8d4S4CS00V3PrOkPk=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLBQis1Maam5v1+7E1B/0Rhxe/c4xUZ8paD8
 yiWUpRK+GeJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwQAKCRCsAB0Jrb/q
 16BTB/4tuu8yuWbjDYTRxr4JpiR4DfQvh3i/NTSaTvB2WJ9PUsvxIwF3kMV55w68SxPWgyv0TP2
 LrHG8qVADBIv47LrYMoETf1Xsadphfbw1kNU7a3UJAr9CiTI3KriB/ow+D5j4mf8XDLDGk+8D0d
 FSBHZQ2ES1yJEFjqqu7gBOCNS5K2bnOJKX++PnwyAwJ3o+9+ZHzBmN82J/Oldpykmkoj6AJd6bd
 GC8sRGS+FD3BvUHDuy4roS0+64JQxq4FR5MVr7Wn6PqXSAknTH+nxTj6Mu8rZ5bqDK3pPJRRb7s
 S2DvWoqfnCzJn74HI5fh3CZ23fUq+AJpqhzjIy9tcjTnm3co
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081852_246745_3D4EE55C 
X-CRM114-Status: GOOD (  24.00  )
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

Add support for deferring SFP module insertion when the upstream
device needs a dependency that is not yet available. If module_insert()
returns -EAGAIN, keep the module in SFP_MOD_WAITDEV with its transmitter
disabled. Other insertion errors still move the module to SFP_MOD_ERROR.

Add sfp_upstream_retry_module() to let the upstream retry insertion
once the dependency becomes available. A successful retry continues
through the normal module power and link startup sequence.

This is needed by phylink when an optical SFP is inserted before the
PCS provider for its host interface registers.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/sfp-bus.c | 16 ++++++++++++++++
 drivers/net/phy/sfp.c     | 17 +++++++++++++++++
 drivers/net/phy/sfp.h     |  1 +
 include/linux/sfp.h       | 10 ++++++++--
 4 files changed, 42 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/sfp-bus.c b/drivers/net/phy/sfp-bus.c
index 8679d27bf1ba..66ac02f91bc0 100644
--- a/drivers/net/phy/sfp-bus.c
+++ b/drivers/net/phy/sfp-bus.c
@@ -563,6 +563,22 @@ void sfp_upstream_stop(struct sfp_bus *bus)
 }
 EXPORT_SYMBOL_GPL(sfp_upstream_stop);
 
+/**
+ * sfp_upstream_retry_module() - Retry deferred module insertion
+ * @bus: a pointer to the &struct sfp_bus for the module
+ *
+ * Ask the socket to retry insertion of a module whose upstream
+ * module_insert() callback returned -EAGAIN. Call with RTNL held.
+ */
+void sfp_upstream_retry_module(struct sfp_bus *bus)
+{
+	ASSERT_RTNL();
+
+	if (bus->registered && bus->socket_ops->retry_module)
+		bus->socket_ops->retry_module(bus->sfp);
+}
+EXPORT_SYMBOL_GPL(sfp_upstream_retry_module);
+
 static void sfp_upstream_clear(struct sfp_bus *bus)
 {
 	bus->upstream_ops = NULL;
diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
index b667cf4db1b3..1a5504ba86e9 100644
--- a/drivers/net/phy/sfp.c
+++ b/drivers/net/phy/sfp.c
@@ -43,6 +43,7 @@ enum {
 	SFP_E_DEV_DETACH,
 	SFP_E_DEV_DOWN,
 	SFP_E_DEV_UP,
+	SFP_E_UPSTREAM_RETRY,
 	SFP_E_TX_FAULT,
 	SFP_E_TX_CLEAR,
 	SFP_E_LOS_HIGH,
@@ -111,6 +112,7 @@ static const char * const event_strings[] = {
 	[SFP_E_DEV_DETACH] = "dev_detach",
 	[SFP_E_DEV_DOWN] = "dev_down",
 	[SFP_E_DEV_UP] = "dev_up",
+	[SFP_E_UPSTREAM_RETRY] = "upstream_retry",
 	[SFP_E_TX_FAULT] = "tx_fault",
 	[SFP_E_TX_CLEAR] = "tx_clear",
 	[SFP_E_LOS_HIGH] = "los_high",
@@ -2841,6 +2843,10 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
 		sfp_sm_mod_next(sfp, SFP_MOD_WAITDEV, 0);
 		fallthrough;
 	case SFP_MOD_WAITDEV:
+		if (event != SFP_E_TIMEOUT && event != SFP_E_DEV_ATTACH &&
+		    event != SFP_E_UPSTREAM_RETRY)
+			break;
+
 		/* Ensure that the device is attached before proceeding */
 		if (sfp->sm_dev_state < SFP_DEV_DOWN)
 			break;
@@ -2848,6 +2854,8 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
 		/* Report the module insertion to the upstream device */
 		err = sfp_module_insert(sfp->sfp_bus, &sfp->id,
 					sfp->quirk);
+		if (err == -EAGAIN)
+			break;
 		if (err < 0) {
 			sfp_sm_mod_next(sfp, SFP_MOD_ERROR, 0);
 			break;
@@ -3109,6 +3117,14 @@ static void sfp_stop(struct sfp *sfp)
 	sfp_sm_event(sfp, SFP_E_DEV_DOWN);
 }
 
+static void sfp_retry_module(struct sfp *sfp)
+{
+	mutex_lock(&sfp->sm_mutex);
+	if (sfp->sm_mod_state == SFP_MOD_WAITDEV)
+		__sfp_sm_event(sfp, SFP_E_UPSTREAM_RETRY);
+	mutex_unlock(&sfp->sm_mutex);
+}
+
 static void sfp_set_signal_rate(struct sfp *sfp, unsigned int rate_kbd)
 {
 	unsigned int set;
@@ -3207,6 +3223,7 @@ static const struct sfp_socket_ops sfp_module_ops = {
 	.detach = sfp_detach,
 	.start = sfp_start,
 	.stop = sfp_stop,
+	.retry_module = sfp_retry_module,
 	.set_signal_rate = sfp_set_signal_rate,
 	.module_info = sfp_module_info,
 	.module_eeprom = sfp_module_eeprom,
diff --git a/drivers/net/phy/sfp.h b/drivers/net/phy/sfp.h
index 19fe29d844a1..de0b89f6fbca 100644
--- a/drivers/net/phy/sfp.h
+++ b/drivers/net/phy/sfp.h
@@ -20,6 +20,7 @@ struct sfp_socket_ops {
 	void (*detach)(struct sfp *sfp);
 	void (*start)(struct sfp *sfp);
 	void (*stop)(struct sfp *sfp);
+	void (*retry_module)(struct sfp *sfp);
 	void (*set_signal_rate)(struct sfp *sfp, unsigned int rate_kbd);
 	int (*module_info)(struct sfp *sfp, struct ethtool_modinfo *modinfo);
 	int (*module_eeprom)(struct sfp *sfp, struct ethtool_eeprom *ee,
diff --git a/include/linux/sfp.h b/include/linux/sfp.h
index 5c71945a5e4d..7fd4ebf1c74f 100644
--- a/include/linux/sfp.h
+++ b/include/linux/sfp.h
@@ -550,8 +550,9 @@ struct sfp_module_caps {
  * @detach: called when the sfp socket driver is unbound from the upstream
  *   (mandatory).
  * @module_insert: called after a module has been detected to determine
- *   whether the module is supported for the upstream device.
- * @module_remove: called after the module has been removed.
+ *   whether the module is supported for the upstream device. Return
+ *   -EAGAIN to defer insertion until sfp_upstream_retry_module() is called.
+ * @module_remove: called after a successfully inserted module is removed.
  * @module_start: called after the PHY probe step
  * @module_stop: called before the PHY is removed
  * @link_down: called when the link is non-operational for whatever
@@ -588,6 +589,7 @@ int sfp_get_module_eeprom_by_page(struct sfp_bus *bus,
 				  struct netlink_ext_ack *extack);
 void sfp_upstream_start(struct sfp_bus *bus);
 void sfp_upstream_stop(struct sfp_bus *bus);
+void sfp_upstream_retry_module(struct sfp_bus *bus);
 void sfp_upstream_set_signal_rate(struct sfp_bus *bus, unsigned int rate_kbd);
 void sfp_bus_put(struct sfp_bus *bus);
 struct sfp_bus *sfp_bus_find_fwnode(const struct fwnode_handle *fwnode);
@@ -635,6 +637,10 @@ static inline void sfp_upstream_stop(struct sfp_bus *bus)
 {
 }
 
+static inline void sfp_upstream_retry_module(struct sfp_bus *bus)
+{
+}
+
 static inline void sfp_upstream_set_signal_rate(struct sfp_bus *bus,
 						unsigned int rate_kbd)
 {

-- 
2.55.0


