Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D0C606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 00:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XkOQyeqe;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=We7TTVNk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A/c/JGYwuSQv3dRm/HwovU7j/e5Kawr8SLgHyhMyp3I=; b=XkOQyeqe5VBuHOxUVvrCOZqWd3
	u3xTkdMRf+n7/imAOHyo8zT/k+XN1srJbH02kcuXKpfN6pUK9HJzegovt/gG1FRfuBbChuqUJTPla
	mu7dLFSTuHepUMKghiSrQ1MWgys7yap3+TW4VQOhBvtYcKGpHoQcu0aOX5m1gX4Sp9CklKxKVQxaR
	reZvrZTWFxV67BJ6DVMcMA+XHZV3ROQkhTNKeRfAr9ZPFXB3v8tQJ9HxauISSaZv9MUnDGtHePffh
	VgR2S9LrJI5iQalY8tNrGfOYNuTT2tk+lUAela5Db2LkqufxkhFOArCy0KYAxE4dkjTkTsbIE9i65
	QkAGGC6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXyf-00000009iTB-2gvA;
	Wed, 02 Dec 2026 00:13:41 +0000
Received: from mail-oa1-x47.google.com ([2001:4860:4864:20::47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXyd-00000009iRH-0XS4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 00:13:40 +0000
Received: by mail-oa1-x47.google.com with SMTP id 586e51a60fabf-4ba0e4ca606so7236832fac.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 16:13:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170417; x=1796775217; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/c/JGYwuSQv3dRm/HwovU7j/e5Kawr8SLgHyhMyp3I=;
        b=We7TTVNk5XHeCUdQKsVjJEwf4g/n19HX3JZ9drFgVL4DaQqMfoFOLvnO/jTm4JyR46
         BvlejXRNBhZpVOuijvb1b4/htzTdMQx0eq9hm5kdFc9wyZd8DGq8q2QLCiq+N8b+nVco
         9rlJZkB/DdK5jQy/mLVn7mFn7m+2KqD1hYSiKLpXLSwI26je+/f2H2J5iTOvosnj9T8x
         iT9uKJ2LoFfIRDxFNZfNyECeOhlFlndmAoQsG/Hz+buEU7m4cUkYOEMlNchQ+FkyKPj+
         twkJSrK7dVoMlC8kEZqm6OXoiPXr7Emktmx3aL4LEZm8dUPsgdKmcVl4qNNxSBSykozq
         Cj6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170417; x=1796775217;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/c/JGYwuSQv3dRm/HwovU7j/e5Kawr8SLgHyhMyp3I=;
        b=hdhJ6B9gNwNF1To6QNfF8JxiOlkWLg75KScvKFtIW2KMWS9EBLKCYbzN0/20d6IdIZ
         uUJLwF9NBmKIiJOnme46jv/JS0flZLbOE6LsVHXmc51s4ywQ+YLaFs0OzP+AyrO8ev+U
         0QN9PPQsWN0Q/CHgvU9xsQoZde6MGpUatcuvhH6c0Z4o9rKKVXhgbe2pMWL3QKICM5qy
         x5nvQTv/jUdv/zg+VkCx45eP58lbSwjUcFHiiW+T9kmvvPCcocDj+nJceBb8FABEA7PO
         kIwsunOIZBuPovQhEI/E83QEUjXRM4prf2j1uCiKGxqnBCSNA3jEEn5Gt+P4mLMPxZCk
         2Erg==
X-Forwarded-Encrypted: i=1; AL+hErHqjW6Rze2OdF3v6H3UXu+fe63DUBI3fSC3Gzf+P5/selzRgni7hM1h80wkg9w+Tai+awWCBP1BuUTaoUstn/te@lists.infradead.org
X-Gm-Message-State: APuU4Z9T6l0LrEbPttJtPqoIMFafGMD4shmd4WMXMD1b97Evk2U/J3Lx
	0DeU3FEWLCpAt99RCBVs1dAJtAJpqb2NHdzLvW2aF3IBbBAXB2Z3EokBF+xl/SAJFtPegSUYAxj
	z9jJuB2UXC3B8Uo7xTNl7CD2+MQ==
X-Received: from japo26.prod.google.com ([2002:a02:cc3a:0:b0:619:d17b:3366])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6809:742:10b0:57e:6453:87cc with SMTP id 5614622812f47-57e6453c342mr13765935b6e.66.1796170417106;
 Tue, 01 Dec 2026 16:13:37 -0800 (PST)
Date: Wed,  2 Dec 2026 00:13:35 +0000
In-Reply-To: <20261202001335.2306714-1-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001335.2306714-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001335.2306714-3-coltonlewis@google.com>
Subject: [PATCH v3 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_161339_174944_CB96A6EF 
X-CRM114-Status: GOOD (  12.73  )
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
inserting, and free the new entry if an identical one is already
present.

Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/nested.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 3dcf2ea54873e..fafa7f5738776 100644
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
+					     mapping->nested.last);
+	     node;
+	     node = interval_tree_iter_next(node, mapping->nested.start,
+					    mapping->nested.last)) {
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
2.56.1.911.g883d8bcb20-goog


