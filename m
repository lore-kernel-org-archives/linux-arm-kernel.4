Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13801606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mB+hr3QD;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L+wvo5ee
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jSYbX2125q6Xd9A/UjSDmw8cTqqeK2ZqpfcyVkRFscc=; b=mB+hr3QD72/PrbscxIT2OuaBkg
	ll6r7/Tu1TiSL64auzZXxSmyu0jgXTLMn6k9m2nIbkmQ1dju37dRlywrxgwcLziAONng8ykeu/poV
	AhUloUnqfdzmifDUInEgtWneAi8F//e0i/qREpKfpnoCdmjVSBqe/f4PuFEI5j0Zj5AZdBk6FT53o
	aVu5TIwG9XOriSfn6POadPoAiay0beNBMU/M2gqPb8g2yQtrF0iHrNK50/q6CvUfHCVCINHVtUvzK
	mMezP/SGazi0ZI6VfNcT6W0cE/5y/UUaQWo7TlKgV0k80w0fcemBcIAitYMKouTNvTUzwKE5cFtx9
	oD7EL0iQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUV5-000000050Ms-1Tt3;
	Mon, 07 Dec 2026 08:55:11 +0000
Received: from out-197.mta1.migadu.com ([2001:41d0:203:375::c5] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUt-0000000506x-1Dws
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:55:03 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=gpzRMJdhrVErBOAnykpIMVEqHIuIgG9Imr5ZaCo+SPw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633697; v=1; x=1797238497;
 b=L+wvo5eet/91KytoFd1SKDkjJ5VlmzeAgq7ljvhKusyk1AmUjXmKCd9YItWnL+P2x/tjNDKA
 U93jE3BIi899iS+HlFsBa0XMXrawMFSGRuwMiqqskVKKmWwBjDjK4OEepxSe3Iz0WVQyVuPO3QT
 tjl0pWiDk6IlC6aZr8oes0JI=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id ff9e6fe5099c9884;
	Mon, 07 Dec 2026 08:54:56 +0000
X-Mizu-Trace-ID: ff9e6fe5099c9884
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] KVM: arm64: Honour KVM_VM_TYPE_ARM_IPA_SIZE under pKVM
Date: Mon,  7 Dec 2026 08:54:53 +0000
Message-ID: <20261207085456.3756860-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005500_267274_BF26A402 
X-CRM114-Status: GOOD (  10.72  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi folks,

Changes since v2 [1]:
  - Dropped the patch aligning the PGD of EL2's selftest VM. (Vincent)
  - Added patch 2, which removes map_donated_memory_noclear(). (Vincent)
  - guest_s2_zalloc_pages_exact() returns NULL on a failed allocation,
    rather than WARN. (Vincent)
  - Marked EL2's copy of the IPA limit __ro_after_init. (Vincent)
  - Rebased on 7.4-rc3.
  - Collected a tag from Vincent. (thanks!)

pKVM ignores KVM_VM_TYPE_ARM_IPA_SIZE and gives every VM the host's IPA
limit, so the vgic_init selftest fails on any pKVM host whose limit
exceeds 40 bits.

With patch 3, a VM gets the IPA size its VMM requested, or the default
40 bits if the VMM didn't request one. An out-of-range size is
rejected, and so is the default on a host whose limit is below 40 bits,
as they are without pKVM. kvmtool and QEMU request a size that covers
their memory map, and crosvm requests the host limit, so their guests'
memory and devices stay in range.

Patch 1 rejects a PGD donation that isn't aligned to its size, which
crashes EL2 today. Patch 3 lets the host choose the PGD's size and
relies on that check.

Tested on QEMU, with a 64K/PA_BITS_48 pKVM host on a 52-bit part, where
the IPA limit is 52 bits and EL2 sizes a guest's stage 2 at 48. Without
patch 3, KVM_RUN fails on a 52-bit VM's first access to a memslot above
2^48. With patch 3 the access succeeds.

On an M4, a protected kvmtool guest boots with the 32 bits it requests.

Based on Linux 7.4-rc3 (aebb727447640).

Cheers,
/fuad

[1] https://lore.kernel.org/all/20261105075606.367005-1-fuad.tabba@linux.dev/

Fuad Tabba (2):
  KVM: arm64: Remove map_donated_memory_noclear()
  KVM: arm64: Honour the requested IPA size under pKVM

Quentin Perret (1):
  KVM: arm64: Check PGD alignment when creating a pVM

 arch/arm64/include/asm/kvm_hyp.h      |  1 +
 arch/arm64/kvm/arm.c                  |  1 +
 arch/arm64/kvm/hyp/nvhe/mem_protect.c |  3 ++
 arch/arm64/kvm/hyp/nvhe/pkvm.c        | 51 ++++++++++++++-------------
 arch/arm64/kvm/mmu.c                  |  4 +--
 5 files changed, 32 insertions(+), 28 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3


