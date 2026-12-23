Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10581606A684
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j65/PASI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=OilXwSST;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=QdG/uOPD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jeMjUUiRD60ss3CELdf1Juvj7FZcVxqhh1KxFZCafSQ=; b=j65/PASIJUFw8wE9rZgaVwi6cT
	//znZEr0jweOU/Kr3KkbCOPgXhHw4eO/HDqxxNVqyveB7fBn+iMWoAVQhep9kjoLJOxQOa8AGhOUf
	rZpBMu3vUsCDR3snEm6OD/+m1JrVauUvXAMMh8t4pTek3RvGeNksBZn7N6DT2i1vwfbevKfp0/IeZ
	bJgd8NZTXCK8f4OeHhL6Dcjvfu0c38WFUMzs3edukXtc6Z1r7yu5Nd4t/273PT4cjE6Kuf/Pm/M9w
	rfpTjgPPDE/qd7eNsSYzki345laq0WSIYgsxfir/2JPMYDI4Tz52yu75AVg/5YUvuVe0TB24W7x7w
	8qkp3N3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD74-0000000C725-1E4Z;
	Wed, 23 Dec 2026 03:34:02 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD58-0000000C66P-0JXQ
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:32:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=jeMjUUiRD60ss3CELdf1Juvj7FZcVxqhh1KxFZCafSQ=; b=OilXwSST46ZYdS2Cgefn1KnEeG
	pydVt3LILAHbpVWu8DT8Rmu0rUwwTD9EtBv+U8rHY5IN3Yt+g8zinnUOXa467tycyqJfdQiBryA7I
	x18KmmJLjD/xExgtVJT9VTt3NZ/nadrt1rMvB8qO1HGdE15HEVVUuTkuC2bcxTqE8aTouC8I35X38
	EkXEvCu4KWBVqp0O2LTiS+EMedSzHwS+PEregsc8s1PB8bVksch1p0CyeuuwAQrNXykefm++mjY1g
	c05I9Nnscd4fzh7pTt5WSzwkZcLLG5NPgB9MtEN/nN0I1QHplyPlo9JA5hr3RtWG1Vz/MoVtlfUyS
	pTyHqCgg==;
Received: from canpmsgout04.his.huawei.com ([113.46.200.219])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD51-0000000Brcx-1FrW
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:58 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=jeMjUUiRD60ss3CELdf1Juvj7FZcVxqhh1KxFZCafSQ=;
	b=QdG/uOPDrfJgniM59TVeYm0mLDAECUNTFwouM6tHgFCjhhz5uzaNc6KOkH8uHgZ3eOt9D3ji9
	7b/6TzcXwBdXjrA7SgnECeD1dH3zMca0V0JHiRbSMkxKXH3b3R01EFrsKjojuK2Nj5QXOS2OKD7
	+gcdbi0D9u28w1s4rLtp/Tk=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYy6Z98z1prM0;
	Wed, 23 Dec 2026 11:30:14 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 431014056E;
	Wed, 23 Dec 2026 11:31:51 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:49 +0800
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
Subject: [RFC PATCH 49/86] KVM: arm64: Add CONFIG_KVM_PVM to reserve the last TTBR1 PGD entry
Date: Wed, 23 Dec 2026 11:28:57 +0800
Message-ID: <20261223032939.2588-50-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033157_276314_D7536414 
X-CRM114-Status: GOOD (  19.04  )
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

PVM needs the last entry of a shadow TTBR1 root for guest kernel
mappings while keeping the host kernel mapped in the same root. With
4 KiB pages and a 48-bit VA, that entry covers the highest 512 GiB.
The host vmemmap, PCI I/O and fixmap regions overlap this window, so
installing the guest entry would displace host mappings.

Add KVM_PVM to reserve the window at build time. Move those host
regions below it and define the PVM mode key only for kernels with
the reservation. The layout applies even when PVM is inactive.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 Documentation/arch/arm64/memory.rst | 13 +++++++++++++
 arch/arm64/include/asm/memory.h     | 14 ++++++++++++--
 arch/arm64/include/asm/virt.h       |  8 +++++++-
 arch/arm64/kvm/Kconfig              | 10 ++++++++++
 arch/arm64/kvm/pvm/pvm.c            |  2 ++
 5 files changed, 44 insertions(+), 3 deletions(-)

diff --git a/Documentation/arch/arm64/memory.rst b/Documentation/arch/arm64/memory.rst
index 678fbb418c3a..38d13e295479 100644
--- a/Documentation/arch/arm64/memory.rst
+++ b/Documentation/arch/arm64/memory.rst
@@ -98,3 +98,16 @@ from a 52-bit space by enabling the following kernel config options:
 
 Note that this option is only intended for debugging applications
 and should not be used in production.
