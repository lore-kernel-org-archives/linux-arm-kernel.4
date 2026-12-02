Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A0C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 00:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rJKYtVvY;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ma0n3rRr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Dn+8X4MUNSGVIP4XX/nDhMIjgeILxPHtfyQry+puaFs=; b=rJKYtVvYT4KLorpLuVSGnI2hE0
	C8LzD/DlntG2dEL5+CjZQtOWVP9Apn5TE/iPIrtbAsYGFpIuXbQyaEAnCDLqyR0ZLsMSHK7/jw3C2
	3my7Vf1hDcn27Wt6kD8T9wctNNyhWrU099cz+kLLhhT2sQZnQKloy/xqU1g1gS7EzTGCQJdGYLXXu
	c5s4bAGQPw+PJHGHDoqJ9bDcr3YvOyqBlMZ5Md6VqKZaNboyGOhaVz1ZBhJnLGCZ6cmtKN32VrEi6
	0qusF3/SDy/oyxHvlxRpNugeAlnKr1dIbQ+JERVl+Jpp/7ZmeHIgvoGAzVHpjrWVBS8XCGeLw7bjQ
	5gucqJPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXxl-00000009iJ7-0Fyu;
	Wed, 02 Dec 2026 00:12:45 +0000
Received: from mail-oi1-x245.google.com ([2607:f8b0:4864:20::245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXxh-00000009iIS-3ABo
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 00:12:43 +0000
Received: by mail-oi1-x245.google.com with SMTP id 5614622812f47-571bc0b66d7so10962122b6e.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 16:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170360; x=1796775160; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dn+8X4MUNSGVIP4XX/nDhMIjgeILxPHtfyQry+puaFs=;
        b=ma0n3rRrFxaa+z8+rnlrFWdEg8FzlJabe596wE/DM6xBUCiVd+i+a0Tl+vBjKYnI5w
         wHg3Up8TyG8Up+NmZ2wTA/ZyM6YUVbMWSBWNli7SduPCvREepew6Izjp7AEiqZo5+59b
         gfLUU33rHVojY7nAm01IfXmhX73sjyM941GiDPTAHdIB3NORg3A8UFdw8Qltu9pOqF1X
         Z8yeirq+SmceJPZXh0xpLfY7rfMqP6JgRtPTASIPeMRFhHBuXIbFSmxRduW7eaF6Opo3
         tVYyjsRRmP82O9ctuHbHf/+303e3J2ML8rRONrucXBHIDdpHNjuM1+X4lSjGCQ7iXH79
         CMuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170360; x=1796775160;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dn+8X4MUNSGVIP4XX/nDhMIjgeILxPHtfyQry+puaFs=;
        b=H6aXZkTb790K3FcvgdB/t4aSNCjrOHfc9kfqBBQ4QeOjUGXOg0xFoIS8m5LUD/ZuSW
         lZYhJSxbPqgWqwCvYNua8l/F33p+IPfaXTHpKTnR61tK8THYrLMdMekB+LY8BNOKkwiP
         WfcNLZqH/cjj9Bg1sjn12LrakAPX8XPDbgL5nMN/tAxo+20Snw8NDaZd2BD6UicsmwPh
         nQs9b8+yPxGQRGtWa4oqzVjQxNJKY9YFPz0Dw6zhGMVgmM8AhqfA/7E7naOsodojkfuc
         DSWkaGTu6EDWVuLX2txS85iqaFVlhscycnnIiPoDxeGV7nkWy2AVPx3xjirX830DPTRG
         Br9w==
X-Forwarded-Encrypted: i=1; AL+hErFJUHvlb3lbFss0XYAAPBQOd8fK8+YaEZbR2/AqIEOhSkpzMJesZC0n3jPxijJ/tS2QnP1JOxv00OHYTrifFo8i@lists.infradead.org
X-Gm-Message-State: APuU4Z8ChUSqsDZU+7WV3vuxHMngo/prZ0L/ceRi2l/3G5SFnZGQuzW3
	2/gXLBLHN3k3y99snRoU8+19H4S4XSiiZeixl6cE58YyEXrR+EOop2qujDr5l9PuI4+utu+7dNW
	tWHJifJhzo1dG4bDpjdnFfC9//A==
X-Received: from iocow25-n1.prod.google.com ([2002:a05:6602:c5d9:10b0:9e9:eb8f:d448])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:244e:b0:53b:87e5:8c95 with SMTP id 5614622812f47-57a0ba52c9fmr37135189b6e.37.1796170359821;
 Tue, 01 Dec 2026 16:12:39 -0800 (PST)
Date: Wed,  2 Dec 2026 00:10:52 +0000
In-Reply-To: <n4ii5ih6szqxjklqxbqzun3bjd4saku3aqqvhq4wf4kq3dipoo@3r2j3exwocw5>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261123232647.3733149-1-coltonlewis@google.com>
 <20261123232647.3733149-2-coltonlewis@google.com> <867bi2z87n.wl-maz@kernel.org>
 <20261124202215.3731849-1-coltonlewis@google.com> <87a4my7yhg.wl-maz@kernel.org>
 <20261124221616.4155034-1-coltonlewis@google.com> <n4ii5ih6szqxjklqxbqzun3bjd4saku3aqqvhq4wf4kq3dipoo@3r2j3exwocw5>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001239.2291312-1-coltonlewis@google.com>
Subject: Re: [PATCH v2 1/2] KVM: arm64: nv: Discard undersized TTL hints in compute_tlb_inval_range()
From: Colton Lewis <coltonlewis@google.com>
To: Wei-Lin Chang <weilin.chang@arm.com>, Marc Zyngier <maz@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Oliver Upton <oupton@kernel.org>, 
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Dan Carpenter <dan@pereq.eu>, 
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_161241_794578_BCA31BA0 
X-CRM114-Status: GOOD (  11.25  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 09:56:18 +0000,
Wei-Lin Chang <weilin.chang@arm.com> wrote:
> For the other option, how can we recognize when a tracking entry can be
> safely removed?
> i.e. No more shadow mapping in the tracked nipa range.
>
> We don't even know for certain what shadow mappings exist in the first
> place.

Every tracked range [nested_start, nested_start + map_size - 1] is
aligned to a single host stage-2 granule size (PAGE_SIZE, PMD_SIZE, or
PUD_SIZE), so it corresponds to one PTE slot in mmu->pgt at the level
matching map_size.

Under write_lock(&kvm->mmu_lock) after kvm_pgtable_stage2_unmap(), a
single kvm_pgtable_get_leaf(mmu->pgt, nested_start, &pte, &level, 0)
shows whether anything remains under that slot:

- !kvm_pte_valid(pte) && kvm_granule_size(level) >= map_size: the PTE
  at (or above) that level is invalid, so neither a block mapping nor a
  child table exists anywhere in the tracked range. Safe to remove.
- kvm_granule_size(level) < map_size: a child table is still linked
  there (for example page mappings under dirty logging or partial
  -EAGAIN mappings), so sibling entries may remain live. Keep the
  tracking entry.
- kvm_pte_valid(pte): a live mapping still covers nested_start. Keep it.

Because stage2_unmap_walker() unlinks an empty child table in
KVM_PGTABLE_WALK_TABLE_POST, that child table also reaches the first
case once all of its leaf mappings are unmapped.

I will send v3 with this check shortly.

