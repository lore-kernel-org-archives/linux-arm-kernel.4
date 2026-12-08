Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F2A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=37JAo0EP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLu8v8sE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xZwQbKiYPINFt10McNO5HjjRcEvxZdy05a8WHc+F73Q=; b=37JAo0EP00ilTl
	6+5+HmKkv64+IGfjOuF7eticiDlnUZj8F0NdX403w0kxP1g3+9VmV73h0MBSRZdd/3ENveN4awy/N
	zFSTAoMEaEnoU74ktoQmXzyGXV6HeESAhz8hOCD0Xd5SAf8nYeBF1RZqFfJ0JTRqXmkl5w/LQYG3b
	TeXGnrPU37HLjCUOpm1qh9GREPqyc7RyJBX85mj3v1Es2o8lvDz2iDEtDs2M5rbNZi6qbTaKHzDoc
	Cr/4RUvPqc9sNLNSrvb+oghkfmEaaGWEIs6KU4qrjBaiWZouBBddm8BaZB5Oq4go6Nh7SBi/qzqAU
	8IhZG6FMQAmOdwH2lQaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavan-0000000980H-0xfF;
	Tue, 08 Dec 2026 13:50:53 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavZk-000000097Jt-4Al5
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:49:53 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so38317975e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 05:49:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737785; x=1797342585; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xZwQbKiYPINFt10McNO5HjjRcEvxZdy05a8WHc+F73Q=;
        b=iLu8v8sEnW2mM8bwxaZ+pIFfhpycMQv2ahB3Wk8nNDaqUcQzp6M1nr61WeRkopTOa6
         1NIchEFfFHzItQcfGRP52lluecEdHgF/j+bAkyUUZX0CL97WWCTKW01rWHlJacsnmYX9
         Zq0fQPksyWxCnMqV0n0hLoaSwxBIooKr6MjjIXW1xiRlr23aCLA3HnWJQUlBDFZdepMO
         jSLSOng6LR83uyRnWzM5XS00XBCglk67AgY9IfGxmIElRpjr9DnKff3hlhxt4Pnl8te9
         Cq6Rd6BYsXWbpuQcMehGrEC1M3EcRauGzP6zk7gs2QTAZ5KQtT5GoyPLN1mNg0MF3OV2
         3TZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737785; x=1797342585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xZwQbKiYPINFt10McNO5HjjRcEvxZdy05a8WHc+F73Q=;
        b=TAM/REPFfOANrzgSiJrrRs4DUp2+6sX4R9VFri7ofrJr5at1gecqUzjmi+eHHKJ+AE
         zs1zGzjUibEK7IloJkiityf83TidVgub7SAcW2ZNk+HZsIpcXzRXJZOz/2NfloRXZisa
         A0W+k7dFNDUJ6jj5CKi9C1ieRGdNYoPTZhsuUFpoOXBdc2RFW8JsFXsIXv7K4zZzIRqb
         c1emidNSxw/KGPQBqygoaSkzCGnm8BfneOot5UVTageIuxut08oKbS572rrd4qcqLzRq
         2YgctV1xBHnV2eQYvsuKTyw8q4FtZ1s7znzpH1GPsMi8E88+5fXqQDzxD9qgk3OODkFc
         dYwQ==
X-Forwarded-Encrypted: i=1; AL+hErGteeQfsqOlIVeHpEoEgD4NfuDiOrAbaRTKt5wmGdMyEGcKjZ/RU8xP0plxcm/BHV+toFQxEXRbI6PuCxXBFctN@lists.infradead.org
X-Gm-Message-State: APuU4Z+sRCqmhePl8VvE62qirGGDZtLreda6u3gd9cXmBhlWAnq+ROHL
	r7WQQGPjHnR+lf/4GWEOBb71MhBpceySfQkiJHkOEWyrqyQ+6bLBc0f3
X-Gm-Gg: AZFdTZfL56/SYD4nPKSs0edSSjdZplsNzGYxGDORNsG8ijpWk4N2R3s+HPdgzMiw1b9
	2xNnXuPAuNRJKH5Ws2uledQg0yyO2NVoEO6GQJFUDaWJaAuquj8hB+7A5Wjx7UltRJP9hg3tl65
	t1iKXWo3O17iPlmKdapXo4HSULKrLVoNql0IlVuE00/asX+MW9c1grQYGCr+cfzevFLJL74j6IR
	HGODeitls5mc7Iptun+0kHRBeQMNcOFNtg6GnqmI9rZEqyDm0GMCz68RL+RkUOl6n229Tigjoj9
	FzEa0w7C60t7fC7xAbCHAhI6BuG8ZHX+wjLTMSAd3gNLC0Dde3oLaBywURwp3U4u7kEMX6Mtetr
	rDMta01TSnrJpz2SC61k+VCxqadrVnj3YFlFpkGj28keLMH88X4n5rwfLjiJZfMv84P1K9PSFRB
	/jd+pMvgY5qlUtUzr+KYcwqs7vWw4/mmeXdo5MqKsfEfoV7B5aw5G5Gl9iykbJCVrVzX9LmogV+
	yHe4bDzItVUQmqwJ9R+TQ59LFM+r/NXn0LEPJHdL9DUGDdRaTHzvHHDh0OMDOBQ4RUY2uhv274i
	Uk8NYL0mI8Rr5ricfDchJ46alp+CVbou0TFAxQAffals6uHVtOePEcxfAGwIcmcfz3a87wTPoB6
	1YB3KdbX7T0fJVhyPiw==
X-Received: by 2002:a05:600c:310f:b0:4bb:aa4f:c022 with SMTP id 5b1f17b1804b1-4bbeb6caa00mr296478525e9.2.1796737785342;
        Tue, 08 Dec 2026 05:49:45 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:44 -0800 (PST)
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
Subject: [PATCH net-next v24 07/15] net: sfp: support deferred module insertion
Date: Tue,  8 Dec 2026 14:49:01 +0100
Message-ID: <20261208134922.236684-8-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_054949_774843_D3C3B8C5 
X-CRM114-Status: GOOD (  24.12  )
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
index 915156743701..e5ddd62318bf 100644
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
@@ -2823,6 +2825,10 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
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
@@ -2830,6 +2836,8 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
 		/* Report the module insertion to the upstream device */
 		err = sfp_module_insert(sfp->sfp_bus, &sfp->id,
 					sfp->quirk);
+		if (err == -EAGAIN)
+			break;
 		if (err < 0) {
 			sfp_sm_mod_next(sfp, SFP_MOD_ERROR, 0);
 			break;
@@ -3091,6 +3099,14 @@ static void sfp_stop(struct sfp *sfp)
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
@@ -3189,6 +3205,7 @@ static const struct sfp_socket_ops sfp_module_ops = {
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


