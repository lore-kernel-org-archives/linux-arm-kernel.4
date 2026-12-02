Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70908606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1YRl9ONQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+Fd5YMU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Sv/1u0rLXnuGCp/mNtZ9uCXcYa3xj6fYgaFI1LF9jlY=; b=1YRl9ONQFgdT2Ol7nX+HpZQTfR
	xsN1f//Rk6/qJUUyOMphNaus3V0VjP6rkDUI9BKCL5f7n17Q8HmGnNMj5L3XPr1T0EMvstjAFCrXE
	2+DdU1k/L07A0jHjMc6oE3o4xCwDqoums94yUCMvu3YyOEtB/v3BkRdZcK4whdsc4KMUklY6jBCOk
	QyWrkOnt9o9barw+/tvlk/nY4w8m74GVc+HTQL1kODE5x3xAWAkAeOFj9JRpdUgDg3ia9upMNkPKA
	ranZZsPpnc4aMWW5sjJv7WdeK1Xyf0SR3gLv1WAm0vgKrpZGQ86Lz3doqx4fG6kUjL5xXyGDs2Y9z
	SiXG9ylg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgOY-0000000AmHh-479H;
	Wed, 02 Dec 2026 09:12:58 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgOV-0000000AmGy-44Gi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:12:58 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so6050139a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 01:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202775; x=1796807575; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sv/1u0rLXnuGCp/mNtZ9uCXcYa3xj6fYgaFI1LF9jlY=;
        b=i+Fd5YMUpfdkUhJhxaGrMq0TCSAtQuZaY8TyQ/00UjHAn3XKE0Rnmu9YjnI0Zu4Ruq
         49qyGGqpQwskggvXG3NVl872vqV3ghx5CHCtr3CWIqjmAcgW5RlN3GDtb+XIdKybTMTN
         VEN3xZb80VxfZr5rTsSCxWCvpShieWnuAaEwsS5/Um3gKrS5gAkNRntWbU3omYdV6M8i
         KMZHozwg7kaH8537DMcTcpq/y2u78b3NcsUYe83iDM3atgt1qViqFIJi2AcruhQTrd4q
         oMCUnOskx1WJKwsvT7bSpEwiAMhndXRiPlJ5B3UXVn1QmTWkk5rJoGSfnLmLU8xKQpSY
         r97w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202775; x=1796807575;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sv/1u0rLXnuGCp/mNtZ9uCXcYa3xj6fYgaFI1LF9jlY=;
        b=2Yo18U2TBb7PbQyWNZLKo262ZM9Hu/403GMNnsQAiY+UIIDFp9C2BQsIlvlO5YMZEc
         hajHPvY/6cl20rOMWXykzTWqgN/+nzuKa9BWD5FiGTKFOfkSkQFY9FoADy/zt8MBR9Br
         u1pkHX96oDF1wCdF8Zzt5D3xHDjMJ8U6PQERUTEF7d4hVYx6Xj10MtYReg4f3pq5Js+I
         +eM7lF8yhyvvyu6H0RmIUiFNrImwcCbg5yVDuruljg73v5ZKZ10+B3XKT8CQiy/OJJYA
         EHJWrFd+Bet+QaJdiq4Xh5Bea8hDMTPw1Y8uIh42/ZSLen93WqDU7gFQz91P4ZL89+Xi
         DqDQ==
X-Forwarded-Encrypted: i=1; AL+hErHgDvsXKk5Nr+evRDIS5wmoVsdTBD2cPWxIs2/lNjM+4NmkpyG/RxH6wtKT9y3bRrcgFUv/pr7LKklxs/pwZSN7@lists.infradead.org
X-Gm-Message-State: APuU4Z9xbBMC4otuh1RFpkAv4QG980zvQyRm3cpE9GoZ+AitKyqOAo+Z
	TPnUY2K0x8QSH1B0QDUqwfomVxpQcQjqZnzCk1wfGDgNR5ISijNjjBUN
