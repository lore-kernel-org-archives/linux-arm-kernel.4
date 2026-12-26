Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62529606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dXU8rjEu;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S1WPz0OH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Mz7qF0QVE9uGDz3EgBXehbj4GKaeUF/uXMdu7m4eabw=; b=dXU8rjEu72K3rZ
	c4vdtZ6jHn5LPYCh0LJCZGrhL6lGoh5LNIaG8Fl2T8yf308mK+v4I+wS4giTrGmaM7oA/bU1GkWlR
	Gl6tdrD1L7XGSbSFMT+EtMIe8zWlo0ARWCPT4hgvCYeBds5Mwh8Vd1rhDSdml5bRbfYv0R19lhS+0
	Dz5QarofGKb8yVAELmd6enxDTCQ6LsS7iUNTKzTxyN40rjyd56V3bpEHOIzcH7qcisdXYxdbLzhol
	6N6ki+UCsfoSnUzHbxYbcMXDJJ4Ciqw/pBDSazntJFyE3FTwIlkWWdBDcIm+jr1gpXy8yd5g5UlWS
	1odohTtkh+nwHHhUoXpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN0J-0000000H9dl-2BzN;
	Sat, 26 Dec 2026 08:19:51 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzt-0000000H9Iz-206W
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:27 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso6774452a12.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273164; x=1798877964; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mz7qF0QVE9uGDz3EgBXehbj4GKaeUF/uXMdu7m4eabw=;
        b=S1WPz0OHEl4+A6lts0fAH6BD1lFFycNS7I4qGmMPhgDl5Pwi8fbNyXd7LLp+YELTUQ
         I0SGdYhQhvX7LiQCLxv8cL++3+JMLxlw6XunFSVf5FGy1qa8r5+OAlgOlq+RCV5S9DGQ
         /7Mm4qAZO9c8lCicCKhMjTygQXRgs7tWtbiJdhYQ4rrmXVBP2Y8/FvEjNAuQl6dIquco
         MIcS5jEy3hsgix2P1U/1yuPDPwJr/WfXREdn5cZTuWzvQWKyyK5vS2y30SPUjektCiM1
         fwCS+bVrH3nM8qF26BXe7Y2eHilOehjZhMc9PqwYOpmr3pCS/Wsy6tDOWB4BAN6ZC+t4
         Opzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273164; x=1798877964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mz7qF0QVE9uGDz3EgBXehbj4GKaeUF/uXMdu7m4eabw=;
        b=HA7qCSAcxUfVr+BNbsqVZyz9NvnsOhPhf88hPUBWKyovzzIzgH+9hKF8mp0M+kUxge
         wAdGDcY5mJ3RETMabXdnP2aXkvT5u3FDfMVmGdPUms1uRw0gSGvGdvupjH1/+FY3/q6m
         xStIiCox8+PxyvPYhbhcWBEx4V+VzysH1iPtMbhlspjd9GRaRQDY6/SzFUJOFKdWqsON
         gcHoQUXp3OpFaEzaIihGmNA7m18ikFCQzt3TeA4fHZa3ISVGOfvOW7Ai6FzI6FE3lbGR
         aBKWUtvXSRScm+WmhKcnEaPMljVLWZ+peD4OZHzkmduao5e5iddvGa3HuIiWJmJxgTiY
         xNyw==
X-Forwarded-Encrypted: i=1; AL+hErE8S7TrHNwyEWYWtYV5TAd5srNJKf/5WyAzR1RjLBpBOyi9oXg2EpkTXaZeOxtHNXO33P23y7diA8wa8JvD0JfW@lists.infradead.org
X-Gm-Message-State: AB4q+uE59z0PfqgNe0rZ2eCcR7yitEPNn4kqT2ggiGro+YWtSuwhS9KY
	ROk8VPfnrW9vefsd6DjpDwrr3IT9ZVRA1jCMcm0jbFWwUFR24U6evvc9ZaADq1zYZLA=
