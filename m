Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2779606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i1mSr8kW;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rkznPTEQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QsmpFWdU5IJ8f5rkOwtwX4eFhae4gLgxOnIDSJ8Xa80=; b=i1mSr8kWusjzy23nrLp5zUlZDL
	KVrmlcRSpOAUPTgvbX5N79DXdvrlbNKLHl3fiWCjU+4oiqxco7X+vRKbnJFF/goOlL9Ip7u7kvb9a
	4+T0CmwRy8h++INFVq3wycNLa5zhKBLmkD1ukxLSUuN+fOOXjdH7LIceQPD+xfLxQLw1hC9FdK6tm
	z6nvDgsf/2Nqj+i2BJV+ayzM+q4/J7UNM3lm0ODoyka8zVtUCoxDUuCo7NShyCnK5EjBzk+EG6LXh
	43gxw218z8arQAy3MCrRiRMZ2eDmGM0uNr0elld9tq8sLPqFct3ZJ3EiOf0IN98I4qeO26rpu1xJw
	osXmTBag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMkC-0000000H7L9-3l0x;
	Sat, 26 Dec 2026 08:03:13 +0000
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMjk-0000000H70b-46cD
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:02:56 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QsmpFWdU5IJ8f5rkOwtwX4eFhae4gLgxOnIDSJ8Xa80=;
	b=rkznPTEQgfIpmk0rTunMdusRZzC1eWc4mIuY04CTDuQw3K5fSbjcCikudErjfhB/oceZQjBxt
	AFHb4ZZ+qAanOxbnKqjJJFynVCLrp/TGhTcFPiyu1Ut19P5CAHCUHIpdzgqMSigJ7rLrqnlFHm6
	6rScePPZxISwqxIFo7qOq+4=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jxFQw0g9czKm5D;
	Sat, 26 Dec 2026 16:00:56 +0800 (CST)
Received: from kwepemr100010.china.huawei.com (unknown [7.202.195.125])
	by mail.maildlp.com (Postfix) with ESMTPS id F191640586;
	Sat, 26 Dec 2026 16:02:35 +0800 (CST)
Received: from huawei.com (10.50.163.32) by kwepemr100010.china.huawei.com
 (7.202.195.125) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 26 Dec
 2026 16:02:34 +0800
From: Tian Zheng <zhengtian10@huawei.com>
To: <pbonzini@redhat.com>, <corbet@lwn.net>, <catalin.marinas@arm.com>,
	<will@kernel.org>, <maz@kernel.org>, <oupton@kernel.org>,
	<zhengtian10@huawei.com>
CC: <seanjc@google.com>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<mark.rutland@arm.com>, <fuad.tabba@linux.dev>, <joey.gouly@arm.com>,
	<seiden@linux.ibm.com>, <suzuki.poulose@arm.com>, <yuzenghui@huawei.com>,
	<kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<linuxarm@huawei.com>, <wangzhou1@hisilicon.com>, <yangjinqian1@huawei.com>,
	<caijian18@h-partners.com>, <chenxuebin4@huawei.com>,
	<tangchengchang@huawei.com>, <liuyonglong@huawei.com>,
	<yezhenyu2@huawei.com>, <yubihong@huawei.com>, <leo.bras@arm.com>
Subject: [PATCH v6 11/13] KVM: arm64: Add HDBSS buffer size ioctl for dirty-bitmap mode
Date: Sat, 26 Dec 2026 16:02:21 +0800
Message-ID: <20261226080223.1666764-12-zhengtian10@huawei.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261226080223.1666764-1-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemr100010.china.huawei.com (7.202.195.125)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_000247_186047_855C1B7B 
X-CRM114-Status: GOOD (  16.50  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add KVM_CAP_ARM_HDBSS_BUFFER_SIZE, letting userspace configure the
per-vCPU HDBSS buffer size in dirty-bitmap mode.  The size is given
in bytes and must be a power of two in [SZ_4K, SZ_2M], a logical
range independent of the kernel page size.  Without configuration
the buffer defaults to one page per vCPU.

The size can be set any time HDBSS is off and takes effect at the
next enable, but while any vCPU still holds a buffer the capability
returns -EBUSY, except that setting the current size is always
allowed.  Dirty-ring mode rejects the capability entirely, as the
size is derived from the ring at vCPU creation.

Signed-off-by: Tian Zheng <zhengtian10@huawei.com>
---
 arch/arm64/kvm/arm.c     | 51 ++++++++++++++++++++++++++++++++++++++++
 include/uapi/linux/kvm.h |  1 +
 2 files changed, 52 insertions(+)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index e3346221457c..839593828fea 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -19,6 +19,7 @@
 #include <linux/kvm.h>
 #include <linux/kvm_irqfd.h>
 #include <linux/irqbypass.h>
+#include <linux/log2.h>
 #include <linux/sched/stat.h>
 #include <linux/psci.h>
 #include <trace/events/kvm.h>
@@ -130,6 +131,17 @@ bool is_kvm_arm_initialised(void)
 	return kvm_arm_initialised;
 }

