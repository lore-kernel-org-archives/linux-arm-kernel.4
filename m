Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5213B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 08:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pIRalEvS;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mSU5xody
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xfswpfc8GImxniwLGZzVaNTaU5kGkoB+/S9pfXvPiSg=; b=pIRalEvSvlDmWp
	hXKRmVy3MqognlDG/mUyODcsyGaPFm55CCtBNZzgFIpc9oXHKERu48g1fiiyh/9uNcvw2bUSi4D81
	1JbMhAt1yI/sWJfWUy6hqfLqsDDwJXxHhZCF/fMwLqPAgtGwrAIP4jlrLxDbepPrADwyPGqRRCqco
	KMoL/D5V/gznyQ+s6JqTZDEhlhAA6GQi14gp6ApW087yAnVPCvzNGZEVdK79Sex1uwkTc1oWBZybN
	z1YP96TU5I+YvMUMgzOzV+OVU3HaD1KHu/DeO6cfRH4enFyyn6fogn3j3PULz1PGzPs+0/6+D7dba
	ykXLAuNeRB6/XnYwTBfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqqK-00000008Y4C-2hug;
	Tue, 08 Dec 2026 08:46:36 +0000
Received: from out-49.mta0.migadu.com ([2001:41d0:1004:224b::31] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqqF-00000008Y2M-0Nqz
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 08:46:34 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=OY9ztjk7SczBV8lzJ558a0n4tvurDtXRtyQVZzzUq7M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796719589; v=1; x=1797324389;
 b=mSU5xodyFtQRDzK7fysNNCH6FXfj5bO6LTmrZc7sdZrcuZAA2VTKy1RFb2Tci4INs8egLFkg
 FAMZtG+YHkty/vx9ZULSu07jBImdmMUBpZfBY+UzTJMuW5crD48VqJHwHTdvr+851wysAFxjs2D
 KbDxrl0K4nqhmZWCK768pzXY=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 6c7b2b39b9c77f7f;
	Tue, 08 Dec 2026 08:46:29 +0000
X-Mizu-Trace-ID: 6c7b2b39b9c77f7f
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
Subject: [PATCH v2 3/4] KVM: arm64: Update the host's copy of a protected vCPU's mode on every exit
Date: Tue,  8 Dec 2026 08:46:17 +0000
Message-ID: <20261208084618.2006915-4-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208084618.2006915-1-fuad.tabba@linux.dev>
References: <20261208084618.2006915-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_004633_593556_248975E2 
X-CRM114-Status: GOOD (  13.68  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The host's copy of a protected vCPU's PSTATE holds only the mode bits,
with SErrors masked, but EL2 updates it only on WFx, system register
and data abort exits, and leaves out PSR_MODE32_BIT. After any other
exit the host reads an older mode, or what the VMM wrote before the
vCPU first ran. These exits include the one that EL2 forces when it
finds the guest in AArch32, after which the host tests the mode for
AArch32.

Update the copy on every exit, and include PSR_MODE32_BIT.

Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/hyp/nvhe/hyp-main.c | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-main.c b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
index 179d7c8277b88..e082aace630cc 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
@@ -347,15 +347,7 @@ static u64 pvm_host_esr(u64 esr)
  */
 static unsigned long pvm_host_pstate(unsigned long pstate)
 {
-	return (pstate & PSR_MODE_MASK) | PSR_A_BIT;
-}
-
-static void handle_pvm_exit_wfx(struct pkvm_hyp_vcpu *hyp_vcpu)
-{
-	struct kvm_vcpu *host_vcpu = hyp_vcpu->host_vcpu;
-	struct kvm_vcpu *vcpu = &hyp_vcpu->vcpu;
-
-	*vcpu_cpsr(host_vcpu) = pvm_host_pstate(*vcpu_cpsr(vcpu));
+	return (pstate & (PSR_MODE_MASK | PSR_MODE32_BIT)) | PSR_A_BIT;
 }
 
 static void handle_pvm_exit_sys64(struct pkvm_hyp_vcpu *hyp_vcpu)
@@ -364,9 +356,6 @@ static void handle_pvm_exit_sys64(struct pkvm_hyp_vcpu *hyp_vcpu)
 	struct kvm_vcpu *vcpu = &hyp_vcpu->vcpu;
 	u64 esr = kvm_vcpu_get_esr(vcpu);
 
-	/* The mode is required for the host to emulate some sysregs */
-	*vcpu_cpsr(host_vcpu) = pvm_host_pstate(*vcpu_cpsr(vcpu));
-
 	/* r0 as transfer register between the guest and the host. */
 	if (pvm_sys64_is_write(esr)) {
 		int rt = kvm_vcpu_sys_get_rt(vcpu);
@@ -407,7 +396,6 @@ static void handle_pvm_exit_dabt(struct pkvm_hyp_vcpu *hyp_vcpu)
 		vcpu_set_reg(host_vcpu, 0, rt_val);
 	}
 
-	*vcpu_cpsr(host_vcpu) = pvm_host_pstate(*vcpu_cpsr(vcpu));
 	host_vcpu->arch.fault.far_el2 = vcpu->arch.fault.far_el2 & GENMASK(11, 0);
 	host_vcpu->arch.fault.hpfar_el2 = vcpu->arch.fault.hpfar_el2;
 	sctlr = __vcpu_sys_reg(vcpu, SCTLR_EL1) & (SCTLR_ELx_EE | SCTLR_EL1_E0E);
@@ -466,7 +454,6 @@ static const hyp_entry_exit_handler_fn entry_hyp_pvm_handlers[] = {
 
 static const hyp_entry_exit_handler_fn exit_hyp_pvm_handlers[] = {
 	[0 ... ESR_ELx_EC_MAX]		= NULL,
-	[ESR_ELx_EC_WFx]		= handle_pvm_exit_wfx,
 	[ESR_ELx_EC_SYS64]		= handle_pvm_exit_sys64,
 	[ESR_ELx_EC_IABT_LOW]		= handle_pvm_exit_iabt,
 	[ESR_ELx_EC_DABT_LOW]		= handle_pvm_exit_dabt,
@@ -773,6 +760,7 @@ static void sync_hyp_vcpu(struct pkvm_hyp_vcpu *hyp_vcpu, u32 exit_reason)
 			.esr_el2 = pvm_host_esr(hyp_vcpu->vcpu.arch.fault.esr_el2),
 			.disr_el1 = hyp_vcpu->vcpu.arch.fault.disr_el1,
 		};
+		*vcpu_cpsr(host_vcpu) = pvm_host_pstate(*vcpu_cpsr(&hyp_vcpu->vcpu));
 	} else {
 		/* Non-protected: the host gets the full fault. */
 		host_vcpu->arch.fault = hyp_vcpu->vcpu.arch.fault;
-- 
2.47.3