X-Gm-Gg: AZFdTZdw9LmdQ4UsrpsRCYYjBXdSDwCWtoDu+WDfTv8faetgf+mOClu5sN5Wf+zScp8
	qXFYTESkmt7KFTfphitDjjeEiW0Q6fmjGc6gp4QMMtNdpC9AbLSwWwBhpUdzOsEqC5OW5FS2seU
	qSNq6PmVBXsg0Wx90ACQOYeThlP146lrB+jvxDgqCJsSS3hzrN++2kuORLYmorETYJsUFuvz+oI
	OrPsNFHKUWHdtVPbHIQWj4yP5FR3SvX7HhFMF+/rOWTgQcs4YgpewV2rJumBuurtmaIuB3kOKRc
	Z4OutQIBy7X8t0nWC9DE1lWzotP1Xhh8YZXKD0bBd7QriarUy+mtZyNjhU8LPswwr/i7lOL7sJL
	Xyutcz+GFCmRiFm5ZMOBds5wLSdfJRmRB4Z+3QPW1XlfiXcdjgZYoyH3+mXM9KlzwKVfVMm54jS
	rBMQFLAhuvLDRqnBo4Ngg5hRkxCY6dfNPAzAE5Bx68r6Igtfd7BPSCR40czN0leqz/U8fDxYugJ
	Pdr2WI1r5T1grbTfdhpwDEdVQYdqGiwSMGX3N+vYVlpshxcsaZ5CIdF7WwS1PWlMmJ3bGaV1OrR
	+noawFys+Wobw79kOyKBVorf1gHSRE+bv00VXo+f3IYJIXwe2+VqSUjsQosrGnRxMYMojPS7VEb
	ulzFwed0tg8h5+qqidar+B2oYk8Vq1ZHlD4B6YdU=
X-Received: by 2002:a05:6402:c88c:b0:6b7:834c:ebaf with SMTP id 4fb4d7f45d1cf-6d264cd53demr6338976a12.12.1798273163901;
        Sat, 26 Dec 2026 00:19:23 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:22 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:06 +0000
Subject: [PATCH 08/15] scsi: ufs: core: add
 UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-8-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_001925_641036_30E4B76B 
X-CRM114-Status: GOOD (  26.07  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On some controllers, aborting a command in a submission queue does not
work while the link is in Auto-Hibern8:

 * A submission queue cleanup does not complete while the controller
   idles in Hibern8, so ufshcd_mcq_sq_cleanup() times out.
 * According to the controller vendor's errata, the controller loses the
   contents of the submission queue runtime registers (SQRTC, SQCTI and
   SQRTS) in Hibern8 with power gating. It may then not execute the
   cleanup, or SQRTS may report a wrong result.

The controller only enters Auto-Hibern8 without outstanding commands,
so this affects the abort of a command that the controller has
completed in the meantime. Disabling Auto-Hibern8 is not enough, as
that does not bring the link out of Hibern8.

Add UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT. With the quirk set, disable
Auto-Hibern8 and read a local UniPro attribute before stopping a
submission queue in ufshcd_mcq_sq_cleanup() and
ufshcd_mcq_sqe_search() so the controller exits Hibern8 to process the
UIC command, then re-enable Auto-Hibern8 once the queue restarts.
Propagate link wake-up failures so callers do not touch SQ runtime
registers while still in Hibern8.

Use hba->ahit_mutex and hba->ahit_disable_depth so nested disablers
work, sysfs idle-timer updates take effect afterwards, and
ufshcd_configure_auto_hibern8() cannot re-enable Auto-Hibern8 while an
abort holds it off. Track hba->ahit_skip_restore so probe-time aborts
before ufshcd_configure_auto_hibern8() do not arm Auto-Hibern8 early,
while a concurrent __ufshcd_configure_auto_hibern8() clears the flag.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 79 +++++++++++++++++++++++++++++++++++++++++++++-
 drivers/ufs/core/ufshcd.c  | 33 +++++++++++++------
 include/ufs/ufshcd.h       | 28 +++++++++++++---
 3 files changed, 126 insertions(+), 14 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 9cc8664baf42..c5269e4a2772 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -15,7 +15,11 @@
 #include <linux/delay.h>
 #include <scsi/scsi_cmnd.h>
 #include <linux/bitfield.h>
+#include <linux/cleanup.h>
+#include <linux/compiler.h>
 #include <linux/iopoll.h>
+#include <linux/mutex.h>
+#include <ufs/unipro.h>
 
 #define MAX_QUEUE_SUP GENMASK(7, 0)
 #define QCFGPTR GENMASK(23, 16)
@@ -567,6 +571,64 @@ static enum utp_ocs ufshcd_mcq_poll_ocs(struct ufs_hba *hba,
 	return lrbp->utr_descriptor_ptr->header.ocs;
 }
 
+static void ufshcd_mcq_ah8_enable(struct ufs_hba *hba)
+{
+	if (!(hba->quirks & UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT) ||
+	    !ufshcd_is_auto_hibern8_supported(hba))
+		return;
+
+	guard(mutex)(&hba->ahit_mutex);
+	if (!--hba->ahit_disable_depth) {
+		bool skip = hba->ahit_skip_restore;
+
+		hba->ahit_skip_restore = false;
+		if (!skip && ufshcd_is_link_active(hba))
+			ufshcd_writel(hba, READ_ONCE(hba->ahit),
+				      REG_AUTO_HIBERNATE_IDLE_TIMER);
+	}
+}
+
+/*
+ * On affected controllers, aborting a command in a submission queue does not
+ * work while the link is in Auto-Hibern8. Disable Auto-Hibern8 and bring the
+ * link out of Hibern8.
+ */
+static int ufshcd_mcq_ah8_disable(struct ufs_hba *hba)
+{
+	int ret;
+
+	if (!(hba->quirks & UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT) ||
+	    !ufshcd_is_auto_hibern8_supported(hba))
+		return 0;
+
+	scoped_guard(mutex, &hba->ahit_mutex) {
+		if (!ufshcd_is_link_active(hba))
+			return -EIO;
+		if (!hba->ahit_disable_depth++) {
+			u32 ahit = ufshcd_readl(hba,
+						REG_AUTO_HIBERNATE_IDLE_TIMER);
+
+			hba->ahit_skip_restore =
+				!FIELD_GET(UFSHCI_AHIBERN8_TIMER_MASK, ahit);
+			if (!hba->ahit_skip_restore)
+				ufshcd_writel(hba, 0,
+					      REG_AUTO_HIBERNATE_IDLE_TIMER);
+		}
+	}
+
+	/*
+	 * Disabling Auto-Hibern8 does not bring the link out of Hibern8, but
+	 * the controller does that to process a UIC command.
+	 */
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(PA_TACTIVATE), NULL);
+	if (ret) {
+		ufshcd_mcq_ah8_enable(hba);
+		return ret < 0 ? ret : -EIO;
+	}
+
+	return 0;
+}
+
 /**
  * ufshcd_mcq_sq_cleanup - Clean up submission queue resources
  * associated with the pending command.
@@ -597,7 +659,11 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 
 	id = hwq->id;
 
-	guard(mutex)(&hwq->sq_mutex);
+	mutex_lock(&hwq->sq_mutex);
+
+	err = ufshcd_mcq_ah8_disable(hba);
+	if (err)
+		goto unlock;
 
 	/* stop the SQ fetching before working on it */
 	err = ufshcd_mcq_sq_stop(hba, hwq);
