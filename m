Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C874606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VBKTkgJY;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=kFdP1CNV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PG23OzH3OCE13i8TlTYAUxvNkUq2TaewdR2UNgNhI/A=; b=VBKTkgJYwbCoKs1xcdvIy+v9Lg
	OKaTuVVgG5b/F6xQS4TpfBXDRdqGLsH4NRwZ4MRVire+zy04MUmyk/4s6Dwm1/e8TKHRecoAVtrqW
	3Ez8RZSJwVrXboQeYtNfWEL5/iNCyzD6EBZwNX/Jeo7KN6xd4ywX6t+DQXwlNinXCgdMqG0G+i2mM
	0azJoBSb2zNYmgZQlJd5frfQmg95Qc6wm3A247XnD4MSh8GSuuqCmIih5Pe/p84h4adyHLEL4EfpF
	4ZkLonJB085RX/m4uAUrGWyz+bKZb6xPqCuye3k6lzjDDqz1L0dcO8jRgb2bvnodmCI0lNXgFYq8D
	e9X9wc4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVFW-00000003pDx-3i3r;
	Tue, 29 Dec 2026 11:20:14 +0000
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com ([52.42.203.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVFU-00000003pDY-2wCK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:20:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798543212; x=1830079212;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=PG23OzH3OCE13i8TlTYAUxvNkUq2TaewdR2UNgNhI/A=;
  b=kFdP1CNVDtnHrvMDXuaR5sItSuEw510q2+ATwqfPmCS5uTPOEOcS2Srg
   GOK/MabwwnzDFQOeZvfCHhjVt2fCMhKBiPsfCMSVni59LyulHPjMBvTaq
   w5zPkUZNRysG5Ia676iQ6vSsV7ibIkDxjte1pHrszWCOVlfMocwwpwqlS
   Zul7cT2t/AUHsYrKPaSf3N6hEibL7S6MjTlgwXzFZRr0wY3YJdSDoFtw1
   hUhMFJpAcpftCLBQP954Q2SwQNyQSmD5upvHZez3K9oW8tUiEle5mYkEE
   Dp/oeMsVkSgwrZj/WrY32d2nWOQJTYxzF+SBye46g7oPcCX0jUdzf5Ee+
   A==;
X-CSE-ConnectionGUID: oU9BtSPlTWK7TSB/f8U1uQ==
X-CSE-MsgGUID: +vW8LSv1Qdu77H/W6rBI4A==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38381334"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:20:07 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:29862]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.25.218:2525] with esmtp (Farcaster)
 id 1879f63d-42c0-4411-9bbb-056330cf5ba1; Tue, 29 Dec 2026 11:20:07 +0000 (UTC)
X-Farcaster-Flow-ID: 1879f63d-42c0-4411-9bbb-056330cf5ba1
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 11:20:06 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Tue, 29 Dec 2026
 11:20:03 +0000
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
Subject: [PATCH 1/6] KVM: arm64: PMU: Invalidate perf events when the vCPU thread changes
Date: Tue, 29 Dec 2026 11:18:36 +0000
Message-ID: <20261229111841.1900768-2-epetron@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261229111841.1900768-1-epetron@amazon.de>
References: <20261229111841.1900768-1-epetron@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_032012_808935_946F7049 
X-CRM114-Status: GOOD (  12.69  )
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

A guest counter is backed by a perf event, which counts for the thread
that created it. When userspace runs the vCPU from another thread, the
events still count for the old one. The guest's counters no longer
follow the vCPU until the guest writes to them, which creates the
events again.

Invalidate the events when the vCPU thread changes, so that they are
created for the thread that runs the vCPU now.

Fixes: 7f7663587165 ("arm64: KVM: PMU: Add perf event map and introduce perf event creating function")
Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
The selftest of patch 5 fails without this patch: the guest's cycle
counter does not advance once a second thread runs the vCPU. It passes
with this patch alone under QEMU (TCG with EL2), and with the series on
a 192-core Neoverse V2 machine, in VHE, nVHE and protected mode each.

The Fixes tag comes without Cc: stable, as the fix uses
kvm_pmu_invalidate_event_mask() from the vPMU fixes this series is
based on.

An LLM coding assistant was used for the investigation and to draft this
patch, its tests and its changelog under my guidance. I have signed off
the output.

 arch/arm64/kvm/arm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 87ba67110a85..fd00f601e792 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1129,6 +1129,10 @@ int kvm_vcpu_first_run_init(struct kvm_vcpu *vcpu)
 
 int kvm_arch_vcpu_run_pid_change(struct kvm_vcpu *vcpu)
 {
+	/* The perf events count for the thread that created them */
+	if (vcpu_has_run_once(vcpu))
+		kvm_pmu_invalidate_event_mask(vcpu, kvm_pmu_implemented_counter_mask(vcpu));
+
 	return kvm_vcpu_first_run_init(vcpu);
 }
 
-- 
2.53.0


