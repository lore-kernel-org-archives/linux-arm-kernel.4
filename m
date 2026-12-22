Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E715F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 01:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hQyUDxTF;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=OF3OvF7j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ws2f8jEEQuELA+rPkJ6PPmyOC7LswRcAWodYMetUs1c=; b=hQyUDxTFv+yOMMNnjUqxfsvpnn
	K4e2gnnFBWUmGtdauOAkoUrkHXsAiFsfLsZ0O5rRqaXPI+fUe9QEwx7LaEp48dlQay376hYzQu1ZY
	pyAB0r/SqFb1qXfywtV8ihisTZl3N4OGm9ZDzMmsdKCmo9DoWaS9mWTOoDvX6jR9eQ61p3SFBsYg3
	WGtScyYNDg6ti1Uda7QG0brLir9DJh6I6Iw+6/yMC7VV5E8c9+v22XFC9hy8YH+bF8Kv5Cd0abzmv
	8kaSTA2nYAtBCYzee9tTJOX/yQhZ/dnUnuddANpUuQJJhP6x17DlEnsTZ76qTzvzhNvhPZ6Z6+kvg
	vybWcSEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfokV-00000009R8Z-2XtF;
	Tue, 22 Dec 2026 01:33:07 +0000
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net ([46.101.248.176])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfokP-00000009R84-3bVn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 01:33:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=ws2f8jEEQuELA+rPkJ6PPmyOC7LswRcAWodYMetUs1c=;
	b=OF3OvF7jfRNe0DPK0kk5MxggZmLa1bBmbqnIv55c959/PANm7GyzUw5SxW28mv
	AQhaLXkLaSo85o5ndLCN5aiwXYTqCFBZKIM0A0LgQB2ec6xQ+SGgBb6sXKCrMrU8
	JDEopdn5DCmE5d1/zBqVycMKCVbxzCgsd5YqGgdhkWXyk=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgDXzBdH0ylrkwmMAA--.30622S2;
	Tue, 22 Dec 2026 09:32:56 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wDHzl5F0ylr_+YcAQ--.2827S2;
	Tue, 22 Dec 2026 09:32:54 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Cristian Marussi <cristian.marussi@arm.com>, arm-scmi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH] firmware: arm_scmi: fix state_mtx deadlock in reboot notifier
