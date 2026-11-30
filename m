Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89031606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LpaL75Yb;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vPl2bUQ1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=biSxu4ULM/t49ga1muS9dZcPIKSx6yOVTzXVj2wApv4=; b=LpaL75YbGauS/t
	3MSUAb0x44rMIn9NShzm+z1dSD24pVk9zIJ9+Ovhrkx3GUh/+82rPKC07afGeZFt6WEADo6KD5Wmu
	25tZcUWUGyfdwQh1cVkneY9Q2Q0Iz72obLhF+bc63BBzMMK576gYd/hHhdi/olrWrAgATvM7etl+1
	fx/i2hnSwCW5kd6axDWrO24V2rnkA+vye95z7/bwCeu8mAdTY34SobT6SCeQs3ENCZ4Z15Q7ZFuN6
	Q6UD8GEN+ljwl7W5E4TWpY9NLIOxdU70MniCRJinouqAOAFBM4Q+R94JUbv1XkvhOJEStLq7KBm+U
	FRgG89FsIJi7uWgc+ryA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2cn-00000004wBJ-27Kw;
	Mon, 30 Nov 2026 14:45:01 +0000
Received: from out-162.mta1.migadu.com ([2001:41d0:203:375::a2] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2cd-00000004w7e-0RU0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:44:52 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=ieYUncoazgYkbmTajp+gQDXx732LHVBBFKdfYc9QhsM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796049889; v=1; x=1796654689;
 b=vPl2bUQ1cPjqdfgROz+3F0y4m9IGPbq/BTk1znLyvMI3WXjXpho2PiPeVmcBGCnQ7avQ8Tc6
 pD1qRJ+WAIHsMqvjU8ItYeH02td3GckZlcVa2MPakBzkW4ImZaukbSeF4Dzd9wPeV+4xOz/OReG
 skb7dLoV+vOrvHOw8JPNdNDY=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 94f124df1e84f11b;
	Mon, 30 Nov 2026 14:44:48 +0000
X-Mizu-Trace-ID: 94f124df1e84f11b
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Fuad Tabba <tabba@google.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] KVM: arm64: Reject KVM_RUN on a vCPU that's no longer initialized
Date: Mon, 30 Nov 2026 14:44:37 +0000
Message-ID: <20261130144438.3176276-3-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130144438.3176276-1-fuad.tabba@linux.dev>
References: <20261130144438.3176276-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_064451_291896_71F26F54 
X-CRM114-Status: GOOD (  11.59  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KVM_RUN returns -ENOEXEC on a vCPU that isn't initialized. The check was
there in kvm_arch_vcpu_ioctl_run() until commit b5aa368abfbf4 ("KVM: arm64:
Merge kvm_arch_vcpu_run_pid_change() and kvm_vcpu_first_run_init()")
moved it to kvm_arch_vcpu_run_pid_change(), which is called only when
the thread issuing KVM_RUN changes. However, KVM clears VCPU_INITIALIZED
on a vCPU that enters a disallowed AArch32 mode, and still runs it on
the next KVM_RUN from the same thread.

Restore the check in kvm_arch_vcpu_ioctl_run(). Keep the one in
kvm_arch_vcpu_run_pid_change(), which also prepares a vCPU for its
first run.

Fixes: b5aa368abfbf4 ("KVM: arm64: Merge kvm_arch_vcpu_run_pid_change() and kvm_vcpu_first_run_init()")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/arm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index cfaaadd97233f..6c2d3811f2814 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1417,6 +1417,9 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 	struct kvm_run *run = vcpu->run;
 	int ret;
 
+	if (unlikely(!kvm_vcpu_initialized(vcpu)))
+		return -ENOEXEC;
+
 	if (run->exit_reason == KVM_EXIT_MMIO) {
 		ret = kvm_handle_mmio_return(vcpu);
 		if (ret <= 0)
-- 
2.47.3


