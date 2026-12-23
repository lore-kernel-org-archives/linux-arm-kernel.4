Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B800C606A680
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V2ZFbFLf;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YD9pnXic
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=il9l/Nor4SNitI9kV2bs7M5TcDnoF4jRoPlqqYdvsgw=; b=V2ZFbFLf7r41RtPMehhuDJi4NW
	d0DB4GfhzrDQyK+wL2y1c+BWKrMcc2O+Y297IqfJoB4cC46+jXFQal2OB0TYK+f5CiwIBt7jJ0Okj
	1dxMCBAiJZeOcjL2OUF312rB3a91XzNqIKfiupp8lLu8xUl+OAYcEfrRm51e07MvmWWcoBsDO77Ea
	KWUqIBW0CeY/x3lQlOmqQgz9+e0ztcnnNPGY6joJtpCuqIkwZAi1HN/Vv1WCs80qx2kYiojXgAkEe
	aFa2FC1ZPGnogh4vKgQh59d26VndwQpnYGGK2ZfJmVqghQsE9DB4F6C1xJGdqZ1ov0HYVRv7QbU3t
	NRa+Wp6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCq-0000000CAds-0vGx;
	Wed, 23 Dec 2026 03:40:00 +0000
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5T-0000000C6JW-25oj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:24 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=il9l/Nor4SNitI9kV2bs7M5TcDnoF4jRoPlqqYdvsgw=;
	b=YD9pnXicCxW24oQYXPuxfn/u6JykpFgfo5LDlEogo3nHoKIkRTgJ9LYYQrNq/hoKVm4eBtG4K
	dx5+45ArW0kdZcTmxdG1bgS4sYQSPaJpgjXZKTUCtxM8TMONKO0RiXXARBdOk+WHGF9p3SinNqT
	d4TyZXPdET8eOdUk6mSDxBI=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZF5zYHzpStH;
	Wed, 23 Dec 2026 11:30:29 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 9A8B9202E6;
	Wed, 23 Dec 2026 11:32:21 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:19 +0800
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
Subject: [RFC PATCH 63/86] KVM: Allow architectures to restrict dirty logging modes
Date: Wed, 23 Dec 2026 11:29:11 +0800
Message-ID: <20261223032939.2588-64-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193223_867520_247825FC 
X-CRM114-Status: GOOD (  12.00  )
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

The PVM shadow MMU supports bitmap snapshots with guest memory
writers paused. It cannot rearm shadow mappings on dirty ring reset
or support concurrent manual write protection. Advertising these
modes could cause userspace to miss guest writes.

Let architectures opt out of dirty rings and manual protection in
both capability discovery and enablement. Retain the existing defaults
and opt out in arm64 PVM mode.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_host.h |  2 ++
 include/linux/kvm_host.h          |  8 ++++++++
 virt/kvm/kvm_main.c               | 16 ++++++++++++----
 3 files changed, 22 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 06a6d639dadd..f7dd9c132191 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -1605,6 +1605,8 @@ struct kvm *kvm_arch_alloc_vm(void);
 #define __KVM_HAVE_ARCH_FLUSH_REMOTE_TLBS_RANGE
 
 #define __KVM_HAVE_ARCH_FINISH_DIRTY_LOG
+#define kvm_arch_dirty_ring_supported() (!is_pvm_mode())
+#define kvm_arch_manual_dirty_log_supported() (!is_pvm_mode())
 struct kvm_memory_slot;
 void kvm_arch_finish_dirty_log(struct kvm *kvm,
 			       struct kvm_memory_slot *memslot);
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index fdd1b46861a7..668ca7fdf82b 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -1615,6 +1615,14 @@ void kvm_arch_mmu_enable_log_dirty_pt_masked(struct kvm *kvm,
 					unsigned long mask);
 void kvm_arch_sync_dirty_log(struct kvm *kvm, struct kvm_memory_slot *memslot);
 
