Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F1E606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rI01Easl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0TZVmTG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mktINnEfME9eUaJdjpUPxDaooK2q9rIzqxcJ5LAlCrY=; b=rI01EasldOtUl6
	mZDD3ldAeKv0JGrouGbKWpJE0/jjAA4mteMCmkMjO5bI6WWugLh4hwUnZBC+g7zcHTvPv01DVLRGr
	JsGBth/7vjtFZ9RlBoT1xyJG756SjQ+GY8SSESCMUr5ZeKljeXWViqFF/h2miWNIKrkYZ9YDSEHMk
	2oFaQKvDo9KC1NCWlNnXV1uNUakkjAt5ixu8GwrgHWsmQxJVDn/kkf/JAC/S9YqZzqfuJmhdUAu5H
	CEDlWK7gWz33xCF/+CcLBnT5J1LHSg2iIkviGqI4oRY3ib7fS9IlXAOwuVSwlsFIkNNr3qhisZrEe
	zCFYyTv7pt62geKgfDmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4A-00000006E8o-3Xlb;
	Tue, 01 Dec 2026 01:53:58 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3M-00000006DTF-0M2r
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:09 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so96762025e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089986; x=1796694786; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mktINnEfME9eUaJdjpUPxDaooK2q9rIzqxcJ5LAlCrY=;
        b=s0TZVmTGXZ3DPaiJNRbpyWbDmh3l40pbnTJLmHJOJTC+dBC6B7IIflnbc91bzzsJHa
         wieswlcRNGXBcNlqay/lAiufBQyM3ssDbJPF6M8MdlXARf729ZjytdcXb4hoFt+Qa+wO
         R7uXSgWmg0trY0G2S1ZSQq0CUqyOrHWgKFjwrRHjcaOBcQ6IV/L83f8/fq9OzHSlHf2I
         fwUsmoGNoqJv2bMZkDVgt7HewElkH03G4ovlXvulaPySEVWrCLPfQTvMrfOXUMvTnLyJ
         cqEyKWim98zL2Z1W1ea3jkALG6kN2F2oGilmPpJsfLO+/J5YVXLXa6HHn7ftrhTTlNUX
         WgdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089986; x=1796694786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mktINnEfME9eUaJdjpUPxDaooK2q9rIzqxcJ5LAlCrY=;
        b=KgS1b9pqexywOgnGdltQUqDKFoOPqwQnByBfM7IElZPPKCnO6dgtol0s5nK/aYyVQs
         KiKLMXt+E8HCcb0GfSH0PygCANF5PyJRtfvjBBGq3MwWB6FPH5Q2sQdo3YRMzWMcbkX6
         vockR2DBYTgLJoc8RMZCokqru4URdE3/lJoRqtxH2nC80hY854bRyJ06FIBRRSUnE7k2
         jxlxGqEfqkX1V1ZVHOTlYyS0ww0fagUqMm4og2AdH2AiilUGbgkKYDZJ/0rSrWWMN0z0
         hEpYIC9yfNNM/i6DYvZ0Ojr0/hphr8lN4F7oIp80kY0B18ygPiZCfVjASeciX/DYIcxZ
         gqEw==
X-Gm-Message-State: APuU4Z+FRLk6aKFbNrWAOPtKE/Urwy+M2aBezUYV0K7n5FSEuGPgSWXq
	SVkYcHXVwi9DXDoOh8NNoqi8wIE9pMV8NJi/soAyUC6XzfFK9ZEEIJGEHgtMR08lFSHcZphY
X-Gm-Gg: AZFdTZeiYvarz0bKzldKut+vhulMu37Ww1BUCMtB5LocSl3ofYn/JykFU3cKkskxOCF
	UZwa4i6THdes3TZ1h2WmwEZg+hY+4F0F+HU98z98U0pO10gjkRfv5NLhBRZ1sdRJrDT+9Pz/ImR
	3sTosv2bhGIpd6OVN/R7L+bBE1i52gNiMtMOzYpLQsPxB8WKCKfhPxqJliG+YzjXjCyhPz0khYR
	JxyZlR48KKG6TCRNQ+kRjeHf2ylCFFfM4JhnNXkoEjfAyh1Zv1eISuOvKdRvNFHN8VWN223iCL7
	4mNsetTcjSFE8uF9+VEJk0Pp7W7gXIze76J0Qzj2Xvf/QDPsPNfaL2arXQQbqOw0BK4OT2MF8+b
	DYi0oWQhcYXeYNxhXK9/e5k8u1wMVD+gzLZmmS0brpfJ8+08tL0X0ozvYfmy6Tt2Rd9eHOWSV1e
	zeA/bx+4TdGOwcAbFuW6GhjgmLlWKz7Iwt4G1kVQ6ciCtLM+yl3h7x5Wmy+dqD8ZIXEc3MEEx2r
	345q+F4WMW+wV6dmC1WnDFT+esxkUM9hNWZOUQ9ELijLFY88tZpc7S8CkHBqtSzJLJ+uVaCzCGH
	gMxuN00BLcKUAQNWnKYjljIWFZ1b95pEV2mDUAanD4dL+Zj8APyMDLP52bk=
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr718848065e9.17.1796089985849;
        Mon, 30 Nov 2026 17:53:05 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:05 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Subject: [RFC PATCH v2 12/43] KVM: Check struct kvm_run against PAGE_SIZE_MIN
Date: Tue,  1 Dec 2026 01:51:44 +0000
Message-ID: <20261201015240.1017259-13-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175308_167076_89E561FE 
X-CRM114-Status: GOOD (  12.38  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

With boot-time page size selection PAGE_SIZE is not a compile-time
constant, so the BUILD_BUG_ON() in kvm_vm_ioctl_create_vcpu() that
checks sizeof(struct kvm_run) against PAGE_SIZE cannot be evaluated.

Check against PAGE_SIZE_MIN instead. If kvm_run fits in the smallest
possible page it fits in whichever page size is chosen at boot.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Reviewed-by: Sean Christopherson <seanjc@google.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 76729ec02c8773a6f44897c7629f594ab451312c)
---
 virt/kvm/kvm_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 83e727bf6452..794f41a2d052 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -4294,7 +4294,7 @@ static int kvm_vm_ioctl_create_vcpu(struct kvm *kvm, unsigned long id)
 
 	vcpu->vcpu_idx = -1;
 
-	BUILD_BUG_ON(sizeof(struct kvm_run) > PAGE_SIZE);
+	BUILD_BUG_ON(sizeof(struct kvm_run) > PAGE_SIZE_MIN);
 	page = alloc_page(GFP_KERNEL_ACCOUNT | __GFP_ZERO);
 	if (!page) {
 		r = -ENOMEM;

