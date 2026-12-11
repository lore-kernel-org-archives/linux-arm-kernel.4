Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC7F606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UorqHSUS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TV3tC2Xa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/8vdbKfkEiSP+bl+11bxxtrHDNg4nUewcU1r/oTY+lE=; b=UorqHSUSpD/44X5xsZirGdXmw5
	+aANNcCY2yIf3TfIVx9QTfDKh9td8uE8Yihevw0zVTUh+3gWBV0Duv+QG14DMZWfgQ1UtJUWNejWv
	O1d7rwPeqc/YVPaO9hOGjlp7TL+xmYsw3pNCxgHI+GlJ6e3MFEpsiNIpTVCcvX8fBaKbnRTxiYzcT
	MydO+3/C2/mdPsUTtOavsECl12vqfdCZubcvtJnpkw8peC2Xr3W96RZZMGMp1hGWJCgTtKe32MDlK
	/AeWtcgkmUnm2+PWphyLA7Ij2VBePw18B0hIm9/BV0Lhq4vaT+GSJqfEWOjUGbEigMzBc3wEFX6/u
	87y3PY0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuwC-0000000HWHt-3hmz;
	Fri, 11 Dec 2026 07:21:04 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuw9-0000000HWHX-2OCq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:21:02 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8e07f81c279so303206b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973660; x=1797578460; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/8vdbKfkEiSP+bl+11bxxtrHDNg4nUewcU1r/oTY+lE=;
        b=TV3tC2Xaqt+DVm5XVjcx71iYwGtuwsauEga8DxM5gRonJm1IVklBsMyXBBnRz+PrBN
         GDGOLGmE10iB1lBzYERwS+Gosfy3xN5/Pb7dzvER1jXUSBk0oxDQqLjBQhpUrp64Myb5
         NY7LfU26d8V/YvwQ9YpL5zuu560e9Bc7KfL5sIW9CtyBNoTRHJFVFbTpnkdUjwuNiRsB
         aErwHMRVMCtPMOVAZ5NOuglw99zg0uh/j1eFCC6O92RN7FgA1pWrSmKCYkeTXwx4lll3
         IEA0ZlU1wwlRhOgMTvDak2zLMFqrOFUmTl5/SF/Fk6g5EgUhwJJ5qzNyilSLt1JslVax
         fq+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973660; x=1797578460;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/8vdbKfkEiSP+bl+11bxxtrHDNg4nUewcU1r/oTY+lE=;
        b=ixtj2xCYrmpnrksc2pTjb973drp9PAEQNPa8SkW5HsNDj4aDqx2Fd30w4MSSWmJeZw
         o5zjTDuOPC1ooS5Lw21vPtrV0IbsCRn6exXw20zfkC2AR+NCtUQmmKQwXbE6gSo2SmOA
         zf0KU+AVE9UZuCAKzGWm68/hHsU1m8kcv5XOU8DfAzdgGwRMFgyPS0I1DhYzF/5xU9jW
         NRwbEsHJ+PDELKLWaPQNPnW5lOi+OplGxmd97WPL4fjNNsXC6gi5eV9cOsXr/sDd3KOe
         J9zsJsriFEBGNb0ywUYMA8xYMK8C+zpNvX98GDP8xDAn52bKvNg5bD/z7wNd/ffCTUc1
         NEbQ==
X-Forwarded-Encrypted: i=1; AL+hErGZLB4wgO2r75RIpimP5OaD1jaOpUGCSTETx88UMjdKe2TXdjLc4EX0UtVTOo67LPr4uwYKLdbSJt7haRf0DLKO@lists.infradead.org
X-Gm-Message-State: AB4q+uGtvsuJCwCcNN8C2pbmBOUftQCb6Mk8ErOIwWt07KXsZsA89ge9
	/ZJtuOh+GuhInkqmVm2E817j4zpqeiVG+pq/ZXOETg3NlV7N8yWNBVn+
