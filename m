Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D33F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S0QJgK9F;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nVqCvkKJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mCXZAdxDMziWQ/wpOSJQbVOpObwA/QkEnoZ1Xe7oUmI=; b=S0QJgK9FPTbfNBdzTvVACaMvIQ
	PpZO/fyFT5z9YlJdFiWY03r0mFyl4vt465L466SRpbUGF0GWkbi0X4LEhqRnau/mnL2oQ9W876plA
	ZATZs4RN5owe5SRQcWyU/nalwFexy4YwgN32URxvj3+ktZ1gXStBhSMqetdLvnsa3n4aUnMvRpyGH
	1KWd5PRxLLx18jmTfXE1MsA3MUXNi/N2Qs63d9BSib8sLUrOQWDyNCG3md/YZ43xfG3NznsM34tiM
	0ZfwNk0vQyxgkPYxNfeQD9WvgRqQqRpscYNi39rQRI7T7vw2XUmEKFJYNrbXjLpkdShiHZOgadIa+
	bwGE61Fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOa4-0000000A020-210A;
	Tue, 15 Dec 2026 09:12:20 +0000
Received: from out-193.mta1.migadu.com ([2001:41d0:203:375::c1] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOZm-00000009zod-0dHi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:12:13 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=88wOFK5duSlB66vSP8cX5JVDRQKyQRwGcS6Q7ihqN0M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797325917; v=1; x=1797930717;
 b=nVqCvkKJ57VG5aSICDAZsmIzYvUBN9LsRUWRtQWRRx3LEZza16Sk3oVvV3M0qVDvoO2xuokc
 gcGMPCHB9bDORije0IDmlXKMu3tyA1QsWfE7YxCUt+egyDhx/bGygK1CJbcvSczkvnC+eFFcxLG
 fjvsjU0//G+CihVsk4HTxg8I=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id a358114297678426;
	Tue, 15 Dec 2026 09:11:57 +0000
X-Mizu-Trace-ID: a358114297678426
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH v2] KVM: arm64: Retry a protected guest's fault when a pin returns -ENOMEM
Date: Tue, 15 Dec 2026 09:11:56 +0000
Message-ID: <20261215091156.2373660-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_011202_436394_94A09189 
X-CRM114-Status: GOOD (  12.90  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KVM resolves a protected VM's stage-2 fault by taking a long-term pin
on the page. For a page in CMA or ZONE_MOVABLE, GUP has to migrate it
first, which fails while another vCPU faulting on the same page is
pinning it too. pin_user_pages() then returns -ENOMEM and KVM_RUN fails.

Return to the guest on -ENOMEM so that the vCPU takes the fault again.

Fixes: ea03466e806fe ("KVM: arm64: Handle aborts from protected VMs")
Suggested-by: Vincent Donnefort <vdonnefort@google.com>
Suggested-by: Will Deacon <will@kernel.org>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---

Notes:
    Changes since v1 [1]:
      - Return to the guest on -ENOMEM instead of retrying the pin under
        the mmap write lock. (Vincent, Will)
    
    Reproduced on v7.4-rc3 with QEMU, by having two vCPUs of a protected
    VM touch the same CMA page. With a 10ms sleep at the start of
    migrate_longterm_unpinnable_folios() it fails in every run, and with
    this patch it passes. Also tested on an Apple M4.
    
    [1] https://lore.kernel.org/all/20261209082612.248647-1-fuad.tabba@linux.dev/

 arch/arm64/kvm/mmu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 1db10d8d6db73..82917dc9465ac 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1875,6 +1875,13 @@ static int protected_pkvm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 		kvm_send_hwpoison_signal(s2fd->hva, PAGE_SHIFT);
 		ret = 0;
 		goto dec_account;
+	} else if (ret == -ENOMEM) {
+		/*
+		 * GUP returns -ENOMEM when it can't migrate a folio for a
+		 * long-term pin, e.g. while another vCPU is pinning it.
+		 */
+		ret = 0;
+		goto dec_account;
 	} else if (ret != 1) {
 		ret = -EFAULT;
 		goto dec_account;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3


