Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EAA606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qhDNtNrB;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=sgoHtmap
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QnJHiU+2SqevckZUsvEnt39QNUTZrR5JcyAL7fNWMcM=; b=qhDNtNrB0F+N9zZq60D6zSAr/m
	a5q08/SVO19jRExQo/Gq8vgQAh+M2wAquMNhiqazG2OI1DEipMQHM/t7wQvIj4qBjIsm4Znhr7nQs
	PCrwMvW/YRAHssoBQoltHSK7ZC24hN2Pkbk2SfOwqs6w8QNHYwyc8wzIDp5NBq8oWZgdk4oaX9VlJ
	Mc/9LcPgcLBHLRE9UPo6yU01It7zNoHieq67sBZBU1CSn/YG6qRImP44aaMFtiJDXOSVRlnAEQsCs
	VqXUtwU3P6EpwEcWMcfj+oN/4kvexGDkPcreCzg21o1xvAPg/YpVuuVaSPVUwKk/C+kQhsopQDHBX
	F/wEzCvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCv-0000000CAqX-08af;
	Wed, 23 Dec 2026 03:40:05 +0000
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5e-0000000C6QM-2cmP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:40 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QnJHiU+2SqevckZUsvEnt39QNUTZrR5JcyAL7fNWMcM=;
	b=sgoHtmapwR3EJ8aLoLLzz+TOWQ+XzX4stJbE3aWU7HAVq5b2XQ3bsm83WLchiSyV3aq4AmlzQ
	kClNwwVdiEaWPQHGPTFnGJvbPa6/+J4lNTX7xBc2dDLNa4d17bWPFXG41h/VdCLA4LVo3ocfoSY
	KvJZIddHxygcnvA3Gk6xqgg=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZk4T2TzKmYv;
	Wed, 23 Dec 2026 11:30:54 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 83E5940561;
	Wed, 23 Dec 2026 11:32:32 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:30 +0800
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
Subject: [RFC PATCH 68/86] KVM: arm64: pvm: Set the user shadow pool multiplier for new VMs
Date: Wed, 23 Dec 2026 11:29:16 +0800
Message-ID: <20261223032939.2588-69-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193235_839357_E19A8847 
X-CRM114-Status: GOOD (  24.91  )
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
X-Spam-Status: No, score=-25.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A larger user shadow pool can reduce reclamation for guests with many
active address spaces at the cost of more host memory.

Let administrators choose 2, 4, 8 or 16 contexts per vCPU through
mmus_per_vcpu in sysfs while PVM is active. The default remains eight.

All vCPUs share the pool. Sample the multiplier at VM creation so later
writes affect only new VMs, even if an existing VM adds more vCPUs.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 Documentation/ABI/testing/sysfs-kernel-pvm | 18 ++++++
 MAINTAINERS                                |  1 +
 arch/arm64/include/asm/kvm_host.h          |  1 +
 arch/arm64/kvm/arm.c                       |  8 +++
 arch/arm64/kvm/pvm/mmu.c                   | 65 +++++++++++++++++++++-
 arch/arm64/kvm/pvm/mmu.h                   |  2 +
 arch/arm64/kvm/pvm/pvm.c                   |  2 +
 7 files changed, 95 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-pvm

diff --git a/Documentation/ABI/testing/sysfs-kernel-pvm b/Documentation/ABI/testing/sysfs-kernel-pvm
new file mode 100644
index 000000000000..e8a2831e1025
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-pvm
@@ -0,0 +1,18 @@
+What:		/sys/module/kvm/pvm/mmus_per_vcpu
+Date:		October 2026
+Contact:	Kunkun Jiang <jiangkunkun@huawei.com>
+Description:
+		Read or set the default number of user translation contexts per
+		vCPU in a PVM VM's user shadow context pool. The kernel side
+		uses one pool shared by all vCPUs, sized for two contexts per
+		vCPU, and is not affected by this value.
+		The code default is 8. Accepted values are 2, 4, 8 and 16.
+		Invalid writes return an error and leave the default unchanged.
+
+		Each VM snapshots this default at creation and uses that value
+		when growing its user pool. Writes affect only subsequently
+		created VMs; existing VMs are not resized or reconfigured.
+
+		The file is readable by everyone and writable by root. It is
+		present when PVM is initialized and sysfs is enabled. There is
+		no corresponding boot command-line or module parameter.
diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2b8..2bfacb1d6694 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14634,6 +14634,7 @@ L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 L:	kvmarm@lists.linux.dev
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/kvmarm/kvmarm.git
+F:	Documentation/ABI/testing/sysfs-kernel-pvm
 F:	Documentation/virt/kvm/arm/
 F:	Documentation/virt/kvm/devices/arm*
 F:	arch/arm64/include/asm/kvm*
diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index a2a0906f8caf..ed05be6f5428 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -519,6 +519,7 @@ struct kvm_arch {
 	struct kvm_pvm_mmu **suser_mmus;
 	size_t suser_mmus_size;
 	size_t suser_mmus_next;
+	unsigned int mmus_per_vcpu;
 	/*
 	 * Kernel contexts form a VM-wide pool. vCPUs with matching translation
 	 * regimes share a context; different regimes use independent roots.
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index a33218d29e08..69faf07478d7 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -3428,6 +3428,14 @@ static __init int kvm_arm_init(void)
 	 * FIXME: Do something reasonable if kvm_init() fails after pKVM
 	 * hypervisor protection is finalized.
 	 */
+	if (is_pvm_mode()) {
+		err = kvm_pvm_sysfs_init();
+		if (err) {
+			kvm_err("Failed to initialize PVM sysfs: %d\n", err);
+			goto out_subs;
+		}
+	}
+
 	err = kvm_init(sizeof(struct kvm_vcpu), 0, THIS_MODULE);
 	if (err)
 		goto out_subs;
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index d624b2c1150e..18bebb2544ec 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -5,8 +5,11 @@
  */
 
 #include <linux/kvm_host.h>
+#include <linux/kobject.h>
 #include <linux/mm.h>
 #include <linux/memory_hotplug.h>
+#include <linux/module.h>
+#include <linux/sysfs.h>
 
 #include <asm/kvm_mmu.h>
 #include <asm/kvm_emulate.h>
@@ -23,7 +26,64 @@
  */
 #define PVM_SKERN_MMUS_PER_VCPU 2
 
-#define PVM_SUSER_MMUS_PER_VCPU 8
+static unsigned int pvm_mmus_per_vcpu = 8;
+static struct kobject *pvm_kobj;
+
+static ssize_t mmus_per_vcpu_show(struct kobject *kobj,
+				  struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%u\n", READ_ONCE(pvm_mmus_per_vcpu));
+}
+
+static ssize_t mmus_per_vcpu_store(struct kobject *kobj,
+				   struct kobj_attribute *attr,
+				   const char *buf, size_t count)
+{
+	unsigned int factor;
+	int ret;
+
+	ret = kstrtouint(buf, 0, &factor);
+	if (ret)
+		return ret;
+	if (factor != 2 && factor != 4 && factor != 8 && factor != 16)
+		return -EINVAL;
+	WRITE_ONCE(pvm_mmus_per_vcpu, factor);
+	return count;
+}
+
+static struct kobj_attribute mmus_per_vcpu_attr = __ATTR_RW(mmus_per_vcpu);
+
+int __init kvm_pvm_sysfs_init(void)
+{
+	struct module_kobject *mk;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_SYSFS))
+		return 0;
+	/* Built-in module attributes may not have created the KVM node yet. */
+	mk = lookup_or_create_module_kobject(KBUILD_MODNAME);
+	if (!mk)
+		return -ENOMEM;
+	pvm_kobj = kobject_create_and_add("pvm", &mk->kobj);
+	kobject_put(&mk->kobj);
+	if (!pvm_kobj)
+		return -ENOMEM;
+	ret = sysfs_create_file(pvm_kobj, &mmus_per_vcpu_attr.attr);
+	if (ret) {
+		kobject_put(pvm_kobj);
+		pvm_kobj = NULL;
+	}
+	return ret;
+}
+
+void kvm_pvm_sysfs_exit(void)
+{
+	if (!pvm_kobj)
+		return;
+	sysfs_remove_file(pvm_kobj, &mmus_per_vcpu_attr.attr);
+	kobject_put(pvm_kobj);
+	pvm_kobj = NULL;
+}
 
 /*
  * Shadow TTBR1 roots share the host's PUD tables. Populate the host
@@ -97,6 +157,7 @@ int kvm_pvm_init_mmu(struct kvm *kvm)
 	}
 	kvm->arch.kern_pgd_phys = page_to_phys(page);
 	kvm->arch.kern_pgd_page = page;
+	kvm->arch.mmus_per_vcpu = READ_ONCE(pvm_mmus_per_vcpu);
 	return 0;
 }
 
@@ -215,7 +276,7 @@ int kvm_pvm_init_vcpu_mmu(struct kvm_vcpu *vcpu)
 	struct kvm *kvm = vcpu->kvm;
 	struct kvm_arch *arch = &kvm->arch;
 	size_t vcpus = atomic_read(&kvm->online_vcpus);
-	size_t user_size = vcpus * PVM_SUSER_MMUS_PER_VCPU;
+	size_t user_size = vcpus * arch->mmus_per_vcpu;
 	size_t kern_size;
 	int ret;
 
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index 4a2b889489ca..789d3ba8855a 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -100,6 +100,8 @@ struct kvm_pvm_mmu {
 };
 
 int kvm_pvm_init_mmu(struct kvm *kvm);
+int kvm_pvm_sysfs_init(void);
+void kvm_pvm_sysfs_exit(void);
 int kvm_pvm_init_vcpu_mmu(struct kvm_vcpu *vcpu);
 void kvm_pvm_destroy_mmu(struct kvm *kvm);
 void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block);
diff --git a/arch/arm64/kvm/pvm/pvm.c b/arch/arm64/kvm/pvm/pvm.c
index b89b4d14f224..cf89e25f4187 100644
--- a/arch/arm64/kvm/pvm/pvm.c
+++ b/arch/arm64/kvm/pvm/pvm.c
@@ -13,6 +13,7 @@
 #include <asm/sysreg.h>
 #include <asm/virt.h>
 
+#include "mmu.h"
 #include "rv_timer.h"
 
 #ifdef CONFIG_KVM_PVM
@@ -98,6 +99,7 @@ void __init kvm_arm_init_pvm(void)
 
 void kvm_arm_destroy_pvm(void)
 {
+	kvm_pvm_sysfs_exit();
 	if (kvm_pvm_is_configured())
 		static_branch_disable(&kvm_pvm_is_available);
 }

