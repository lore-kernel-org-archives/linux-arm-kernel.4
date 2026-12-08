Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B8B0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 02:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y9N+wU8z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w42Q9Oj2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PVjCV5oykzsIMcgSWFAsGQFYmzyPz2B20ED1sYdHTJ8=; b=y9N+wU8zfDyfMr
	Rt/4RnfhYyWp34TfS78MJgiVWz3YI3NX3bOBtql9a3QJ3Kbf2h+sN64CmKn9LeeEaIhecJXf+00E+
	wL0Tnzv4JxFwMC19gR6jHNm/Pw6KM9in2CUmIKuge5G3ASUI2amM3jDpO97cnF4kqVU0LgI/7fOfM
	OmOCzgBt4gX1u895n4FE4dEQqHgCaNkC45ZwyFneyc+rW/FrCQl8IAQPwWlZk+Ys1T7PW/NOtcJfz
	jdvTqWgdX8B2Ufpf4CtoSbNSc4gkZ47y4XvGXTN9J0X3dSSuLxrM8X8w2jJWAkBm/PxYY7QY2EQmt
	cqTWbhpz5yOGq3Q4AAQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIH-0000000820B-37bP;
	Tue, 08 Dec 2026 02:51:09 +0000
Received: from mail-pj2-x07.google.com ([2607:f8b0:4864:39::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalI9-000000081qA-2UxN
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 02:51:03 +0000
Received: by mail-pj2-x07.google.com with SMTP id 98e67ed59e1d1-3b40283c001so1136410a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 18:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698256; x=1797303056; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PVjCV5oykzsIMcgSWFAsGQFYmzyPz2B20ED1sYdHTJ8=;
        b=w42Q9Oj2rtrsJ9RexKgRqSY0YEKFPgn+X9KMeIDQUNn8HmiP9yr/ZZgISU+Gzl4lIE
         x8aMKemY/P9IXO7YlCNggapaPF7i0HHo14esr8TPMTdVjozI8qALHNEJoEm17es3wVKF
         7g+ACVqgM5OLZlUdSdBORI9yjFykOss0lyON7mwOAnPmHttxM1lLCbg8wvL00DekGkx/
         KkmCWRp7fPXJwzoJrmA1VqorYZ3YX+Y85IXAVndjmTfJKsOf5UruZwGbhYAoBMgW/oHd
         6UM73xPVY5+cHBhgujATSJApitdl+u/D/a2sS5CPDTnvawVaIKTso9MeL5pBe68tww65
         5PGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698256; x=1797303056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PVjCV5oykzsIMcgSWFAsGQFYmzyPz2B20ED1sYdHTJ8=;
        b=pcvDnzKLmPDUY5QYV4nReI+0zI9bWePDzs2aZM3NCTt9lnKTSD7Y+8vVvIcsomqs6Z
         7XqOPyi3z5pKzhE6WbOQLlcSGJ3lLSJnYqbNSKAcNJBMlPe0pMHC8R7QPOS18tDBX1bq
         R/zJRv8UXJzZHqtK4/4hK2LWWTi2ICsf10ooErYxk42Fowe7IwaEsbF+6RTknJ/0Ng9M
         HYYD4RE1u0cAPYrXxYJv/PNB4lS07MJ+Cag1qEKq0lm+Or6AXeAYrnRuKAUV0diHfJBn
         gQpmFsjRfv7eCOBJgWeR0DINSeYDBQ9J1mj3xaHK9zN1pIhs+mne8eSJlogiE9fPa6Ue
         hSQQ==
X-Forwarded-Encrypted: i=1; AL+hErFXseeWhJj908kCsgpbnR+4heOXbHOXRShRAOzXyo0F3GTGdB3N0n82tt13kapxubnMtUtRjz5viENdm6eIia8u@lists.infradead.org
X-Gm-Message-State: AB4q+uH8reIPDZrFI388aiBxZlsWntqJZfc3+FDV8y0ITW75OVYXvp7q
	O16+ryNNRYVaoDv41fxmDu2As/JAWZjuiebxr37utJAMryxXvlGPP9Dv
X-Gm-Gg: AZFdTZdBlk34Jrufm+2wyV8RA93S1PqCUzPG4SLDwKnLeM3u9U3szryTUXClSwjnwYa
	j1Cz2/TRK6zoLSTCTaC0yoWHgBKp7LXEwmGcz/d0oF6OOWNhq1KFS0SvrXe0Vx4rT9vW1ORlhN6
	z2M/mFSCJzJF9Sv0fDnWuzzvDaTByJKaudFyRit1rPBXDHERt4CsCeWlMiKtPC6qO1BXdEoAstb
	6CC25Staykbx/cOxJZNjeybHzK4+FlkBrAWcsTycexqOASfkiJEmoUxNkh4FxBCwnQmYwTGa84q
	EJjm8uTLNeZntQZlJ1mXOm8FsDt0EMGvKf3iJYgJAz3pTq0WdrNdnhuvFVRmCaDRp9QEopNVO4g
	dzoVVssCrKBziXz/9+GgKicrOTIOqkdeZbyVs4sm02kGChpTKmaZbfm3KFJGQjwLA9JSYLHIrBU
	F/NjEmPYsas2ydyIbhh4rutOTFr704d/RJyHkN3qSIlvFAOKpOSLMAUqAfHUKcV03Ab6RpfdqnG
	5DpUXI7n8mIm3aqXQl4tNNsx40cz7oaC2oFXFQJCGZa772BMTkSxTHG/qKr+7qrTzcHuNXY2zMX
	SxR9SX+lMIF90D9xt6I34XsrhV2CVmoJCUNvmY0Xxt2P+dJ4bV+ZuYTDQZNM7O59
X-Received: by 2002:a17:90b:384e:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b5e054f0c4mr11985361a91.7.1796698255541;
        Mon, 07 Dec 2026 18:50:55 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:53 -0800 (PST)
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
Subject: [PATCH v11 5/8] memblock: introduce MEMBLOCK_NODUMP flag
Date: Tue,  8 Dec 2026 10:49:29 +0800
Message-ID: <20261208024932.2843062-6-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_185057_655642_22326A9D 
X-CRM114-Status: GOOD (  13.69  )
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

Add MEMBLOCK_NODUMP to mark regions that should be excluded from
kdump vmcores.

The flag is meant for reserved memory that carries no data useful for
crash analysis. Reusable reserved regions such as CMA may hold useful
data, so these regions must not be marked MEMBLOCK_NODUMP. Subsequent
patches wire this up for /reserved-memory entries.

Suggested-by: Rob Herring <robh@kernel.org>
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/memblock.h |  9 +++++++++
 mm/memblock.c            | 16 ++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/include/linux/memblock.h b/include/linux/memblock.h
index 40e6e0aa2f8d..67dbcfda6f49 100644
--- a/include/linux/memblock.h
+++ b/include/linux/memblock.h
@@ -52,6 +52,8 @@ extern unsigned long long max_possible_pfn;
  * know is good to use. It is the only memory that allocations may happen from
  * in this phase.
  * @MEMBLOCK_RSRV_HUGETLB: memory is reserved for hugetlb pages
+ * @MEMBLOCK_NODUMP: exclude from kdump vmcore. It carries no data useful
+ * for crash analysis (e.g. firmware carveouts).
  */
 enum memblock_flags {
 	MEMBLOCK_NONE		= 0x0,	/* No special request */
@@ -63,6 +65,7 @@ enum memblock_flags {
 	MEMBLOCK_RSRV_KERN	= 0x20,	/* memory reserved for kernel use */
 	MEMBLOCK_KHO_NOPRSRV	= 0x40,	/* memory with no KHO preservations */
 	MEMBLOCK_RSRV_HUGETLB	= 0x80, /* memory reserved for hugetlb pages */
+	MEMBLOCK_NODUMP		= 0x100,/* exclude from kdump vmcore */
 };
 
 /**
@@ -160,6 +163,7 @@ int memblock_reserved_mark_noinit(phys_addr_t base, phys_addr_t size);
 int memblock_reserved_mark_kern(phys_addr_t base, phys_addr_t size);
 int memblock_mark_kho_noprsrv(phys_addr_t base, phys_addr_t size);
 int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size);
+int memblock_mark_nodump(phys_addr_t base, phys_addr_t size);
 
 void memblock_free(void *ptr, size_t size);
 
@@ -305,6 +309,11 @@ static inline bool memblock_is_kho_noprsrv(struct memblock_region *m)
 	return m->flags & MEMBLOCK_KHO_NOPRSRV;
 }
 
+static inline bool memblock_is_nodump(struct memblock_region *m)
+{
+	return m->flags & MEMBLOCK_NODUMP;
+}
+
 int memblock_search_pfn_nid(unsigned long pfn, unsigned long *start_pfn,
 			    unsigned long  *end_pfn);
 void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
diff --git a/mm/memblock.c b/mm/memblock.c
index 0f466fcfc719..e3ee7f60ec97 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -1221,6 +1221,21 @@ __init int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size)
 				    MEMBLOCK_KHO_NOPRSRV);
 }
 
+/**
+ * memblock_mark_nodump - Mark a memory region with flag MEMBLOCK_NODUMP.
+ * @base: the base phys addr of the region
+ * @size: the size of the region
+ *
+ * Mark the region as not to be included in crash dumps.
+ *
+ * Return: 0 on success, -errno on failure.
+ */
+int __init_memblock memblock_mark_nodump(phys_addr_t base, phys_addr_t size)
+{
+	return memblock_setclr_flag(&memblock.memory, base, size, 1,
+				    MEMBLOCK_NODUMP);
+}
+
 static bool should_skip_region(struct memblock_type *type,
 			       struct memblock_region *m,
 			       int nid, int flags)
@@ -2864,6 +2879,7 @@ static const char * const flagname[] = {
 	[ilog2(MEMBLOCK_RSRV_KERN)] = "RSV_KERN",
 	[ilog2(MEMBLOCK_KHO_NOPRSRV)] = "KHO_NOPRSRV",
 	[ilog2(MEMBLOCK_RSRV_HUGETLB)] = "RSV_HUGETLB",
+	[ilog2(MEMBLOCK_NODUMP)] = "NODUMP",
 };
 
 static int memblock_debug_show(struct seq_file *m, void *private)
-- 
2.43.0


