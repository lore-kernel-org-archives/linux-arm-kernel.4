Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 608F9606A69D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ppo5pwf3;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=BcQ9F7YE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AeNnN53D2eMXQ8fpX3QkLJASSP55rrGlWiJXZwyLOeo=; b=Ppo5pwf3RsqonapjA+tKSt/kn9
	EwRFdBQAebenzDe8j2UhIHeDBFEbiEXJ0CON8kmy4aoTV5V8Sp3mtf8R9prYEs6ZhblXPTbmBb5Cm
	TyVhNHRGYKw0lVzHz50Wd7Cd85KSC4M3rnfuCUnKy/p2oTrDbPq0qZY1yZBHzwuOmOt+OssN93a8X
	QSJzR2qhvP17plO+5qZQ8baEVsqtem1zHUTcETHskLN7djmZgopDntVmHYN1T62oPygsdGyUquouH
	sdIIv6mkUp7w2BKkmbJlHNrXXrnca/QWkGeq/ZzsCDyG9/Zkvp7UhDWzqz/E8bRUJytONEXcd6j2p
	DHl8zILA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6u-0000000C6r6-3G1I;
	Wed, 23 Dec 2026 03:33:52 +0000
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4h-0000000C5oY-3M0V
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:50 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=AeNnN53D2eMXQ8fpX3QkLJASSP55rrGlWiJXZwyLOeo=;
	b=BcQ9F7YEDq6/mE3Ef7mhRmeo0SEVRId4xm2sXA1EEApVzhAVj5F99ROJAkpdmEcMObIEJoOiJ
	HLEke6JT8+MJOhivoMqudxaD0Iwf2cDpGmOIsEOlTlM9qdK1GM+LjkeOE0HB3GsRMs1BNcFPepD
	F5elmI4qaIjc16SMDc3yvYc=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYc5mbszRhsk;
	Wed, 23 Dec 2026 11:29:56 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id D91A740538;
	Wed, 23 Dec 2026 11:31:33 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:31 +0800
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
Subject: [RFC PATCH 41/86] KVM: arm64: pvm: Expose the virtual timer and its IRQ to userspace
Date: Wed, 23 Dec 2026 11:28:49 +0800
Message-ID: <20261223032939.2588-42-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193136_193790_751B7D06 
X-CRM114-Status: GOOD (  24.18  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PVM implements one timer per vCPU. The guest can also access it
through the physical timer registers, but exposing those aliases
to userspace would let a VMM restore the same state twice.

Expose only the virtual timer through KVM_GET_REG_LIST and the
one-reg ioctls. Allow userspace to select its PPI through the existing
timer device attributes before the first vCPU runs. Reject requests
for timers that have no separate interrupt in PVM.

Restoring the counter with KVM_SET_ONE_REG changes the offset for
all vCPUs. Return -EBUSY if KVM cannot lock the VM and every other
vCPU. A vCPU blocked in KVM_RUN still holds its mutex.

Once userspace sets the VM-wide offset explicitly, accept subsequent
counter writes without changing that offset.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 Documentation/virt/kvm/devices/vcpu.rst | 10 +++
 arch/arm64/include/asm/kvm_pvm.h        |  1 +
 arch/arm64/kvm/arch_timer.c             | 24 ++++++-
 arch/arm64/kvm/arm.c                    |  2 +-
 arch/arm64/kvm/pvm/rv_timer.c           | 85 +++++++++++++++++++++++++
 arch/arm64/kvm/pvm/rv_timer.h           |  2 +
 arch/arm64/kvm/sys_regs.c               | 73 ++++++++++++++++++---
 7 files changed, 184 insertions(+), 13 deletions(-)

diff --git a/Documentation/virt/kvm/devices/vcpu.rst b/Documentation/virt/kvm/devices/vcpu.rst
index 7e23584fd74a..687953c04090 100644
--- a/Documentation/virt/kvm/devices/vcpu.rst
+++ b/Documentation/virt/kvm/devices/vcpu.rst
@@ -208,6 +208,16 @@ configured values on other VCPUs.  Userspace should configure the interrupt
 numbers on at least one VCPU after creating all VCPUs and before running any
 VCPUs.
 
+On an arm64 PVM host, the guest's physical and virtual timer registers
+refer to one timer per vCPU. Only KVM_ARM_VCPU_TIMER_IRQ_VTIMER is
+available. Use KVM_HAS_DEVICE_ATTR to probe for it. The other timer IRQ
+attributes return -ENXIO.
+
+Save and restore the timer once, using the virtual timer registers in
+KVM_GET_REG_LIST. The physical timer aliases are absent from the list
+and accessing them with KVM_GET_ONE_REG or KVM_SET_ONE_REG returns
+-ENOENT.
+
 .. _kvm_arm_vcpu_pvtime_ctrl:
 
 3. GROUP: KVM_ARM_VCPU_PVTIME_CTRL
diff --git a/arch/arm64/include/asm/kvm_pvm.h b/arch/arm64/include/asm/kvm_pvm.h
index 1128affa48c8..9d5117557870 100644
--- a/arch/arm64/include/asm/kvm_pvm.h
+++ b/arch/arm64/include/asm/kvm_pvm.h
@@ -10,6 +10,7 @@
 #include <linux/types.h>
 
 struct kvm_vcpu;
+u64 kvm_rv_timer_get_reg(struct kvm_vcpu *vcpu, u64 regid);
 bool kvm_pvm_vgic_cpuif_access(struct kvm_vcpu *vcpu, u32 sysreg,
 			       bool is_write, u64 *val);
 
diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index 855b3307e78d..5442f6c07285 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -1713,6 +1713,9 @@ int kvm_arm_timer_set_attr(struct kvm_vcpu *vcpu, struct kvm_device_attr *attr)
 	int __user *uaddr = (int __user *)(long)attr->addr;
 	int irq, idx, ret = 0;
 
+	if (is_pvm_mode() && attr->attr != KVM_ARM_VCPU_TIMER_IRQ_VTIMER)
+		return -ENXIO;
+
 	if (!irqchip_in_kernel(vcpu->kvm))
 		return -EINVAL;
 
@@ -1762,6 +1765,16 @@ int kvm_arm_timer_get_attr(struct kvm_vcpu *vcpu, struct kvm_device_attr *attr)
 	struct arch_timer_context *timer;
 	int irq;
 
+	if (is_pvm_mode()) {
+		if (attr->attr != KVM_ARM_VCPU_TIMER_IRQ_VTIMER)
+			return -ENXIO;
+
+		scoped_guard(mutex, &vcpu->kvm->arch.config_lock)
+			irq = vcpu->kvm->arch.timer_data.ppi[TIMER_VTIMER];
+
+		return put_user(irq, uaddr);
+	}
+
 	switch (attr->attr) {
 	case KVM_ARM_VCPU_TIMER_IRQ_VTIMER:
 		timer = vcpu_vtimer(vcpu);
@@ -1785,6 +1798,9 @@ int kvm_arm_timer_get_attr(struct kvm_vcpu *vcpu, struct kvm_device_attr *attr)
 
 int kvm_arm_timer_has_attr(struct kvm_vcpu *vcpu, struct kvm_device_attr *attr)
 {
+	if (is_pvm_mode())
+		return attr->attr == KVM_ARM_VCPU_TIMER_IRQ_VTIMER ? 0 : -ENXIO;
+
 	switch (attr->attr) {
 	case KVM_ARM_VCPU_TIMER_IRQ_VTIMER:
 	case KVM_ARM_VCPU_TIMER_IRQ_PTIMER:
@@ -1818,8 +1834,12 @@ int kvm_vm_ioctl_set_counter_offset(struct kvm *kvm,
 		 * values, the offset applies to both the virtual and
 		 * physical views.
 		 */
-		kvm->arch.timer_data.voffset = offset->counter_offset;
-		kvm->arch.timer_data.poffset = offset->counter_offset;
+		if (is_pvm_mode()) {
+			WRITE_ONCE(kvm->arch.pvm_timer_offset, offset->counter_offset);
+		} else {
+			kvm->arch.timer_data.voffset = offset->counter_offset;
+			kvm->arch.timer_data.poffset = offset->counter_offset;
+		}
 
 		kvm_unlock_all_vcpus(kvm);
 	} else {
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 81f0dfae069f..858b39e9a998 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -430,7 +430,6 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_PTP_KVM:
 	case KVM_CAP_ARM_SYSTEM_SUSPEND:
 	case KVM_CAP_IRQFD_RESAMPLE:
-	case KVM_CAP_COUNTER_OFFSET:
 	case KVM_CAP_ARM_WRITABLE_IMP_ID_REGS:
 	case KVM_CAP_ARM_SEA_TO_USER:
 	case KVM_CAP_PRE_FAULT_MEMORY:
@@ -438,6 +437,7 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 		break;
 	case KVM_CAP_SET_GUEST_DEBUG2:
 		return KVM_GUESTDBG_VALID_MASK;
+	case KVM_CAP_COUNTER_OFFSET:
 	case KVM_CAP_ARM_SET_DEVICE_ADDR:
 		r = 1;
 		break;
diff --git a/arch/arm64/kvm/pvm/rv_timer.c b/arch/arm64/kvm/pvm/rv_timer.c
index 5fe4fa27bcc0..23952e01dd81 100644
--- a/arch/arm64/kvm/pvm/rv_timer.c
+++ b/arch/arm64/kvm/pvm/rv_timer.c
@@ -15,6 +15,7 @@
 #include <clocksource/arm_arch_timer.h>
 #include <asm/kvm_emulate.h>
 #include <asm/kvm_hyp.h>
+#include <asm/kvm_pvm.h>
 
 #include <kvm/arm_vgic.h>
 #include <kvm/arm_arch_timer.h>
@@ -30,6 +31,13 @@ static void kvm_rv_timer_update_irq(struct kvm_vcpu *vcpu, bool new_level,
 static bool kvm_rv_timer_should_fire(struct rv_timer_context *timer_ctx);
 static void rv_timer_emulate(struct rv_timer_context *ctx);
 static bool kvm_rv_timer_irq_can_fire(struct rv_timer_context *timer_ctx);
+static void kvm_rv_timer_write(struct kvm_vcpu *vcpu,
+			       struct rv_timer_context *timer,
+			       enum kvm_arch_timer_regs treg,
+			       u64 val);
+static u64 kvm_rv_timer_read(struct kvm_vcpu *vcpu,
+			     struct rv_timer_context *timer,
+			     enum kvm_arch_timer_regs treg);
 
 static struct timecounter *timecounter;
 
@@ -48,6 +56,46 @@ static u64 rv_counter_read(void)
 	return timecounter->cc->read(timecounter->cc);
 }
 
+static int rv_timer_restore_counter(struct kvm_vcpu *vcpu, u64 count)
+{
+	struct kvm *kvm = vcpu->kvm;
+	struct kvm_vcpu *other;
+	unsigned long i, j;
+	int ret = -EBUSY;
+
+	lockdep_assert_held(&vcpu->mutex);
+
+	if (test_bit(KVM_ARCH_FLAG_VM_COUNTER_OFFSET, &kvm->arch.flags))
+		return 0;
+
+	/*
+	 * The vCPU ioctl already holds its own mutex. Use trylocks
+	 * to exclude vCPU creation and concurrent vCPU ioctls.
+	 */
+	if (!mutex_trylock(&kvm->lock))
+		return -EBUSY;
+
+	kvm_for_each_vcpu(i, other, kvm)
+		if (other != vcpu &&
+		    !mutex_trylock_nest_lock(&other->mutex, &kvm->lock))
+			goto out_unlock;
+
+	/* Each vCPU recomputes its timer on its next load. */
+	WRITE_ONCE(kvm->arch.pvm_timer_offset, rv_counter_read() - count);
+	ret = 0;
+
+out_unlock:
+	kvm_for_each_vcpu(j, other, kvm) {
+		if (ret && j == i)
+			break;
+		if (other != vcpu)
+			mutex_unlock(&other->mutex);
+	}
+	mutex_unlock(&kvm->lock);
+
+	return ret;
+}
+
 static u64 rv_timer_get_offset(struct rv_timer_context *ctxt)
 {
 	u64 offset = 0;
@@ -235,6 +283,43 @@ void kvm_rv_timer_vcpu_put(struct kvm_vcpu *vcpu)
 		kvm_rv_timer_blocking(vcpu);
 }
 
+int kvm_rv_timer_set_reg(struct kvm_vcpu *vcpu, u64 regid, u64 value)
+{
+	struct rv_timer_context *timer = vcpu_rv_vtimer(vcpu);
+
+	switch (regid) {
+	case KVM_REG_ARM_TIMER_CTL:
+		kvm_rv_timer_write(vcpu, timer, TIMER_REG_CTL, value);
+		break;
+	case KVM_REG_ARM_TIMER_CNT:
+		return rv_timer_restore_counter(vcpu, value);
+	case KVM_REG_ARM_TIMER_CVAL:
+		kvm_rv_timer_write(vcpu, timer, TIMER_REG_CVAL, value);
+		break;
+
+	default:
+		return -1;
+	}
+
+	return 0;
+}
+
+u64 kvm_rv_timer_get_reg(struct kvm_vcpu *vcpu, u64 regid)
+{
+	switch (regid) {
+	case KVM_REG_ARM_TIMER_CTL:
+		return kvm_rv_timer_read(vcpu,
+					 vcpu_rv_vtimer(vcpu), TIMER_REG_CTL);
+	case KVM_REG_ARM_TIMER_CNT:
+		return kvm_rv_timer_read(vcpu,
+					 vcpu_rv_vtimer(vcpu), TIMER_REG_CNT);
+	case KVM_REG_ARM_TIMER_CVAL:
+		return kvm_rv_timer_read(vcpu,
+					 vcpu_rv_vtimer(vcpu), TIMER_REG_CVAL);
+	}
+	return (u64)-1;
+}
+
 static inline bool userspace_irqchip(struct kvm *kvm)
 {
 	return unlikely(!irqchip_in_kernel(kvm));
diff --git a/arch/arm64/kvm/pvm/rv_timer.h b/arch/arm64/kvm/pvm/rv_timer.h
index 2f51a04864d1..943c1b10ae70 100644
--- a/arch/arm64/kvm/pvm/rv_timer.h
+++ b/arch/arm64/kvm/pvm/rv_timer.h
@@ -66,6 +66,8 @@ void kvm_rv_timer_write_sysreg(struct kvm_vcpu *vcpu,
 			       enum kvm_arch_timer_regs treg,
 			       u64 val);
 
+int kvm_rv_timer_set_reg(struct kvm_vcpu *vcpu, u64 regid, u64 value);
+
 void kvm_rv_timer_vcpu_load(struct kvm_vcpu *vcpu);
 void kvm_rv_timer_vcpu_put(struct kvm_vcpu *vcpu);
 
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index b17224bff072..9a73db3ae8d3 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -37,6 +37,7 @@
 
 #include <trace/events/kvm.h>
 
+#include "pvm/rv_timer.h"
 #include "sys_regs.h"
 #include "vgic/vgic.h"
 
@@ -1990,6 +1991,26 @@ static int arch_timer_set_user(struct kvm_vcpu *vcpu,
 			       const struct sys_reg_desc *rd,
 			       u64 val)
 {
+	if (is_pvm_mode()) {
+		u64 regid;
+
+		switch (reg_to_encoding(rd)) {
+		case SYS_CNTV_CTL_EL0:
+			regid = KVM_REG_ARM_TIMER_CTL;
+			break;
+		case SYS_CNTV_CVAL_EL0:
+			regid = KVM_REG_ARM_TIMER_CVAL;
+			break;
+		case SYS_CNTVCT_EL0:
+			regid = KVM_REG_ARM_TIMER_CNT;
+			break;
+		default:
+			return -EINVAL;
+		}
+
+		return kvm_rv_timer_set_reg(vcpu, regid, val);
+	}
+
 	switch (reg_to_encoding(rd)) {
 	case SYS_CNTV_CTL_EL0:
 	case SYS_CNTP_CTL_EL0:
@@ -2015,6 +2036,27 @@ static int arch_timer_get_user(struct kvm_vcpu *vcpu,
 			       const struct sys_reg_desc *rd,
 			       u64 *val)
 {
+	if (is_pvm_mode()) {
+		u64 regid;
+
+		switch (reg_to_encoding(rd)) {
+		case SYS_CNTV_CTL_EL0:
+			regid = KVM_REG_ARM_TIMER_CTL;
+			break;
+		case SYS_CNTV_CVAL_EL0:
+			regid = KVM_REG_ARM_TIMER_CVAL;
+			break;
+		case SYS_CNTVCT_EL0:
+			regid = KVM_REG_ARM_TIMER_CNT;
+			break;
+		default:
+			return -EINVAL;
+		}
+
+		*val = kvm_rv_timer_get_reg(vcpu, regid);
+		return 0;
+	}
+
 	switch (reg_to_encoding(rd)) {
 	case SYS_CNTVCT_EL0:
 		*val = kvm_phys_timer_read() - timer_get_offset(vcpu_vtimer(vcpu));
@@ -6067,6 +6109,25 @@ const struct sys_reg_desc *get_reg_by_id(u64 id,
 	return find_reg(&params, table, num);
 }
 
+static bool sysreg_user_accessible(const struct kvm_vcpu *vcpu,
+				   const struct sys_reg_desc *rd)
+{
+	/*
+	 * Ignore registers we trap but don't save,
+	 * and for which no custom user accessor is provided.
+	 */
+	if (!(rd->reg || rd->get_user))
+		return false;
+
+	/* PVM saves the guest's timer once, through the virtual registers. */
+	if (is_pvm_mode() && (reg_to_encoding(rd) == SYS_CNTPCT_EL0 ||
+			      reg_to_encoding(rd) == SYS_CNTP_CTL_EL0 ||
+			      reg_to_encoding(rd) == SYS_CNTP_CVAL_EL0))
+		return false;
+
+	return !sysreg_hidden(vcpu, rd);
+}
+
 /* Decode an index value, and find the sys_reg_desc entry. */
 static const struct sys_reg_desc *
 id_to_sys_reg_desc(struct kvm_vcpu *vcpu, u64 id,
@@ -6081,8 +6142,7 @@ id_to_sys_reg_desc(struct kvm_vcpu *vcpu, u64 id,
 
 	r = get_reg_by_id(id, table, num);
 
-	/* Not saved in the sys_reg array and not otherwise accessible? */
-	if (r && (!(r->reg || r->get_user) || sysreg_hidden(vcpu, r)))
+	if (r && !sysreg_user_accessible(vcpu, r))
 		r = NULL;
 
 	return r;
@@ -6294,14 +6354,7 @@ static int walk_one_sys_reg(const struct kvm_vcpu *vcpu,
 			    u64 __user **uind,
 			    unsigned int *total)
 {
-	/*
-	 * Ignore registers we trap but don't save,
-	 * and for which no custom user accessor is provided.
-	 */
-	if (!(rd->reg || rd->get_user))
-		return 0;
-
-	if (sysreg_hidden(vcpu, rd))
+	if (!sysreg_user_accessible(vcpu, rd))
 		return 0;
 
 	if (!copy_reg_to_user(rd, uind))

