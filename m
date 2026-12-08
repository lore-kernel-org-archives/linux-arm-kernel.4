Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5589A606A6B6
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 02:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4jrrif0r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxukkON9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9RO6ulZccdCD4qI7hpPsuYaXnXTrKMewdjnu0JHqK4g=; b=4jrrif0rVv8GwH
	4JxkVfhaMk1ICcTEL7GCAmSNtrnuyFx/KuEFaaVlX+QHCdrkk0rT65oIwnC4HRhwNhgDYSQUsE1YS
	SweIwHDiTCr8Tv5V33e50sHGoBvLw6n2a6rYiKT1g77prPANhTf5efF+Bf9lntJIP1qwenAEc7Mi2
	syDb/pj68nU5gXUv35voNp3oRjoae2sWWGokF7Y7OE8+oCRRXmylvYki2bkV78hZwPdry7CGTk1ER
	JbWD4mxODiWD/HJBkk0t4nMKZr4joxuBZrnjdkx9xGin0RLmtqd9Rg2ASlL34Fhluo2FFkDBgUlx6
	NgElbpd11wSEwgmdcJpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalHO-0000000815K-3DJI;
	Tue, 08 Dec 2026 02:50:10 +0000
Received: from mail-pj2-x00.google.com ([2607:f8b0:4864:39::])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalHI-0000000810Y-0t1m
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 02:50:08 +0000
Received: by mail-pj2-x00.google.com with SMTP id 98e67ed59e1d1-3b41c8d9767so1843359a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 18:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698203; x=1797303003; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9RO6ulZccdCD4qI7hpPsuYaXnXTrKMewdjnu0JHqK4g=;
        b=gxukkON9xYKF+MG4kdPg7KtqnKC6O4zXTfld/tNCTTvE+hopV9S0q4g+h/TmalpUhE
         Y7TNxnzjcRPRhukOYzf0shZqZCK24R0Oi4K3tvMQZpUIXqUkrr77f038r5i24hd8PxaB
         Tc/Qk4AK3DEwHje/gfR/M6LZuVfVXuNoodcAiueby1Z6K+1iypwWtpXGuMZMjOEgiGfu
         7WVuNb/8pv7N10vBX7OybHOnjaaAe2F+PBqeD59fmmEkvvgxmEBHD6gGtHhUKFE4ia7k
         7G07iSb1gf8I2bxMRieonLvcJTWFV59XKe38Z4T6iMwce8ux/5jrcLwicxU6ualhnRCM
         Oytw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698203; x=1797303003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9RO6ulZccdCD4qI7hpPsuYaXnXTrKMewdjnu0JHqK4g=;
        b=lmG5rEAuvuj/a2kKBz/ISWCJqPlyVvTbcxD4DS/wAMe9fFEcqp1192tKzYPm5JCChL
         8UWK0/b/sgp50Qq/m6Hjs8q57T4UBraxFjbDNmaG3SZyNdGFzCl0sis+6nlP519a/obF
         rsrF+Ky6rKCwzqA4nnOZgAxPk8TN+hEMCULtvyAgjJrRBOnP12dRD/QBpBPlEHCEornZ
         qx5v1nkcp+mi7nie6mQo5eOuciE2b/CspTp4dZqlk+g4LbZ+OHi9gxDEhAb9LCLYCdga
         Z+dOvYEVCas0zPFcTkvpaNb2h1mH8LDF0fbMBGbZEY+utFaZfyJjQVjtEknOQTJhchOM
         PEEA==
X-Forwarded-Encrypted: i=1; AL+hErHRAd+Ovzh2jQCFzh9JU+4jwnQXTjCg3sQD7W6mVowL5DlVIMW3cQprE3ICOZq+YjlJZ7Yipi1bHMfhdvPPY90A@lists.infradead.org
X-Gm-Message-State: AB4q+uE71BIXQJMMuo3X5YOg3RrKgzDJYfDfuSMZ7lGF9d2bek/pkyMB
	G6dNm7SAjfPfmDzS6fGlk2s2OlJDdEuGOA38BHL620KGsBa4aWDRujb7
X-Gm-Gg: AZFdTZdrWgDp2v4+hy/PD6cR+eKAXWPKkUwaNydee4lfUsQpDVs0sXAEFsQ2vd2MG3U
	mvv1GhC8m3wjxVSpNUQObdi3PBQLohpDPch0kyCD4jWEWSrgPrS7MHLZnfkwWCgfKeND9tzyIo/
	TsUEktaFHqUgN98wfkcvDXQGeCyYyYmvePCyXM66BowpsB826jiH2JQM8ovPbEm1NZlQqU+hqWn
	9K0LoTBUQ34VUCwTqTgO2gZwnwOW+ZX4WlzfiYtFvU11TG7TipFry2J9EoJq/Acbm78IxTubMem
	xNLKm9oLteLl/O2wb91QCAN++lVnz9UEkhT9fFaD4Srg/ZmyKugwZQph0856PDRF6rZWC2SdOHh
	T+bc5KadQY8JIQV68nRQOTSk4lsssgH/84NVjSSvea/vZi/fBIdhgN79iJSehqpFFddeK0md5KG
	Q+uI89Z6PDskCzJZZvRSuQtargDC6fvrnc7Aww7sSUfE66m2mK1atG9Oj1MilrUHHKngfXv6Ess
	eAK3QosKZXbaN7aV8E87snYyyloYH6DQ/hprNl7LfARhgr87L6TeEx9CeWO4eusMzqzObBbmnj2
	D9Qy8Vo7ZkXccTXigEaSm9FiVcZ4+YtS7drnahFLug==
