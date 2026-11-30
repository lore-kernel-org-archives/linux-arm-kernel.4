Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB96606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g4b0GvmA;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vk5K41na
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=itEt2+enuA61rTVezm8Ipt7FQlKdHA7QzwuyAetvBWM=; b=g4b0GvmAtWr49o
	MShNLc0NYFe4NTUPVlMONXHkT2JbGYsPqzXGP5r46uy+I7VRD/X5pB7t7ucj8U9iFWH7SB4BUkgWh
	wCHYmfDmecEKPhqsjp1bAv/fV7mpKNkMYw7WZWFQxo+wQUFK1gmj9S5zx3tWPxVmGO/pK2xqK0eQi
	5RmXyGWnh/GPATxha58sFzFJ2FdOgKI8suwnOovuCmXAmLUdCsnRGEAypM/MlnK+lcN8/sZqm80i1
	EGV327ybtV8fr6ZzeSKj8t8Q5VPnFMcFG5Wtwc9SKmlt78jjBqWXp2jGtcmsXl19OwlQV0rdshikW
	3qa9JiVVgFkjNByhS0Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2KT-00000004sP8-08EM;
	Mon, 30 Nov 2026 14:26:05 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2KJ-00000004sK7-45N9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:25:58 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7EB451650;
	Mon, 30 Nov 2026 06:25:52 -0800 (PST)
Received: from e122027.arm.com (unknown [10.57.63.145])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A57503F7D8;
	Mon, 30 Nov 2026 06:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796048755; bh=brK+22tLl+zKGJrFnL0cZr7+Ckej2cRNJgK7CFTtQT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vk5K41naHNNCvHZin7xHTqt7WZKn74Na67JAIpzjB5wG7AiPId5Cpz1HT6p0gubTl
	 7FzXhLoBrmXABhdMre7vfxeU3W81ZExPo2qnBPZdOnQuCA2+5B0PMozp6wNujk+m1e
	 esoVLoL6fA7I5YM3Ddz6n9RG+Kf9WGg4o7VSj/Fc=
From: Steven Price <steven.price@arm.com>
To: kvm@vger.kernel.org,
	kvmarm@lists.linux.dev
Cc: Steven Price <steven.price@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Will Deacon <will@kernel.org>,
	James Morse <james.morse@arm.com>,
	Oliver Upton <oliver.upton@linux.dev>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Christoffer Dall <christoffer.dall@arm.com>,
	Fuad Tabba <tabba@google.com>,
	linux-coco@lists.linux.dev,
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
	Gavin Shan <gshan@redhat.com>,
	Shanker Donthineni <sdonthineni@nvidia.com>,
	Alper Gun <alpergun@google.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Emi Kisanuki <fj0570is@fujitsu.com>,
	Vishal Annapurve <vannapurve@google.com>,
	WeiLin.Chang@arm.com,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Kohei Enju <enju.kohei@fujitsu.com>,
	Ackerley Tng <ackerleytng@google.com>
Subject: [PATCH v5 01/11] KVM: arm64: guest_memfd: Drop mmap requirement for memslots
Date: Mon, 30 Nov 2026 14:25:22 +0000
Message-ID: <20261130142534.219108-2-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130142534.219108-1-steven.price@arm.com>
References: <20261130142534.219108-1-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_062556_058653_3A28AC86 
X-CRM114-Status: GOOD (  10.20  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Arm64 rejects guest_memfd-backed memslots unless generic KVM marks
them KVM_MEMSLOT_GMEM_ONLY. Without in-place conversion, that flag is
set for mmap-capable guest_memfd files, reflecting the original arm64
requirement for userspace-mappable backing.

Realm VMs also need to bind private-only guest_memfd files, which do
not support mmap. Their fault path obtains PFNs directly from
guest_memfd through kvm_gmem_get_pfn(), without a userspace mapping.
Remove the memslot restriction so these files can be used by Realms.
Userspace remains responsible for supplying backing for shared IPAs.

Suggested-by: Ackerley Tng <ackerleytng@google.com>
Fixes: 32e200bd6e44 ("KVM: arm64: Enable support for guest_memfd backed memory")
Signed-off-by: Steven Price <steven.price@arm.com>

---
Changes since v4:
- Remove the arm64 memslot check that requires mmap-capable guest_memfd;
  Realms can use private-only guest_memfd backing.
---
 arch/arm64/kvm/mmu.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 1db10d8d6db7..40e6159f4aed 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2838,13 +2838,6 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
 	if ((new->base_gfn + new->npages) > (kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT))
 		return -EFAULT;
 
-	/*
-	 * Only support guest_memfd backed memslots with mappable memory, since
-	 * there aren't any CoCo VMs that support only private memory on arm64.
-	 */
-	if (kvm_slot_has_gmem(new) && !kvm_memslot_is_gmem_only(new))
-		return -EINVAL;
-
 	/* guest_memfd is incompatible with MTE. */
 	if (kvm_slot_has_gmem(new) && kvm_has_mte(kvm))
 		return -EINVAL;
-- 
2.43.0


