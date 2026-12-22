Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAE6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FXvp/uHs;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=j7L9tBxe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RmWfSN1VrnYf+SG685kZO1dYx3HKylNvQyvy2kXCXxM=; b=FXvp/uHshgrXaG
	Rrb28DaClB4G1E9EYyCUZFVjwCWppo32mYMeBv8tDmplBldhAn/yU4J8ftnmNlBdcs+/DcTrawZ3Z
	PFOLS3CVgBdQBqhEQKCfqYyUnG48aPHKPXK53V9iX+rSb4HtXVdz1LGtWzLDh3KmjigrN5bxMfDjC
	seM8VodHuJCHl9Exxw6Ij+iHBJrtb7P5/vAOCNk8J2pw87hx7VZ2keFdkXOmBMC6xcZam9E8jX1et
	vc5ZrTo/cYadppZruRZjZ2w8DSbAvi0sbGXKly1gKpdh4LavR4up73fnjywMGXzE51bD+K9JfRVdR
	8+yLdyQv42T4XkW+ZCuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg31s-0000000B81v-1oXb;
	Tue, 22 Dec 2026 16:48:02 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg31C-0000000B7U3-3Uh0
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:47:29 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2A2014E41A4A;
	Tue, 22 Dec 2026 16:47:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E8CCD602E5;
	Tue, 22 Dec 2026 16:47:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6EEAA103C1A0C;
	Tue, 22 Dec 2026 17:47:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797958034; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=RmWfSN1VrnYf+SG685kZO1dYx3HKylNvQyvy2kXCXxM=;
	b=j7L9tBxeknuzacCimYRcSMRuVXQD9MjJYbNG5a8d82Y3k7ODGe7XpwUvVlMrbHMyxs5oJA
	KoETVERDLGZPLssqz0oMbhEpsNzKQBWyzZD21wcrXdB2Q7fPUqHGlZJr7nIMhWNj2m0htg
	fWnspqvu5BF187LegfhIHxbYcMtaV9YnTCij8LSiRD2NTK0pnRjI7UyQfgtmYxFCZhPxd9
	Ene0T53L3m+Jr1RwxUIZ+Al+ImyjUKSQpYotus5cCicKKhPhgowaAGiueNo88vJQeMi4iU
	7xgzgc8YF5Nd3FSCB6PrxLN0RPzyZzCL15MsDv5L4UAKiccMfkeV6OY3127oKQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:55 +0100
Subject: [PATCH v4 22/22] phy: cadence-torrent: allow forcing a PHY
 re-configuration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phy-cadence-torrent-ng-v4-22-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_084719_162742_94B4CAFB 
X-CRM114-Status: GOOD (  21.86  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In case the Torrent PHY was configured by the bootloader, the driver
currently detects it as "already configured" and skips configuring it
at probe, relying on the bootloader's programming. While this is
usually desired, it can be useful to be able to reconfigure the PHY
completely.

Add a module parameter that, when set, ignores the "already configured"
state at probe and always re-configures the PHY from scratch. To do so,
the APB reset is pulsed so the PHY registers revert to their default
values before the whole PHY is reconfigured, which is convenient for
debugging and for platforms where the bootloader configuration cannot
be trusted.

The APB reset line is optional in the device tree, so when it is not
available the pulse is a no-op. There is no register to trigger a reset
that would restore the default values, so the driver then relies on the
bootloader having left the registers in a compatible state.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 70bc6952e7ac..3585650b9ded 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -21,6 +21,11 @@
 #include <linux/platform_device.h>
 #include <linux/reset.h>
 
+static bool tp_force_reconfigure;
+module_param_named(force_reconfigure, tp_force_reconfigure, bool, 0444);
+MODULE_PARM_DESC(force_reconfigure,
+		 "Always re-configure the Torrent PHY at probe, even if already configured.");
+
 #define DEFAULT_NUM_LANES	4
 #define MAX_NUM_LANES		4
 #define DEFAULT_MAX_BIT_RATE	8100 /* in Mbps */
@@ -5116,7 +5121,7 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	struct phy_provider *phy_provider;
 	const struct tp_init_data *init_data;
 	struct device_node *child = NULL;
-	bool already_configured;
+	bool already_configured = false;
 	int ret;
 
 	/* Get init data for this PHY */
@@ -5178,6 +5183,13 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	if (ret)
 		goto cleanup;
 
+	/*
+	 * Pulse the APB reset so the PHY is reconfigured from a clean state.
+	 * Ignore the returned error: the APB is deasserted right after.
+	 */
+	if (tp_force_reconfigure)
+		reset_control_assert(tp_data->apb_rst);
+
 	/* Enable APB */
 	ret = reset_control_deassert(tp_data->apb_rst);
 	if (ret)
@@ -5193,7 +5205,13 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	if (ret)
 		goto cleanup;
 
-	already_configured = tp_is_already_configured(tp_data);
+	/*
+	 * When forced, ignore a configuration left by the bootloader and always
+	 * re-configure the PHY from scratch.
+	 */
+	if (!tp_force_reconfigure)
+		already_configured = tp_is_already_configured(tp_data);
+
 	if (!already_configured) {
 		bool ref_clk_changed = false;
 

-- 
2.56.1