X-Received: by 2002:a17:90b:56c6:b0:3ad:6090:a190 with SMTP id 98e67ed59e1d1-3b5e0694527mr11928192a91.41.1796698203227;
        Mon, 07 Dec 2026 18:50:03 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:02 -0800 (PST)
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
Subject: [PATCH v11 1/8] riscv: build crash_mem ranges from memblock instead of resource tree
Date: Tue,  8 Dec 2026 10:49:25 +0800
Message-ID: <20261208024932.2843062-2-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_185004_259590_5C5C7DE2 
X-CRM114-Status: GOOD (  12.04  )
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

Replace walk_system_ram_res() with for_each_mem_range(). A later patch
introduces MEMBLOCK_NODUMP in memblock, the reserved-memory regions
marked with MEMBLOCK_NODUMP can be excluded from the vmcore by walking
memblock.

for_each_mem_range() iterates memblock.memory, which is freed after
init unless ARCH_KEEP_MEMBLOCK is selected. riscv needs ARCH_KEEP_MEMBLOCK
to filter reserved memory from the vmcore, so extend its condition
(ACPI || KEXEC) with CRASH_DUMP. arm64 and loongarch already select
ARCH_KEEP_MEMBLOCK unconditionally.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/riscv/Kconfig                     |  2 +-
 arch/riscv/kernel/machine_kexec_file.c | 31 ++++++++++----------------
 2 files changed, 13 insertions(+), 20 deletions(-)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff331..bd4e18b48083 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -60,7 +60,7 @@ config RISCV
 	select ARCH_HAS_UBSAN
 	select ARCH_HAS_VDSO_ARCH_DATA
 	select ARCH_HAVE_NMI_SAFE_CMPXCHG
-	select ARCH_KEEP_MEMBLOCK if ACPI || KEXEC
+	select ARCH_KEEP_MEMBLOCK if ACPI || KEXEC || CRASH_DUMP
 	select ARCH_MHP_MEMMAP_ON_MEMORY_ENABLE	if 64BIT && MMU
 	select ARCH_OPTIONAL_KERNEL_RWX if ARCH_HAS_STRICT_KERNEL_RWX
 	select ARCH_OPTIONAL_KERNEL_RWX_DEFAULT
diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/machine_kexec_file.c
index 26cd2a8bd0cd..dad7f02365d3 100644
--- a/arch/riscv/kernel/machine_kexec_file.c
+++ b/arch/riscv/kernel/machine_kexec_file.c
@@ -37,39 +37,32 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
 }
 
 #ifdef CONFIG_CRASH_DUMP
-static int get_nr_ram_ranges_callback(struct resource *res, void *arg)
-{
-	unsigned int *nr_ranges = arg;
-
-	(*nr_ranges)++;
-	return 0;
-}
-
 unsigned int arch_get_system_nr_ranges(void)
 {
 	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* For exclusion of crashkernel region */
+	phys_addr_t start, end;
+	u64 i;
 
-	walk_system_ram_res(0, -1, &nr_ranges, get_nr_ram_ranges_callback);
+	for_each_mem_range(i, &start, &end)
+		nr_ranges++;
 
 	return nr_ranges;
 }
 
-static int prepare_elf64_ram_headers_callback(struct resource *res, void *arg)
+int arch_crash_populate_cmem(struct crash_mem *cmem)
 {
-	struct crash_mem *cmem = arg;
+	phys_addr_t start, end;
+	u64 i;
 
-	cmem->ranges[cmem->nr_ranges].start = res->start;
-	cmem->ranges[cmem->nr_ranges].end = res->end;
-	cmem->nr_ranges++;
+	for_each_mem_range(i, &start, &end) {
+		cmem->ranges[cmem->nr_ranges].start = start;
+		cmem->ranges[cmem->nr_ranges].end = end - 1;
+		cmem->nr_ranges++;
+	}
 
 	return 0;
 }
 
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	return walk_system_ram_res(0, -1, cmem, prepare_elf64_ram_headers_callback);
-}
-
 static char *setup_kdump_cmdline(struct kimage *image, char *cmdline,
 				 unsigned long cmdline_len)
 {
-- 
2.43.0


