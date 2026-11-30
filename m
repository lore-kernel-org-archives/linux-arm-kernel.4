Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5408C606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kyWvpSEJ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jpr7fQou
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7nDXvz1tpkUjzBWnUUCHZqF1C5EegPlmO2VmH6m8r8U=; b=kyWvpSEJdaax0UWZgm43vqp5Nj
	CQic+mCxtSQSsYpXq/AHu8BS/I5ZSIwY/5H8v9jX6xQyiBaHf5ClpVM+5y4Ke82Eh0JVzuoxoWBpM
	dWmJQMKUFjm4yyIm6BQ+mUTd6PPFNutGgkUp5GDPuNZFqoaqQ0RU4JkPLCHK9/Dr+MoUjZCa7MUa/
	8SlTgi30WAj8UdDXXTGwKxOOU/M059oPRnCsBJfHXN/0uotsBIXWTf0fcZC27ub6slEj4tGALqNkx
	qWh9ZzhJL/rbNpH8YdgZugWsbCj1Bh8+7tQ9zghj2r4CpjIcQaXXkdLalJ0G96+6zIgPinkv/+mK9
	a31vRshg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3rl-00000005B0s-0da3;
	Mon, 30 Nov 2026 16:04:33 +0000
Received: from mail-ej1-x647.google.com ([2a00:1450:4864:20::647])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lH-000000057o1-0yUP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:58:04 +0000
Received: by mail-ej1-x647.google.com with SMTP id a640c23a62f3a-c49b95262a5so719351466b.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054262; x=1796659062; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7nDXvz1tpkUjzBWnUUCHZqF1C5EegPlmO2VmH6m8r8U=;
        b=jpr7fQouutot/x7jIoaQ40Tc4RQLySbzC9E//C2A+rLOJ3vX+bBmGy4uyconLEvGlF
         suBllyC+oIlUVyB61gpGNbdn9TlujNdP9Fva3Ghu6DtKxWEhbhukEhBykWLmuRWqwlWC
         QHmGmG6XS4bGdO13/mMYgdYvjcZS2PvkCWVe39Gqe9827NdtBwQKTNkSo/jF8aWyZwcT
         EE6rPHBqj4Q4AzZw30D/kBIgmZ6yczMkGPauUneoaGJ5zXLlpnlD8Qt54Wnz+owqpJTY
         o/Qiaa8rEXYbgbOQ6G6MhUpl2sUP3qcto+NsX7KD5pl8f4HH1jRUSLEmP6URfyZlz81x
         HdMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054262; x=1796659062;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7nDXvz1tpkUjzBWnUUCHZqF1C5EegPlmO2VmH6m8r8U=;
        b=Q3gZF7rGoub2i7UV6qxFYH1o1k6gPHHHg0FBI2QvgPnpz0V3ssjzBim+nDQ29N3bWR
         vA6648dyw9pZqfpt9D6sDR+/R1rhMP5y80Sj1bBfRI4HzMx94Wzbaf02xJ8xmpUtI3lq
         7lsxO3rjnfqBDzWSRkeRCfgQB581qgXFk+IAQtoUvnh8fD3etH5Zdh0NubzIx9ZUYqES
         U/p7nbZdbnIt2PHAEe/+qo04LXuUXd0kloPNjJ1eUMNV6vHgeyzPUlPHyuxOI5N2DQCQ
         NMPBDDRkU79qr/Uju/XXxM6B05exPwfmKRlrGQ753Nu6kDhh1GD7+mlthVhrchC3yC4B
         S2dQ==
X-Forwarded-Encrypted: i=1; AL+hErF0r13GTmKMXDM+Rvh68vsI+DgHE2uijBahClJpTAUyRev80VYfClPER04IujY1U4Gr9ksF7S+I/WXnOq90j9F8@lists.infradead.org
X-Gm-Message-State: APuU4Z9WMuhCcW14xNu+EASDzMDNkZDMtJFl5DJOoGKsx5hJEuAsAjgm
	az5r4IveFBPUizNvlEf222oXxq3ICjT205hGi9Y++5A2tYcwDsHFcmVW6bZQ2EOzYxyZ8BkEJm+
	BUwPd7uPV28ScYsoFpZ07Wg==
X-Received: from ejrq26.prod.google.com ([2002:a17:906:6b1a:b0:c50:48bb:e066])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:9692:b0:c48:ddac:7eb1 with SMTP id a640c23a62f3a-c513aad95cbmr2752765366b.45.1796054261977;
 Mon, 30 Nov 2026 07:57:41 -0800 (PST)
Date: Mon, 30 Nov 2026 15:56:58 +0000
In-Reply-To: <20261130155710.2371874-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155710.2371874-15-vdonnefort@google.com>
Subject: [PATCH v5 14/25] KVM: arm64: Handle huge mappings in __pkvm_vcpu_in_poison_fault()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075751_356811_EEF9630D 
X-CRM114-Status: GOOD (  11.85  )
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
allow __pkvm_vcpu_in_poison_fault() to work with PMD_SIZE mappings.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index da5aa3bbca72..f68384dc822a 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -994,7 +994,7 @@ int __pkvm_vcpu_in_poison_fault(struct pkvm_hyp_vcpu *hyp_vcpu)
 	if (ret)
 		goto unlock;
 
-	if (level != KVM_PGTABLE_LAST_LEVEL) {
+	if (level < KVM_PGTABLE_LAST_LEVEL - 1) {
 		ret = -EINVAL;
 		goto unlock;
 	}
-- 
2.56.1.839.g22a8290db9-goog


