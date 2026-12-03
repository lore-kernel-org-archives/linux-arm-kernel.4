Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274C1606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4j0/w3VD;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nlsOucaf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GYhReIbOyiTR1cLYiEpFFna0nRTqsmLlHlkpWCiI4os=; b=4j0/w3VDkpI5lEft52d10IHkSi
	ZDhZCH/saGqvKXZG1ukoZf9JnGT6YBgE24jAo80SGmZAWOuifUAp4i9Ok4f0x9ik32M7YvG7AawUt
	5jQTTY+XHFfzoIZgcntjMw00/QVquTlHIFGKc20IFK6loi6leQFubtLDtndTx/wiXbpMCXZKwJV7t
	E0nwzPr/X17LyZMCdbrtYZRh37Mv6OQTYcDLDSIO+jwmKYtyfiqKugc2Qeqm6pVxbTr+o1Uh1A5MX
	dxG6MzV5Hll9UaC8kZgjrKv1AMeTePig3ufX45SNQCVzDgkzTmK0Bguzil58RzoWiofciwf6CDHRE
	V/6K82xg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5N9-0000000ES3d-004C;
	Thu, 03 Dec 2026 11:53:11 +0000
Received: from mail-wm1-x345.google.com ([2a00:1450:4864:20::345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Mt-0000000ERp3-1rUv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:53:01 +0000
Received: by mail-wm1-x345.google.com with SMTP id 5b1f17b1804b1-4a204f135ffso73408565e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 03:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298773; x=1796903573; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GYhReIbOyiTR1cLYiEpFFna0nRTqsmLlHlkpWCiI4os=;
        b=nlsOucafc5yv8xtGjVzGK15dIcwYnaPrs9Lx2FRSqnoB0yeUw4pIQLp+ydCZQAbO8o
         IQ9QZck9eDdZTn3+XEwqtb0j85ZDbAuHu9GRFYa1ifGBpq6FcNiljEFcgnTlrwQXoJ3c
         +sgCskEOydzVLiQg+yNEIRmdqwKZgFWDCwZRAinI3BRpA9c0f/L6FLG7I3N6YHpkiFne
         Jw/p3i6qxsO95qMBhAkRarLXgzxKsmLjT1xPdducAHOFcbOeU9wK/9ntr+LzTlDO/XUc
         WJp166si4stUt9Lq+JJktdNbKIOTplSR3tfbhCzRG3tOWEy11PsnYy49OFn4inzjnmYL
         z3Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298773; x=1796903573;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GYhReIbOyiTR1cLYiEpFFna0nRTqsmLlHlkpWCiI4os=;
        b=xhRurcFWPWhBXqqH3h+Cc1i5JVf0G+ixA+pJsMv+vK1QcBrpSiwKmohof8vKzA4Xnz
         xP7UgYQQ56ZNmI8++qA8siXN4pfDY58ge7rJKVoltxO0NSGYzhvGUwJcndfRjgjjWj+l
         01IjboqgG1bOenlHAeFI0xlMOLcj9Ny3awEByCUBcbV5AaKjRwrevzMt943l16XRBk+y
         AEFykzvGsxMYN4cHiVEfawj2GikRvNf0mkA+7FYikOCJeFtU9KcPMy+hbXeZrO7fa9Ng
         0GPEttcXz6oAdvGWo5PeZLvLD9/5xONl2G5IxFCO4e0zLOoOEv/Pn6mSd8KmADbRH1eZ
         MYDg==
X-Forwarded-Encrypted: i=1; AL+hErE8qPQOHHjdRMkyYj5/qlYzLe+L08MKoPFGTpxpAmLmwnqUVkhOwHeuXLLMZ3iYbtPTECx/v6hdy31FAW9CPwz2@lists.infradead.org
X-Gm-Message-State: APuU4Z9rB3vxibjqbiUrJ3cNEIQdZWYi9CP1uvZNzNIU0Hv321jnX5NO
	O1B62RDkxtS5P3AJTcHlEpjF1fo+zoK6w34s7xevU3+rzJr3Vr9vSMET9v3UuJTbohIPcuuCuPt
	BvTdM4pKKZ2ZdCv96g7pCYQ==
X-Received: from wmfv12.prod.google.com ([2002:a05:600c:15cc:b0:4a2:11fa:1981])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:6749:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bb8881b52dmr779621465e9.23.1796298772736;
 Thu, 03 Dec 2026 03:52:52 -0800 (PST)
Date: Thu,  3 Dec 2026 11:51:54 +0000
In-Reply-To: <20261203115209.1690207-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203115209.1690207-10-vdonnefort@google.com>
Subject: [PATCH v6 09/24] KVM: arm64: Add a range to hyp_poison_page()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_035255_530622_F3B00B6C 
X-CRM114-Status: GOOD (  14.04  )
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

In preparation for supporting stage-2 huge mappings for protected VMs,
add a nr_pages argument to the memory poisoning mechanism. Use the
existing __apply_guest_page() helper which speeds up the process by
using a PMD_SIZE fixmap when possible.

Also, rename the function to hyp_poison_range() to reflect the new
capability.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index f14bcc1b0de9..555566bbb9c2 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -1299,11 +1299,9 @@ static int __guest_check_transition_size(u64 phys, u64 ipa, u64 nr_pages, u64 *s
 	return 0;
 }
 
-static void hyp_poison_page(phys_addr_t phys)
+static void __hyp_poison_page(void *addr, size_t size)
 {
-	void *addr = hyp_fixmap_map(phys);
-
-	memset(addr, 0, PAGE_SIZE);
+	memset(addr, 0, size);
 	/*
 	 * Prefer kvm_flush_dcache_to_poc() over __clean_dcache_guest_page()
 	 * here as the latter may elide the CMO under the assumption that FWB
@@ -1311,8 +1309,12 @@ static void hyp_poison_page(phys_addr_t phys)
 	 * host stage-2 and would otherwise lead to a malicious host potentially
 	 * being able to read the contents of newly reclaimed guest pages.
 	 */
-	kvm_flush_dcache_to_poc(addr, PAGE_SIZE);
-	hyp_fixmap_unmap();
+	kvm_flush_dcache_to_poc(addr, size);
+}
+
+static void hyp_poison_range(phys_addr_t phys, u64 size)
+{
+	__apply_guest_page(__hyp_va(phys), size, __hyp_poison_page);
 }
 
 static int host_stage2_get_guest_info(phys_addr_t phys, struct pkvm_hyp_vm **vm,
@@ -1384,7 +1386,7 @@ int __pkvm_host_force_reclaim_page_guest(phys_addr_t phys)
 	if (ret)
 		goto unlock_guest;
 
-	hyp_poison_page(phys);
+	hyp_poison_range(phys, PAGE_SIZE);
 	WARN_ON(host_stage2_set_owner_locked(phys, PAGE_SIZE, PKVM_ID_HOST));
 unlock_guest:
 	guest_unlock_component(vm);
@@ -1412,7 +1414,7 @@ int __pkvm_host_reclaim_page_guest(u64 gfn, struct pkvm_hyp_vm *vm)
 	switch (guest_get_page_state(pte, ipa)) {
 	case PKVM_PAGE_OWNED:
 		WARN_ON(__host_check_page_state_range(phys, PAGE_SIZE, PKVM_NOPAGE));
-		hyp_poison_page(phys);
+		hyp_poison_range(phys, PAGE_SIZE);
 		break;
 	case PKVM_PAGE_SHARED_OWNED:
 		WARN_ON(__host_check_page_state_range(phys, PAGE_SIZE, PKVM_PAGE_SHARED_BORROWED));
-- 
2.56.1.911.g883d8bcb20-goog


