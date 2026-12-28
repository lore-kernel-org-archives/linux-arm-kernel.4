Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51DC5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 20:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0hX7GnAu;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fsP0OKqU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r83ryBRU8M4N5zX87DHfyj5HigvclWLaBa6znsiiTAg=; b=0hX7GnAuin/CbJ
	wNPsJefEjA9t+RjnxdICerqSP7VJuuesBEKq/yzGqeyKlDbWgfphQIDOFEvpuuHWExKmU+20AgWgX
	i+Nv8IwV6OEJp3SF2CxdTY/R0sbXPH+l8SOW8/eiWOSyzV6DZHB5BfmFu9jcF+VhI0W+vPa3oJRLk
	W+Mtd3P60Nv5ic72A3e+q/DB//cW6b/TELSR9UFx7lEphNwyG9oSzOwbcn9s/jxz+9kKuJ3enPHT+
	HAGhkOH8iCNwqjxeQ92O80793IIi63Sc/iPRHzmjIzKMrlpsG6Fp9HUhWu1Nb5Bofsgp/FDF3WnOH
	u4V/Sbh3HJrZFiceKP9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHRC-00000002puE-1Qui;
	Mon, 28 Dec 2026 20:35:22 +0000
Received: from out-115.mta1.migadu.com ([2001:41d0:203:375::73])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHQY-00000002pEF-0DMm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 20:34:43 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=GoFmX/ygSIYZ0k9fRTVBdhky7BIaD3rVxFEUQkrc48k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798490080; v=1; x=1799094880;
 b=fsP0OKqUOc5J9mygY9mQKgG4tx9UoMaXV4n59C9sQMznZIRLhcKfaj6fpP5iERRnnMtorK7y
 iWFyTzhDI/+29/9vBgRM0YSMMprZvUYiIf/X9b99uUEOl+Pw6BDJ2CnuEOA98YASqYKDIEztMhM
 kDxt/rPHOy3Or12+xrfOU6oc=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by mta10.migadu.com with ESMTPS id 697eba88f818306e;
	Mon, 28 Dec 2026 20:34:39 +0000
X-Mizu-Trace-ID: 697eba88f818306e
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Mon, 28 Dec 2026 12:34:21 -0800
Subject: [PATCH v2 6/8] drivers/perf: riscv: Reprogram delegated counters
 after suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-riscv-pmu-cdeleg-fixes-v2-6-b89216655b07@meta.com>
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
X-CRM114-CacheID: sfid-20261228_123442_274632_6EDF4F3B 
X-CRM114-Status: UNSURE (   8.73  )
X-CRM114-Notice: Please train this message.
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

On resume from non-retentive suspend, delegated counter CSR state is
lost. Firmware may clear scountinhibit (leaving unused counters running)
along with delegated mhpmevent selectors and privilege filters.

Re-inhibit all delegated counters and reprogram each active delegated
event before restarting it on CPU_PM_EXIT and CPU_PM_ENTER_FAILED.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index f66fe9af69620..f3c3ea73e0c03 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -2032,6 +2032,15 @@ static int riscv_pm_pmu_notify(struct notifier_block *b, unsigned long cmd,
 	struct perf_event *event;
 	int idx;
 
+	/*
+	 * A non-retentive suspend may clear scountinhibit and leave unused
+	 * delegated counters running. Inhibit them all together before
+	 * restoring active events.
+	 */
+	if (riscv_pmu_cdeleg_available() &&
+	    (cmd == CPU_PM_EXIT || cmd == CPU_PM_ENTER_FAILED))
+		rvpmu_deleg_ctr_stop_mask(cmask[0]);
+
 	if (!enabled)
 		return NOTIFY_OK;
 
@@ -2052,6 +2061,9 @@ static int riscv_pm_pmu_notify(struct notifier_block *b, unsigned long cmd,
 			/*
 			 * Restore and enable the counter.
 			 */
+			if (rvpmu_is_deleg_event(event))
+				write_deleg_hpmevent(idx, event->hw.config,
+						     get_deleg_priv_filter_bits(event));
 			riscv_pmu_start(event, PERF_EF_RELOAD);
 			break;
 		default:

-- 
2.53.1-Meta


