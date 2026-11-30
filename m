Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F90B606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yj+L6vbk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Dr+i/VHv;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hjoSCJ0K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f1ahLnB4p+K+8m2OqQeTPbZAhaMDXD0/fW6IjF37JoI=; b=yj+L6vbkHqSLLLldsEPhDR4Tp+
	ZcfGr09Mf1iIQ/IZKkSHFrG3iIaOZPV5DeA5G/ujKQjel2lbv+mkH2//5pacUQAqTErh8+jyz5Yoe
	UfJkcgmWy37wI8MzRjvHIqH0Ec6IT9Dq4pg9leYEoYtxF1EXShBrJLb1w8lTavctoswMxwiRXf4Op
	ea7Zs1ugt6Bgioutt3ftGVlP/ogMf8pzLp9eL1C7aCFkUxL/wwpf3z4chbzfmo0MPrkIGmk9PnQrC
	35HXR6HHgVAKtvIciYKNmBGVL6Z7nGuktIvaZsy8hfylG/5hiN0X0E1+slUnUBtvtNBmEhgddzFjn
	lYGw1ROA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3rf-00000005ApT-2tNv;
	Mon, 30 Nov 2026 16:04:27 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lJ-0000000580w-17NI
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 30 Nov 2026 15:57:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=f1ahLnB4p+K+8m2OqQeTPbZAhaMDXD0/fW6IjF37JoI=; b=Dr+i/VHvG7+mWV37k9WrXsmyCY
	w5JXOYEpdW1EgQG7YG6WAwmeyz5JsZxoMjyNAO5D2TH/1DqS3LI3o/m81U6UtojCbkc/jKUlwMx5T
	s4Gz+7JsnX//PR327kok1NZrV3Vdv3DQrGvWDMATffyDljQrUH+YUItDt2El5fSzDg43WmljB5oim
	iF5R3nBgTYURu6YZ+AOZ6VIFVxe3po0qiIzsQ4HpJqymL87gEzCSYYZSjUr8goVfYu8aj9LbeU05y
	nxiPrEEekT1ECDqvyShZf0GJicLOn1wLyFcaZuglS3JchfefY+MTHD7iyMVUlPxbQTnsI+Wf84jz/
	utEZLxAA==;
Received: from mail-wr1-x448.google.com ([2a00:1450:4864:20::448])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lC-0000000A6Bn-477P
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:57:50 +0000
Received: by mail-wr1-x448.google.com with SMTP id ffacd0b85a97d-48e0461e040so8966959f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054265; x=1796659065; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f1ahLnB4p+K+8m2OqQeTPbZAhaMDXD0/fW6IjF37JoI=;
        b=hjoSCJ0KxTwCGWSglOb0UtZFQKk/KzDwEmp/Ljau9oxTlWQ0b0EeLQFbwdUVhX42mp
         0GWzrNDj7i6hXdzN7sxAYW2Ok6OXd0oHle/2qA90GTvCFX5cYzNogPePmlixdcv45PSx
         IuttIimOHdjqY/DlgGtRnXsKR/XXwYsqlXi3Z9GgM/56X/GHmz4qak1vOyX/GJBJ4xw8
         xkIjmotdySM6HGFXvfbIziqOF6ogDJe9FqLq/+9oHCQL3TjuunKlQE9GOmXnAXSL3NDb
         EmJBMIzzERs2PfOqFGqU8gNcioC1EnCsIMvYBz+PqUi2/+bFbAbC5CyJioZIR01/hYQP
         Hf3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054265; x=1796659065;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1ahLnB4p+K+8m2OqQeTPbZAhaMDXD0/fW6IjF37JoI=;
        b=rF4UJr62XEa5JhMOlG+1kJX+dVI7qd5c1jyih92uIEfXg0eQcekePIwX/6GhujdSmr
         BRJPZGvV3SKFYx+6BDiRjKtU4kBA3lqL8KMbi0s6mOlvyUnSm77XWVXs9pcsb6WyGrc9
         amfNjNkgd/vGUnzU7aF/C9j9XwmTw8t2H83Ice4dOAAWWoihHFbQ9T9TlLphZFG0U9za
         GVgARAOg3bXxP46Syn3zs5t/qkEcqWCbPaBYOrLyEcKVMpn3ZWfYpUSQaojfAU7skVhs
         fFGHuWsZUPsjkU6E02ShoS26ehaCUUb6lCen/DV0fXJrUpgQuQyIT6778MzqWpsj7VLC
         13tg==
X-Forwarded-Encrypted: i=1; AL+hErHFuGtps9cIuJO/1qZ20LpDiw5zix3tmVkC9dwAJ1AqQyH+9RDuOV2OjpwVzFlwpkKIvxEMfJeYfe3d8coXIzPN@lists.infradead.org
X-Gm-Message-State: APuU4Z/p5k2F2uc+x156Tn35RzwNBTVc++KQx9Jg8TAfGubSmuASVHRP
	FTqMEmTGVE4RrtqjUvgdWRBJCgLt9ysDKeg0bmXg3ucoBA9ZgG5I3uX1IZiNVNR2yIwojtMBQP+
	SbMTzKylmu4Xh9ViOLc5IzA==
X-Received: from wrbgl6-n1.prod.google.com ([2002:a05:6000:2986:10b0:4c1:bba9:58d1])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:402b:b0:4a4:f86e:d97 with SMTP id ffacd0b85a97d-4abaa976a91mr63459067f8f.1.1796054264371;
 Mon, 30 Nov 2026 07:57:44 -0800 (PST)
Date: Mon, 30 Nov 2026 15:57:00 +0000
In-Reply-To: <20261130155710.2371874-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155710.2371874-17-vdonnefort@google.com>
Subject: [PATCH v5 16/25] KVM: arm64: Warn on pKVM guest stage-2 block collapse
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_155747_110365_944D5D6C 
X-CRM114-Status: GOOD (  11.42  )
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

When pKVM is enabled, the host relies on a pkvm_mapping tree that
mirrors the actual hypervisor-owned stage-2. The hypervisor is not
allowed to silently split blocks or collapse page-tables. This should be
treated as a bug.

Therefore, WARN on guest stage-2 page-table collapse which would
otherwise be fatal anyway.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index a22d3cef7df0..90651bc5efe5 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -226,6 +226,12 @@ static void guest_s2_put_page(void *addr)
 	hyp_put_page(&current_vm->pool, addr);
 }
 
+static void guest_s2_free_unlinked_table(void *addr, s8 level)
+{
+	/* We should never collapse guest stage-2 tables into blocks */
+	WARN_ON(1);
+}
+
 static void __apply_guest_page(void *va, size_t size,
 			       void (*func)(void *addr, size_t size))
 {
@@ -294,6 +300,7 @@ int kvm_guest_prepare_stage2(struct pkvm_hyp_vm *vm, void *pgd)
 		.put_page		= guest_s2_put_page,
 		.dcache_clean_inval_poc	= clean_dcache_guest_page,
 		.icache_inval_pou	= invalidate_icache_guest_page,
+		.free_unlinked_table	= guest_s2_free_unlinked_table,
 	};
 
 	guest_lock_component(vm);
-- 
2.56.1.839.g22a8290db9-goog


