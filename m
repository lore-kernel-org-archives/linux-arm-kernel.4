Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FF5606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rh2NbYU4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=XiiRi8wS;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0xds/ziH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FGyfSpcD/EYK0fm/jtoy84kQO59WzbJyXNqIYGMS1Mw=; b=Rh2NbYU4E1LSsslfEcEB2lp3UH
	I/M1cV0wo+XRtoG5sate0EOIgc1lajB84rUCkJkdG3HHe83/st9ZHFu2EurDsQhkei1M0flD4NJND
	k1zXnicYlWP7/PuyLlLFS9BZY9i1unmrB8XEc8bOYaphCHyWWPOvevkWZCsuSku4zlzdOiJiTX8a4
	CxznrrgOeLdA9ECTb6Jjs3BlBqorrjfZjrrBx1K+EspNNQTlWwUk+dixwQYuYe5zwX0xi1eXT1G5H
	XZp5vP8k/AztRT1Ki66mHJ7YwlHo/fhI8DYvi2+qFPHbFdMuoKqAn0b7MPofsFamBaCCp6M2AGIXj
	i6ubHTyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCv-0000000CArU-15nt;
	Wed, 23 Dec 2026 03:40:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5n-0000000C6Sz-029l
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:32:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=FGyfSpcD/EYK0fm/jtoy84kQO59WzbJyXNqIYGMS1Mw=; b=XiiRi8wSUpbkLPNlu+jkVALI8r
	w7vLrebQI8K8rJFNcjUcRro6aLw9LaQTLpi9N2c1T9p7mfC/3Y4WNtRxN7mmhKLDMNF2kxMkuiEzd
	dm1ZMiG0qXrPFd/Y/j7CGcsSDLc7D/1Z3kl/sgzosDlfP+NdcGQ/UWgEkQWnde2DCJ9mHuJtyjGAg
	pre4Qb3YL0FZesqcwlcWW+GGldIunIc0LD/QUHkt3rMnbhJWOA2I/+MxMflV+Un+/TohABugfz+sT
	a6Bde5KdQDYx53T3d83asYKEJCmsc3FnQh0KUvrO35fa6Gh0mRDoyKJbgj0TmuLaKXhl/BLjSDybG
	teergkXQ==;
Received: from canpmsgout02.his.huawei.com ([113.46.200.217])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5d-0000000BrkM-3co9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:40 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=FGyfSpcD/EYK0fm/jtoy84kQO59WzbJyXNqIYGMS1Mw=;
	b=0xds/ziHhA9TTVVh4cWmAtll3FKqjHf/zOSuwF7rsmiiC7EiQwQ5VQE4DIfgkI4KvKS1Iz25I
	FqzMAHIerhswebeKU1eYsKPinQWZWT6bBwtLxDMjXCsQs3OHCN66jrWiMuZ/OhqEsmcKZgGROMJ
	35I/pNqc3QmAy/rLbgJr/Nw=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZH33vHzcZyX;
	Wed, 23 Dec 2026 11:30:31 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 270324057D;
	Wed, 23 Dec 2026 11:32:28 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:25 +0800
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
Subject: [RFC PATCH 66/86] KVM: arm64: pvm: Reject SError injection with a syndrome
Date: Wed, 23 Dec 2026 11:29:14 +0800
Message-ID: <20261223032939.2588-67-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033234_996303_702C2C9C 
X-CRM114-Status: GOOD (  12.30  )
X-Spam-Score: -2.5 (--)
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

On a host with RAS, KVM_GET_VCPU_EVENTS would set serror_has_esr even
though PVM cannot inject a syndrome supplied by userspace.

Hide KVM_CAP_ARM_INJECT_SERROR_ESR and clear serror_has_esr on read.
Reject a pending SError with a syndrome in KVM_SET_VCPU_EVENTS.
Userspace can still restore the pending state without a syndrome.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/arm.c   | 2 +-
 arch/arm64/kvm/guest.c | 7 ++++++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index e9e0cbc5c026..4a99546f5dcb 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -529,7 +529,7 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 		r = !is_pvm_mode() && kvm_supports_guest_pmuv3();
 		break;
 	case KVM_CAP_ARM_INJECT_SERROR_ESR:
-		r = cpus_have_final_cap(ARM64_HAS_RAS_EXTN);
+		r = !is_pvm_mode() && cpus_have_final_cap(ARM64_HAS_RAS_EXTN);
 		break;
 	case KVM_CAP_ARM_VM_IPA_SIZE:
 		r = get_kvm_ipa_limit();
diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index df3af91c492a..a7bc61fb7407 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -762,7 +762,8 @@ int kvm_arch_vcpu_ioctl_set_sregs(struct kvm_vcpu *vcpu,
 int __kvm_arm_vcpu_get_events(struct kvm_vcpu *vcpu,
 			      struct kvm_vcpu_events *events)
 {
-	events->exception.serror_has_esr = cpus_have_final_cap(ARM64_HAS_RAS_EXTN);
+	events->exception.serror_has_esr = !is_pvm_mode() &&
+					 cpus_have_final_cap(ARM64_HAS_RAS_EXTN);
 	events->exception.serror_pending = (vcpu->arch.hcr_el2 & HCR_EL2_VSE) ||
 					   vcpu_get_flag(vcpu, NESTED_SERROR_PENDING);
 
@@ -800,6 +801,10 @@ int __kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 	u64 esr = events->exception.serror_esr;
 	int ret = 0;
 
+	/* PVM can restore a pending SError, but exposes no RAS syndrome. */
+	if (is_pvm_mode() && serror_pending && has_esr)
+		return -EINVAL;
+
 	/*
 	 * EL2 injects an external abort only to complete a forwarded abort.
 	 * SError injection is forwarded.

