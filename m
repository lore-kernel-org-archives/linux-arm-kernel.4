Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8235C60A6F74
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v5w8YrB1;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=g+pJvN5c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5a8oXPD6qjDzFMiDAZ/eeehb/ZqD+yrCMz8cghQrThg=; b=v5w8YrB1i23Uph
	ym4x+rXVOhCBqR1+5ASDVGFwhGIDjY4AEEVzzrzUhGWFCvB4RgQ3oKPP/QPaOQBGLUyYbwA0jVh+z
	UBqetHo3di+mzocrx5/PNT3LKNgEnDFbMOxUabIe8bbDEPmyL/4P+T3I5vcrYEu5c4dwiO0MXTDXf
	eamc9Bj+vsDqAJ8xzgRhMy5Q09ldHSWUGbAJILRjwP9O/JLxUbOuFecr647KwJN1DlssIfbnnIVr9
	X0Q+R1rpWDgX9867udyypkVUaayPd2vQsXEAeltTGWA3lzIYBnR19MuajbRk55sNznYhSm8j/cvpH
	DihDMcnM2SQaSw0phWWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDwy-0000000HHaL-3MjH;
	Thu, 17 Dec 2026 16:03:24 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDwf-0000000HHOs-3Czw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:03:07 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1AF5E143D;
	Thu, 17 Dec 2026 08:03:02 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C78553F632;
	Thu, 17 Dec 2026 08:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523384; bh=MPpsklgVBtMHceoU5ik24kgEymVOMzvdxjNYHepiPdc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=g+pJvN5cwQtCkMDhqZ8NPDqMStdiYx3P+hKuZXBJw63dMl9xivh7pVPCoA1QWjxNn
	 4rFInMegLqR5QSU3lx2HG7sQI/1md03RM7aXQfrvDjaQYNbKpx8wyPnv8jwH2bSARP
	 Kr8H3lsLyLkbkCBVPxz4MF5Tb8oXxjALYYnoOSu8=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:44 +0000
Subject: [PATCH v3 05/20] coresight: trbe: Clear pending interrupts when
 disabling TRBE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-5-5dd125dcbc15@arm.com>
References: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
In-Reply-To: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>, 
 Song Liu <song@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=3021;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=MPpsklgVBtMHceoU5ik24kgEymVOMzvdxjNYHepiPdc=;
 b=sOLeQo+oBSGG9VLIyLANAFtbzGW37LM72jN+xeSbMlw+X0rCU8qyFyvQ1s/bZYsEUD/raugiX
 YTlPG3XTgVwD0/U0Ckhb2iZoJK8SYRdIR1wdHxHlkLRZ7hXbZtTJkkL
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_080305_931844_58D4C61F 
X-CRM114-Status: GOOD (  12.52  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Song Liu reported a NULL pointer dereference in arm_trbe_irq_handler()
while testing event throttling:

  Unable to handle kernel NULL pointer dereference at
  virtual address 0000000000000038
  ...
  Call trace:
   arm_trbe_irq_handler+0x58/0x4d8 [coresight_trbe] (P)
   handle_percpu_devid_irq+0x80/0x1b0
   generic_handle_domain_irq+0x3c/0x80
   gic_handle_irq+0x174/0x328

When perf throttles an event group, etm_event_stop() skips
arm_trbe_update_buffer() as PERF_EF_UPDATE is unset. If the buffer
fills while local interrupts are disabled, a pending TRBE interrupt
can be taken after the AUX transaction has ended and the buffer
association has been removed.

Disabling TRBE does not deassert a pending interrupt. TRBIRQ is a
level-triggered interrupt and remains asserted until software clears
TRBSR_EL1.IRQ. Leaving this bit set can cause repeated interrupts
after the tracing session has ended, when the session data is no
longer valid.

Move clr_trbe_status() from trbe_enable_hw() to arm_trbe_disable()
to deassert any pending interrupt before tearing down the session.

Since trbe_handle_overflow() can restart tracing without calling
arm_trbe_disable(), clear the buffer status there as well before
attempting to restart AUX output.

Fixes: 3fbf7f011f24 ("coresight: sink: Add TRBE driver")
Reported-by: Song Liu <song@kernel.org>
Link: https://lore.kernel.org/linux-arm-kernel/CAPhsuW665wcpXxE8pfzRMfdxZwh9ogGsvd1aEBFREq61cz4Y5w@mail.gmail.com/
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 088ee15bfa4cc5dd938bba908ac28c69badc5ded..14e79a47815daaeea256af6b98846321bd3d56da 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -666,7 +666,6 @@ static void trbe_enable_hw(struct trbe_buf *buf)
 	WARN_ON(buf->trbe_write < buf->trbe_hw_base);
 	WARN_ON(buf->trbe_write >= buf->trbe_limit);
 	set_trbe_disabled(buf->cpudata);
-	clr_trbe_status();
 	set_trbe_base_pointer(buf->trbe_hw_base);
 	set_trbe_write_pointer(buf->trbe_write);
 
@@ -1073,6 +1072,8 @@ static int arm_trbe_disable(struct coresight_device *csdev)
 		return -EINVAL;
 
 	trbe_drain_and_disable_local(cpudata);
+	clr_trbe_status();
+
 	buf->cpudata = NULL;
 	cpudata->buf = NULL;
 	cpudata->mode = CS_MODE_DISABLED;
@@ -1099,6 +1100,13 @@ static int trbe_handle_overflow(struct perf_output_handle *handle)
 	unsigned long size;
 	struct etm_event_data *event_data;
 
+	/*
+	 * Clear the status. No context synchronization is required here,
+	 * since context synchronization will be performed before TRBE is
+	 * re-enabled (see trbe_enable_hw()).
+	 */
+	clr_trbe_status();
+
 	size = trbe_get_trace_size(handle, buf, true);
 	if (buf->snapshot)
 		handle->head += size;

-- 
2.34.1


