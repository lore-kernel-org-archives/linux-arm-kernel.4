Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD45606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mhkR2Z4K;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Svnj1Cw/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O059cg8clErAou7sWRUAtTodT3FbV0yK02fWyHOKgQY=; b=mhkR2Z4K4AoK70
	gM5/jeQ6ZeYLP/BdS1AUEbOH0xeB2POzOxvsrXcYGhTGErW14f+tm+gNHneS7StUABGAUa06Kg7m3
	PbR/ASSzRzXi//Pw+FaBHbeTRuGKrU4ojO2+f6oLXztJLyAdDRRr4DeeTZ6fsa2ZOKbv71FcVFEd/
	zJEKProgx36UIkBPuVdV3DFxzSXWVlsHPw6zF4vk2mCMw2nB0Syz5/76EcvCnkcrNsNnOZR97YEdX
	hjn+54sD526xCRGhU3sWiT/lUz9O0xFP1hiyM0X7pWm0rL6/i2Wea54hLCO5MrcnJPMJOdLhJlm6a
	G2LBguVf2Z/5BhcwJNgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMX0-0000000DWm2-00Qg;
	Wed, 23 Dec 2026 13:37:26 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMWq-0000000DWhM-0PUh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:37:18 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 54F6D1477;
	Wed, 23 Dec 2026 05:37:12 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0981E3F85F;
	Wed, 23 Dec 2026 05:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033035; bh=wtbHEmk+6TxvBkiRl0rdvaRrjKj7e5MuDNLVY7+ZGZQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Svnj1Cw/8ohDbQ9L+0Cvsx+004rtNgdiMe6UTvwubnKavDWjfuBtcXwi310SiGBjj
	 ssM1dAN45kI+pO+Vt/N/pjoJLOB08soLf0oV3yT6YiuBHmwMjH/7n/6cT7Dj1Bbkr9
	 Jzw3iHbL3VfTQZd8XCmJKah8n8OzznbZ3npJFx1o=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:49 +0000
Subject: [PATCH v4 05/20] coresight: trbe: Clear pending interrupts when
 disabling TRBE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-5-584bcc1bd974@arm.com>
References: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
In-Reply-To: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=3015;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=wtbHEmk+6TxvBkiRl0rdvaRrjKj7e5MuDNLVY7+ZGZQ=;
 b=NPzTVq04NAePgtAWutqc7R+9csZjFFwZ6DLGUQcDD8VK8SbpY4OaezSrnDohaOlOZM/ro29R0
 AHy7EHcJ3pXCVQsqo7uqhM+h7sIccuw4LGbax1zgYwUVTQmZSJO0DC0
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_053716_223647_6B0EC485 
X-CRM114-Status: GOOD (  11.92  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/hwtracing/coresight/coresight-trbe.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 969860c06faa180750839a473b1af321f23620a1..7491ebadbb4ef69461d3457d2f75c7ac9ce2a4e7 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -666,7 +666,6 @@ static void trbe_enable_hw(struct trbe_buf *buf)
 	WARN_ON(buf->trbe_write < buf->trbe_hw_base);
 	WARN_ON(buf->trbe_write >= buf->trbe_limit);
 	set_trbe_disabled(buf->cpudata);
-	clr_trbe_status();
 	set_trbe_base_pointer(buf->trbe_hw_base);
 	set_trbe_write_pointer(buf->trbe_write);
 
@@ -1073,6 +1072,9 @@ static int arm_trbe_disable(struct coresight_device *csdev)
 		return -EINVAL;
 
 	trbe_drain_and_disable_local(cpudata);
+	clr_trbe_status();
+	isb();
+
 	buf->cpudata = NULL;
 	cpudata->buf = NULL;
 	cpudata->mode = CS_MODE_DISABLED;
@@ -1099,6 +1101,13 @@ static int trbe_handle_overflow(struct perf_output_handle *handle)
 	unsigned long size;
 	struct etm_event_data *event_data;
 
+	/*
+	 * No context synchronization is required here, since context
+	 * synchronization will be performed before TRBE is re-enabled
+	 * (see trbe_enable_hw()).
+	 */
+	clr_trbe_status();
+
 	size = trbe_get_trace_size(handle, buf, true);
 	if (buf->snapshot)
 		handle->head += size;

-- 
2.34.1