Date: Tue, 22 Dec 2026 09:32:53 +0800
Message-ID: <179790317337.243262.6633818325144936239@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: Bw4BCgDXzBdH0ylrkwmMAA--.30622S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxGw13CFyxJFyxZw43tF1kKrg_yoWrZFWxp3
	Z5Ga9rJwsYq3y5Xr9Ivr4UZFy0gFnrGw4DAryfGasrZan8trnxK3y8KFyrKa15Grn2qryS
	qw48X34kCr45CaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkab7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8E
	rcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4UJVWxJr1lIxAIcVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07jdqXLUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcJCGspRzUN-QAAsE
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_173302_581739_C69ABD2C 
X-CRM114-Status: GOOD (  14.58  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

scmi_reboot_notifier() acquires sc->state_mtx and, upon matching a
reboot or power-off notification, calls
cancel_delayed_work_sync(&sc->forceful_work) while still holding
sc->state_mtx.  Meanwhile, scmi_forceful_work_func() acquires
sc->state_mtx before calling unregister_reboot_notifier() and
scmi_request_forceful_transition().  If forceful_work begins executing
before scmi_reboot_notifier() cancels it, both paths deadlock on
sc->state_mtx.

In addition, scmi_reboot_notifier() runs under the reboot notifier
chain's read lock, while scmi_forceful_work_func() calls
unregister_reboot_notifier(), which takes the chain's write lock;
calling unregister_reboot_notifier() unconditionally from forceful_work
while scmi_reboot_notifier() waits in cancel_delayed_work_sync() would
also deadlock on the notifier rwsem.

Transition sc->state from SCMI_SYSPOWER_IN_PROGRESS to
SCMI_SYSPOWER_REBOOTING under sc->state_mtx in both paths, release
sc->state_mtx before calling cancel_delayed_work_sync(), and only
unregister the reboot notifier and trigger the forceful transition when
scmi_forceful_work_func() performs the state transition itself.

Fixes: 2c4b97fee94a ("firmware: arm_scmi: Add SCMI System Power Control driver")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 .../firmware/arm_scmi/scmi_power_control.c    | 32 +++++++++++++------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/drivers/firmware/arm_scmi/scmi_power_control.c b/drivers/firmware/arm_scmi/scmi_power_control.c
index e791a206768c..86b33655cf2e 100644
--- a/drivers/firmware/arm_scmi/scmi_power_control.c
+++ b/drivers/firmware/arm_scmi/scmi_power_control.c
@@ -121,28 +121,35 @@ static int scmi_reboot_notifier(struct notifier_block *nb,
 				unsigned long reason, void *__unused)
 {
 	struct scmi_syspower_conf *sc = reboot_nb_to_sconf(nb);
+	bool cancel_work = false;
 
 	mutex_lock(&sc->state_mtx);
 	switch (reason) {
 	case SYS_HALT:
 	case SYS_POWER_OFF:
-		if (sc->required_transition == SCMI_SYSTEM_SHUTDOWN)
+		if (sc->required_transition == SCMI_SYSTEM_SHUTDOWN &&
+		    sc->state == SCMI_SYSPOWER_IN_PROGRESS) {
 			sc->state = SCMI_SYSPOWER_REBOOTING;
+			cancel_work = true;
+		}
 		break;
 	case SYS_RESTART:
-		if (sc->required_transition == SCMI_SYSTEM_COLDRESET ||
-		    sc->required_transition == SCMI_SYSTEM_WARMRESET)
+		if ((sc->required_transition == SCMI_SYSTEM_COLDRESET ||
+		     sc->required_transition == SCMI_SYSTEM_WARMRESET) &&
+		    sc->state == SCMI_SYSPOWER_IN_PROGRESS) {
 			sc->state = SCMI_SYSPOWER_REBOOTING;
+			cancel_work = true;
+		}
 		break;
 	default:
 		break;
 	}
+	mutex_unlock(&sc->state_mtx);
 
-	if (sc->state == SCMI_SYSPOWER_REBOOTING) {
+	if (cancel_work) {
 		dev_dbg(sc->dev, "Reboot in progress...cancel delayed work.\n");
 		cancel_delayed_work_sync(&sc->forceful_work);
 	}
-	mutex_unlock(&sc->state_mtx);
 
 	return NOTIFY_OK;
 }
@@ -181,6 +188,7 @@ static void scmi_forceful_work_func(struct work_struct *work)
 {
 	struct scmi_syspower_conf *sc;
 	struct delayed_work *dwork;
+	bool force = false;
 
 	if (system_state > SYSTEM_RUNNING)
 		return;
@@ -190,11 +198,17 @@ static void scmi_forceful_work_func(struct work_struct *work)
 
 	dev_dbg(sc->dev, "Graceful request timed out...forcing !\n");
 	mutex_lock(&sc->state_mtx);
-	/* avoid deadlock by unregistering reboot notifier first */
-	unregister_reboot_notifier(&sc->reboot_nb);
-	if (sc->state == SCMI_SYSPOWER_IN_PROGRESS)
-		scmi_request_forceful_transition(sc);
+	if (sc->state == SCMI_SYSPOWER_IN_PROGRESS) {
+		sc->state = SCMI_SYSPOWER_REBOOTING;
+		force = true;
+	}
 	mutex_unlock(&sc->state_mtx);
+
+	if (force) {
+		/* avoid deadlock by unregistering reboot notifier first */
+		unregister_reboot_notifier(&sc->reboot_nb);
+		scmi_request_forceful_transition(sc);
+	}
 }
 
 /**

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0


