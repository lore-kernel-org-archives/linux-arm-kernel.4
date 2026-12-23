Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021C8606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BkueJ7U5;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=k6CVWIVf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BQq3nyxJAFyhPi9CJfSz6WCJ4C/TpiN2cckFanliIl8=; b=BkueJ7U53ea0PQ
	b7Loeog8Vx8+mtCrEsthJRVhB/lL3UTESZ5bWdp/f2skR0fGpLEgSrqFXi4o2jvkWsIkUHmpNDkNu
	v6RjnLWgKfb2Jbd+dtz6ydFrLo4U7CCPyLCpPL73T5GUmstPhLGlRzFtJkStRV6U1zf0ZXj5sfHow
	19/beq/VDj5y9/prvCuOGc1tG3NKsPJBcU/jaQjuoKfLZbRwOHfRwvAcZcz9M3kUlYyHpvo6Injos
	tyjzujHARFYNhvBpLU6W9MY+YfO/LdxoGoWw2Vm65+MOazABCC2lHJwqXT5iGp3HRg+jAVm2lT41n
	/4YJjSRQ6hM/ljWkR0gA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMYA-0000000DXcF-2k5m;
	Wed, 23 Dec 2026 13:38:38 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMXB-0000000DX2E-2IaB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:37:41 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0EDB71477;
	Wed, 23 Dec 2026 05:37:34 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D7B7E3F85F;
	Wed, 23 Dec 2026 05:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033056; bh=H/NUfuzXxt+dZHwZbFAw0zZK2Acce7yNkLWR2HWHCJw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=k6CVWIVf5CB++Q7TA2iID5HivT+9cPwlg0xDI3GQYTJ9AfQAF6Sc3I0EvNV7zF2Iu
	 l3/muaMZnzL4cTuCd2Qe/+L5Fi5Z+j0+ysYm+fApZG7HA1mJLeP50id0xDz8uVp12p
	 YeJ/C2BikOqoZ7z9AK1X0yB50b57puCdoChziPnQ=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:59 +0000
Subject: [PATCH v4 15/20] coresight: trbe: Simplify wrap status handling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-15-584bcc1bd974@arm.com>
References: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
In-Reply-To: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=2746;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=H/NUfuzXxt+dZHwZbFAw0zZK2Acce7yNkLWR2HWHCJw=;
 b=avcKKW7BDShi+UX+wm82+MxQLsrvFYiyZlgJaimOg/Fj0p4JROk4/BkSEDeDoWXx11tdRPcCm
 5ZZlMgA/jZ+A9BQdnT8tHz5LLNxpH3pcr9YLm4Ljof5Gncqi/zReqZH
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_053738_947265_C3B3BBA7 
X-CRM114-Status: GOOD (  14.53  )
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

After explicitly decoding the TRBSR_EL1 EC/BSC values, the driver
handles unsupported or unexpected stop reasons before the WRAP check.

TRBE sets WRAP when the write pointer wraps to the buffer base.
WRAP stays set even if the overwrite erratum causes the pointer to
advance past the base.

Remove the redundant pointer comparison and erratum check. Use
TRBSR_EL1.WRAP to detect a wrap and drop the unused perf handle
argument from trbe_get_fault_act().

Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 8c41ab850583b41aed78c769ad336fac34aeacb2..712c24737859e11c8c184ae5a30896e0e5c0f4a3 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -666,14 +666,11 @@ static void trbe_enable_hw(struct trbe_buf *buf)
 	set_trbe_limit_pointer_enabled(buf);
 }
 
-static enum trbe_fault_action trbe_get_fault_act(struct perf_output_handle *handle,
-						 u64 trbsr)
+static enum trbe_fault_action trbe_get_fault_act(u64 trbsr)
 {
 	const char *err_str;
 	int ec = get_trbe_ec(trbsr);
 	int bsc = get_trbe_bsc(trbsr);
-	struct trbe_buf *buf = etm_perf_sink_config(handle);
-	struct trbe_cpudata *cpudata = buf->cpudata;
 
 	WARN_ON(is_trbe_running(trbsr));
 
@@ -721,14 +718,7 @@ static enum trbe_fault_action trbe_get_fault_act(struct perf_output_handle *hand
 		goto out_fatal;
 	}
 
-	/*
-	 * If the trbe is affected by TRBE_WORKAROUND_OVERWRITE_FILL_MODE,
-	 * it might write data after a WRAP event in the fill mode.
-	 * Thus the check TRBPTR == TRBBASER will not be honored.
-	 */
-	if ((is_trbe_wrap(trbsr) && (ec == TRBSR_EL1_EC_OTHER) && (bsc == TRBSR_EL1_BSC_FILLED)) &&
-	    (trbe_may_overwrite_in_fill_mode(cpudata) ||
-	     get_trbe_write_pointer() == get_trbe_base_pointer()))
+	if (is_trbe_wrap(trbsr))
 		return TRBE_FAULT_ACT_WRAP;
 
 	return TRBE_FAULT_ACT_SPURIOUS;
@@ -909,7 +899,7 @@ static unsigned long arm_trbe_update_buffer(struct coresight_device *csdev,
 		clr_trbe_irq();
 		isb();
 
-		act = trbe_get_fault_act(handle, status);
+		act = trbe_get_fault_act(status);
 		/*
 		 * If this was not due to a WRAP event, we have some
 		 * errors and as such buffer is empty.
@@ -1244,7 +1234,7 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 	clr_trbe_irq();
 	isb();
 
-	act = trbe_get_fault_act(handle, status);
+	act = trbe_get_fault_act(status);
 	switch (act) {
 	case TRBE_FAULT_ACT_WRAP:
 		truncated = !!trbe_handle_overflow(handle);

-- 
2.34.1


