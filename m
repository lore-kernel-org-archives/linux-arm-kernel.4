Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F20A9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rBRtB2Zl;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=SXmoutAv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q5SclSHy5xEs/VPwXnmYA8QqBXaIfj++FpdRNasUcMI=; b=rBRtB2ZlC2e3tlEEizsH3Lt/34
	NZbSXBNecj/PKMUu+1CY5wapgOEeIvZzILTMkUarm4bgVn2Y31WORLLf5Bcu9DLD0pXnhhQXFK4RV
	RVT2dwXnxjwx56BXovg7004p+AFmkfDr9ATMC8A/7nHKFlPSOps/4ZmcTY3cLQb8bAT3oQaLX8p0H
	gnx8YL2HBb2V0Mb1s350+mHnSibSW20IwBg5xQhlpQpIkyU3VnDkOtm0YsGxsAY9q/qb+xOc+vXKO
	P0e47++cmChzUPdqqcFguazy88++bsBzZRrnuTrqg7iWSELzOycEnLAQxReGoyqXq+AXCyeGLj886
	PSBvd6ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVH4-00000003pcp-3dxm;
	Tue, 29 Dec 2026 11:21:51 +0000
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com ([34.218.115.239])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVGv-00000003pXY-05gf
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:21:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798543301; x=1830079301;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Q5SclSHy5xEs/VPwXnmYA8QqBXaIfj++FpdRNasUcMI=;
  b=SXmoutAvz8+pScaAOT1fBhXF7MRf+c2/9SA17Iiu1KG3hcrWB6Hc8Vda
   MVOkxwWjhAgnasAXhJVCKKy+MtFeHbZkOjLLBt51EC9rFCrldxjZHtV9s
   8UTiPGNuK7dPXZS6RCwrcFG0Nd586vWnS6Xm5hkmGNbo1nMJTjGBnVt0/
   czUm5zkhbK5ilVK7A4pd35WI41nGKBuzhEp56Yu7WPYlIPp+0gggurqgb
   7zyJVL+LGMoxTh062eO/njTI1aQHSTDqEdIPTvv8LzrHA5yP9MDBZhqgX
   Dv1bt+seSDa8VYW6Z40d+nSlHm9HeyBguuB+36ybzUd4w/cS27LNw0tv6
   A==;
X-CSE-ConnectionGUID: Pj7ejOlRQvG1Ac2HignjYA==
X-CSE-MsgGUID: LCcDvlCaR5q7FuiRP3SD0Q==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38181976"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:21:37 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:23124]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.45.7:2525] with esmtp (Farcaster)
 id 04b88c29-d004-42af-b14d-6cf8139790fd; Tue, 29 Dec 2026 11:21:37 +0000 (UTC)
X-Farcaster-Flow-ID: 04b88c29-d004-42af-b14d-6cf8139790fd
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 11:21:36 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Tue, 29 Dec 2026
 11:21:33 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
CC: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose
	<suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, Will Deacon
	<will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Peter Zijlstra <peterz@infradead.org>, Kan Liang
	<kan.liang@linux.intel.com>, Paolo Bonzini <pbonzini@redhat.com>, "Sean
 Christopherson" <seanjc@google.com>, Shuah Khan <shuah@kernel.org>,
	<kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <nh-open-source@amazon.com>, "Evangelos
 Petrongonas" <epetron@amazon.de>
Subject: [PATCH 3/6] KVM: arm64: PMU: Factor out perf event attribute setup
Date: Tue, 29 Dec 2026 11:18:38 +0000
Message-ID: <20261229111841.1900768-4-epetron@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261229111841.1900768-1-epetron@amazon.de>
References: <20261229111841.1900768-1-epetron@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_032141_111852_A46BA583 
X-CRM114-Status: GOOD (  17.13  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the code that works out the attributes of a counter's perf event
into kvm_pmu_perf_event_attr(), so that they can be compared with the
attributes of an existing event. The period and the enable state stay
in kvm_pmu_create_perf_event(), as they change while the event exists.

No functional change intended.

Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
An LLM coding assistant was used for the investigation and to draft this
patch, its tests and its changelog under my guidance. I have signed off
the output.

 arch/arm64/kvm/pmu-emul.c | 67 +++++++++++++++++++++++----------------
 1 file changed, 40 insertions(+), 27 deletions(-)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 0a8642c23635..790754d479f5 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -707,22 +707,20 @@ static int kvm_map_pmu_event(struct kvm *kvm, unsigned int eventsel)
 	return eventsel;
 }
 
-/**
- * kvm_pmu_create_perf_event - create a perf event for a counter
- * @pmc: Counter context
+/*
+ * Fill in the attributes of the perf event that backs a counter, except for
+ * its period and enable state. Returns false if no perf event backs it.
  */
