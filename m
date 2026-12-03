Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE29A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3/HCNzFs;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CdEF4UJH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+zud8NPV6c12YMJZHQNRGsAeOBYT/BIzEF71z+7LaH0=; b=3/HCNzFs80g2SPYfydl53Bbk7R
	Y3R05HJiGIBHhWDmGgDBBl50nmjED6WYYPE1Ky/P9FxzILo0wB9QSPbUCDpXpexq8JlZzjbulrzhG
	VZSBBqbrVYuN8oXM7hkcaTpyOLSePBvPTEcIgc/PLvuvcwpCuEcRggucLTh9eVbYsQQwZuUrZHMqT
	DXh/zYe3FXtkFutniZj3MVXHK5LUke6YxI850Pv6EhuUt6/1VTUYdv5NVV8KWK+x/bZB3nAgYCuxD
	iTq+p8LihCQNGuBgD5eP/puFkbH7qNHB082sAkQDhD1XY1l5idIOGU1mUH7dK5gCBVaQkNQI6uvNJ
	hs8gN7UQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Nb-0000000EScO-0Ave;
	Thu, 03 Dec 2026 11:53:39 +0000
Received: from mail-wm1-x347.google.com ([2a00:1450:4864:20::347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5N4-0000000ERvP-1yPS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:53:14 +0000
Received: by mail-wm1-x347.google.com with SMTP id 5b1f17b1804b1-4b9fde3044dso104009115e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 03:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298782; x=1796903582; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+zud8NPV6c12YMJZHQNRGsAeOBYT/BIzEF71z+7LaH0=;
        b=CdEF4UJH9Se+hOq1RHwYuOBdouTjRJ9ZKUz42ovlNob5QmRg2deQB5G2WM0HqtvrB7
         HNcSG4jAYTxFu2VH591qIJBZ6STHH0JEdWNTqnuUgiDGUTunSDREeOoKl21qdmtBjrTw
         rCBs8cZjd2DyYen2c+2d2aum97APAxiKRQZBvC4x48iiVwi8GM6cdOqrG9LMECztOGDR
         zewzTSYz1YVdVNCo+3dsFM4rQz5zpSAnm10h95uO2mTpxpeiioaEK4k3sidHhuSscaGs
         UQF/lWyo2trm5ZVoMrmGEO+1oxtFLF5NQO2yXwDvZPP0uzSseVdm8YT8XY/2yoN8gRPs
         2C6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298782; x=1796903582;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+zud8NPV6c12YMJZHQNRGsAeOBYT/BIzEF71z+7LaH0=;
        b=lEvPISrWSfjxl1vgpvHGFbTKmOznziqzl8FuUx4b7nm+5In7gcZvvX/cuPCVsX7cUC
         CwGv882OXABoz4+ZmKC+XQLVUkE+zkyWqkPOhPz3Qig5aRdcnjIwsVdPM8QHyCF9wna4
         ipM2jyiL/FlvPmbSlJ8RoKuCU/dbjKx1UuoarSt0GwDhxHIjlvR1UUG55yIjF/NGJ+wy
         gIPeKJzmtctuCvW91o/Mroq7NBMgEf3WF7yge0dKuvtjUx0qrB0cUwSeU1E4+W5xslGr
         y4WseS4bjwgyuWXUAfx97Dk8bZT/eVXX2ikJPXSNj1lIHk+iZ78yUHPHc3NwOqNIHZnA
         wgog==
X-Forwarded-Encrypted: i=1; AL+hErFqsHHTbOLuEjB691yv8rvIUxqWyevTmCknkwsUgygtPy8KiUGb+I3JVsmi9Fx0oFGXPeAUuKDVIj6xTzZuXnyd@lists.infradead.org
X-Gm-Message-State: APuU4Z8oBwi93GUGvL9hsrqPtlHnNY7H7NWbpgIp7hr6B96G9ErOBsPX
	Tpp6cTakFCyZnku7Wwmmja4+EgL8PxPs171fnWEm5cn8hLFyLt6a3iB095soUgnrHPTOilYmfxn
	XbpC4lSx/Z7K6ThRP0+KCfw==
X-Received: from wmqu9.prod.google.com ([2002:a05:600c:19c9:b0:4a3:5d5b:9ad9])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bb887e220emr856142485e9.2.1796298781661;
 Thu, 03 Dec 2026 03:53:01 -0800 (PST)
Date: Thu,  3 Dec 2026 11:52:03 +0000
In-Reply-To: <20261203115209.1690207-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203115209.1690207-19-vdonnefort@google.com>
Subject: [PATCH v6 18/24] KVM: arm64: Factor out host_stage2_encode_annotation()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_035306_540743_2E554DAC 
X-CRM114-Status: GOOD (  10.12  )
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
2.56.1.911.g883d8bcb20-goog


