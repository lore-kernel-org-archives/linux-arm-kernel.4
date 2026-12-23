Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A695A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZwG4GsmY;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OwtYEa96
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=M/Eb+R7S1xliNMNU0SrgYCC6gQSkQEZm4SffkoCQje8=; b=ZwG4GsmYKbaapS1SdfTSUyvp8R
	XN4HJU2PU9qBiE5kGTh6e3MN2a5ProkNeXbfRJ8W8zjA5hsW01e7eMYzlcd+dd+g3wE4v2/OdR9KQ
	2Wdbqij3TTG5sc9odAGdJFhflfiCXKWhS+EXxz+8VEJ3IuyYO9B7FCDcY4nfqCo+zlF9SDqN9bsDy
	XPqXa+f9VHUgFFkjqFV7kiacDz+6owh9hKt4OeHNT1LyNHkv69CSGAsPJjQOL6CclfhLt0q1N9mIJ
	gAukXfpAJCzEKlLwPaS6tSvS0lPe4U4epbFwmax5wnF10KmJFl1bi70XJpH3t/6OX4AapTQEsZbwn
	1bVQEokQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJso-0000000D0pJ-3VEi;
	Wed, 23 Dec 2026 10:47:46 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJsl-0000000D0oV-1jXS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:47:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=M/
	Eb+R7S1xliNMNU0SrgYCC6gQSkQEZm4SffkoCQje8=; b=OwtYEa9625N5hDjc2p
	BxE8W7jq2OCCzAkgSgf4x98Mo08d1FJ5BdMTM+Wo5aDiw/RwumeTM7aOKQQo2gxQ
	QNTxAcSDCEXJobGMmBGIoYL1XSR8bpVeF31JBtGWh5gXi+GOoi7EgPxTqnUcCkuG
	ibZWFnd8RT5QZCT0uln0S6GIw=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3tz+9pitre8L8QQ--.36722S2;
	Wed, 23 Dec 2026 18:47:26 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] perf/arm_pmuv3: fix branch stack leaks on probe failure
Date: Wed, 23 Dec 2026 18:47:25 +0800
Message-ID: <20261223104725.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3tz+9pitre8L8QQ--.36722S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWr15KrWkCw45GF17GFW7Jwb_yoW5CFyrpF
	Z3C34akr4rG3Zaq3sxJr4jqa45JaykXF9rWrW0v393ZFn8Jr1jqF40ka95uryDCF4vkFya
	qr98t347WrWjya7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEfOzJUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7h5+vGsrpr6bzwAA3+
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_024744_076331_D795B295 
X-CRM114-Status: GOOD (  14.23  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

branch_records_alloc() allocates a perf_branch_stack for each CPU in
armpmu->supported_cpus.  If an allocation fails partway through, the
function returns -ENOMEM without freeing the branch stacks already
allocated for earlier CPUs.

If allocation succeeds but a later probe step fails (IRQ request or PMU
registration), armpmu_free() releases hw_events with free_percpu() but
does not free the separately allocated per-CPU branch_stack buffers,
leaking them as well.

Add branch_records_free() for the partial-allocation failure, and free
the per-CPU branch_stack pointers in armpmu_free() before releasing
hw_events.  Clear the pointers so both cleanup paths remain idempotent.

Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record Buffer Extension (BRBE)")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/perf/arm_pmu.c   | 16 ++++++++++++++++
 drivers/perf/arm_pmuv3.c | 22 +++++++++++++++++++++-
 2 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/arm_pmu.c b/drivers/perf/arm_pmu.c
index 1150695..a8d563f 100644
--- a/drivers/perf/arm_pmu.c
+++ b/drivers/perf/arm_pmu.c
@@ -916,6 +916,22 @@ out:
 
 void armpmu_free(struct arm_pmu *pmu)
 {
+	int cpu;
+
+	/*
+	 * PMUv3 branch stack buffers are allocated per CPU separately from
+	 * hw_events; release them before freeing the per-CPU area.  This also
+	 * covers a successful branch_records_alloc() followed by a later probe
+	 * failure.
+	 */
+	for_each_cpu(cpu, &pmu->supported_cpus) {
+		struct pmu_hw_events *events_cpu;
+
+		events_cpu = per_cpu_ptr(pmu->hw_events, cpu);
+		kfree(events_cpu->branch_stack);
+		events_cpu->branch_stack = NULL;
+	}
+
 	free_percpu(pmu->hw_events);
 	kfree(pmu);
 }
diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 03359e0..2d18795 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -1397,6 +1397,24 @@ static void __armv8pmu_probe_pmu(void *info)
 	brbe_probe(cpu_pmu);
 }
 
+/*
+ * Free branch stacks allocated so far after a partial allocation failure.
+ * The loop follows the same supported_cpus mask as the allocator; NULL
+ * pointers from CPUs not reached yet are safe to pass to kfree().
+ */
+static void branch_records_free(struct arm_pmu *armpmu)
+{
+	int cpu;
+
+	for_each_cpu(cpu, &armpmu->supported_cpus) {
+		struct pmu_hw_events *events_cpu;
+
+		events_cpu = per_cpu_ptr(armpmu->hw_events, cpu);
+		kfree(events_cpu->branch_stack);
+		events_cpu->branch_stack = NULL;
+	}
+}
+
 static int branch_records_alloc(struct arm_pmu *armpmu)
 {
 	size_t size = struct_size_t(struct perf_branch_stack, entries,
@@ -1408,8 +1426,10 @@ static int branch_records_alloc(struct arm_pmu *armpmu)
 
 		events_cpu = per_cpu_ptr(armpmu->hw_events, cpu);
 		events_cpu->branch_stack = kzalloc(size, GFP_KERNEL);
-		if (!events_cpu->branch_stack)
+		if (!events_cpu->branch_stack) {
+			branch_records_free(armpmu);
 			return -ENOMEM;
+		}
 	}
 	return 0;
 }
-- 
2.53.0


