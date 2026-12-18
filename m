Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3BD606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AjS86esh;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jg+GXjqU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vt17WgbNnwn8Z44XiICa+ipRKVPjIAVEEdTxy63l2DQ=; b=AjS86eshF9hzay
	ZoZliboetE8QZSVEz56v+dCnyUao4JQm3djPn8r1/BF/lm7nLg7S7Detpx6FsVLJRvTVyoURhtIfO
	aOQT4jw6Y8271Yt6HayhMwOF3kFjoSZWJ1VpTPKAwPHc4cR0hEOI6dleVbUJjZLMbqliU5BOQmYSZ
	u0N1UCCbzoeRgFHH95o8O/QA1l0BFizHLYVS0Crxk3tpHZ6FdKMgGyHwstVsRnYiTpfdRtWcCPiBe
	4zhw6c57MSE22LrKtEgUtCX67aPSzoDadDaxTW3ZKbmYAbrna5BLqM0L8PL56sM3UteXpsn5NCrk/
	7MBe7JsHoQ5sSMc1Cwrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea2Z-00000002wdx-3AKd;
	Fri, 18 Dec 2026 15:38:39 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea1k-00000002wEL-2htw
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:37:50 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 67EC51AC1;
	Fri, 18 Dec 2026 07:37:45 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 861813F86F;
	Fri, 18 Dec 2026 07:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608268; bh=ikP0Zcl2PauhcNb0N5lQ6naMEhbyYgYJCth7dGq1yMw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=jg+GXjqUUx4jG8qcuZ58vsmYpOo8ce1ox8NvEkoQzF2zrm/W15Whw/NduhFT75iFd
	 mmw5c/mt3bwz1ind82MDa0Kn5TD3dUn2i5J6ST4l2UOw9o/iVmhIWuAO4yVfsHONn2
	 54fD/vZ6v+/U//o1x9vWxhKAZ69GT37Xt7DJ4XkM=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Fri, 18 Dec 2026 15:36:59 +0000
Subject: [PATCH v2 09/10] KVM: arm64: vgic-v5: Report irqfd resampling as
 unsupported
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-kvm-vgicv5-fixes-v2-9-99358ca7fa6b@arm.com>
References: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
In-Reply-To: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_073749_174717_A112DB1B 
X-CRM114-Status: GOOD (  12.19  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KVM advertises irqfd resampling for VGICv5 VMs, but GICv5 hardware
handles guest interrupt deactivation without notifying KVM. This
leaves KVM unable to deassert the interrupt and signal the resamplefd.

Set no_irqfd_resample on successful VGICv5 creation so the VM's
KVM_CAP_IRQFD_RESAMPLE query returns zero as soon as KVM_CREATE_DEVICE
succeeds, before VGIC initialisation.

Return EINVAL for KVM_IRQFD assignments with KVM_IRQFD_FLAG_RESAMPLE
once the VGICv5 is initialised. Plain irqfds remain available and
the /dev/kvm capability query continues to report support.

Fixes: 9b7aa05533f1b ("KVM: arm64: gic-v5: Probe for GICv5 device")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 arch/arm64/kvm/arm.c            | 17 ++++++++++++++++-
 arch/arm64/kvm/vgic/vgic-init.c |  3 +++
 include/kvm/arm_vgic.h          |  1 +
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 6db64bf201feb..1c748492a4bbd 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -410,6 +410,9 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_IRQCHIP:
 		r = vgic_present;
 		break;
+	case KVM_CAP_IRQFD_RESAMPLE:
+		r = !kvm || !kvm->arch.vgic.no_irqfd_resample;
+		break;
 	case KVM_CAP_IOEVENTFD:
 	case KVM_CAP_USER_MEMORY:
 	case KVM_CAP_DESTROY_MEMORY_REGION_WORKS:
@@ -427,7 +430,6 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_VCPU_ATTRIBUTES:
 	case KVM_CAP_PTP_KVM:
 	case KVM_CAP_ARM_SYSTEM_SUSPEND:
-	case KVM_CAP_IRQFD_RESAMPLE:
 	case KVM_CAP_COUNTER_OFFSET:
 	case KVM_CAP_ARM_WRITABLE_IMP_ID_REGS:
 	case KVM_CAP_ARM_SEA_TO_USER:
@@ -1131,6 +1133,19 @@ bool kvm_arch_intc_initialized(struct kvm *kvm)
 	return vgic_initialized(kvm);
 }
 
+bool kvm_arch_irqfd_allowed(struct kvm *kvm, struct kvm_irqfd *args)
+{
+	/*
+	 * Plain irqfds work with all VGIC models. Resampling needs an
+	 * interrupt deactivation notification, which VGICv5 cannot
+	 * readily provide.
+	 */
+	if (!(args->flags & KVM_IRQFD_FLAG_RESAMPLE))
+		return true;
+
+	return !kvm->arch.vgic.no_irqfd_resample;
+}
+
 void kvm_pause_vcpu(struct kvm_vcpu *vcpu)
 {
 	DECLARE_BITMAP(vcpu_bitmap, KVM_MAX_VCPUS) = { };
diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index 7050e274b7420..0ae1ed7cd210f 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -217,6 +217,9 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 		 * time they will be correct.
 		 */
 		kvm_timer_init_vm(kvm);
+
+		/* VGICv5 doesn't notify KVM when an interrupt is deactivated. */
+		kvm->arch.vgic.no_irqfd_resample = true;
 	}
 
 	goto out_unlock;
diff --git a/include/kvm/arm_vgic.h b/include/kvm/arm_vgic.h
index 02921824b005c..9008a7dd0b9c1 100644
--- a/include/kvm/arm_vgic.h
+++ b/include/kvm/arm_vgic.h
@@ -459,6 +459,7 @@ struct vgic_dist {
 
 	/* Do injected MSIs require an additional device ID? */
 	bool			msis_require_devid;
+	bool			no_irqfd_resample;
 
 	int			nr_spis;
 

-- 
2.34.1


