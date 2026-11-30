Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD403606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1DXNU4Pv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXYLJ80g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XmmhieGPTrT/433p8pqGnfyZXuMwRBm5g/pep1nb6ns=; b=1DXNU4Pv8QVWMF
	TMVdfhO8SxK9jUWJI5qNthNSoaGz5E8zN8QyTGPeULY3qkarq6gLvjCtCC8kn9C5ROH7S/rUkSCIc
	DkPrOQOFLmioLr3RlVY+sbuHX0WBJdwY0OqHeja/W9uJ6qNTWK3xptjAqykQqr3S2kuAYNYye3a9r
	j8AJhMFUI35Sq0NmGRVCC+tNklVncv7VjycRVfHCbkR+mjkGG+B1k/j24fWLwXNh6tjg5a1cSe9YA
	PmKsuyUmhkHgkhiW4cbmhZqO2yGd0kjszIIdA4q0Mtd+9Ra8MeSMLJyKd62F6/HW38dOVdgvcxFO5
	r9U4gnbAUpIzhBpo18xQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXue4-00000003N1x-3fJP;
	Mon, 30 Nov 2026 06:13:48 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXue0-00000003Mzy-24Bk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 06:13:45 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so497764a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 22:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019223; x=1796624023; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmmhieGPTrT/433p8pqGnfyZXuMwRBm5g/pep1nb6ns=;
        b=GXYLJ80gXWy1+nlAmmdFf+DKrE1fPI3q2DiQDTChr0uJ0XbOiiW+N/I38YCEH2n66z
         lW7onJZWOU04FhG3oKnjjJQf/sLQ6Xa3qmnBqP3vv2ybJTsbCVDIQLFC+BVpo1lfshmw
         zQ/34b9SC/K/3R4yDDBSDJ70otSPh8CsegsSQK0vm5S0/V9IdNiA7h6mmQsAWaG6a4zk
         AgJISqp3rvV9FJ68h9n/969ANKXz42MrdKmipouovSxicFxsZOrQ10VwFe3oTNzoMo+y
         iUfp7y2F5UrcMx2F0zSDtrYnZVH9+yJHG0ZS7Q14H/OealfMO+QRVmXdSOfLRUTHJ6Dn
         ISBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019223; x=1796624023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmmhieGPTrT/433p8pqGnfyZXuMwRBm5g/pep1nb6ns=;
        b=NOzJ+vxB70VqpOJogllTE74ha3kknfqlfMcPjyPFe7wurL64hjmKji+C5Bl7qn6Xe+
         3YAASWEv9GXu2K5ZXj7VjqaRXPyPnGkFXSHk29nqvEZ+mYzGIwc4bhGE64H7o65fESs4
         aJzWostsfe6ERZmbSOcdkGzxJklehZfNYBek2HqMyESI/gg+Ne68N5CYNERum1bos80U
         4eHbzfIwMMqsoic/zIUq1+slqTUHdHfu/NP43BCmi+8ddEc7Z/FFjLN311345Ivr0zSq
         Pn0rKUkcZE056ihXGVPfguccZeCUkQs4Pt2+2+gd4Q01L4h2EcATvmz8coGmzs2Hcwp2
         2E2w==
X-Forwarded-Encrypted: i=1; AL+hErFkWr7yddV0YdQu9oEgty//N0Hu99B/VfjqpAzTBofrb5TvOW1DhlsJVcQ7+izdwi0n327E7y9q6OAVlUsyW8RH@lists.infradead.org
X-Gm-Message-State: APuU4Z8l9Og3MOAAJXZHhVwFPE+a8sW5sINaVibDwJ3V5dhqeaNxTL/3
	Vb6HoI1mnL6Eg/AvANNKx5rB0CXBHFy7hQXN/m51oerA6KnkQOD3BPMW
X-Gm-Gg: AZFdTZek9WSw8ohxXaB8BQUVhbJXfqGrWCWLdGeZCp1/12rzkzRm9bkEXCNlm8f9PT8
	EsaIMwbpQdmZbHBx9mxRnavdfFvp8eDEyflZ7bnR7/kWmA8B4gIL29wfTWbdtp84fc8cbhEKaoS
	aH51VQVFoxmzy6BmprpmnYy7HpR5tlQh872nv4h/nZBMfyqv2+FenIwetXGPWawNiIolmVc9dkA
	S0W+30a2s1UxKU9VCFP03ugvyH2ClN7hUv7uBoaYz917qoGSiEFnDJN1GDJceGeI0GX18w58Jw9
	PmOJ2iEE7NRurFsyDh+cHgzcDvELG8Cf1r57AU7ak9+BU7z+qVHCcC9ijauV6dP7dBrFPbWaxN+
	a3P4nrJRudu+8M1a6Q1C3Sjx7O8Swio2jB/fYwtmCUE7SnjwAVyD+ORFooifXgwdGSRHqMDvyW9
	j1SK34Qm2610SaxkYYCikX07xdkehNdOBVDb1vk7eOUA6PWmss5xfDOF/OxGbX3KV5ghPw05rdh
	hOeY9q1KuPlH3Ry2VFiDKZ9dLV8/FvCaYBDMrEHl+aN1VVrBjaZWwQMc9088l7+Vrxj0Knrn5MD
	J1tfFSKBGoiOfWWaesHLvX8mUrsqoIW0JmJ70su9Faai09nsLq+E9qc=
