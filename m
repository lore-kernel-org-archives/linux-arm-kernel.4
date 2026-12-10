Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F7D606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AIONx3zT;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V909Be//
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V/uEXyDSMep35hmsXrga6glcV2kUgElLGG39lXRBtRM=; b=AIONx3zTEBsHj8inTZF7OqNSm8
	1rJg4UGfl9U1kVyHGPsQi3VtnHVqLaYD1vHif2dyv92EqtL1WcOaVfesvaIziynwbZ2CM93mKVsDh
	2YlWYvyJRdXWBxoMK9N5fEuEHHvyAhPAoOwCXmoutp2/u0nbb7ZJyvFgcZu3551SypOKy+ul2WltN
	4qxkIIl7C5v5fONspbviK1LjiwSk4fAPmXRL9wKvNzkuqnZP0f2K6S6mGziATJXvIspY3+g4txYIy
	ssnMuZK+VHW//af4M3bGJTTeYnDXFx9vBiDbhcuoeBBtAgMRI0SnarPSY43/5vDxMZUtyhm7DvXZU
	oCr9UkEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmn-0000000DmB2-14fk;
	Thu, 10 Dec 2026 03:25:37 +0000
Received: from mail-pg1-x546.google.com ([2607:f8b0:4864:20::546])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmJ-0000000DlYe-2g67
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:25:13 +0000
Received: by mail-pg1-x546.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso234898a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873106; x=1797477906; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/uEXyDSMep35hmsXrga6glcV2kUgElLGG39lXRBtRM=;
        b=V909Be//GQWl5c20PhQC5qYrz9oiB7e+qlbzC4oFBEvg3UOrJjDGJX3s9qDSMMJwM9
         KYmXQO4eVouvXuRshz+3SDfeKLNMfXW9fibMtRXIi5ruBbkI7D1fvNspZlLG5UU8rHJA
         s8i10L6eMkNqJ6XajhWZ4ZGaL7yU8pPBRo2GWYcegUG2IeO8oywDQI/tyQThGtzj6Gt0
         sQJJLfPpN7EvPM0A4wgRB+3Je8VoCyyOqfkBPXVMYgX5ztsNS6GLlHkcuefpv9QISlQJ
         hkcSe3z/OJzuj2L4RwxPjmRhV9VIUdWjFou8YXi6dvP4nIWz7qcZJE0z5LMFEXSizgUA
         byCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873106; x=1797477906;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V/uEXyDSMep35hmsXrga6glcV2kUgElLGG39lXRBtRM=;
        b=JwgWyFUfFgwMX+/vgduVhnkRd0XSz3WygEO6MuhTEw+Rffvl8cmtbRsm2WB1IFlmku
         dOPEe3AwddqUX4moZEuPN4A4CtD2tDXrES2NgkHkZw1CmFNO/o7TwKKa5+HZltwxgV1X
         RLZQtofRH+Bs3WwtUAzXE+qsSV3jo2yDmzN+XLWf6MQ4LlVCsfvJambfT/WTJrjtfJAe
         fTtn2jxnGeVqqERjTx8GvapHjfZ6cdNozvrjmUILST2FJk9liKipaHr3tpHaLsjz9Tkr
         L/1wKLHDgXlLXLfI4nJwwlqEWo5XlU+xx52kzvJGJNr/7Mp0TuFb9tnpi2lhsJEIb+qb
         UWOw==
X-Forwarded-Encrypted: i=1; AL+hErFP57nEfgLKYboN7PTXZQnvqpDO0yC/EF73nTW2O15CyAW0GEOsAr0ChEnBFORpsFE7TRr+TtBOw9KXjAnDPlx2@lists.infradead.org
X-Gm-Message-State: APuU4Z98c64Ev3eYuVRleudmSEKquEvevHx1dlGPhd3EP9OCEv30jN+f
	5rSHNIxTx+ERUJuJy32PX7sejM6kofhsj8/tkQ+NWmgnUnHefidA8msQfOU9ZiBUaR3rLwSYG5n
	LI7qHy8am8dFOhJWBkSjIwQ==
X-Received: from pgfv13-n1.prod.google.com ([2002:a05:6a02:874d:10b0:ce1:4743:5edc])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:4910:b0:41c:26d7:d693 with SMTP id adf61e73a8af0-41c5a610b8emr5064756637.21.1796873105746;
 Wed, 09 Dec 2026 19:25:05 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:26 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-19-jthoughton@google.com>
Subject: [RFC PATCH v5 18/18] selftests/mm: Add HVO pmd-split fault injection tests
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
X-CRM114-CacheID: sfid-20261209_192507_727590_518CCD13 
X-CRM114-Status: GOOD (  12.52  )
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 8d373b5bea29..0c4c965e0e46 100755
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
+#   4. pte-inject: like 3, with fail_hugetlb_vmemmap_pte enabled; this hits
 #      both the optimize rollback and the restore (partial HVO) paths.
 #
 # After each phase the pool is drained back to its original size, memmap
@@ -313,7 +316,7 @@ cleanup() {
 	local t
 
 	stop_workers
-	for t in fail_hugetlb_vmemmap_pte; do
+	for t in fail_hugetlb_vmemmap_pte fail_hugetlb_vmemmap_pmd; do
 		[ -d "$(fa_dir $t)" ] && fa_disable $t > /dev/null
 	done
 	reonline_blocks
@@ -394,6 +397,7 @@ accounting_phase() {
 
 echo "$marker" > /dev/kmsg
 
+stress_phase pmd-inject fail_hugetlb_vmemmap_pmd
 accounting_phase
 stress_phase stress ""
 stress_phase pte-inject fail_hugetlb_vmemmap_pte
-- 
2.56.1.987.g2ec0ab4260-goog