+#ifndef kvm_arch_dirty_ring_supported
+#define kvm_arch_dirty_ring_supported() true
+#endif
+
+#ifndef kvm_arch_manual_dirty_log_supported
+#define kvm_arch_manual_dirty_log_supported() true
+#endif
+
 /*
  * Finish deferred write protection after clearing a dirty-log batch. Called
  * with mmu_lock held, before the final TLB flush.
diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 8f6fa9aef2c5..7f6774c85f88 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -4998,7 +4998,8 @@ static int kvm_vm_ioctl_check_extension_generic(struct kvm *kvm, long arg)
 #endif
 #ifdef CONFIG_KVM_GENERIC_DIRTYLOG_READ_PROTECT
 	case KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2:
-		return KVM_DIRTY_LOG_MANUAL_CAPS;
+		return kvm_arch_manual_dirty_log_supported() ?
+			KVM_DIRTY_LOG_MANUAL_CAPS : 0;
 #endif
 #ifdef CONFIG_HAVE_KVM_IRQ_ROUTING
 	case KVM_CAP_IRQ_ROUTING:
@@ -5014,18 +5015,21 @@ static int kvm_vm_ioctl_check_extension_generic(struct kvm *kvm, long arg)
 		return KVM_USER_MEM_SLOTS;
 	case KVM_CAP_DIRTY_LOG_RING:
 #ifdef CONFIG_HAVE_KVM_DIRTY_RING_TSO
-		return KVM_DIRTY_RING_MAX_ENTRIES * sizeof(struct kvm_dirty_gfn);
+		return kvm_arch_dirty_ring_supported() ?
+			KVM_DIRTY_RING_MAX_ENTRIES * sizeof(struct kvm_dirty_gfn) : 0;
 #else
 		return 0;
 #endif
 	case KVM_CAP_DIRTY_LOG_RING_ACQ_REL:
 #ifdef CONFIG_HAVE_KVM_DIRTY_RING_ACQ_REL
-		return KVM_DIRTY_RING_MAX_ENTRIES * sizeof(struct kvm_dirty_gfn);
+		return kvm_arch_dirty_ring_supported() ?
+			KVM_DIRTY_RING_MAX_ENTRIES * sizeof(struct kvm_dirty_gfn) : 0;
 #else
 		return 0;
 #endif
 #ifdef CONFIG_NEED_KVM_DIRTY_RING_WITH_BITMAP
 	case KVM_CAP_DIRTY_LOG_RING_WITH_BITMAP:
+		return kvm_arch_dirty_ring_supported();
 #endif
 	case KVM_CAP_BINARY_STATS_FD:
 	case KVM_CAP_SYSTEM_EVENT_DATA:
@@ -5144,6 +5148,9 @@ static int kvm_vm_ioctl_enable_cap_generic(struct kvm *kvm,
 	case KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2: {
 		u64 allowed_options = KVM_DIRTY_LOG_MANUAL_PROTECT_ENABLE;
 
+		if (!kvm_arch_manual_dirty_log_supported())
+			return -EINVAL;
+
 		if (cap->args[0] & KVM_DIRTY_LOG_MANUAL_PROTECT_ENABLE)
 			allowed_options = KVM_DIRTY_LOG_MANUAL_CAPS;
 
@@ -5179,7 +5186,8 @@ static int kvm_vm_ioctl_enable_cap_generic(struct kvm *kvm,
 	case KVM_CAP_DIRTY_LOG_RING_WITH_BITMAP: {
 		int r = -EINVAL;
 
-		if (!IS_ENABLED(CONFIG_NEED_KVM_DIRTY_RING_WITH_BITMAP) ||
+		if (!kvm_arch_dirty_ring_supported() ||
+		    !IS_ENABLED(CONFIG_NEED_KVM_DIRTY_RING_WITH_BITMAP) ||
 		    !kvm->dirty_ring_size || cap->flags)
 			return r;
 