+static bool kvm_any_vcpu_hdbss_buffer(struct kvm *kvm)
+{
+	struct kvm_vcpu *vcpu;
+	unsigned long i;
+
+	kvm_for_each_vcpu(i, vcpu, kvm)
+		if (READ_ONCE(vcpu->arch.hdbss.hdbss_pg))
+			return true;
+	return false;
+}
+
 int kvm_vm_ioctl_enable_cap(struct kvm *kvm,
 			    struct kvm_enable_cap *cap)
 {
@@ -200,6 +212,37 @@ int kvm_vm_ioctl_enable_cap(struct kvm *kvm,
 		r = 0;
 		set_bit(KVM_ARCH_FLAG_EXIT_SEA, &kvm->arch.flags);
 		break;
+	case KVM_CAP_ARM_HDBSS_BUFFER_SIZE: {
+		u64 size = cap->args[0];
+
+		if (!system_supports_hdbss())
+			break;
+		if (kvm->dirty_ring_size)
+			break;
+		if (size < KVM_ARM_HDBSS_MIN_SIZE ||
+		    size > KVM_ARM_HDBSS_MAX_SIZE)
+			break;
+		if (!is_power_of_2(size))
+			break;
+
+		/*
+		 * kvm->lock guards the size, config_lock serializes
+		 * against the HDBSS arm and VCPU_INIT paths.
+		 */
+		mutex_lock(&kvm->lock);
+		mutex_lock(&kvm->arch.config_lock);
+		if (size != kvm->arch.hdbss_buffer_size &&
+		    kvm_any_vcpu_hdbss_buffer(kvm)) {
+			/* HDBSS is on, or a disable is still freeing. */
+			r = -EBUSY;
+		} else {
+			kvm->arch.hdbss_buffer_size = size;
+			r = 0;
+		}
+		mutex_unlock(&kvm->arch.config_lock);
+		mutex_unlock(&kvm->lock);
+		break;
+	}
 	default:
 		break;
 	}
@@ -518,6 +561,14 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 		else
 			r = KVM_ARM_EAGER_SPLIT_CHUNK_SIZE_DEFAULT;
 		break;
+	case KVM_CAP_ARM_HDBSS_BUFFER_SIZE:
+		if (kvm)
+			r = kvm->arch.hdbss_buffer_size;
+		else if (system_supports_hdbss())
+			r = KVM_ARM_HDBSS_MAX_SIZE;
+		else
+			r = 0;
+		break;
 	case KVM_CAP_ARM_SUPPORTED_BLOCK_SIZES:
 		r = kvm_supported_block_sizes();
 		break;
diff --git a/include/uapi/linux/kvm.h b/include/uapi/linux/kvm.h
index b215aaa50b3c..28d3cfcb72d7 100644
--- a/include/uapi/linux/kvm.h
+++ b/include/uapi/linux/kvm.h
@@ -1005,6 +1005,7 @@ struct kvm_enable_cap {
 #define KVM_CAP_ARM_PMU_V3_STRICT 251
 #define KVM_CAP_GUEST_MEMFD_MEMORY_ATTRIBUTES 252
 #define KVM_CAP_IOEVENTFD_POST_WRITE 253
+#define KVM_CAP_ARM_HDBSS_BUFFER_SIZE 254

 struct kvm_irq_routing_irqchip {
 	__u32 irqchip;
--
2.33.0