X-Gm-Gg: AZFdTZeqfui++OfZAPM2tfWk1LvTZc6sXlFQXjaaWrvZtZyt4FGqFHUzcOOebuDYaoq
	pXvXxmprFuObnH6vibPVL92uV4MqL350Dp8m3DFYmEjFOiVTFlJbEUfUUdtksOnPXwMboJsI4fj
	4W/mjry1ji0niei4kR176/3ZV/PtuMvFxodUteCYt/NVyY+7/XJurpRS5remGryZiqxOlJM8XP/
	Cu0nSg6yeJ+y0iToMwyXadRGyDwFGNTDsKoeF/kXiwVVt4f61q9RhmhhyhWeXFyO71r/cn0bL+9
	jJkg41F3m5xw2dko8ivIBmuFNl6KqAt1+TjzBzFIrq2697EuIFhmHV3dErNhn7OsU6s9nbqkWra
	XiglM3dStm7GGijKM1xdDuntwNeCabDINAgf8wMy3uE3W2cpbsskyRkeJkX1iP6iuYwvK9oZYZo
	YcCU6bYz6ecKftFLegZiah25kE0/ehUPbTNib6s3HvbVHGazzozWapKCm2EoFbTjon4XixYWj9j
	CMuu5HQ9I0XkxBIEJAOG62KNTm3TvuslBOFg3K8+4tD9NvOvrXFUxQt5935At/l0UP7JaFk5SEd
	aRd8Gq+GCT6lU9yWKQZ8UKaoTWvhLvc8kTqOerkZz0UBmPQiLg==
X-Received: by 2002:a05:6a00:94d3:b0:8e2:a5ee:b3b8 with SMTP id d2e1a72fcca58-8e7c7f9cec8mr1978853b3a.22.1796973660154;
        Thu, 10 Dec 2026 23:21:00 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:20:59 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Wenchao Hao <haowenchao@xiaomi.com>,
	Wenchao Hao <haowenchao22@gmail.com>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
