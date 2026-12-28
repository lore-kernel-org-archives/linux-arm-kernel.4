Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62240606A692
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 14:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cobdZsJy;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mA+uK04L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UnND8bcPrM1YqhMzXMcTwPTm/ixwdjkNR7ha7ebzqac=; b=cobdZsJyXFMmX5
	PksoDSmF0ZhO4n+WOo9eT2E5AgYNwSgQtwU5/wK8DPBrgZh11SHPeHXyqRURHNctRTLrsAftSnFXy
	zgxUl/ytGdVm9gQfQZX9cuzaR2dIn7Gbqjp36ycMaUKeqIulnqeI5mOfwkMudQeFVQifCNcplCXAr
	ZAxP4GUBIyksAYBmmH7HQNYotaTXSdTCYRmVBP89Tdpc9oZy4JEYq32K7L7KlW1xJkitYyAi1r5+8
	cSecCm3WtURO3YPG8qCAlcf0Qwet9dSLnYXVYe9jyrMZxkUsxsBy25xzYP9FFNc6T8/RGpoThOyzR
	I1g7JNSj9DdexMw36dtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC8k-00000002UTg-0vZF;
	Mon, 28 Dec 2026 14:55:58 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC8h-00000002USA-2eNm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 14:55:56 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E57B1497;
	Mon, 28 Dec 2026 06:55:51 -0800 (PST)
Received: from cesw-lenovo-m90-1s-i9-03.blr.arm.com (cesw-lenovo-m90-1s-i9-03.blr.arm.com [10.164.19.7])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 563223F673;
	Mon, 28 Dec 2026 06:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798469754; bh=ofQ58JQBcST9kbKtAW/M70n3rmw8JghVRYTF7TLmeBg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mA+uK04LtAI4DUQkIbOPV9pPr6d7d79XCdkNpofPm+jgF51w076Yjg5FDoKBzrRzf
	 H2u80ruJ5K4RZOrpTMAppml2ecwP82QOJ6C38b1uL/ELE4LdtYATBK26Mxz0oj+2Qc
	 630ZXk/hxYGkks33m+4rSCjcKDmk0wQ/nMFWY3Z8=
From: Omkar Anand Kulkarni <omkar.kulkarni@arm.com>
To: sudeep.holla@kernel.org,
	jassisinghbrar@gmail.com
Cc: linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	james.morse@arm.com,
	Omkar Anand Kulkarni <omkar.kulkarni@arm.com>
