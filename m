Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09ADC606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kbjWcN6K;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V+QcChbM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RTGSGk55LgWxrw594h+7/qTz0QJBdizxj8PuDdryV2U=; b=kbjWcN6KhMzsM9YefWJKvRuXka
	16FMsd3qcMSfuZCxxV52uZCxCT+K6CI1wEwZAjLiFW7wcXPcI7dm/6mMbSfAnPU73BZn13Rl6jkQB
	7dZjsT3/cCTwd3r4xhA9py7cAcBrH54iWsXG8mZ8WTq4ccdsrej6xidXOjo9GtlxscwdEr73h3e8H
	Ihl+H9VawT6EMO0qSM73VrYlxCvOQHy9x3sTsqGZ7bULvUi/qkJDJCgE431LFFxGggX7IOFjM6fVw
	CfsPrqewF/s0D9ekPmJj2YXJZjpJ26T5suzmnG1k1YnEUFh034p/FPQjJ4MZ3NtxNyqA3CUhBsSVj
	8ZfRykEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Na-0000000ESaa-0vWx;
	Thu, 03 Dec 2026 11:53:38 +0000
Received: from mail-ed1-x546.google.com ([2a00:1450:4864:20::546])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5N4-0000000ERtE-1C1X
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:53:14 +0000
Received: by mail-ed1-x546.google.com with SMTP id 4fb4d7f45d1cf-6b586b0a795so11706112a12.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 03:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298780; x=1796903580; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTGSGk55LgWxrw594h+7/qTz0QJBdizxj8PuDdryV2U=;
        b=V+QcChbM7VKvzgiLuISyhQnm+hq9zRkPRmwl1+nvIx9zzB+7AC8MFPX490bMLnHXFc
         BuAhsi3qGTf66RmjIr7omX1xA9ZTDQnpvRWcXZkBH98KYeqKrjEN21xy3Jvf6SHNfsYH
         NXsKkJgG6BDXMfmVq558sD06OE9FQXwqb5m/MmiZXh5Igese/qA5HN/MNKzgkZH4UkUe
         uv0YdwzUyQDK2VzBVhVP9ca+fsIy3QTUP6NmncA/mNLaW0Uysi+rqs7vFR7U4ai9GyOq
         5l/4w+5+U6yFoxl1W6CGaopwhZjRQM/9GTNd+BgRAXyfiCm48T4RJhqYqkHko7HlEIYC
         jX/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298780; x=1796903580;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RTGSGk55LgWxrw594h+7/qTz0QJBdizxj8PuDdryV2U=;
        b=fHCSlK5QfuUaA39RlHmJTFpe1Ri6Y8hF4Y6MZU9RT7wmdZDEfblnuFyhYysefToRde
         5Ih2t4t7ootzMHHHANZX53ZvRWWjtRuG8dMIT3AsL69ClVsrrV7KEB+RETUtTZVVTrqX
         9S8fX3HD+pb6++9XpRsdJt4qqSDNn6bAMNgmUEM3yQfL39k+L/SsSFq8DJcWs5lcVKSQ
         VzllkaEhdH+EyBemgKqHMdxSWPrw5cgwlyDFiG1mbvDHSm8fUx6h7iB2Q9cm7qnyFig6
         PNLJ1//eHbM7NNILlTa6VgboIfLJa5aGChRbsiyKmlKUKSF62A0yAwtvODBiGZ8nfHxR
         SDPg==
X-Forwarded-Encrypted: i=1; AL+hErENEVtmWuVbz3doYBRNthmIfasHk0hJzJBz4Aw6vxnjzFvYOyOPD7VupNWXTDTBuVUGFQ7aNgVO2rTPVooJ03gu@lists.infradead.org
X-Gm-Message-State: APuU4Z9KAg9lYlzmQZcN64rGLlvzBzJZntZJ06MCI+N1NfPAcagZq3uC
	SwC/j96Fu8jPWBI7ERtpLXCuIeJ57eG/Xf0JDW7419cSNy+pqoiguZAgQ7uaHQdUQfac2Ge9czd
	XkpoS6TgdUEhuhQxL62Z/Sg==
X-Received: from edc2-n2.prod.google.com ([2002:a05:6402:4602:20b0:6bc:9f00:5e0c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1cc7:b0:6bc:9242:fa71 with SMTP id 4fb4d7f45d1cf-6bc9242ff56mr1299698a12.43.1796298779622;
 Thu, 03 Dec 2026 03:52:59 -0800 (PST)
Date: Thu,  3 Dec 2026 11:52:01 +0000
In-Reply-To: <20261203115209.1690207-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203115209.1690207-17-vdonnefort@google.com>
Subject: [PATCH v6 16/24] KVM: arm64: Warn on pKVM guest stage-2 block collapse
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_035306_370270_7A188694 
X-CRM114-Status: UNSURE (   9.90  )
X-CRM114-Notice: Please train this message.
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
2.56.1.911.g883d8bcb20-goog


