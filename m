Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5182606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XtOhmXwL;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SVmqwMic
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WYTt0z4zkjyhw6DfatBdBXRAAIUmQB50P0fFIDReaZQ=; b=XtOhmXwL1T2aD08INRu9u3wu2c
	2Oj8R3riYgRAVwbm9kZZHwIo002WGsdGwWEAvTp0jNDk8HwaPjuDrl64jF9ljJdMZaMFNKlZP/X3C
	JotqQiYU59WeGbNlKOmgJS0+VL3zShV8nD65LcNwNfddyC0Updsc0aZgswwWxIKk9YjBpHedR4bQq
	j/wTSdtZYog38yUf1S7RhwxXKudSHp5K1aSnnN73YSqGisbV3GuDEaaKWf5m+IsI2IIzaThm4tISP
	8zejo661tHJzGC8OazD2Z+gZxVv7irplHXd9hC7F6FUpnAjZKNhXwivqxiRSo4DaRevp3iJdZ4c4E
	Ha9+COZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbD0k-0000000BEpH-3Di9;
	Wed, 09 Dec 2026 08:26:50 +0000
Received: from out-171.mta0.migadu.com ([2001:41d0:1004:224b::ab] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbD0L-0000000BEgk-2cQj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:26:49 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=qFLAjaolg4VL5wx/KN8SBkOa0tJmvzlfuMmylJtdZSE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796804780; v=1; x=1797409580;
 b=SVmqwMicpuOQgUA35EXe5yxocd+i+E1bTVo17XQWtJVnpuO5s4SINNn3WEMpaX9t64P8rwKa
 1Q7IXxA7zVPOPaNGtx+zWtRHkT+JpDsWTH2Bsg04hG99H21o9PnW7gzzN9y28eNG1GgJcZV0b6N
 M/Pt6ggsJCS4oZdUl4jfpGrE=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 61a39626df70cb40;
	Wed, 09 Dec 2026 08:26:20 +0000
X-Mizu-Trace-ID: 61a39626df70cb40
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
Subject: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest page on -ENOMEM
Date: Wed,  9 Dec 2026 08:26:12 +0000
Message-ID: <20261209082612.248647-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_002626_197646_9B2D4AC7 
X-CRM114-Status: GOOD (  14.47  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KVM resolves a protected VM's stage-2 fault by taking a long-term pin
on the page and donating it to the guest. For a page in CMA or
ZONE_MOVABLE, GUP pins it, finds that it has to migrate the folio, and
drops the pin to do so. However, if another vCPU's pin_user_pages()
holds its pin on the same folio, the migration fails and
pin_user_pages() returns -ENOMEM to the vCPU that was migrating it.
That vCPU's KVM_RUN then fails.

Rather than return to the guest to take the fault again, which would
repeat for as long as something else holds a reference to the page,
retry the call once under the mmap write lock. Other vCPUs make the call
under the mmap read lock, so they are kept out of pin_user_pages()
during the retry. A second -ENOMEM fails KVM_RUN as before.

Fixes: ea03466e806fe ("KVM: arm64: Handle aborts from protected VMs")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---

Notes:
    Reproduced on v7.4-rc3 with QEMU, by having two vCPUs of a protected
    VM touch the same CMA page. With a 10ms sleep at the start of
    migrate_longterm_unpinnable_folios() it fails in every run, and
    with this patch it passes. Lockdep is quiet when every pin is made
    under the mmap write lock.
    
    GUP returns -ENOMEM whenever a migration fails, even when a retry
    would succeed, which Will pointed out [1].
    
    The retry could instead take a new per-VM rw_semaphore for write,
    which the first call takes for read. That wouldn't block the other
    users of the mm.
    
    [1] https://lore.kernel.org/all/aMAR1A1CidQrIFEW@willie-the-truck/

 arch/arm64/kvm/mmu.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 1db10d8d6db73..7d59cb2f42a11 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1871,6 +1871,16 @@ static int protected_pkvm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 	ret = pin_user_pages(s2fd->hva, 1, flags, &s2vi.page);
 	mmap_read_unlock(mm);
 
+	if (ret == -ENOMEM) {
+		/*
+		 * GUP can't migrate a folio for a long-term pin while another
+		 * vCPU is in pin_user_pages() on it, so keep the others out.
+		 */
+		mmap_write_lock(mm);
+		ret = pin_user_pages(s2fd->hva, 1, flags, &s2vi.page);
+		mmap_write_unlock(mm);
+	}
+
 	if (ret == -EHWPOISON) {
 		kvm_send_hwpoison_signal(s2fd->hva, PAGE_SHIFT);
 		ret = 0;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3


