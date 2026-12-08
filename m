Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E74C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 02:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SazzaeHF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgiEn2TT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=; b=SazzaeHFCPVAci
	1VKz+cNNo1MQ7+8nwGuBxBgoEV3sSBLahup2J4YH78Pkr9VG8wrq/hrvvM4eOWmijMK5TRkvEd45X
	gKzAN8Xnn1yX4r9uiKahQmYaDA/8sifa6RJ/KA6ZGRcB++w1DtlnEHcW3//k/rAcj3T4qYCTD5inq
	96mTXC+9hYS4Ho9+Cu4yCP0JHgZgGxTiKgnRJKwtjBmrwKoxFqIQu0uc42FNqmPwKVchBUqzBdHfq
	hGRFH/UcuCUxPvaKqJdQ+xBySQ/jCUSG/ShqPidODcxt4YPP9QtikR8p0U0yM5H7L4nBXvA5EHr2T
	IDiAa9RPH2K5Ik5q828Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalHx-000000081eC-3a6G;
	Tue, 08 Dec 2026 02:50:45 +0000
Received: from mail-pj2-x0a.google.com ([2607:f8b0:4864:39::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalHu-000000081a7-1pUu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 02:50:44 +0000
Received: by mail-pj2-x0a.google.com with SMTP id 98e67ed59e1d1-3b50fdbb269so664582a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 18:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698242; x=1797303042; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=tgiEn2TT5gopooWQ4M7ncDjDcdjoWmGb6Fcjdc4NoPh/ZwfLcfOYsTC1Vjdze8FnVq
         mhMZewfgWzKzPfvDSxiBNKV4z5oHfHosE9EOA6ejqRNejRv83zBoBwk04iegJ93kK3dC
         drXHIrGyYTIlPL73TBz+2IjnLNwDSAHr4GAcbjxuLv1RiZjRDwa8B6h07T0Z5VzsSYXJ
         qqTNHiALBlDweWMjqf0DkVMV8nodXZizNAHssecVLRLejhjizesrPWatiFMOjEalEYgi
         W8cHUNOMm1Vcr7SH/uhvpkCb4TLSqT3dPF8/5qHVfxpqYr3jY4U+JP+Dk0uMD05rNy4t
         Nugg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698242; x=1797303042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=ljoCxBAfT8IXPlAjM9XkwQtxWJA9x8eZFkB/HmoETRghVlTFuRMpNsuncjCdWKt30s
         z554N5z9M/PEmQB6dS19d2B9R5uCrveq41yOR5TjDMp/YT0BNtHP34Rs6Fj4lvc+v+Kz
         3HuytrFtcc7goNtAfhjBtLcj16mAkqjANHJ3FoRnohqu1yySZfRVN/vzJnHC4MODS1+K
         1p/6NzvaJRqJ2IpMYzKfpehL661ymFCclhHWwZ13MbOINfSfhjD77o5qasy4UmTdKb8E
         F4jE/v5fJlBE8JbfeQSgeIDTMrWgllrIvOoXvynFqUr2zThcIzwaDE9slvFQdJ5qsRdN
         ApYA==
X-Forwarded-Encrypted: i=1; AL+hErFoUXELRJSCo4T6jBEfZIOvaZocx2/I4HLK3mZjH4nTU4ZgX4RWT9EXEKBJ40NgsfaLNgK+HqKIjkr1MuHNedhE@lists.infradead.org
X-Gm-Message-State: AB4q+uHH/U7RoZrulgrqNaaQo/gW2cY4M+8PuPakzdpiDRb0EdsKTrON
	DdlQQwSAWmhuAga2TSN3E2amYGnFUUY75/RKtRShFrdqi8Xe0IRZiDtc
X-Gm-Gg: AZFdTZcNa5aq3PozWM+YI1Oje91Ji47vfD//HV2KdEVs2+1APTX3P29mt/RFPR9fCdl
	jE2VeqiMAtehhTexYoMXbogS1cI7MLyf/HK7TknZQkSqkIaaGmbVJ5wb99fou+Jx6Gu5faj8JSR
	RnqYJMxsrZzFiJPgZixurGyxKszgzJRgA1Bd1uMFB6+8XAW0NWqKBjtu/XkL1f1PNIEPcTyoH33
	xTujy7sPbDs7BYkDbed78gqhyr+1ujwisCY0qyTeKFSbCZMu/SvaG9JrJjklGqa3C8jENPINCc8
	B8um35GUr0QPLPbBW6ULwDl6LxSBWfmwYVNX1f2LF7WlbSdc+uqkjOOD44P554/KTrc+s0F09M4
	yrctKw88p8TT3/rT7fMX8Kil7SpSY/eZBpvMv5h1/3O2VpxM4TXd+weSOM3+/cbvX4h2+8BanU0
	4PyrU8+lFKgij+kjnzhdrrnJ4BtvsWcoOn533Qltzlh2grZrm/rv35icWhRsaoqGSjwNTeUAn3K
	Nc/9IAVCKvbiNzk+2/kwN/Ym2FLbI8s/qvQ/U3yXJB4s9GDcj2TUTUdiY/fbjz56FRAhH6byWEP
	NdwPcmuBm1JZ6AGUlOSXGXJh7hThclxCakCPLD599A==
X-Received: by 2002:a17:90b:4c86:b0:3b3:c998:6d6e with SMTP id 98e67ed59e1d1-3b5e066eeb5mr11000903a91.37.1796698241732;
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 4/8] crash_core: replace for_each_mem_range() with for_each_mem_region()
Date: Tue,  8 Dec 2026 10:49:28 +0800
Message-ID: <20261208024932.2843062-5-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_185042_495174_B33ED5C7 
X-CRM114-Status: GOOD (  12.35  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

for_each_mem_range() skips MEMBLOCK_NOMAP regions implicitly. Switch the
weak defaults to for_each_mem_region(), which exposes struct
memblock_region and per-region flags, and filter NOMAP regions explicitly
via the new crash_should_skip_region() helper. This prepares for a
subsequent patch to extend the skip filter.

No functional change.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 kernel/crash_core.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index 43c0bb0ddc8f..394a0bbcd01e 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -283,25 +283,34 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 }
 
 #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
+/* Exclude NOMAP regions from the vmcore. */
+static bool crash_should_skip_region(struct memblock_region *reg)
+{
+	return memblock_is_nomap(reg);
+}
+
 unsigned int __weak arch_get_system_nr_ranges(void)
 {
 	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end)
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
 		nr_ranges++;
+	}
 	return nr_ranges;
 }
 
 int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
 {
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
+		cmem->ranges[cmem->nr_ranges].start = reg->base;
+		cmem->ranges[cmem->nr_ranges].end = reg->base + reg->size - 1;
 		cmem->nr_ranges++;
 	}
 	return 0;
-- 
2.43.0