@@ -647,6 +713,10 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 	if (ufshcd_mcq_sq_start(hba, hwq))
 		err = -ETIMEDOUT;
 
+	ufshcd_mcq_ah8_enable(hba);
+unlock:
+	mutex_unlock(&hwq->sq_mutex);
+
 	return err;
 }
 
@@ -696,6 +766,12 @@ static int ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 
 	mutex_lock(&hwq->sq_mutex);
 
+	ret = ufshcd_mcq_ah8_disable(hba);
+	if (ret) {
+		mutex_unlock(&hwq->sq_mutex);
+		return ret;
+	}
+
 	ret = ufshcd_mcq_sq_stop(hba, hwq);
 	if (ret)
 		goto out;
@@ -723,6 +799,7 @@ static int ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 
 out:
 	ufshcd_mcq_sq_start(hba, hwq);
+	ufshcd_mcq_ah8_enable(hba);
 	mutex_unlock(&hwq->sq_mutex);
 	return ret;
 }
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index fdf81a921e00..fe1719826a3d 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -4786,12 +4786,29 @@ int ufshcd_uic_hibern8_exit(struct ufs_hba *hba)
 }
 EXPORT_SYMBOL_GPL(ufshcd_uic_hibern8_exit);
 
+static void __ufshcd_configure_auto_hibern8(struct ufs_hba *hba)
+{
+	lockdep_assert_held(&hba->ahit_mutex);
+
+	if (!ufshcd_is_auto_hibern8_supported(hba))
+		return;
+
+	if (hba->ahit_disable_depth) {
+		hba->ahit_skip_restore = false;
+		return;
+	}
+
+	ufshcd_writel(hba, READ_ONCE(hba->ahit),
+		      REG_AUTO_HIBERNATE_IDLE_TIMER);
+}
+
 static void ufshcd_configure_auto_hibern8(struct ufs_hba *hba)
 {
 	if (!ufshcd_is_auto_hibern8_supported(hba))
 		return;
 
-	ufshcd_writel(hba, hba->ahit, REG_AUTO_HIBERNATE_IDLE_TIMER);
+	guard(mutex)(&hba->ahit_mutex);
+	__ufshcd_configure_auto_hibern8(hba);
 }
 
 void ufshcd_auto_hibern8_update(struct ufs_hba *hba, u32 ahit)
