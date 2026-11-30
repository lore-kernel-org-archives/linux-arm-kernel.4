Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6C5606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PAtkjSdg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=LMy778Gu;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kHUvI65W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HoAfqiKTrahs2EgOMoNpwpEJY/t4xlcjigGsV102NxQ=; b=PAtkjSdgzcMFXkF5X76tKVbciu
	tddbkXg73rWrtHxnpXNIFjkSyRbFg+uIviUc/AzHwrbZxqaLo1nY21uOlpBtajMUVt3DxOkHCmdH7
	u8A8F3s3Uksqh2SlqZStYJ+BWn9c0OrY9zOyT1YnMxhQyLyuc0yec/1CKw6uurtMMIeauSdc1s1+o
	eVVnoK/SFW30JAVMZAGeUGtCSaBWkcqjTVmk+pt/rBT1hIxJFW80tAP0iomPwT8wuED2gEXc6EP8u
	bgAcswp7kwCKD0VnhXleTuO7eBE/F5LBs8vFRGEojfXx0yvrm5Yf0i6QnPc/Z3Ziog3+/DAUYEqY7
	n/e3D3Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3rk-00000005B0D-3qBT;
	Mon, 30 Nov 2026 16:04:32 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lN-000000058D7-49oi
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 30 Nov 2026 15:57:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=HoAfqiKTrahs2EgOMoNpwpEJY/t4xlcjigGsV102NxQ=; b=LMy778Gu8U1UCaS9uOlhitSpsl
	whnqeJSaCCGg1yt0H44z3BT75/wmwafGzO9vZ5NUce1NKBuOO/sYW7KlggDTOfJq7HKqJrGb+EK/T
	B9vtQh73HALJOTKKJlbvjZL9J5kge8+gjlqRLGLhQf3wlitn2F3IlMH3oCcgzb64mAKVyBMhTW4t/
	ofVJnxihgNfQ9rY0lpoXDX+0OrEuCt2T+UHuMbCwzOV7kE4+EZUfG6HPDerXEQZcDQRBskVya5Qui
	P0a9THuWykiFCag4FHrXkH/+kjjU0fRvlGFIqqdHItpME8M2d9zBUEzizMUVdfXUvY6vBvTKxIQWi
	jYIxIOgQ==;
Received: from mail-wr1-x445.google.com ([2a00:1450:4864:20::445])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lH-0000000A6DV-0rMT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:57:54 +0000
Received: by mail-wr1-x445.google.com with SMTP id ffacd0b85a97d-49090fde23aso6252974f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054268; x=1796659068; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HoAfqiKTrahs2EgOMoNpwpEJY/t4xlcjigGsV102NxQ=;
        b=kHUvI65WmaC+kiSj6JEq4G6CBN75MAIGJZGT0lnysbxnz1DizesDrwgW8FJ4B12ZP2
         Kn7/FB2giXfuriLA0T0hDK8BAHIbYG6UgDGduPMU1mlG8hECp1sDK5MKBEWS6tjJP2OC
         FyQGCR9iC/JkKt5M2RZGFqR5WELJlHB167eJDAUkU9BMh5A8greLFv6hgiMyJWqhk5i/
         RMvWwDQ1rU9MnxIDlJCstQO3F8hWDrb5xMHz+qjp8U7+p+E9mNkZFJi/cc71P71c4/5t
         TOrf1Slt79oNbq03l8Q6phQSDfjGqD8mS4EczYUkwfOS8h1Nby0hMGJ45/whaDqS37kk
         VgBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054268; x=1796659068;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HoAfqiKTrahs2EgOMoNpwpEJY/t4xlcjigGsV102NxQ=;
        b=Q5iOc5Bmlo1BjIseGPoDcmk2il1HP9oEVfcGt2RTIhCLZpM5Iy8uAOb/9aCq/gQWYY
         ybfcvMEAjf1ozShL6m6nyPzlNHV8E/1SZ14c7yeeJuZO6QzsnZ0g/4GRYUuW77fQMl7W
         aCSmhGptjGrSs0hXAjJA0BWC7wLKxKDDitQv5SMzH1DRVHC+jUQv9xvrRI4qHSjUgBjw
         55MuNTQ4wbs0E7sWoAkhgBo2yjuxwxe6zSEwVtUI88hZUACOdG7tkYPZBjFHKQPDIZic
         Nmd5MIfVcvbrVp+rSRjh3zsb/PcYWt+wNpFO84ZqYseEa70waJU/DNDCU45exwYtuvvx
         YJSQ==