+
+PVM virtual address reservation
+-------------------------------
+
+With CONFIG_KVM_PVM, a 4 KiB, 48-bit VA kernel reserves the highest 512 GiB
+of its TTBR1 address space, starting at 0xffffff8000000000, for PVM guest
+kernel mappings. The vmemmap, PCI I/O and fixmap regions move down by
+512 GiB; their sizes and relative positions remain unchanged. The vmalloc
+limit follows the relocated vmemmap. The linear map and kernel image
+placement remain unchanged.
+
+This reservation applies to the configured kernel even if PVM is not selected
+at boot. Kernels built without CONFIG_KVM_PVM retain the ordinary layout.
diff --git a/arch/arm64/include/asm/memory.h b/arch/arm64/include/asm/memory.h
index a2b7a33966ff..9f76f0037c06 100644
--- a/arch/arm64/include/asm/memory.h
+++ b/arch/arm64/include/asm/memory.h
@@ -47,11 +47,21 @@
 #define MODULES_END		(MODULES_VADDR + MODULES_VSIZE)
 #define MODULES_VADDR		(_PAGE_END(VA_BITS_MIN))
 #define MODULES_VSIZE		(SZ_2G)
+/*
+ * PVM installs guest kernel mappings in the highest 512 GiB of TTBR1.
+ * Keep host mappings out of that window, including the fixmap aliases.
+ */
+#ifdef CONFIG_KVM_PVM
+#define KERNEL_VA_END		(-(UL(1) << 39))
+#else
+#define KERNEL_VA_END		(0UL)
+#endif
+
 #define VMEMMAP_START		(VMEMMAP_END - VMEMMAP_SIZE)
-#define VMEMMAP_END		(-UL(SZ_1G))
+#define VMEMMAP_END		(KERNEL_VA_END - SZ_1G)
 #define PCI_IO_START		(VMEMMAP_END + SZ_8M)
 #define PCI_IO_END		(PCI_IO_START + PCI_IO_SIZE)
-#define FIXADDR_TOP		(-UL(SZ_8M))
+#define FIXADDR_TOP		(KERNEL_VA_END - SZ_8M)
 
 #if VA_BITS > 48
 #ifdef CONFIG_ARM64_16K_PAGES
diff --git a/arch/arm64/include/asm/virt.h b/arch/arm64/include/asm/virt.h
index 9631fd16662c..e439c1717e6f 100644
--- a/arch/arm64/include/asm/virt.h
+++ b/arch/arm64/include/asm/virt.h
@@ -176,12 +176,18 @@ static inline bool is_hyp_nvhe(void)
 	return is_hyp_mode_available() && !is_kernel_in_hyp_mode();
 }
 
+static inline bool kvm_pvm_is_configured(void)
+{
+	return IS_ENABLED(CONFIG_KVM_PVM);
+}
+
 static __always_inline bool is_pvm_mode(void)
 {
 	if (is_nvhe_hyp_code())
 		return false;
 
-	return static_branch_likely(&kvm_pvm_is_available);
+	return kvm_pvm_is_configured() &&
+	       static_branch_likely(&kvm_pvm_is_available);
 }
 
 #endif /* __ASSEMBLER__ */
diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
index cecea0820e52..03f671b9e6d1 100644
--- a/arch/arm64/kvm/Kconfig
+++ b/arch/arm64/kvm/Kconfig
@@ -41,6 +41,16 @@ menuconfig KVM
 
 if KVM
 
+config KVM_PVM
+	bool "Software virtualization without EL2"
+	depends on ARM64_4K_PAGES && ARM64_VA_BITS_48
+	help
+	  Allow KVM to run guests on an EL1 host without usable EL2.
+	  Reserve the highest 512 GiB of kernel virtual address space for
+	  guest kernel mappings.
+
+	  Say N if unsure.
+
 config PTDUMP_STAGE2_DEBUGFS
 	bool "Present the stage-2 pagetables to debugfs"
 	depends on DEBUG_KERNEL
diff --git a/arch/arm64/kvm/pvm/pvm.c b/arch/arm64/kvm/pvm/pvm.c
index 302b20b2ff58..dd505a2d8381 100644
--- a/arch/arm64/kvm/pvm/pvm.c
+++ b/arch/arm64/kvm/pvm/pvm.c
@@ -8,4 +8,6 @@
 
 #include <asm/virt.h>
 
+#ifdef CONFIG_KVM_PVM
 DEFINE_STATIC_KEY_FALSE(kvm_pvm_is_available);
+#endif

