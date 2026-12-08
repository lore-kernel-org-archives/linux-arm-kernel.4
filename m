Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373E0606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 23:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ht2p391J;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ls8yqt3Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=peE2uOvzaFQ8i3Fgs/Xc688UXnZasS1WRH+CkLb2h24=; b=ht2p391JJ49Si2Bji2xotVmo/z
	2zFvDCfF3vxAel+C6zkdXUVVYpUfSslxeEnGMDiQUctDoIN4q/302B7xLnanS3IM95xgMlJ4vlTfp
	8uG5Y6FxN5xDCF0aPwFQIzl71XWlshmMCa1XVhcvzpiXXP7IFZCAIbTeEsAo+CM6T4AxazuXkx05l
	/ys5oeLigYdNLG7hXfZGR2bvLKiF+rTK9o9E9PxPbmaDzL2xdzKSvXV5qY/qR2N54Qa7gtOBXFdNf
	Gy6jepFY9qZRjU+E0q+SEJou8GGl6lIGIkblQnUDs9r5eSPv0evQsBbS49nLx5+iz4nYsDRcAQ1z9
	cNNkHnvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4E8-0000000AXb6-1gdi;
	Tue, 08 Dec 2026 23:04:04 +0000
Received: from mail-ot1-x345.google.com ([2607:f8b0:4864:20::345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4E3-0000000AXZK-0TKz
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 23:04:00 +0000
Received: by mail-ot1-x345.google.com with SMTP id 46e09a7af769-862b952fb06so175306a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 15:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771037; x=1797375837; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=peE2uOvzaFQ8i3Fgs/Xc688UXnZasS1WRH+CkLb2h24=;
        b=ls8yqt3YThjlkceoaSB2IOymzlspYuWEpeKQ+jhxsL/xF+HXXFp84JWenXVqp9PMmk
         yEY8fv3govk/ekTPdsyNNqiXqWGaxuYnae1osLJHn/2oPqbV2ApOolWs/SvwJwjWFoJd
         IwxalZ87GQn8Q+i6yBlHTYzriWta7r7NRuvgjY8q36xjGhRLn7VD1lo9bMdS59/oJMtd
         Y0Oyztw6qcseyylWgXyqDcUuLzPSg3xHxoYf80Inz/pdr+CiFmSIHyOcHBsASEeGDvQf
         xmLIEnNqTfVmyJzvrKEwttW/yPBwl3I65+2a5HVyHcG979orWik9t/t0l1nanJznDNSx
         0D9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771037; x=1797375837;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=peE2uOvzaFQ8i3Fgs/Xc688UXnZasS1WRH+CkLb2h24=;
        b=cQq61DFLKSiTxvY5AyYbdJ76SOfz7xGYixER0eosZtirQdATtfQqOP71iLGgx6l6vq
         cf2wvEezO+LxnL5UwbNTIhsOribatjyKbfL4+MefRz7abz6kTj5LFHY13fT68pk1jMLY
         RA/WXOY0vmvzrUlbd3O6O3bWlnTPQwM3R3WcCbUtsqWLzi+OlLD1c+ZBEsT50Sziwf7z
         lOQ9PwQOrgoteOKz/Ny1Hxec/cOVO71sTpQZDQCH//pZ9O8513riAg+n8T81uPXjBDyA
         YwipE5CnbmIeKLa+kLApU+U1VWcRZ8YaO/UB4Io0mgUgyMV8347gOJ4PIwaVGHpVJwbr
         WulA==
X-Forwarded-Encrypted: i=1; AL+hErHxRQ9/t8q0IsbJ4pHku9LVEQGVt0FL2yKyaMBtigxx4r+muShlG5VbF39NN8IlSiYqdCk4cGdZ9hmoz52HhfrF@lists.infradead.org
X-Gm-Message-State: APuU4Z8AgTSl1XJ2zH47JXyzjYUPpmgEzKwFNAsX/p/i1I+DN6dcpago
	KvBDEioSAZ+xv+QuAoTNYqMKBcvEwRUFI+T8tu6z8VLY4A36Wz95lZsvsUNCwloom1vH8oAPraT
	0XD7YMFGzKPWSUHgzy0535q3fWg==
X-Received: from jabkq10.prod.google.com ([2002:a05:6638:900a:b0:624:4683:b9])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3a0b:b0:57e:6453:87cc with SMTP id 5614622812f47-57f93fc05dbmr759340b6e.66.1796771037209;
 Tue, 08 Dec 2026 15:03:57 -0800 (PST)
Date: Tue,  8 Dec 2026 23:03:53 +0000
In-Reply-To: <20261208230353.1005512-1-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208230353.1005512-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208230353.1005512-3-coltonlewis@google.com>
Subject: [PATCH v4 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries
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
X-CRM114-CacheID: sfid-20261208_150359_155251_39F71B7D 
X-CRM114-Status: GOOD (  12.01  )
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

kvm_record_guest_s2_mapping() unconditionally inserts a new entry into
both guest_s2_mappings interval trees. Parallel stage-2 faults on the
same IPA or retries after -EAGAIN can therefore insert identical
entries for the same nested and canonical IPA range.

Check mmu->guest_s2_mappings under guest_s2_tracking_lock before
inserting, querying mapping->nested.start to skip entries starting
later, and free the new entry if an identical one is already present.

Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/nested.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 3dcf2ea54873e..29ca039a90e9c 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -904,6 +904,30 @@ static unsigned long s2_mapping_to_nested_start(struct kvm_guest_s2_mapping *map
 	return mapping->nested.start & ~S2_MMU_IDX_MASK;
 }
 
+static bool guest_s2_mapping_exists(struct kvm_s2_mmu *mmu,
+				    struct kvm_guest_s2_mapping *mapping)
+{
+	struct interval_tree_node *node;
+
+	for (node = interval_tree_iter_first(&mmu->guest_s2_mappings,
+					     mapping->nested.start,
+					     mapping->nested.start);
+	     node;
+	     node = interval_tree_iter_next(node, mapping->nested.start,
+					    mapping->nested.start)) {
+		struct kvm_guest_s2_mapping *curr;
+
+		curr = container_of(node, struct kvm_guest_s2_mapping, nested);
+		if (curr->nested.start == mapping->nested.start &&
+		    curr->nested.last == mapping->nested.last &&
+		    curr->canonical.start == mapping->canonical.start &&
+		    curr->canonical.last == mapping->canonical.last)
+			return true;
+	}
+
+	return false;
+}
+
 void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
 				 gpa_t nested_ipa, size_t map_size,
 				 struct kvm_guest_s2_mapping *mapping)
@@ -924,6 +948,11 @@ void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
 	tag_s2_mapping_mmu(mapping, mmu);
 
 	guard(spinlock)(&kvm->arch.guest_s2_tracking_lock);
+	if (guest_s2_mapping_exists(mmu, mapping)) {
+		kfree(mapping);
+		return;
+	}
+
 	interval_tree_insert(&mapping->nested, &mmu->guest_s2_mappings);
 	interval_tree_insert(&mapping->canonical, &kvm->arch.mmu.guest_s2_mappings);
 }
-- 
2.56.1.987.g2ec0ab4260-goog