X-Forwarded-Encrypted: i=1; AL+hErEnp8yPdY9T4T0N433WPqxWn861NaGAC+YrssvX/yhJujU5AdjG8CO+2Z/3OJ0rQxBKVRELIssu86PGAdn4ulvm@lists.infradead.org
X-Gm-Message-State: APuU4Z8tfpapP2lLv9rBKbxgj4/UX+YibxYIv3mDnXt9Db6VVnREU5aA
	kr9hpZuqcpjbJnLw4MzrKZwtPvaRVQdNT0ja3joWo+62W3+r1LoUZoYjsQXTIxcdiGEUu2xwuMe
	qOl/auoO2Hdmtby8kZwHkKw==
X-Received: from wmby23.prod.google.com ([2002:a05:600c:c057:b0:4a1:e44e:ffd0])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:c086:b0:4bb:a5e1:8288 with SMTP id 5b1f17b1804b1-4bba5e1b76amr281506065e9.6.1796054267827;
 Mon, 30 Nov 2026 07:57:47 -0800 (PST)
Date: Mon, 30 Nov 2026 15:57:03 +0000
In-Reply-To: <20261130155710.2371874-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155710.2371874-20-vdonnefort@google.com>
Subject: [PATCH v5 19/25] KVM: arm64: Factor out host_stage2_encode_annotation()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_155752_304488_CCF4D2C6 
X-CRM114-Status: GOOD (  11.64  )
X-Spam-Score: -7.6 (-------)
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
add host_stage2_encode_annotation().

No functional change intended.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index 90651bc5efe5..cc1579fac6b7 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -589,6 +589,13 @@ static void __host_update_page_state(phys_addr_t addr, u64 size, enum pkvm_page_
 
 #define KVM_HOST_DONATION_PTE_OWNER_MASK	GENMASK(3, 1)
 #define KVM_HOST_DONATION_PTE_EXTRA_MASK	GENMASK(59, 4)
+
+static kvm_pte_t host_stage2_encode_annotation(u8 owner_id, u64 meta)
+{
+	return FIELD_PREP(KVM_HOST_DONATION_PTE_OWNER_MASK, owner_id) |
+	       FIELD_PREP(KVM_HOST_DONATION_PTE_EXTRA_MASK, meta);
+}
+
 static int host_stage2_set_owner_metadata_locked(phys_addr_t addr, u64 size,
 						 u8 owner_id, u64 meta)
 {
@@ -607,8 +614,7 @@ static int host_stage2_set_owner_metadata_locked(phys_addr_t addr, u64 size,
 	if (!FIELD_FIT(KVM_HOST_DONATION_PTE_EXTRA_MASK, meta))
 		return -EINVAL;
 
-	annotation = FIELD_PREP(KVM_HOST_DONATION_PTE_OWNER_MASK, owner_id) |
-		     FIELD_PREP(KVM_HOST_DONATION_PTE_EXTRA_MASK, meta);
+	annotation = host_stage2_encode_annotation(owner_id, meta);
 	ret = host_stage2_try(kvm_pgtable_stage2_annotate, &host_mmu.pgt,
 			      addr, size, &host_s2_pool,
 			      KVM_HOST_INVALID_PTE_TYPE_DONATION, annotation);
-- 
2.56.1.839.g22a8290db9-goog