@@ -4807,16 +4824,14 @@ void ufshcd_auto_hibern8_update(struct ufs_hba *hba, u32 ahit)
 			return;
 		ufshcd_hold(hba);
 		/*
-		 * Serialize with the host driver's AHIT control. Skip the
-		 * register write while the driver has AHIT forced off; the
-		 * driver programs hba->ahit back when it re-enables it.
+		 * Serialize with core and host-driver AHIT control. Skip the
+		 * register write while any path has AHIT forced off, as the
+		 * last disabler programs hba->ahit back when it re-enables it.
 		 * Mutex is taken here (not across the rpm calls above) so it
-		 * never blocks a resume that the driver's path may need.
+		 * never blocks a resume that a disabler path may need.
 		 */
-		mutex_lock(&hba->ahit_mutex);
-		if (!hba->ahit_disable_depth)
-			ufshcd_configure_auto_hibern8(hba);
-		mutex_unlock(&hba->ahit_mutex);
+		scoped_guard(mutex, &hba->ahit_mutex)
+			__ufshcd_configure_auto_hibern8(hba);
 		ufshcd_release(hba);
 		ufshcd_rpm_put_sync(hba);
 	}
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index e10f671811cd..c0eb33845360 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -843,6 +843,16 @@ enum ufshcd_quirks {
 	 * interruption, so write them with local interrupts disabled.
 	 */
 	UFSHCD_QUIRK_AH8_BREAKS_DME			= BIT_ULL(30),
+
+	/*
+	 * Aborting a command in a submission queue does not work while the
+	 * link is in Auto-Hibern8: a submission queue cleanup does not
+	 * complete while the controller idles in Hibern8, and the submission
+	 * queue runtime registers (SQRTC, SQCTI, SQRTS) can lose their
+	 * contents in Hibern8 with power gating. Disable Auto-Hibern8 and
+	 * bring the link out of Hibern8 while a submission queue is stopped.
+	 */
+	UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT		= BIT_ULL(31),
 };
 
 enum ufshcd_caps {
@@ -1001,6 +1011,9 @@ enum ufshcd_mcq_opr {
  * @pm_lvl_min: minimum supported power management level.
  * @pm_op_in_progress: whether or not a PM operation is in progress.
  * @ahit: value of Auto-Hibernate Idle Timer register.
+ * @ahit_mutex: serializes AHIT access across core, sysfs, and host drivers.
+ * @ahit_disable_depth: nesting count of paths that have AHIT forced off.
+ * @ahit_skip_restore: AHIT was disabled in hardware when first forced off.
  * @outstanding_tasks: Bits representing outstanding task requests
  * @outstanding_lock: Protects @outstanding_reqs.
  * @outstanding_reqs: Bits representing outstanding transfer requests
@@ -1158,14 +1171,21 @@ struct ufs_hba {
 
 	/* Auto-Hibernate Idle Timer register value */
 	u32 ahit;
-	/* Serializes AHIT register access between sysfs and the host driver */
+	/* Serializes AHIT access across core, sysfs, and host drivers */
 	struct mutex ahit_mutex;
 	/*
-	 * Nesting count of host-driver paths that have AHIT forced off.
-	 * Non-zero blocks sysfs AHIT writes; AHIT is reprogrammed only when
-	 * the last disabler drops it back to zero. Guarded by ahit_mutex.
+	 * Nesting count of paths that have AHIT forced off. Non-zero blocks
+	 * AHIT writes from sysfs and ufshcd_configure_auto_hibern8(). AHIT is
+	 * reprogrammed only when the last disabler drops it back to zero.
+	 * Guarded by ahit_mutex.
 	 */
 	int ahit_disable_depth;
+	/*
+	 * Set when the first disabler observed AHIT disabled in hardware so
+	 * releasing the last disable does not arm AHIT early. Cleared by
+	 * __ufshcd_configure_auto_hibern8(). Guarded by ahit_mutex.
+	 */
+	bool ahit_skip_restore;
 
 	unsigned long outstanding_tasks;
 	spinlock_t outstanding_lock;

-- 
2.98.0.rc2.307.g244b56dba8-goog


