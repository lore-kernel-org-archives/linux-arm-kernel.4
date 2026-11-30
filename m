Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF9F606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hrVRZkWt;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=U30xshJP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PppPatvj2JXm3LEHpw7zclF5P2teQXFO38NpubCUG+U=; b=hrVRZkWtnddjCo
	UPpOaqNGbIJVzp/Y5gNAZzxE33MnZB0hfQmxJfFYt8RaYGh4FM6YQO20RcrBwN7/6yxXLXkGsQLnx
	SSAYZ7Xv+XEq97trL/U8FU+fmSNdzUmnNncnufaWLLKxTQkLbT53hfGnLYq8rNGabH0yREiSfrSGM
	VgyfOzyYReMiF7jYkY4psgn/OcCKsMCFq53W0DGlXL0/lDBp0n7H7CEJ8UlmK6L4cSSGla0PVMxcO
	pJX9CNNHfkF5uYPFFmoHc/qryjKFa5Cb31jzry0eC8M8d2mH9pvG7J0RPjGAwtnwhBLMtZCPOCuXG
	0Hr6t9tDCq691QvgTAaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2hj-00000004wzV-2861;
	Mon, 30 Nov 2026 14:50:07 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2hV-00000004wun-3PLR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:49:54 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1EFF5169C;
	Mon, 30 Nov 2026 06:49:50 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 43A843F7D8;
	Mon, 30 Nov 2026 06:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796050192; bh=I2T84YhFm8dFl7fBkiRei4frqMuHli/rloV3li2Mixo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=U30xshJPAMktnF2jaA6sU1OqTLmipa9ncI947xuJVbUOGOF98WZXk9Dd8eVLe2WtJ
	 ysxjQ0kGVY113oHV9WcKQVZTJzRiFkKFJKF/x1zpq53Ju64bd6ukGpm8Cx/rc2OoiE
	 4roOKHjUTZ9AF6/5uPBYnHvhmq8x0HoJBXA4uTyY=
From: Cristian Marussi <cristian.marussi@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@kernel.org,
	philip.radford@arm.com,
	lui2012qwq@gmail.com,
	Cristian Marussi <cristian.marussi@arm.com>
Subject: [PATCH v3 3/3] firmware: arm_scmi: Ensure no reboot notifier is registered on suspend
Date: Mon, 30 Nov 2026 14:49:24 +0000
Message-ID: <20261130144924.343166-4-cristian.marussi@arm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130144924.343166-1-cristian.marussi@arm.com>
References: <20261130144924.343166-1-cristian.marussi@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_064953_896257_79EE288A 
X-CRM114-Status: GOOD (  14.12  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register a reboot notifier only when the platform originated notification
payload embeds a non-zero timeout field and the requested transition is a
shutdown or a reboot/reset since it does not make any sense to register a
reboot notifier when a suspend transition is requested: it would never be
called and it could intefere badly with the forceful workers.

Fixes: 2c4b97fee94a ("firmware: arm_scmi: Add SCMI System Power Control driver")
Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>
---
 drivers/firmware/arm/scmi/scmi_power_control.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/firmware/arm/scmi/scmi_power_control.c b/drivers/firmware/arm/scmi/scmi_power_control.c
index c4db5ed6c53f..72560f158a5f 100644
--- a/drivers/firmware/arm/scmi/scmi_power_control.c
+++ b/drivers/firmware/arm/scmi/scmi_power_control.c
@@ -241,7 +241,13 @@ static void scmi_request_graceful_transition(struct scmi_syspower_conf *sc,
 {
 	unsigned int adj_timeout_ms = 0;
 
-	if (timeout_ms) {
+	/*
+	 * Note that by the SCMI specification this field should be considered
+	 * valid ONLY for graceful shutdown requests.
+	 *
+	 * Make sure to ignore any buggy firmware requests.
+	 */
+	if (sc->required_transition < SCMI_SYSTEM_POWERUP && timeout_ms) {
 		int ret;
 
 		sc->reboot_nb.notifier_call = &scmi_reboot_notifier;
@@ -342,7 +348,7 @@ static int scmi_userspace_notifier(struct notifier_block *nb,
 	sc->required_transition = er->system_state;
 
 	/* Leaving a trace in logs of who triggered the shutdown/reboot. */
-	dev_info(sc->dev, "Serving shutdown/reboot request: %d\n",
+	dev_info(sc->dev, "Serving shutdown/reboot/suspend request: %d\n",
 		 sc->required_transition);
 
 	scmi_request_graceful_transition(sc, er->timeout);
-- 
2.54.0


