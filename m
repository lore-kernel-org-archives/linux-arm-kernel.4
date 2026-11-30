Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A915606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TD3XF6D/;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eA1sEwe4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sTnmjg/VDDJgToCzZdwnZqFMipmS7h7V5GQNSdDDCVY=; b=TD3XF6D/DluPI3
	nU4lr4MC6UCZbpMvsdsHt6HmVbCvp0FWoYjpionHzVPPo2RNHzJ1SQvP1n+iKVPpl0JmKdsoiS8zX
	l3xSkoJY/lhPk8KE//PcHjPejLw9rzdhbqNLPtFkM259CVbn/1Z3aZ5kqgsFumLPiChxlA1bKwgiy
	zdXInWHtmuNNLE/+lgWlzFUakkk84igL6hkeIFgHUSZ4T225CazHGO7JB7cLWVo0GoCrYu9BOB5Sj
	Th1AzOdxFNWcm8s5y+AhvgFD4WKgByKiMTMozwTMCLoTkPvTfhBmn5vbblcDIAv1ZcBgH+NeT4n87
	RXAUQsAfKwm9zj7F9xoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2hV-00000004wuc-0ucU;
	Mon, 30 Nov 2026 14:49:53 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2hR-00000004wtH-0nik
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:49:51 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 717451595;
	Mon, 30 Nov 2026 06:49:45 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5DB643F7D8;
	Mon, 30 Nov 2026 06:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796050188; bh=oOTh7Tg7PyTyrsOHfuW5eYxqQS95t1pI4XQPQPnaA9M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=eA1sEwe4PKMj6eKtKol44rh6b/s9LRtxSKvxC5hXqmF4ti9S6OumztJ+B/OieBNwX
	 s0CX3Vhkr+whIZrWYkTpwGiD885ftUqi5Za6l8MT+c8DYFf2GMpAegw+EhPmTPyDcc
	 2jxB737+7apVXE1aXTtdtNtk/tC3RPOw22slCh6I=
From: Cristian Marussi <cristian.marussi@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@kernel.org,
	philip.radford@arm.com,
	lui2012qwq@gmail.com,
	Cristian Marussi <cristian.marussi@arm.com>
Subject: [PATCH v3 1/3] firmware: arm_scmi: Avoid deadlocks between reboot notifier and forceful work
Date: Mon, 30 Nov 2026 14:49:22 +0000
Message-ID: <20261130144924.343166-2-cristian.marussi@arm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130144924.343166-1-cristian.marussi@arm.com>
References: <20261130144924.343166-1-cristian.marussi@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_064949_305172_2FEE2A52 
X-CRM114-Status: GOOD (  12.21  )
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

When an ongoing reboot is detected scmi_reboot_notifier() cancels the
scheduled pending delayed work by calling cancel_delayed_work_sync():
this is done while holding sc->state_mtx which is also taken by the
worker is trying to synchronously cancel.

Such locking, though, guarantees mutual exclusion between the conflicting
activities carried on by the two threads, but it is in turn leading to an
ABBA deadlock with the internal reboot notifier locking.

Stop synchronously waiting for the cancellation so as to avoid deadlock
and temporarily drop state_mtx while unregistering the reboot notfier.

Fixes: 2c4b97fee94a ("firmware: arm_scmi: Add SCMI System Power Control driver")
Reported-by: Chengyu Liu <lui2012qwq@gmail.com>
Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>
---
v2 --> v3
 - drop mutex before unregistering reboot notifier
 - use dev_warn() to log forceful transititon
---
 .../firmware/arm/scmi/scmi_power_control.c    | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/scmi_power_control.c b/drivers/firmware/arm/scmi/scmi_power_control.c
index e791a206768c..0be9ca01e3fe 100644
--- a/drivers/firmware/arm/scmi/scmi_power_control.c
+++ b/drivers/firmware/arm/scmi/scmi_power_control.c
@@ -140,7 +140,7 @@ static int scmi_reboot_notifier(struct notifier_block *nb,
 
 	if (sc->state == SCMI_SYSPOWER_REBOOTING) {
 		dev_dbg(sc->dev, "Reboot in progress...cancel delayed work.\n");
-		cancel_delayed_work_sync(&sc->forceful_work);
+		cancel_delayed_work(&sc->forceful_work);
 	}
 	mutex_unlock(&sc->state_mtx);
 
@@ -188,12 +188,22 @@ static void scmi_forceful_work_func(struct work_struct *work)
 	dwork = to_delayed_work(work);
 	sc = dwork_to_sconf(dwork);
 
-	dev_dbg(sc->dev, "Graceful request timed out...forcing !\n");
 	mutex_lock(&sc->state_mtx);
-	/* avoid deadlock by unregistering reboot notifier first */
-	unregister_reboot_notifier(&sc->reboot_nb);
-	if (sc->state == SCMI_SYSPOWER_IN_PROGRESS)
-		scmi_request_forceful_transition(sc);
+	if (sc->state == SCMI_SYSPOWER_IN_PROGRESS) {
+		mutex_unlock(&sc->state_mtx);
+		/*
+		 * Avoid deadlock by unregistering reboot notifier first
+		 * while NOT holding state_mtx.
+		 */
+		unregister_reboot_notifier(&sc->reboot_nb);
+		mutex_lock(&sc->state_mtx);
+		/* Re-evaluate current state after mutex re-acquired */
+		if (sc->state == SCMI_SYSPOWER_IN_PROGRESS) {
+			dev_warn(sc->dev,
+				 "Graceful request timed out...forcing !\n");
+			scmi_request_forceful_transition(sc);
+		}
+	}
 	mutex_unlock(&sc->state_mtx);
 }
 
-- 
2.54.0