Subject: [PATCH v2] mailbox: pcc: Use threaded IRQ for shared platform IRQs
Date: Mon, 28 Dec 2026 20:25:31 +0530
Message-ID: <20261228145531.507673-1-omkar.kulkarni@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261123161231.3912629-1-omkar.kulkarni@arm.com>
References: <20261123161231.3912629-1-omkar.kulkarni@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_065555_759357_DE40D060 
X-CRM114-Status: GOOD (  19.31  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCC platform interrupts can be shared with other ACPI interrupt
consumers. One observed case is a PCC platform interrupt sharing the
same hardware IRQ line with ACPI GED.

ACPI GED requests shared interrupts with request_threaded_irq() and
IRQF_ONESHOT. If PCC requests the same shared IRQ without IRQF_ONESHOT,
genirq rejects the registration because shared IRQ users do not agree on
oneshot semantics.

Commit 673327028cd6 ("mailbox: pcc: Remove spurious IRQF_ONESHOT usage")
removed IRQF_ONESHOT from the PCC request because PCC was using
devm_request_irq(), and IRQF_ONESHOT is only valid with a threaded
handler.

Use a threaded interrupt only for PCC platform interrupts that firmware
marks shareable. Keep non-shareable PCC platform interrupts on the
regular hard-IRQ handler.

For shared PCC interrupts, keep a small hard-IRQ handler that checks
whether the interrupt belongs to the channel and wakes the threaded
handler only for matching completions. This avoids running the full PCC
completion path for unrelated shared interrupts.

Multiple PCC subspaces can share an interrupt, and platform register
resources may be close together or shared by firmware design. Serialize
PCC register read-modify-write and error-clear sequences with a spinlock
so the threaded path does not introduce concurrent register updates
between PCC subspaces. The lock is not held across mailbox callbacks.

Tested on an Arm Phoenix platform where ACPI GED shares IRQ 13 and IRQ
14 with multiple pcc-mbox users. SCMI over PCC initialized successfully,
cppc_cpufreq was active, cpufreq policy reads completed, and no genirq
IRQF_ONESHOT mismatch, PCC timeout, IRQ storm, or lockup was observed.

Signed-off-by: Omkar Anand Kulkarni <omkar.kulkarni@arm.com>
---
Changes in v2:
- Keep non-shareable PCC interrupts on devm_request_irq().
- Add a primary shared-IRQ filter before waking the threaded handler.
- Serialize PCC register RMW/error-clear paths with a spinlock.
- Move platform IRQ ACK after channel/completion filtering.
- Add validation on Phoenix with ACPI GED sharing IRQ lines with PCC.

 drivers/mailbox/pcc.c | 71 +++++++++++++++++++++++++++++++++++--------
 1 file changed, 58 insertions(+), 13 deletions(-)

diff --git a/drivers/mailbox/pcc.c b/drivers/mailbox/pcc.c
index cd51d8e9c665..701b38a00176 100644
--- a/drivers/mailbox/pcc.c
+++ b/drivers/mailbox/pcc.c
@@ -58,6 +58,7 @@
 #include <linux/mailbox_controller.h>
 #include <linux/mailbox_client.h>
 #include <linux/io-64-nonatomic-lo-hi.h>
+#include <linux/spinlock.h>
 #include <acpi/pcc.h>
 
 #define MBOX_IRQ_NAME		"pcc-mbox"
@@ -115,6 +116,7 @@ struct pcc_chan_info {
 static struct pcc_chan_info *chan_info;
 static int pcc_chan_count;
 static DEFINE_MUTEX(pcc_chan_mutex);
+static DEFINE_SPINLOCK(pcc_chan_reg_lock);
 
 /*
  * PCC can be used with perf critical drivers such as CPPC
@@ -195,16 +197,23 @@ static int pcc_chan_reg_write(struct pcc_chan_reg *reg, u64 val)
 static int pcc_chan_reg_read_modify_write(struct pcc_chan_reg *reg)
 {
 	int ret = 0;
+	unsigned long flags;
 	u64 val;
 
+	spin_lock_irqsave(&pcc_chan_reg_lock, flags);
+
 	ret = pcc_chan_reg_read(reg, &val);
 	if (ret)
-		return ret;
+		goto out_unlock;
 
 	val &= reg->preserve_mask;
 	val |= reg->set_mask;
 
-	return pcc_chan_reg_write(reg, val);
+	ret = pcc_chan_reg_write(reg, val);
+
+out_unlock:
+	spin_unlock_irqrestore(&pcc_chan_reg_lock, flags);
+	return ret;
 }
 
 /**
@@ -268,20 +277,26 @@ static bool pcc_mbox_cmd_complete_check(struct pcc_chan_info *pchan)
 
 static int pcc_mbox_error_check_and_clear(struct pcc_chan_info *pchan)
 {
+	unsigned long flags;
 	u64 val;
 	int ret;
 
+	spin_lock_irqsave(&pcc_chan_reg_lock, flags);
+
 	ret = pcc_chan_reg_read(&pchan->error, &val);
 	if (ret)
-		return ret;
+		goto out_unlock;
 
 	if (val & pchan->error.status_mask) {
 		val &= pchan->error.preserve_mask;
-		pcc_chan_reg_write(&pchan->error, val);
-		return -EIO;
+		ret = pcc_chan_reg_write(&pchan->error, val);
+		if (!ret)
+			ret = -EIO;
 	}
 
-	return 0;
+out_unlock:
+	spin_unlock_irqrestore(&pcc_chan_reg_lock, flags);
+	return ret;
 }
 
 static void pcc_chan_acknowledge(struct pcc_chan_info *pchan)
@@ -318,9 +333,6 @@ static irqreturn_t pcc_mbox_irq(int irq, void *p)
 
 	pchan = chan->con_priv;
 
-	if (pcc_chan_reg_read_modify_write(&pchan->plat_irq_ack))
-		return IRQ_NONE;
-
 	/*
 	 * Initiator subspaces use this flag to filter shared interrupts. Use
 	 * READ_ONCE() to sample the lockless flag written by pcc_send_data()
@@ -333,6 +345,9 @@ static irqreturn_t pcc_mbox_irq(int irq, void *p)
 	if (!pcc_mbox_cmd_complete_check(pchan))
 		return IRQ_NONE;
 
+	if (pcc_chan_reg_read_modify_write(&pchan->plat_irq_ack))
+		return IRQ_NONE;
+
 	if (pcc_mbox_error_check_and_clear(pchan))
 		return IRQ_NONE;
 
@@ -351,6 +366,28 @@ static irqreturn_t pcc_mbox_irq(int irq, void *p)
 	return IRQ_HANDLED;
 }
 
+static irqreturn_t pcc_mbox_irq_thread(int irq, void *p)
+{
+	return pcc_mbox_irq(irq, p);
+}
+
+static irqreturn_t pcc_mbox_irq_handler(int irq, void *p)
+{
+	struct pcc_chan_info *pchan;
+	struct mbox_chan *chan = p;
+
+	pchan = chan->con_priv;
+
+	if (pchan->type == ACPI_PCCT_TYPE_EXT_PCC_MASTER_SUBSPACE &&
+	    !READ_ONCE(pchan->chan_in_use))
+		return IRQ_NONE;
+
+	if (!pcc_mbox_cmd_complete_check(pchan))
+		return IRQ_NONE;
+
+	return IRQ_WAKE_THREAD;
+}
+
 static int pcc_mbox_validate_signature(struct pcc_mbox_chan *pcc_mchan,
 				       int subspace_id)
 {
@@ -526,10 +563,18 @@ static int pcc_startup(struct mbox_chan *chan)
 	pcc_chan_acknowledge(pchan);
 
 	if (pchan->plat_irq > 0) {
-		irqflags = pcc_chan_plat_irq_can_be_shared(pchan) ?
-						IRQF_SHARED : 0;
-		rc = devm_request_irq(chan->mbox->dev, pchan->plat_irq, pcc_mbox_irq,
-				      irqflags, MBOX_IRQ_NAME, chan);
+		if (pcc_chan_plat_irq_can_be_shared(pchan)) {
+			irqflags = IRQF_SHARED | IRQF_ONESHOT;
+			rc = devm_request_threaded_irq(chan->mbox->dev,
+						       pchan->plat_irq,
+						       pcc_mbox_irq_handler,
+						       pcc_mbox_irq_thread,
+						       irqflags,
+						       MBOX_IRQ_NAME, chan);
+		} else {
+			rc = devm_request_irq(chan->mbox->dev, pchan->plat_irq,
+					      pcc_mbox_irq, 0, MBOX_IRQ_NAME, chan);
+		}
 		if (unlikely(rc)) {
 			dev_err(chan->mbox->dev, "failed to register PCC interrupt %d\n",
 				pchan->plat_irq);
-- 
2.43.0