Date: Fri, 11 Dec 2026 15:20:42 +0800
Message-ID: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_232101_622786_19813D28 
X-CRM114-Status: GOOD (  14.79  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfeng Chen <hongfengchen@xiaomi.com>

Freeing swap entries is expensive when unmapping a VMA that holds many of
them. swap_range_free() already has the freed slots as one contiguous
range, but it notifies zram one slot at a time, and zram calls zs_free()
for each slot. Every zs_free() takes the class lock, frees an emptied
zspage on its own, and updates pool->pages_allocated, and zram updates
its statistics per slot as well.

This series frees a range of slots together, so the unmapping path does
less work.

Patch1 adds zs_free_batch(), which frees up to ZS_FREE_BATCH_MAX (64)
handles in one call, frees the emptied zspages after the last class
lock is dropped, and updates pool->pages_allocated once.

Patch2 passes the freed slot range to swap_slot_free_notify(), and zram
frees the handles of the range with zs_free_batch().

Patch3 makes zram update its statistics once per range instead of once
per slot.

Patch4 does the same for the MTE tags on arm64: swap_range_free() erases
the tags of a range in one walk instead of one xa_erase() per slot.

Using the following microbenchmark:

#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

#ifndef MADV_PAGEOUT
#define MADV_PAGEOUT 21
#endif

static void die(const char *what)
{
	perror(what);
	exit(1);
}

static double now_ms(void)
{
	struct timespec ts;

	clock_gettime(CLOCK_MONOTONIC, &ts);
	return ts.tv_sec * 1e3 + ts.tv_nsec / 1e6;
}

/* About 2.8:1 under lzo-rle, objects in 16 size classes. */
static void fill_data(char *p, size_t bytes)
{
	size_t i, k, n;

	memset(p, 0, bytes);
	for (i = 0; i < bytes; i += 4096) {
		long *q = (long *)(p + i);

		n = 106 + i / 4096 % 16 * 8;
		for (k = 0; k < n; k++)
			q[k] = k * 8 * 2654435761UL;
	}
}

int main(int argc, char **argv)
{
	size_t bytes = (argc > 1 ? strtoul(argv[1], NULL, 10) : 256) << 20;
	volatile char *p;
	double t0, t1;
	size_t i, pages, holes = 0;

	p = mmap(NULL, bytes, PROT_READ | PROT_WRITE,
		 MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
	if (p == MAP_FAILED)
		die("mmap");
	fill_data((char *)p, bytes);
	if (madvise((void *)p, bytes, MADV_PAGEOUT))
		die("madvise");

	if (argc > 2) {
		pages = 1UL << strtoul(argv[2], NULL, 10);
		/* fault in one page after every 2^order pages */
		for (i = pages * 4096; i < bytes; i += (pages + 1) * 4096) {
			p[i] = 1;
			holes++;
		}
	}

	raise(SIGSTOP);	/* ready */
	t0 = now_ms();
	munmap((void *)p, bytes);
	t1 = now_ms();
	printf("%.6f %.6f %.6f holes=%zu runs=%zu\n", t0, t1, t1 - t0,
	       holes, holes + 1);
	return 0;
}

Performance results:

ROCK 5B+ (RK3588: 4x Cortex-A55 at 1.8GHz, 4x Cortex-A76 at 2.4GHz,
performance governor), single process munmap of 256MB on A55:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
                time    time speedup    time speedup
  order 0     177.84  177.85   1.00x  177.45   1.00x
  order 2     108.14  100.20   1.08x   96.00   1.13x
  order 4      68.97   55.34   1.25x   49.47   1.39x
  order 6      54.34   39.47   1.38x   33.57   1.62x
  full         47.92   33.53   1.43x   27.63   1.73x

1-4 process munmap of 256MB each on A55:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
  mode          time    time speedup    time speedup
  1p           47.53   33.52   1.42x   27.30   1.74x
  2p           64.52   47.57   1.36x   41.53   1.55x
  3p           80.22   61.48   1.30x   55.29   1.45x
  4p           95.92   76.39   1.26x   69.69   1.38x

Same machine, single process munmap of 256MB on A76:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
                time    time speedup    time speedup
  order 0      57.39   55.97   1.03x   57.22   1.00x
  order 2      39.59   37.57   1.05x   33.48   1.18x
  order 4      29.87   25.76   1.16x   21.09   1.42x
  order 6      25.08   19.95   1.26x   15.30   1.64x
  full         23.24   17.94   1.30x   13.05   1.78x

1-4 process munmap of 256MB each on A76:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
  mode          time    time speedup    time speedup
  1p           23.05   17.95   1.28x   13.00   1.77x
  2p           28.18   23.00   1.23x   18.17   1.55x
  3p           33.92   28.49   1.19x   23.93   1.42x
  4p           40.15   34.69   1.16x   29.87   1.34x

x86 (Intel Core i7-14700HX, P-cores locked at 2.1GHz with turbo off),
single process munmap of 256MB:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
                time    time speedup    time speedup
  order 0      16.32   16.29   1.00x   16.26   1.00x
  order 2      13.46   12.21   1.10x   12.25   1.10x
  order 4      11.72   10.42   1.12x   10.55   1.11x
  order 6      10.87    9.58   1.13x    9.54   1.14x
  full         10.36    8.79   1.18x    8.84   1.17x

1-4 process munmap of 256MB each:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
  mode          time    time speedup    time speedup
  1p           10.34    8.78   1.18x    8.83   1.17x
  2p           18.05   15.09   1.20x   15.18   1.19x
  3p           24.50   21.96   1.12x   22.12   1.11x
  4p           30.42   27.80   1.09x   28.09   1.08x

The speedup drops with more processes because they contend on the
zsmalloc class locks.

I do not have a device with MTE, so patch 4 was measured in QEMU (TCG,
virt with mte=on) by counting the kernel instructions of a single
process munmap of 256MB:

  PROT_MTE, kernel instructions in millions
               P1-3  Patch1-4  change
  order 0    108.90    108.50   -0.4%
  order 2     91.96     86.65   -5.8%
  order 4     79.45     70.75  -11.0%
  order 6     75.45     65.21  -13.6%
  full        74.26     63.86  -14.0%

Hongfeng Chen (4):
  mm/zsmalloc: add zs_free_batch()
  mm/swap, zram: pass the freed slot range to swap_slot_free_notify()
  zram: batch statistics updates when freeing slots
  mm/swap, arm64/mte: add arch_swap_invalidate_range()

 arch/arm64/include/asm/mte.h     |   1 +
 arch/arm64/include/asm/pgtable.h |   9 ++-
 arch/arm64/mm/mteswap.c          |  15 ++++
 drivers/block/zram/zram_drv.c    | 124 ++++++++++++++++++++++++-------
 include/linux/blkdev.h           |   3 +-
 include/linux/pgtable.h          |   3 +-
 include/linux/zsmalloc.h         |   4 +
 mm/swapfile.c                    |  13 ++--
 mm/zsmalloc.c                    |  96 ++++++++++++++++++++----
 9 files changed, 216 insertions(+), 52 deletions(-)


base-commit: 12a7412dbd244ebc4324469c231cf0153513c009
-- 
2.55.0


