Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3846E606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pReAwgtx;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Eul2Yq9h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Bzl4YnopPzAArZXdMzDPKx64oWgW4tXfVu49VFO+qxA=; b=pReAwgtxnTszJz812qvaKvbQ2A
	LiXwsJEaAnE3SbbrUBIw7ytaHsitUaEdYk/3NXjyvtZRI5cEqnECitff27EFvYp8xxMSfVadiV9wV
	ZkxotxUYNXkCnOms2egBH05CjTLOtornfBK0uysCzBoXspugqlNtQde0gMB3iCWfWSpjgJ97CF5/Z
	oQi7DRPwU0FXeJKDO9EbWLYiQJmiRT0j0xrJS12JJYJBAxeLcpqn2fe0PDfK0+4GtU+Q1X6a2sGqz
	RWeU0KmxysspzLh+59ktrRW7xnMFna3Go/uFOhn3CtbYTilyes1VzKxZkxtl4roVU5toY8jvl4D+y
	qC5TVtwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3rl-00000005B1A-1Ws8;
	Mon, 30 Nov 2026 16:04:33 +0000
Received: from mail-wr1-x447.google.com ([2a00:1450:4864:20::447])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lI-000000057ul-06k6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:58:06 +0000
Received: by mail-wr1-x447.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso515966f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054269; x=1796659069; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bzl4YnopPzAArZXdMzDPKx64oWgW4tXfVu49VFO+qxA=;
        b=Eul2Yq9hCGcFf40qZ/aPStlxrTNWONwLoX2BqcEbm9AVX29gXk44XKcRAApfThUz4J
         jKl7pTgwbFmNqIZuITko49QszoQHE7c8Ux+YuoRlH3mWNh03UR7/aJyoep50G3DpucwP
         84OaGcNO6XBj+R4mm+Kw2Gy3psBlOLHqasxNG20cVfI7pSRruvBFofEp/n8tGZ6IdHpP
         OUC3s7ltJ9NsucSA3lX2Ex6TyVngZkqT32ntw+bWXN/FQsA/ijS3Dbsbz5HluSoPhmFQ
         ta9dcDN16M6hWGXuNiiDVwgsHZtl8yau9rMqsg9KQ0CrHfaDg5AHdfNCStCDn6C+79Rz
         d0BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054269; x=1796659069;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bzl4YnopPzAArZXdMzDPKx64oWgW4tXfVu49VFO+qxA=;
        b=XYy1ABSHWzMHzKi+Y0DB1vnxhgnqej2cOz1RvXto9kWuavnu61oSzl8oxu6ZOJa565
         39+FrH+6qd1HcYFgUnJNhDZUTjFKNaaE+Q4PPXLEUTvqWTQ+ilaoLIETmfaOgh+G8UXO
         JnsCSvvSLzAsxpTiV1hUdAv5JzPsyB5yRpZO74SZg29JY5mcYbC1h3HaN1YmZ0tBJyaG
         UXSsLGowcX0UE0kHrbKiuV/NA1eIDIt1iLAcMkpOa2g+YGcU/6XBvN1t1+szJ76aepW6
         gR26+/V2qE+T54c9v4sU3/O//kUEy40jY5JdvEhWSZAx0q0NQ34WDHV0OJcABi5flD8P
         xIzA==
X-Forwarded-Encrypted: i=1; AL+hErH9GcgXe09aOQ1aQVNkn/QZ99lfK3P9tvAQRQG866Uc4FU/i6/qSEKMHyt8rKf6Il6ObaFngW9Br0GPA/D+LXjE@lists.infradead.org
X-Gm-Message-State: APuU4Z+ViiT4+f3twoQYwGjVmxJjn0EPGbqVb3Ryx3mA8OgPr4PCkdAT
	H1jFzLFbe68dR5vZZaYlAcO0E8w/nPGFYagaIzXTR9duYDwighBe8uZp06ZAXpvxBkLgZAmnhua
	wy4VYgdW8mK8DXsZwNu4K6Q==
X-Received: from wrsm13.prod.google.com ([2002:adf:fe4d:0:b0:4a3:2183:2372])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2c0e:b0:48c:58d5:30fb with SMTP id ffacd0b85a97d-4abad5ac62emr69133633f8f.5.1796054268812;
 Mon, 30 Nov 2026 07:57:48 -0800 (PST)
Date: Mon, 30 Nov 2026 15:57:04 +0000
In-Reply-To: <20261130155710.2371874-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155710.2371874-21-vdonnefort@google.com>
Subject: [PATCH v5 20/25] KVM: arm64: Return VM handle from host_stage2_decode_gfn_meta()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075753_226249_CE3ECD64 
X-CRM114-Status: GOOD (  12.59  )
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

In preparation for allowing the split of annotated host stage-2 blocks,
move the VM handle lookup outside of host_stage2_decode_gfn_meta() and
instead, return the raw pkvm_handle_t.

No functional change intended.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index cc1579fac6b7..d94e1d94d995 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -678,10 +678,8 @@ static u64 host_stage2_encode_gfn_meta(struct pkvm_hyp_vm *vm, u64 gfn)
 	       FIELD_PREP(KVM_HOST_PTE_OWNER_GUEST_GFN_MASK, gfn);
 }
 
-static int host_stage2_decode_gfn_meta(kvm_pte_t pte, struct pkvm_hyp_vm **vm,
-				       u64 *gfn)
+static int host_stage2_decode_gfn_meta(kvm_pte_t pte, pkvm_handle_t *handle, u64 *gfn)
 {
-	pkvm_handle_t handle;
 	u64 meta;
 
 	if (WARN_ON(kvm_pte_valid(pte)))
@@ -696,13 +694,7 @@ static int host_stage2_decode_gfn_meta(kvm_pte_t pte, struct pkvm_hyp_vm **vm,
 		return -EPERM;
 
 	meta = FIELD_GET(KVM_HOST_DONATION_PTE_EXTRA_MASK, pte);
-	handle = FIELD_GET(KVM_HOST_PTE_OWNER_GUEST_HANDLE_MASK, meta);
-	*vm = get_vm_by_handle(handle);
-	if (!*vm) {
-		/* We probably raced with teardown; try again */
-		return -EAGAIN;
-	}
-
+	*handle = FIELD_GET(KVM_HOST_PTE_OWNER_GUEST_HANDLE_MASK, meta);
 	*gfn = FIELD_GET(KVM_HOST_PTE_OWNER_GUEST_GFN_MASK, meta);
 	return 0;
 }
@@ -1357,6 +1349,7 @@ static int host_stage2_get_guest_info(phys_addr_t phys, u64 *size, struct pkvm_h
 				      u64 *gfn)
 {
 	enum pkvm_page_state state;
+	pkvm_handle_t handle;
 	kvm_pte_t pte;
 	s8 level;
 	int ret;
@@ -1385,10 +1378,16 @@ static int host_stage2_get_guest_info(phys_addr_t phys, u64 *size, struct pkvm_h
 	if (level < KVM_PGTABLE_LAST_LEVEL - 1)
 		return -E2BIG;
 
-	ret = host_stage2_decode_gfn_meta(pte, vm, gfn);
+	ret = host_stage2_decode_gfn_meta(pte, &handle, gfn);
 	if (ret)
 		return ret;
 
+	*vm = get_vm_by_handle(handle);
+	if (!*vm) {
+		/* We probably raced with teardown; try again */
+		return -EAGAIN;
+	}
+
 	*size = kvm_granule_size(level);
 
 	return 0;
-- 
2.56.1.839.g22a8290db9-goog


