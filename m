Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD61606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B/mEH2dx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Scb7LjLl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WNqZrMXAz9MvTnfKYk7psFMZXTnqP+ZqbIEvAJh7BM4=; b=B/mEH2dxoWeNmM
	8NuTojnKtGTW1x5bxmvSZeR6BLraOUenQ3Nmc19/REKpTvlT4P+Q/Qf+enKyg8224db4TRvmVrLfO
	znU7so0CZodMAGKH6+nY/PFlMASDHochRPQqUA0kXWojYqOxoXDO5xL4JUPc0nE7X5Yrr7DKy0vL/
	naowMMSddqUDjvWFHmSgTKTj3mhH+nZRMfE0w8ppykV/w8c6vYaLoyKy/mPSsh4Y02XF69w0sZjZZ
	m8rEtKgKLDrLkV2aQaCAIDpL3oPFVv3fm5skjK1or9Xm/wr/QIQ4o5jzxlqe7b1vEtMM8rJgoCukh
	veKDK10sX9y+AcfJy5sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4L-00000006ETe-1nYi;
	Tue, 01 Dec 2026 01:54:09 +0000
Received: from mail-wm1-f53.google.com ([209.85.128.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3l-00000006DrC-1jrx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:37 +0000
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso102935725e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090011; x=1796694811; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNqZrMXAz9MvTnfKYk7psFMZXTnqP+ZqbIEvAJh7BM4=;
        b=Scb7LjLlRP47WkS1rbzGWJCm4nya6hT67SeneyV5mKkP9t5fa8wIx2jGJ0wWjcOkQK
         NLrIftYCeDH5tXaomXxjzIf653I3rQldIG1opS3G+3pxIPuWZdirp6ZnOYyxgiFMMQnt
         fkKLUgfpG0gRGMyNocxf1VjGFraNFK3KinWXgD7RALJm+AfuVlGTCrgwfGheJ5XuWUoE
         /fLcYpHcYJc7I64I7ATm5i+HXmLKZzNWV8JszzDGTY6RBAEVbUbXNTDaqxYs5Dgylbb2
         zTAMQhcACSdYnbB9uXsYcmzV+oVSaZ9cjPb8GhO7J5feph0F8CokWY+H3JXC0AcXPVzv
         08Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090011; x=1796694811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WNqZrMXAz9MvTnfKYk7psFMZXTnqP+ZqbIEvAJh7BM4=;
        b=vH0n6xiRJWElnm+w+UxpV+ipjNlyD1WUNECs8iTNIHSUeSJYwwYydYdKM6aa6b3uUC
         5PYS76kiP75x0oviR4F7AeJNq2GX2KLBzkFEBw2QzYs7rNhmAa7EZhhHUvMDGPYIHMD2
         MfXztanaioLfc/GkGA3YNvFCsR2kuudS3ku5RT/vjlAIvGLMk8LOuP7EMuuZQnd1YMrc
         vVgHRi0vmh1mGH5dQQk7nt1qvUJs8jJ1084wVxhNN9G0tyVzUMooyk7uW5+szMm6HtS4
         hmmUVIE16iMcU/aEcAj3q9tNMHpdP4oYCsyx0jjpjib+1ZKKezUXC0fVUcGJBtDF/+Cz
         fYyw==
X-Gm-Message-State: APuU4Z/0UhJwe+tRluZ239F06HIw0m9hRaF1n+l9sBv6sikwgR4h0hb0
	hr03FUZGTlETs4870rCHJ6HR8AMjJUiTB2A+qYfFtUibeHtRF3A2RVOaaZlKxHf2psKxKl5V
X-Gm-Gg: AZFdTZebQ7Rv9c/fj8aD2l4OZr3xzKOkpt1BsxMoY/t2UJhsCv8CB3TCYslBM+OEa8M
	paMbfGNjZG5iBiqXRDZC7GQonrYoM96+NwsYFB8HecEcqOlLAk+vl9QPQhjToPKwR9Xj24YauHs
	DFeXFY7L6OkqfUGf0WcXVbf7BWFtw7tAY4O27wPQX6frQtwo8VII3ONgIKjj7/N3nJU7Je2tOO2
	YmdEBveSP4R2WJiS5f2K9nzdUuqXT9lAkZarcSJrWdKeiraPf5PhloOyzl1rU6CalKoVvmyeeJl
	VFq2GVlUg+j+dMXyJy/O5qNBavwGJ3Yb0caRiWkAksO/U5kpLjL5o7HQa7IaUj/UsWsJVQU5hjW
	kLzbF1arE0cmyujekMhshLdzAxFYuz0TM9wGcr61xthq9/RZ2oK2VlveAiDO7Fn4FcWlXuD71rU
	35IB7x9fZ1dtAkha4Hh5pZAxtgzgIWiOEe5qgjJ9c91xK6rS3y/4gUwHoCqyfHYrVK820FCd1H8
	L5vR2BJKR/IsSxLnNGHYPkLLS8xeEd0qwGD2bvK0NjkT75F6B7z11IXvLB1g0Xp9zL7Py5Xfovs
	D7NXCk/QNHJpSfmviIi/9YiSu0MdSaGEXex8KsImHk7amwkxRQJoExquodTQ
X-Received: by 2002:a05:600c:3511:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bb88828304mr748018345e9.34.1796090010961;
        Mon, 30 Nov 2026 17:53:30 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:30 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Subject: [RFC PATCH v2 27/43] arm64: mm: Make page size dependent BUILD_BUG_ON() checks runtime
Date: Tue,  1 Dec 2026 01:51:59 +0000
Message-ID: <20261201015240.1017259-28-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175333_521850_2AFD791E 
X-CRM114-Status: GOOD (  16.42  )
X-Spam-Score: -1.8 (-)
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

Some BUILD_BUG_ON() checks test values that depend on the page size,
which are not compile-time constants with boot-time page size selection,
so they no longer compile.

Convert the check that the page table levels derived from
CONFIG_ARM64_VA_BITS match CONFIG_PGTABLE_LEVELS in arch_mm_preinit() to
VM_BUG_ON(). Convert the TASK_SIZE_32 check in arch_mm_preinit(), the
pgd_index() check in map_mem() and the PGD_SIZE alignment check in
pgtable_cache_init() to BUILD_BUG_ON_FIXED_PAGE_SIZE(), which stays a
build-time check for a fixed page size and becomes a VM_BUG_ON() for a
boot-time one.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 945351892e8d81903147f4adab6a29e7e5f24115)
---
 arch/arm64/mm/init.c | 6 +++---
 arch/arm64/mm/mmu.c  | 6 ++++--
 arch/arm64/mm/pgd.c  | 2 +-
 3 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/mm/init.c b/arch/arm64/mm/init.c
index 70393e4d2d82..f3229c921d9c 100644
--- a/arch/arm64/mm/init.c
+++ b/arch/arm64/mm/init.c
@@ -355,15 +355,15 @@ void __init arch_mm_preinit(void)
 	 * detected at build time already.
 	 */
 #ifdef CONFIG_COMPAT
-	BUILD_BUG_ON(TASK_SIZE_32 > DEFAULT_MAP_WINDOW_64);
+	BUILD_BUG_ON_FIXED_PAGE_SIZE(TASK_SIZE_32 > DEFAULT_MAP_WINDOW_64);
 #endif
 
 	/*
 	 * Selected page table levels should match when derived from
 	 * scratch using the virtual address range and page size.
 	 */
-	BUILD_BUG_ON(ARM64_HW_PGTABLE_LEVELS(CONFIG_ARM64_VA_BITS) !=
-		     CONFIG_PGTABLE_LEVELS);
+	VM_BUG_ON(ARM64_HW_PGTABLE_LEVELS(CONFIG_ARM64_VA_BITS) !=
+		  CONFIG_PGTABLE_LEVELS);
 
 	if (PAGE_SIZE >= 16384 && get_num_physpages() <= 128) {
 		extern int sysctl_overcommit_memory;
diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index 96fc6d843d34..9bc4c0b4b4d5 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -1198,8 +1198,10 @@ static void __init map_mem(void)
 	 * entire reduced VA space is covered by a single pgd_t which will have
 	 * been populated without the PXNTable attribute by the time we get here.)
 	 */
-	BUILD_BUG_ON(pgd_index(direct_map_end - 1) == pgd_index(direct_map_end) &&
-		     pgd_index(_PAGE_OFFSET(VA_BITS_MIN)) != PTRS_PER_PGD - 1);
+	BUILD_BUG_ON_FIXED_PAGE_SIZE(pgd_index(direct_map_end - 1) ==
+				     pgd_index(direct_map_end) &&
+				     pgd_index(_PAGE_OFFSET(VA_BITS_MIN)) !=
+				     PTRS_PER_PGD - 1);
 
 	arm64_kfence_map_pool();
 
diff --git a/arch/arm64/mm/pgd.c b/arch/arm64/mm/pgd.c
index bf5110b91e2f..5d40ce1eab3f 100644
--- a/arch/arm64/mm/pgd.c
+++ b/arch/arm64/mm/pgd.c
@@ -56,7 +56,7 @@ void __init pgtable_cache_init(void)
 	 * With 52-bit physical addresses, the architecture requires the
 	 * top-level table to be aligned to at least 64 bytes.
 	 */
-	BUILD_BUG_ON(!IS_ALIGNED(PGD_SIZE, 64));
+	BUILD_BUG_ON_FIXED_PAGE_SIZE(!IS_ALIGNED(PGD_SIZE, 64));
 #endif
 
 	/*

