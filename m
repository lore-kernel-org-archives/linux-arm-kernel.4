Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79A4606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C4/So/zn;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O4m6O7aR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZrCJGZFxbXU9jvLFVeACOYLkv/eU1ESZCXNIzm92cUw=; b=C4/So/znjjtC5SFFe+G3PzO40X
	JL1StugZRKWHvc53LrL/Y4Jc/lLUUzzuHH0bGCTnf/KGWHDrUX3Cif4FpGzo0evme0O/6EUlCdvzU
	xOiYJKcY9x5tQYk5AJtlEPn6YqzOTvbipXOADU1VEuWnLy5mM/11ymuVCBf60jKyOP6Yx5i4CRPaF
	Cerbf4v2qBQYrdO0ufB6lXyD34vp0fHUZzkoh7wCxakCaDNBdHBBLL0bh/GhR1GHmmLYgdGXpIzZb
	WhQG41A10L88luecoEfLhTd5uebvIpqnkz3juvXVV4Yq0N4PI4/1fWyI3QyP6aSy5CAMB7l3494vb
	JJYuQiaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPTK-00000008UfC-2wlK;
	Tue, 01 Dec 2026 15:08:46 +0000
Received: from mail-pf1-x448.google.com ([2607:f8b0:4864:20::448])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPT3-00000008UDK-2UoO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:08:32 +0000
Received: by mail-pf1-x448.google.com with SMTP id d2e1a72fcca58-8b69b8c6dd5so11643746b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137703; x=1796742503; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZrCJGZFxbXU9jvLFVeACOYLkv/eU1ESZCXNIzm92cUw=;
        b=O4m6O7aRdZY1lipx51myUYhuGWhdRhrooKObBv4HBdDSwqkDLqz+ElShc/jMprspQv
         v8gmSxmazQDwCdL1uikDhsv/Iu1I4LevbXh2vuFF6Ln6yHOXwoNUy4eN1uER/U/XQKBG
         z4yDM+OvOudj06aQ2jIxVaXJ4zH6HpsL54CxOBTQOsqT8CjQ/5I8RhkPXUl9Ew/PPMAn
         yJuDGSlaRj59rkAtJXGdxmPyGHUiAbrJQfKzhHIzpWAW9K1+S5pTEwXzo9qa3U8LKMFg
         xTzmZ5OC/t3vYrKNAXyAh5VXz3gwEGw/FKWV8PIgS7fULzQ/+wqaMTlGaGa1RSGca8ln
         tO3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137703; x=1796742503;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrCJGZFxbXU9jvLFVeACOYLkv/eU1ESZCXNIzm92cUw=;
        b=sHouwzTvPIuwhwAA+dc5lYmy9zwY24/NMGtRpOAZKrdnqCtubyFZ7Ufe1d7aOLAvnI
         2tBgXZGgFyaxTFi6nk5IbmvEvE2E2Gp2p22qRE/dQJqOcG2mtbWMPgwAXQ17Aj0qqtmS
         GU5JXoOs2/E3dd+b1oa8I8cVtUjma/MqA1i4Ri7a9JJ5GY22nXmsEnEz/XvHogA/uFeD
         QRmB8PNzUDOP/5DKKVBhN9WWwdOY+02l6GILpXLjYH5AyNDefQ44odlartOMqBx3xKgU
         G7vjdh97xeUzX8PXeOj3twzPpbkfb3HT5iwuax8EbQDkpG5TNfqGNX7YqbZ19J+PhLKl
         uRSw==
X-Forwarded-Encrypted: i=1; AL+hErHanRlETel3u0RbmeOnI3wg4trtOtxRCUxPXTuuTe12tMEdyD23il+TeNile7NRJLX6U1x1IIjJY/tDyG5+uCEu@lists.infradead.org
X-Gm-Message-State: APuU4Z8vVefRQsnLAk/46ZqPANB83cmuotKiYvF6eLP3V9ILgwm5IfPa
	fKmE4Y3GXVll+G1Rh0Kl3AYEgDwfz7D9KBzQrVYum/oTJPkX2AIUVh4QjwliGOXICk78mx7Qn7Z
	IE6b2ao2rf45TaazzQdp0Zg==
X-Received: from pfbmy11-n2.prod.google.com ([2002:a05:6a00:6d4b:20b0:8be:87fe:7950])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:1a8b:b0:8a0:3072:ee9 with SMTP id d2e1a72fcca58-8c87b4f01e1mr39422296b3a.13.1796137702764;
 Tue, 01 Dec 2026 07:08:22 -0800 (PST)
Date: Tue,  1 Dec 2026 15:08:00 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-19-jthoughton@google.com>
Subject: [RFC PATCH v4 18/18] selftests/mm: Add HVO pmd-split fault injection tests
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_070829_690434_8063344B 
X-CRM114-Status: GOOD (  13.15  )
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

Run the stress test with PMD splitting failure injection enabled (if
supported). Keep in mind that vmemmap PMDs are only ever split, never
collapsed back to PMDs, so run this step first, before the main stress
test.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh b/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
index 61b7fecb1141..0bb8c264c25a 100755
--- a/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
+++ b/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
@@ -4,13 +4,16 @@
 # Stress test for HugeTLB vmemmap optimization (HVO).
 #
 # Phases:
-#   1. accounting: allocate N hugepages, check that nr_memmap_pages +
+#   1. pmd-inject: churn the pool with fail_hugetlb_vmemmap_pmd enabled.
+#      Runs first because vmemmap PMDs are only split once, so later phases
+#      would leave few PMD splits to fail.
+#   2. accounting: allocate N hugepages, check that nr_memmap_pages +
 #      nr_memmap_boot_pages drops by exactly N * (vmemmap pages per folio - 1),
 #      then free them and check it returns to the baseline.
-#   2. stress: churn the pool (optimize/restore) while concurrently reading
+#   3. stress: churn the pool (optimize/restore) while concurrently reading
 #      struct pages (/proc/kpageflags, /proc/kpagecount), compacting memory,
 #      and optionally reading page_owner and offlining/onlining memory.
-#   3. pte-inject: like 2, with fail_hugetlb_vmemmap_pte enabled; this hits
+#   4. pte-inject: like 2, with fail_hugetlb_vmemmap_pte enabled; this hits
 #      both the optimize rollback and the restore (partial HVO) paths.
 #
 # After each phase the pool is drained back to its original size, memmap
@@ -296,7 +299,7 @@ cleanup() {
 	local t
 
 	stop_workers
-	for t in fail_hugetlb_vmemmap_pte; do
+	for t in fail_hugetlb_vmemmap_pte fail_hugetlb_vmemmap_pmd; do
 		[ -d "$(fa_dir $t)" ] && fa_disable $t > /dev/null
 	done
 	reonline_blocks
@@ -374,6 +377,7 @@ accounting_phase() {
 
 echo "$marker" > /dev/kmsg
 
+stress_phase pmd-inject fail_hugetlb_vmemmap_pmd
 accounting_phase
 stress_phase stress ""
 stress_phase pte-inject fail_hugetlb_vmemmap_pte
-- 
2.56.1.839.g22a8290db9-goog