-static void kvm_pmu_create_perf_event(struct kvm_pmc *pmc)
+static bool kvm_pmu_perf_event_attr(struct kvm_pmc *pmc,
+				    struct perf_event_attr *attr)
 {
 	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
 	struct arm_pmu *arm_pmu = vcpu->kvm->arch.arm_pmu;
-	struct perf_event *event;
-	struct perf_event_attr attr;
 	int eventsel;
 	u64 evtreg;
 
 	evtreg = kvm_pmc_read_evtreg(pmc);
 
-	kvm_pmu_stop_counter(pmc);
 	if (pmc->idx == ARMV8_PMU_CYCLE_IDX)
 		eventsel = ARMV8_PMUV3_PERFCTR_CPU_CYCLES;
 	else
@@ -734,7 +732,7 @@ static void kvm_pmu_create_perf_event(struct kvm_pmc *pmc)
 	 */
 	if (eventsel == ARMV8_PMUV3_PERFCTR_SW_INCR ||
 	    eventsel == ARMV8_PMUV3_PERFCTR_CHAIN)
-		return;
+		return false;
 
 	/*
 	 * If we have a filter in place and that the event isn't allowed, do
@@ -742,7 +740,7 @@ static void kvm_pmu_create_perf_event(struct kvm_pmc *pmc)
 	 */
 	if (vcpu->kvm->arch.pmu_filter &&
 	    !test_bit(eventsel, vcpu->kvm->arch.pmu_filter))
-		return;
+		return false;
 
 	/*
 	 * Don't create an event if we're running on hardware that requires
@@ -750,35 +748,50 @@ static void kvm_pmu_create_perf_event(struct kvm_pmc *pmc)
 	 */
 	eventsel = kvm_map_pmu_event(vcpu->kvm, eventsel);
 	if (eventsel < 0)
-		return;
+		return false;
 
-	memset(&attr, 0, sizeof(struct perf_event_attr));
-	attr.type = arm_pmu->pmu.type;
-	attr.size = sizeof(attr);
-	attr.pinned = 1;
-	attr.disabled = !kvm_pmu_counter_is_enabled(pmc);
-	attr.exclude_user = !kvm_pmc_counts_at_el0(pmc);
-	attr.exclude_hv = 1; /* Don't count EL2 events */
-	attr.exclude_host = 1; /* Don't count host events */
-	attr.config = eventsel;
+	memset(attr, 0, sizeof(*attr));
+	attr->type = arm_pmu->pmu.type;
+	attr->size = sizeof(*attr);
+	attr->pinned = 1;
+	attr->exclude_user = !kvm_pmc_counts_at_el0(pmc);
+	attr->exclude_hv = 1; /* Don't count EL2 events */
+	attr->exclude_host = 1; /* Don't count host events */
+	attr->config = eventsel;
 
 	/*
 	 * Filter events at EL1 (i.e. vEL2) when in a hyp context based on the
 	 * guest's EL2 filter.
 	 */
 	if (unlikely(is_hyp_ctxt(vcpu)))
-		attr.exclude_kernel = !kvm_pmc_counts_at_el2(pmc);
+		attr->exclude_kernel = !kvm_pmc_counts_at_el2(pmc);
 	else
-		attr.exclude_kernel = !kvm_pmc_counts_at_el1(pmc);
+		attr->exclude_kernel = !kvm_pmc_counts_at_el1(pmc);
 
-	/*
-	 * If counting with a 64bit counter, advertise it to the perf
-	 * code, carefully dealing with the initial sample period
-	 * which also depends on the overflow.
-	 */
+	/* If counting with a 64bit counter, advertise it to the perf code */
 	if (kvm_pmc_is_64bit(pmc))
-		attr.config1 |= PERF_ATTR_CFG1_COUNTER_64BIT;
+		attr->config1 |= PERF_ATTR_CFG1_COUNTER_64BIT;
+
+	return true;
+}
+
+/**
+ * kvm_pmu_create_perf_event - create a perf event for a counter
+ * @pmc: Counter context
+ */
+static void kvm_pmu_create_perf_event(struct kvm_pmc *pmc)
+{
+	struct perf_event *event;
+	struct perf_event_attr attr;
+
+	kvm_pmu_stop_counter(pmc);
+
+	if (!kvm_pmu_perf_event_attr(pmc, &attr))
+		return;
+
+	attr.disabled = !kvm_pmu_counter_is_enabled(pmc);
 
+	/* The sample period depends on where the counter overflows */
 	attr.sample_period = compute_period(pmc, kvm_pmu_get_pmc_value(pmc));
 
 	event = perf_event_create_kernel_counter(&attr, -1, current,
-- 
2.53.0


