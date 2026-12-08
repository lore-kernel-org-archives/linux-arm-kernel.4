Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C283606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 23:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FCW49i1e;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=imuGtwIP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GQ9S4+/waKL6LNMXlY5vw/LvmD6dKujTXaeyC/6pk90=; b=FCW49i1ejFORgWKPfFWdM4KJAE
	5wn6PCdoWbAuf9SaVA6qy5XE8SzPxDbnDx7hd66D0l2WcxGVcPcX0vR5MSSTt9UGIjb9u98ymBIJV
	q6dYrCzVa8IPuUF7RkMDVcvq129g4mlRLrxYMu4OgwQUtTwffQY+uqMO8cWgyf/TqgkCoYkOUGsU0
	aFaadeuw7kSPa6RM0Tx/lnS8FjNpzSg8GTeA6NpwkUg9/tEMJ2JNn2Oo+N2R0jN3BIr++wbYXtaS3
	kthq6JY75sfx6SYr+5atgvcGhcl/6mNBREft4IOw7f6UfeyVmqL4xyr3SwTzIXt3kHbr6GBZzDLKV
	Mn2Q+0Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4E8-0000000AXaw-1A77;
	Tue, 08 Dec 2026 23:04:04 +0000
Received: from mail-oi1-x246.google.com ([2607:f8b0:4864:20::246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4E2-0000000AXZF-1KrK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 23:03:59 +0000
Received: by mail-oi1-x246.google.com with SMTP id 5614622812f47-4cc89e86e9eso405756b6e.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 15:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771036; x=1797375836; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GQ9S4+/waKL6LNMXlY5vw/LvmD6dKujTXaeyC/6pk90=;
        b=imuGtwIPZX+DP/k0eYJOJHhf/Or/EF0QsteCqU4amfIgu258qzSvjpJBy0TpAKy19j
         +CKVrsYIr+exzYQTwOyZueglxZ1tvPpHeLAl/iy/WR1gAe7Uur3hyXK3cEmLeb9XSxOj
         YLzBQoqRuW6amESx+ZrixZDDCvKlndizZVCcimN3VHQ7KwS3hA5/2UZuuExj0u/KYX1A
         doLEWKUmglcU7U4ENMJLlAEbceoNbeJ2nFpUxD1Gel0h3FUF9lJB+Cfxe7ES217bdcXM
         S2XFSJnQTcvtexQiGFA0wmxWgwcFi4buWVmzAwVc+DRiAScAssR1QdLf1GAsr5G8ftK/
         F3ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771036; x=1797375836;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQ9S4+/waKL6LNMXlY5vw/LvmD6dKujTXaeyC/6pk90=;
        b=s3AzhRqVxKcQg8O3v2uN8uHFtttOoFBuoJMUPqIAvg8dTl/i9d9hnO4ipODsK28U77
         vGDadlMC5DhFKnGhpCUfXH+hRln+tKfVVat7ZyjG/YpvnVft1f/z99eePBBeCJs7r87F
         2xsBXxELeNMDe75K+UrCkcOXeHoWCBKy/Gcf+scvNKBRU67a5IZ430ir/fH6waQc8gTy
         zCs15xBeNct9uoW7MQ2Gl/XtbXwQpgjbNsHWZY2qtpLzKXg6HixX8WsJ1fd+BpVBNOZD
         AzkJmeRmeKCgA/LfJryGaf9UdFvhun9Ab4MlPNDzASLF+/HxwiiJ9lJJhmrakL5Ar4Gg
         Htgg==
X-Forwarded-Encrypted: i=1; AL+hErFxBe/W42gFJpo83JOpf40Y/gH5lTwSeGqAY15vPu/3oByOw4SjWmCRUPXeIwS4GT1neuOvqKQLWEdqkcFMApOv@lists.infradead.org
X-Gm-Message-State: APuU4Z+Ei8HfN091oUnAkxbBr2K1KX17dg31PH4nzx07X7t2Sb0vtXej
	OtZD1GiLEh/bDL4eD3HkIAv6Q/a4lxPDD4hzXxDI+y601PC8ZI5myqUBcW6u3lh4QM1UuTfqziF
	q9atSUq+lRcg/aMFFuoJfXQ3AtQ==
X-Received: from jats9.prod.google.com ([2002:a05:6638:2589:b0:619:e71d:8104])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:e84:b0:4bb:ac05:9ebf with SMTP id 5614622812f47-57f93e2dd00mr746444b6e.14.1796771036473;
 Tue, 08 Dec 2026 15:03:56 -0800 (PST)
Date: Tue,  8 Dec 2026 23:03:52 +0000
In-Reply-To: <20261208230353.1005512-1-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208230353.1005512-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208230353.1005512-2-coltonlewis@google.com>
Subject: [PATCH v4 1/2] KVM: arm64: nv: Remove unmapped guest stage-2 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_150358_364342_534DEA35 
X-CRM114-Status: GOOD (  16.87  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kvm_pgtable_stage2_unmap_tracked() can be called with a size smaller than
a tracked block mapping (for example, from a TLBI RIPAS2E1IS range or a
TLBI IPAS2E1IS with a 4kB TTL hint on a 2MB block).
kvm_pgtable_stage2_unmap() clears the entire block in the shadow stage-2
page table, but kvm_remove_guest_s2_mappings() only removes tracking
entries fully enclosed by the unmap range, leaving a stale
kvm_guest_s2_mapping entry behind in guest_s2_mappings.

Partially overlapping entries cannot be removed unconditionally, because
the tracked range may instead contain smaller page mappings in a child
table (such as under dirty logging) that remain valid outside the
unmapped range.

On a partial overlap, look up nested_start in the shadow page table with
kvm_pgtable_get_leaf() and remove the tracking entry when no valid PTE or
child table remains at its tracked granule size (!kvm_pte_valid(pte) &&
kvm_granule_size(level) >= map_size). Since kvm_pgtable_stage2_unmap()
has already unlinked any empty child tables, a single lookup at
nested_start is enough to tell whether the entire tracked range is empty.

Fixes: 5491980c1a41 ("KVM: arm64: nv: Track guest stage-2 mapping removal")
Signed-off-by: Colton Lewis <coltonlewis@google.com>
Reviewed-by: Wei-Lin Chang <weilin.chang@arm.com>
---
 arch/arm64/kvm/nested.c | 37 ++++++++++++++++++++++++++++++++-----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 78d5b18dbd2d6..3dcf2ea54873e 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -928,6 +928,27 @@ void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
 	interval_tree_insert(&mapping->canonical, &kvm->arch.mmu.guest_s2_mappings);
 }
 
+/*
+ * Each tracked range [nested_start, nested_start + map_size - 1] is aligned
+ * to one host stage-2 granule. After kvm_pgtable_stage2_unmap() unlinks any
+ * empty child tables, an invalid leaf at or above that granule level means
+ * neither a block mapping nor a child table remains in the tracked range.
+ */
+static bool guest_s2_mapping_unmapped(struct kvm_s2_mmu *mmu,
+				      gpa_t nested_start, size_t map_size)
+{
+	kvm_pte_t pte;
+	s8 level;
+
+	if (!mmu->pgt)
+		return true;
+
+	if (kvm_pgtable_get_leaf(mmu->pgt, nested_start, &pte, &level, 0))
+		return false;
+
+	return !kvm_pte_valid(pte) && kvm_granule_size(level) >= map_size;
+}
+
 void kvm_remove_guest_s2_mappings(struct kvm_s2_mmu *mmu, gpa_t nipa,
 				  size_t size)
 {
@@ -944,18 +965,24 @@ void kvm_remove_guest_s2_mappings(struct kvm_s2_mmu *mmu, gpa_t nipa,
 
 	node = interval_tree_iter_first(&mmu->guest_s2_mappings, nipa, nipa_end);
 	while (node) {
-		unsigned long nested_start;
+		unsigned long nested_start, nested_end;
+		size_t map_size;
 
 		next = interval_tree_iter_next(node, nipa, nipa_end);
 		mapping = container_of(node, struct kvm_guest_s2_mapping,
 				       nested);
 		/*
-		 * Tracking must be conservative on removal, only remove
-		 * mappings that are within the unmap range.
+		 * Remove the tracking entry if it is fully enclosed by the
+		 * unmap range, or if a partial unmap left no shadow mappings
+		 * anywhere in its tracked range.
 		 */
 		nested_start = s2_mapping_to_nested_start(mapping);
-		if (nipa <= nested_start && nipa_end >= mapping->nested.last) {
-			interval_tree_remove(&mapping->nested, &mmu->guest_s2_mappings);
+		nested_end = mapping->nested.last;
+		map_size = nested_end - nested_start + 1;
+		if ((nipa <= nested_start && nipa_end >= nested_end) ||
+		    guest_s2_mapping_unmapped(mmu, nested_start, map_size)) {
+			interval_tree_remove(&mapping->nested,
+					     &mmu->guest_s2_mappings);
 			interval_tree_remove(&mapping->canonical,
 					     &kvm->arch.mmu.guest_s2_mappings);
 			kfree(mapping);
-- 
2.56.1.987.g2ec0ab4260-goog