X-Gm-Gg: AZFdTZe7W6hD5Gg+RiDongVcv0+V2rpahe41wXoJ5q4oCXTlDGPRBMypFQND7gjM/z5
	0WiDozPXEErjSgsmPBA1HoXBJyersWgm2EAt8hOxLET0aEfCONmfXszBkEbo1gtfow/MoZlgt8M
	1VUF5d3oib2pC0iOg8S+oCIrRGM5t7jJXUOULee+WegoEGvE9IFARvBL71MEEbwN+tFmzcwf2j+
	dgqhJ5DKZhtLJN7+8MxdsKJpybI5svjHfIK0QAR+IpVZQC1bwKm56Hsa4qMa4EDBXzEpl/GPWvA
	dxae+j3mys7IOjsYEamPTvB//tT8jjUx+p6/ulbXx5ogHSm2nO/EcTmm3VrOOUcnT9qrRLoDzII
	w7ELINjIxbLRjQQ+4EYzhVFCO18TVCnFXTSslE7bqiJMIGmJIBY47wlD1qxR4gZhoMsihXF2qtX
	Mtm+bMaFwOQ0rVZq7b5ztNAAKCwbHqdhAeQx9L39QVbt1yZn7nMVNvI0r81BZ6ndgrwORJg6a+c
	lFYknl9auRAo1qVG61focpq+UAlJHfWVOJFdpAcY5ksPm/Dc+YrM3f3MtIw1WcA7csY4QEc0n/N
	3oEjbFwI4WbEy7Zx0mPCvyOW9YPUd9KioVYvrdaugGq5vlUzY8nwSCggeQRvVp/Qgmo1L/dMQBc
	WJe4+
X-Received: by 2002:a17:90b:1641:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3b4fcba964fmr23185935a91.20.1796202774703;
        Wed, 02 Dec 2026 01:12:54 -0800 (PST)
