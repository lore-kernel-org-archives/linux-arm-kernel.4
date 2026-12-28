Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DF5606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 20:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=umaIU8GU;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ofZ94uQR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jUcCFhGKyyRsrIu0NFP/GWu7rx2sbCo9QkvdPAu481k=; b=umaIU8GU+Jj1kA
	u55WJagPchAfwGcD3jkbA9g8+mOLYPF1XRJtVTfj1fqIgOnNH+5nkW+atkIIspHPbYpdBUagxnju4
	M5z6C21Uit+Sc7ihtkme+how6yqttrm2M1T3QbWtgyNCfTl7+W69Ie0b9kc1JoxnPz52P9XGVDih9
	Q/zl0ZsrXdGTZ2drrEDkL4u20TX+dNJ0XbSODzGkQ3fSTjzDd8I7JxxN1tIppN079KM2dpfQrAsLz
	XFlO2NsURJEh+KYwCi32KeZHx5GfkOjGOA30/Sj/w4kcf+BU8bKhdclgwjQNEVjhkBaXWFUrYpd1U
	ExYdr24x3aPODzJMd9sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHQq-00000002pYD-1Ukt;
	Mon, 28 Dec 2026 20:35:00 +0000
Received: from out-239.mta0.migadu.com ([2001:41d0:1004:224b::ef])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHQR-00000002p9p-2H5I
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 20:34:37 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=vXSj001i67xw4H+yz+p/iJGWBdhwL2lVJBNBny5ifRs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798490073; v=1; x=1799094873;
 b=ofZ94uQRasgqNOcwrio6GP/5qRSrXxbYfigQfKzNbBZO91SWMqxLV0wJeiJ8gnMj9bPfB2Mf
 FzN6TWrrMdLgY85U5ipJZ9vCnHAIOEPtbRXo42Bs3ztBZnDL7u7GBBuQJFgt0m+J7ifHhUXNtiO
 kW0AdFwTEH8f35KymF8eBpUw=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id 11fc871a2464d501;
	Mon, 28 Dec 2026 20:34:33 +0000
X-Mizu-Trace-ID: 11fc871a2464d501
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Mon, 28 Dec 2026 12:34:19 -0800
Subject: [PATCH v2 4/8] drivers/perf: riscv: Reject raw event codes wider
 than hpmevent
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-riscv-pmu-cdeleg-fixes-v2-4-b89216655b07@meta.com>
References: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
In-Reply-To: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
To: Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_123435_728949_18C8B46C 
X-CRM114-Status: GOOD (  10.39  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With counter delegation, raw event code bits 56-62, and bits above 31 on
RV32 without Sscofpmf, never reach hpmevent, so the counter counts a
different event. Reject such codes with -EINVAL.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 620ab0443a6d6..c276653fcbc21 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -919,6 +919,7 @@ static int rvpmu_cdeleg_event_map(struct perf_event *event, u64 *econfig)
 {
 	u32 type = event->attr.type;
 	u64 config = event->attr.config;
+	u64 raw_mask;
 	int ret = 0;
 
 	/*
@@ -961,7 +962,13 @@ static int rvpmu_cdeleg_event_map(struct perf_event *event, u64 *econfig)
 		 */
 		if (event->attr.config2 & ~GENMASK_ULL(31, 0))
 			return -EINVAL;
-		*econfig = config & RISCV_PMU_DELEG_RAW_EVENT_MASK;
+		raw_mask = RISCV_PMU_DELEG_RAW_EVENT_MASK;
+		/* RV32 has no hpmeventh without Sscofpmf */
+		if (IS_ENABLED(CONFIG_32BIT) && !riscv_isa_extension_available(NULL, SSCOFPMF))
+			raw_mask = GENMASK_ULL(31, 0);
+		if (config & ~raw_mask)
+			return -EINVAL;
+		*econfig = config;
 		break;
 	default:
 		ret = -ENOENT;

-- 
2.53.1-Meta


