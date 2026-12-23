Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFF8606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=01W9ArL6;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=k6tzkw0v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fw7giZwBh7eqaPu246FiKJfFBJzeT1q/BODLzF230IU=; b=01W9ArL69PCVdK+bsIsIw784pz
	TCBthNr1ybu3IYrQFyt7+o9jJh5K6vKd8pz/XOsoCnq69V8mkyWTdlX0aEIUBps4EmlU+KETym+0F
	esXVAR2LYQXkkZ6SXxl+eJ2TEAv2yxrnZVZJFc9xJGEEGKoPSQlqxtJWyXUnriIsTWKDho++X5IHN
	PHO4zDTRqB8vJywRRnyFzjwaBoGb2NnIpT/PH4/gcgn9V6Gb3/u3wT/KjNaV0/e9Td9ObeFT2/eam
	RBYNIpgvkjV7o7u0AtWyVNejLVuz68ji9J0ies0yeLokIHeD3FHuRpWCk60KoXwgmt2To7fHSEkY1
	Fu7Za0Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD3z-0000000C4oL-16AE;
	Wed, 23 Dec 2026 03:30:51 +0000
Received: from [113.46.200.222] (helo=canpmsgout07.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD3W-0000000C4aG-3RT9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:30:25 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Fw7giZwBh7eqaPu246FiKJfFBJzeT1q/BODLzF230IU=;
	b=k6tzkw0v25cagwjWBt8JiMuJyOWRs0WX/8qQF/MQO+wyTHnrclb7len0bejzzv/15LEIyToJA
	ZCrlkMl+0PKgEDP9tZI5ywSfSieONp4bEerwUWHbtQUW6ZF63DAe3wwdduo+Iff0TlvyMzPuTJ1
	Hj8/7jOTyoltAzokMOR0N8Q=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jvHX25wvNzLlXJ;
	Wed, 23 Dec 2026 11:28:34 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id D2ED640586;
	Wed, 23 Dec 2026 11:30:17 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:15 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 06/86] KVM: arm64: pvm: Install EL1 vectors around the PVM guest run
Date: Wed, 23 Dec 2026 11:28:14 +0800
Message-ID: <20261223032939.2588-7-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_193023_191789_FCCE5573 
X-CRM114-Status: GOOD (  13.23  )
X-Spam-Score: -3.6 (---)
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

__pvm_guest_enter() recovers x0 and x1 from the frame left by the
EL1 vectors. Select the PVM switch and its vectors together in
the VHE run loop.

Install the per-CPU KVM vector in VBAR_EL1 for the duration of the
loop. On exit, restore the kernel vectors if the kernel is unmapped at
EL0. Otherwise restore the CPU's own vectors.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/vhe/switch.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 2178bdd5da05..8d6c4e509cc5 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -120,6 +120,11 @@ static void __activate_traps(struct kvm_vcpu *vcpu)
 {
 	u64 val;
 
+	if (is_pvm_mode()) {
+		write_sysreg(__this_cpu_read(kvm_hyp_vector), vbar_el1);
+		return;
+	}
+
 	___activate_traps(vcpu, __compute_hcr(vcpu));
 
 	if (has_cntpoff()) {
@@ -152,6 +157,13 @@ static void __deactivate_traps(struct kvm_vcpu *vcpu)
 {
 	const char *host_vectors = vectors;
 
+	if (is_pvm_mode()) {
+		if (!arm64_kernel_unmapped_at_el0())
+			host_vectors = __this_cpu_read(this_cpu_vector);
+		write_sysreg(host_vectors, vbar_el1);
+		return;
+	}
+
 	___deactivate_traps(vcpu);
 
 	write_sysreg_hcr(HCR_HOST_VHE_FLAGS);
@@ -605,7 +617,7 @@ static bool fixup_guest_exit(struct kvm_vcpu *vcpu, u64 *exit_code)
 	return __fixup_guest_exit(vcpu, exit_code, hyp_exit_handlers);
 }
 
-/* Switch to the guest for VHE systems running in EL2 */
+/* Switch to the guest from EL2 with VHE or from EL1 in PVM mode. */
 static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 {
 	struct kvm_cpu_context *host_ctxt;
@@ -634,7 +646,10 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 
 	do {
 		/* Jump in the fire! */
-		exit_code = __guest_enter(vcpu);
+		if (is_pvm_mode())
+			exit_code = __pvm_guest_enter(vcpu);
+		else
+			exit_code = __guest_enter(vcpu);
 
 		/* And we're baaack! */
 	} while (fixup_guest_exit(vcpu, &exit_code));