Received: from mi-OptiPlex-7060.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65347467a91.16.2026.12.02.01.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:12:54 -0800 (PST)
From: Wen Jiang <jiangwenxiaomi@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mm@kvack.org
Cc: Barry Song <baohua@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Leo Yan <leo.yan@arm.com>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wen Jiang <jiangwen6@xiaomi.com>
Subject: [RFC PATCH 0/4] mm/vmalloc: Reduce memory usage and speed up huge vmalloc
Date: Wed,  2 Dec 2026 17:12:08 +0800
Message-Id: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_011256_056115_89EFC04F 
X-CRM114-Status: GOOD (  16.46  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wen Jiang <jiangwen6@xiaomi.com>

Huge vmalloc (VM_ALLOW_HUGE_VMAP, used by kvmalloc() and vmalloc_huge())
has two problems:

1. The size is rounded up to the mapping size. On arm64 a 2.1MB
   kvmalloc() backs 4MB, and an 8.1MB one backs 10MB. Besides the wasted
   memory, every extra page has to be zeroed on allocation (with
   init_on_alloc or __GFP_ZERO) and freed again by vfree(), so
   allocation and vfree() are also slower.

2. If a huge page allocation fails halfway, e.g. the first 2MB block
   succeeds but the second does not, everything obtained so far is
   freed and the whole area is allocated again with base pages. The
   time spent on the first block is wasted, and smaller block sizes
   such as arm64 CONT_PTE are never tried.

This series allocates and maps an area level by level, e.g.
PMD -> CONT_PTE -> PAGE on arm64, keeping what was already obtained,
and stops rounding the size up, so an area can mix block sizes:

  2.1MB area on arm64 (not to scale):

  baseline, 2MB blocks available: 4MB used, 2 TLB entries
  +--------------------------+--------------------------+
  |         2MB PMD          |  2MB PMD, 1.9MB unused   |
  +--------------------------+--------------------------+

  baseline, 2MB blocks not available: 537 TLB entries
  +-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+
  | | | | | | | | | | | | | | | | | | | | | | | | | | |
  +-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+
                    537 x 4KB PTE

  this series: 2.1MB used, 11 TLB entries
  +--------------------------+------+-+-+-+-+-+-+-+-+-+
  |         2MB PMD          | 64KB | | | | | | | | | |
  +--------------------------+------+-+-+-+-+-+-+-+-+-+
                              CONT_PTE  9 x 4KB PTE

Patch 1 extracts the mapping into vmalloc_area_map_range(), so that
an area can be mapped in several runs.

Patch 2 adds an internal VM_HAS_HUGE_VMAP flag. A mixed area has a
page_order of 0, so vrealloc() and is_vm_area_hugepages() use the flag
to tell whether the area has any block mappings.

Patch 3 falls back level by level. Each level takes as many whole
blocks as fit the remainder, and since the level only goes down, every
run stays aligned for its shift. It builds on the vmalloc batched
mapping series [1].

Patch 4 stops rounding the size up, except for VM_REQUIRE_HUGE_VMAP.

Results
=======

On RK3588 (Cortex-A76), pinned to one core with the performance
governor. vmalloc_huge() and vfree() are timed separately; each number
is the median of 2000 calls.

* Memory: a 2.1MB area uses 2.1MB instead of 4MB.
* vmalloc_huge() + vfree() is up to 1.9x faster, in proportion to the
  pages no longer allocated.
* With simulated fragmentation, where the second 2MB block cannot be
  obtained, vmalloc_huge() + vfree() is 1.4x-1.7x faster and the area
  keeps its PMD and CONT_PTE mappings.

1. Rounding up the size

Memory backing the area, with the mapping in 4K pages:

  size    baseline            this series
  2.1MB   4MB   (PMD 1024)    2.1MB  (PMD 512 + CONT 16 + PTE 9)
  3MB     4MB   (PMD 1024)    3MB    (PMD 512 + CONT 256)
  8.1MB   10MB  (PMD 2560)    8.1MB  (PMD 2048 + CONT 16 + PTE 9)

Time per call in us with init_on_alloc=1, lower is better. total is
vmalloc_huge() plus vfree(), from the same run:

                  baseline              this series
  size      alloc  vfree  total    alloc  vfree  total   speedup
  2.1MB       143     43    186       76     23     99     1.88x
  3MB         145     43    188      110     34    144     1.31x
  8.1MB       376    107    483      304     88    392     1.23x
  4MB         146     43    189      146     43    189     1.00x
  8MB         295     86    381      297     86    383     0.99x

4MB and 8MB are mapped the same way on both kernels and take the same
time, so splitting an area into several runs adds no measurable cost.

Time of vmalloc_huge() alone in us. zeroing is init_on_alloc=1 minus
init_on_alloc=0:

              init_on_alloc=1    init_on_alloc=0        zeroing
  size      baseline  series   baseline  series   baseline  series
  2.1MB        143      76        3.8      3.2       139       73
  3MB          145     110        3.8      3.8       141      106
  8.1MB        376     304        9.0      8.2       367      296
  4MB          146     146        3.8      3.8       142      142
  8MB          295     297        7.3      7.3       288      290

Without zeroing, vmalloc_huge() takes 3-9us on both kernels. Zeroing
costs about 0.14us per 4K page on both, so the alloc gain comes from
zeroing fewer pages. vfree() does not zero; it costs about 0.042us per
4K page on both kernels, so its gain also comes from freeing fewer
pages.

2. Only the first 2MB block succeeds

A test hook lets each vmalloc_huge() call get only one 2MB block: the
first order-9 allocation succeeds, and every later order-9 or larger
allocation fails without calling the page allocator. The baseline
gets the first 2MB block, frees it and allocates the whole area again
with base pages. This series keeps the block and continues with
CONT_PTE.

Mapping of the area, in 4K pages:

  size   baseline     this series
  4MB    PTE 1024     PMD 512 + CONT 512
  8MB    PTE 2048     PMD 512 + CONT 1536

Time per call in us with init_on_alloc=1, lower is better:

                  baseline              this series
  size      alloc  vfree  total    alloc  vfree  total   speedup
  4MB         279     52    331      150     48    198     1.67x
  8MB         468    102    570      309     97    406     1.40x

Without the hook, the same sizes take 189us and 381us in total (table
above). The baseline fallback costs another 142us and 189us: the first
block is allocated, zeroed and thrown away, and the whole area is
allocated again from base pages. This series stays close to the
no-failure time.

Testing on other machines and with real workloads would be very
welcome.

lib/test_vmalloc.ko passes, and a vrealloc() shrink test shows that
only areas without block mappings free their tail pages.

This series is based on mm-new.

[1] https://lore.kernel.org/all/20261107134953.748622-1-jiangwenxiaomi@gmail.com/

Wen Jiang (4):
  mm/vmalloc: extract vmalloc_area_map_range()
  mm/vmalloc: add VM_HAS_HUGE_VMAP
  mm/vmalloc: try smaller block sizes before base pages
  mm/vmalloc: page align huge vmalloc sizes

 include/linux/vmalloc.h            |   7 +-
 kernel/liveupdate/kexec_handover.c |   3 +-
 mm/vmalloc.c                       | 124 ++++++++++++++++++-----------
 3 files changed, 85 insertions(+), 49 deletions(-)

-- 
2.34.1


