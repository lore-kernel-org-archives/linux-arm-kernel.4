Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC0B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pJ0fjrWN;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QV5OYlxs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1D+zzBMqw39z3dJpXipTVJNUsKfv1hVGJwB9D0er+jU=; b=pJ0fjrWN1YTq+er2bmVuNib2gF
	QeResJg40gV1GTAgrajqYa8CsBQYILjj30FfDM5AkHc0IGv/eg1LGAOSIRLXP+xv3NDfr4GdWLlE5
	hC4g9MDmA8qAOXMqVZG37WAajQf+TAeUkEPXLeihziVLrpLm9f+puOVZIw1PLLy2khhZ6g0/kApY5
	wVwb20z4t/ggXfbxTdMkQsggb6WDKwSE69HbAeI0PH7b565wnadj3KXZX4Kg0zSauYfnZifjSwASl
	un17XreQoHp3cqOOra2pCOIbicrHgrASspuHs39K7ng+eNxwln7bNdgSlkaFLEudq7z2oIz0vtRuk
	wIaYjtkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOrr-0000000A2qz-45R5;
	Tue, 15 Dec 2026 09:30:43 +0000
Received: from out-161.mta0.migadu.com ([2001:41d0:1004:224b::a1] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOro-0000000A2q3-34IM
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:30:43 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=j2kjwuySuN+Cr8az+5zJOUkt+k43woVY8JuAQSi++1k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797327037; v=1; x=1797931837;
 b=QV5OYlxstFHpMlL6knVbFn4mx/btHJ2yM46tt7GMn4mH4jCf9EBfpnRihRPlyX6i17MvX6kD
 gmcrsXaMQN026wUnXNI/warpABvVGCTaw61IklZ7snEXRDT21gwjdwRWGEJCG+9l1cPGX85VWP5
 xGqg2jnCy7W45j17kPiIDumM=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id 174e90cdbd42ba86;
	Tue, 15 Dec 2026 09:30:35 +0000
X-Mizu-Trace-ID: 174e90cdbd42ba86
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Tue, 15 Dec 2026 01:30:33 -0800
Subject: [PATCH] drivers/perf: riscv: Restore SBI PMU fixes lost in a
 rebase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-riscv-pmu-restore-sbi-fixes-v1-1-c4fb790358e7@meta.com>
X-B4-Tracking: v=1; b=H4sIALgIIWsC/x3MSwqEQAxF0a1Ixh2wCi3UrUgP/Dw1Az8kKoK4d
 wuHhwv3JoMKjKrkJsUpJusS4X4JdVOzjGDpo8mnPjjvclax7uRtPlhh+6pga4UHuWDcBxRoQx6
 yMqN42BRfiIP6/zwvA7Jlzm0AAAA=
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>, 
 Anup Patel <anup@brainfault.org>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atish.patra@linux.dev>
X-Mailer: b4 0.13.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_013040_922584_4ACC6517 
X-CRM114-Status: GOOD (  16.63  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch restores some of the behavior that was lost during SBI counter
delegation revisions from upstream. All of them belong to a single patch
specified in Fixes tag.

This patch is intended for a squash into the commit.

("RISC-V: perf: Implement supervisor counter delegation support")

Here is a quick summary of the 3 fixes.

1. Restore the widened event config space for 0-47 to 0-56
2. Skip the sbi counter start call if the counter mask is empty
3. Avoid a duplicate definition of riscv_pmu_sbi_available

All three were reported by Sashiko's AI review of the series on v10.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
This fixes 5d0ace07b6ab in riscv/for-next, so it can also be folded into
that commit.

Paul,
Sorry for the oversight. If you prefer me to send a full series,
please let me know. The other Sashiko review comments are just corner case
functional fixes which can be reviewed/taken during rc releases as well.
But I would go with whatever you prefer.
---
 drivers/perf/riscv_pmu_sbi.c | 32 +++++---------------------------
 1 file changed, 5 insertions(+), 27 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 546f0912412af..d0973adfddf2c 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -68,20 +68,7 @@ asm volatile(ALTERNATIVE(						\
 #define PERF_EVENT_FLAG_USER_ACCESS	BIT(SYSCTL_USER_ACCESS)
 #define PERF_EVENT_FLAG_LEGACY		BIT(SYSCTL_LEGACY)
 
-#define RVPMU_SBI_PMU_FORMAT_ATTR	"config:0-47"
-#define RVPMU_CDELEG_PMU_FORMAT_ATTR	"config:0-55"
-
-static ssize_t __maybe_unused rvpmu_format_show(struct device *dev, struct device_attribute *attr,
-						char *buf);
-
-#define RVPMU_ATTR_ENTRY(_name, _func, _config)	(			\
-	&((struct dev_ext_attribute[]) {				\
-		{ __ATTR(_name, 0444, _func, NULL), (void *)_config }	\
-	})[0].attr.attr)
-
-#define RVPMU_FORMAT_ATTR_ENTRY(_name, _config) \
-	RVPMU_ATTR_ENTRY(_name, rvpmu_format_show, (char *)_config)
-
+PMU_FORMAT_ATTR(event, "config:0-55");
 PMU_FORMAT_ATTR(firmware, "config:62-63");
 PMU_FORMAT_ATTR(counterid_mask, "config2:0-31");
 
@@ -92,9 +79,6 @@ static DEFINE_STATIC_KEY_FALSE(sbi_pmu_snapshot_available);
 	static_branch_unlikely(&sbi_pmu_snapshot_available)
 
 static DEFINE_STATIC_KEY_FALSE(riscv_pmu_sbi_available);
-#define riscv_pmu_sbi_available() \
-		static_branch_likely(&riscv_pmu_sbi_available)
-
 static DEFINE_STATIC_KEY_FALSE(riscv_pmu_cdeleg_available);
 
 /* Avoid unnecessary code patching in the one time booting path*/
@@ -110,7 +94,7 @@ static DEFINE_STATIC_KEY_FALSE(riscv_pmu_cdeleg_available);
 		static_branch_likely(&riscv_pmu_sbi_available)
 
 static struct attribute *riscv_sbi_pmu_formats_attr[] = {
-	RVPMU_FORMAT_ATTR_ENTRY(event, RVPMU_SBI_PMU_FORMAT_ATTR),
+	&format_attr_event.attr,
 	&format_attr_firmware.attr,
 	NULL,
 };
@@ -126,7 +110,7 @@ static const struct attribute_group *riscv_sbi_pmu_attr_groups[] = {
 };
 
 static struct attribute *riscv_cdeleg_pmu_formats_attr[] = {
-	RVPMU_FORMAT_ATTR_ENTRY(event, RVPMU_CDELEG_PMU_FORMAT_ATTR),
+	&format_attr_event.attr,
 	&format_attr_firmware.attr,
 	&format_attr_counterid_mask.attr,
 	NULL,
@@ -606,14 +590,6 @@ static void rvpmu_check_std_events(struct work_struct *work)
 
 static DECLARE_WORK(check_std_events_work, rvpmu_check_std_events);
 
-static ssize_t rvpmu_format_show(struct device *dev,
-				 struct device_attribute *attr, char *buf)
-{
-	struct dev_ext_attribute *eattr = container_of(attr,
-				struct dev_ext_attribute, attr);
-	return sysfs_emit(buf, "%s\n", (char *)eattr->var);
-}
-
 static int rvpmu_ctr_get_width(int idx)
 {
 	return pmu_ctr_list[idx].width;
@@ -1427,6 +1403,8 @@ static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
 	} else {
 		for (i = 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
 			ctr_start_mask = cpu_hw_evt->used_hw_ctrs[i] & ~ctr_ovf_mask;
+			if (!ctr_start_mask)
+				continue;
 			/* Start all the counters that did not overflow in a single shot */
 			sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, i * BITS_PER_LONG,
 				  ctr_start_mask, 0, 0, 0, 0);

---
base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
change-id: 20261215-riscv-pmu-restore-sbi-fixes-d6e8eb656494

Best regards,
-- 
Atish Patra <atishp@meta.com>