X-Received: by 2002:a17:90a:e7d0:b0:3b1:8396:ebf8 with SMTP id 98e67ed59e1d1-3b41c9325bcmr30003720a91.36.1796019223482;
        Sun, 29 Nov 2026 22:13:43 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b704cfesm19935389a91.1.2026.11.29.22.13.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:13:43 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: robh@kernel.org,
	leo.yan@arm.com,
	james.clark@linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v2 2/2] perf: arm_spe: Validate the data source filter per-bit
Date: Mon, 30 Nov 2026 14:13:31 +0800
Message-Id: <20261130061331.90095-3-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130061331.90095-1-leeonion.muyu@gmail.com>
References: <20261130061331.90095-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_221344_537435_D4817D9F 
X-CRM114-Status: GOOD (  19.61  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The data source filter (config4) is only checked for the presence of
the FDS feature and never validated per-bit, so a config asking to
filter on data sources the hardware does not support is accepted.

PMSDSFR_EL1 is an inclusion mask which the driver exposes inverted:
a set config4 bit requests that a data source is excluded, a cleared
bit requests that it is included. Unsupported filter bits are RAZ/WI
(Arm ARM DDI 0487 M.b, D24.7.10), so they are stuck at 0: exclusion
requests are always honoured, but requests to include an unsupported
data source are silently dropped while the filter is active.

Probe the supported filter bits of PMSDSFR_EL1 when FDS is
implemented and reject configs which ask to include an unsupported
data source. Group the check with the FDS presence check so that
config4 is only validated when the filter is in use. Keep a full
mask when the feature is not implemented so that the field cannot
be misread as 'all bits supported'.

Fixes: e6a27290d800 ("perf: arm_spe: Add support for filtering on data source")
Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/perf/arm_spe_pmu.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
index 0b1a088bb7c7..a0d0caf75145 100644
--- a/drivers/perf/arm_spe_pmu.c
+++ b/drivers/perf/arm_spe_pmu.c
@@ -93,6 +93,7 @@ struct arm_spe_pmu {
 
 	u64					pmsevfr_res0;
 	u64					pmsnevfr_res0;
+	u64					pmsdsfr_res0;
 	u16					max_record_sz;
 	u16					align;
 	struct perf_output_handle __percpu	*handle;
@@ -822,9 +823,19 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
 	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsnevfr_res0)
 		return -EOPNOTSUPP;
 
-	if (arm_spe_event_to_pmsdsfr(event) != U64_MAX &&
-	    !(spe_pmu->features & SPE_PMU_FEAT_FDS))
-		return -EOPNOTSUPP;
+	/*
+	 * The data source filter is exposed inverted, so validate the
+	 * value written to PMSDSFR_EL1 (~config4) rather than config4
+	 * itself.
+	 */
+	reg = arm_spe_event_to_pmsdsfr(event);
+	if (reg != U64_MAX) {
+		if (!(spe_pmu->features & SPE_PMU_FEAT_FDS))
+			return -EOPNOTSUPP;
+
+		if (reg & spe_pmu->pmsdsfr_res0)
+			return -EOPNOTSUPP;
+	}
 
 	if (attr->exclude_idle)
 		return -EOPNOTSUPP;
@@ -1236,6 +1247,13 @@ static void __arm_spe_pmu_dev_probe(void *info)
 		spe_pmu->pmsnevfr_res0 = U64_MAX;
 	}
 
+	if (spe_pmu->features & SPE_PMU_FEAT_FDS) {
+		write_sysreg_s(U64_MAX, SYS_PMSDSFR_EL1);
+		spe_pmu->pmsdsfr_res0 = ~read_sysreg_s(SYS_PMSDSFR_EL1);
+	} else {
+		spe_pmu->pmsdsfr_res0 = U64_MAX;
+	}
+
 	dev_info(dev,
 		 "probed SPEv1.%d for CPUs %*pbl [max_record_sz %u, align %u, features 0x%llx]\n",
 		 spe_pmu->pmsver - 1, cpumask_pr_args(&spe_pmu->supported_cpus),
-- 
2.34.1


