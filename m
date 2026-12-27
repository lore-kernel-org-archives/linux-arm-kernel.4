Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFB3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 01:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xdnbgmoq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ry6TpY4J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WebQPFKPSMjk+aHiOcr3nZH9hBUlisusN7Cve8iVD54=; b=XdnbgmoqflWf67
	lQe4G7WY0G05254B1QdNcqIRvQFueaRnzUp3ZnEMd2sdEVfzGEg9eiqn1lBPFF5IXkGAnh5YvU1ib
	M8AVW7PNBL0+V7aDLUaJ2ByWVITwq5B1LvLKzSPCGZyFg+AEWPnWNwWJlAAVF+a4QTNKaRJkxG4Q9
	9vpJQ6sxCf6ElalSe9XjQKHN2Y5UzJaCHbQQxL71tdZFsvu4V96882SEsed3eU/DE/YqzRU73k1Lm
	w6opEBEWKkQeBiisLeG+LXZs3ijwG+FSyqZLNk1tjnSGKGruZ50YR+0ES/bVc3xfUlBszaXDKun/u
	cwrVciU+K0mYy6fIPsLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhdCj-00000000OTO-2EnC;
	Sun, 27 Dec 2026 01:37:45 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhdCg-00000000OT1-1Xrs
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 01:37:44 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so4227679b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 17:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798335461; x=1798940261; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WebQPFKPSMjk+aHiOcr3nZH9hBUlisusN7Cve8iVD54=;
        b=ry6TpY4JQL9/zgVOyQPlpx0lponcfWR8YH4KA/TsbyGhjsE6ZIuwn00r6lWucP1tIs
         b3u5rk2vAOiP0oYvgH8zwMMx4WL88XohJOhI0gMe79sEfogkzK3axlhsFlmeDROou4AT
         fwjLdRnh7W+SXmVzauE9CQvhU8R620Oa/uDpmabPcPJlYwQd0nfaQLLzvxhzvNah/hYr
         /VrcWbf5S/ACiWiM5ancczY6TmaWVaEgcMGxH7EN+3jCwZyAHTaRXg0psb8EvCCx/xH8
         uK7wfDximtO3Sdzq9Pau5Vi3vlSzP3RRBj+ipC2Ui5932NQsCsOItLeN9xd6vpf/jNcL
         uu/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335461; x=1798940261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WebQPFKPSMjk+aHiOcr3nZH9hBUlisusN7Cve8iVD54=;
        b=SLeq+wJ3dzr9YyNX74Lw2ukhrCMOdsGxrJeHEvtEJlwkTArah+lNJv9RhQapNnIJad
         fq312Irsf+Vp0B10jw+8nJ4A4UCpktLHi0g8TxIGOv9CaeKylsU8sVkXh/zg3Vb2zJkD
         RNW1p72xjZe7rqywSHQeWzTSq47pdJK0+U11T5q+iaNRg/immKortn0SJFgdQf0NCDXb
         CkiGgHEN20wos578GfX3NOoi8ny8MjAeO2gJNSQMh/u/w+cZTblMKeiwLTyzd3rzP6rN
         yygJAwf/B4WaYObSUvRgZlCHjbsz0nOOjugvbmpI50WennHSRn21s8viFdBMBv74DqZ8
         k5cQ==
X-Forwarded-Encrypted: i=1; AL+hErFZPvenhROPg8CJPzkwbUxVePaPClza3GGdKcULzJV4KEy6hha3So8cdxIhMKRYt8H+auW5ghe0sKsvjP4BBzC0@lists.infradead.org
X-Gm-Message-State: AB4q+uH7cuuphjYCB+b7e8aXi7CoZhjcM2xVjnJf3FuoZ+qFGGfBAMQu
	Tok6k0Mxy1VWDvWHruRZwCqTZ8lW0A9+gcMb6rG/sTkei9vrHz75Pn8AEchWCnHL
X-Gm-Gg: AZFdTZe5ty8d87Tf+pWOpyu23wTrrYiCI8953IY1CAIcZ8KRljeIL21sFKyjKq2W+ow
	jdizHTJheiV3Bo9SafeStBkJ25sfNIU5qrexQTc54KBb8vCLDm2721sar4gfpo8OsHq0oijnbLD
	760gIi5Y1gJA/XUhL4r8vdoqg/I2pNMe5yi1T2TduW6e3cn88E+ZFQdjF86/54kW6N2hrSbY0Y3
	Y87/u/M1nSFqNfpaAi6yDNRgQPJXY468rpZghGbfJkri+fo6nWUOp738RjiZw3Ry/T7J+V6a/5r
	PeOJg9JvPFSqdDaZWMvvw0t5u0Qg+X/bQO6VmW3gMmbKlB6nMg36UISbQGefdq3ZL80UicsDX6K
	HGENSHQSL/SfI+JQlNAqu07WLJP4jL/ohSSyZOpvVeMLCOktJiQCZRJX0cCDclnl6yikL4cUmCe
	nz7FxrnKS1gE0SB0hfq6bTOsCWii7/5AGGfAFXbyniWHLipmjPlXvWnZiwHLXmMGWZ3f27nVI1x
	NlUMcivyG8avdr/kXrUGChi0LVsJywtFnEAUOFMbuEMoHYh1X7gqPUDvQ33QxSU6vORTBSotKtr
	LO0MULpOUNveNsSDqGa4C/oRj5sUFHVTbKiaEvPsX0J+LgeVB5j0p1wis9heoP16ecFdx5s=
X-Received: by 2002:a05:6a00:3cc6:b0:8f2:3b32:669f with SMTP id d2e1a72fcca58-8f274c099f9mr12130228b3a.6.1798335460717;
        Sat, 26 Dec 2026 17:37:40 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460988aasm17204222b3a.1.2026.12.26.17.37.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:37:40 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Chris Li <chrisl@google.com>,
	Kairui Song <kasong@tencent.com>,
	Lian Wang <lianux.mm@gmail.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
Date: Sun, 27 Dec 2026 09:37:25 +0800
Message-ID: <20261227013729.3076264-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com>
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org> <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_173742_434870_2C0BA31B 
X-CRM114-Status: GOOD (  10.30  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yosry, Barry, Sergey, Lian,

Sorry for the late reply.

The test uses 662.35 MiB of anonymous pages captured from Douyin (the
Chinese version of TikTok, a real-world workload). It copies them into a
fresh anonymous mapping, calls MADV_PAGEOUT, and measures munmap(). The test
program is:

  // SPDX-License-Identifier: GPL-2.0
  #include <fcntl.h>
  #include <signal.h>
  #include <stdio.h>
  #include <stdlib.h>
  #include <sys/mman.h>
  #include <sys/stat.h>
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

  static double now_ms(clockid_t clock)
  {
  	struct timespec ts;

  	clock_gettime(clock, &ts);
  	return ts.tv_sec * 1e3 + ts.tv_nsec / 1e6;
  }

  static void read_full(int fd, char *p, size_t bytes)
  {
  	while (bytes) {
  		ssize_t n = read(fd, p, bytes);

  		if (n < 0)
  			die("read");
  		if (!n) {
  			fprintf(stderr, "short input\n");
  			exit(1);
  		}
  		p += n;
  		bytes -= n;
  	}
  }

  int main(int argc, char **argv)
  {
  	struct stat st;
  	char *p;
  	unsigned char *vec;
  	size_t bytes, resident = 0, i;
  	int fd;
  	double t0, t1, c0, c1;

  	if (argc != 2) {
  		fprintf(stderr, "usage: %s <pages-file>\n", argv[0]);
  		return 1;
  	}

  	fd = open(argv[1], O_RDONLY | O_CLOEXEC);
  	if (fd < 0)
  		die("open");
  	if (fstat(fd, &st))
  		die("fstat");
  	if (st.st_size <= 0 || st.st_size % 4096) {
  		fprintf(stderr, "input is not a 4 KiB page corpus\n");
  		return 1;
  	}
  	bytes = st.st_size;

  	p = mmap(NULL, bytes, PROT_READ | PROT_WRITE,
  		 MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
  	if (p == MAP_FAILED)
  		die("mmap");
  	read_full(fd, p, bytes);
  	posix_fadvise(fd, 0, bytes, POSIX_FADV_DONTNEED);
  	close(fd);

  	if (madvise(p, bytes, MADV_PAGEOUT))
  		die("madvise(MADV_PAGEOUT)");

  	raise(SIGSTOP);
  	t0 = now_ms(CLOCK_MONOTONIC);
  	c0 = now_ms(CLOCK_THREAD_CPUTIME_ID);
  	munmap(p, bytes);
  	c1 = now_ms(CLOCK_THREAD_CPUTIME_ID);
  	t1 = now_ms(CLOCK_MONOTONIC);
  	printf("%.6f %.6f %.6f %zu\n", t0, t1, c1 - c0, resident);
  	return 0;
  }


The kernel patch combines these two series:

  [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
  https://lore.kernel.org/linux-mm/20261211072047.1868714-1-chenhongfeng0212@gmail.com/

  [RFC PATCH 00/10] mm: zswap: batch entry freeing
  https://lore.kernel.org/linux-mm/20261211163954.2782889-1-yosry@kernel.org/

Only after combining the two series can zram call zs_free() with multiple
handles.

The baseline reverts Yosry patch 9. The comparison retains patch 9. Tests
run on RK3588 with 16 KiB, 64 KiB, or 2 MiB mTHP.

Test results:

  16 KiB mTHP, A55

  process     base      with-patch9  speed-up
     1     132.563 ms   144.425 ms    0.918x
     2     166.806 ms   178.430 ms    0.935x
     3     201.675 ms   210.344 ms    0.959x
     4     230.460 ms   244.270 ms    0.943x

  16 KiB mTHP, A76

  process     base      with-patch9  speed-up
     1      51.749 ms    56.273 ms    0.920x
     2      67.671 ms    71.372 ms    0.948x
     3      76.370 ms    77.853 ms    0.981x
     4      86.570 ms    89.550 ms    0.967x

  64 KiB mTHP, A55

  process     base      with-patch9  speed-up
     1      93.516 ms   108.696 ms    0.860x
     2     128.179 ms   143.041 ms    0.896x
     3     162.247 ms   177.160 ms    0.916x
     4     193.361 ms   204.946 ms    0.943x

  64 KiB mTHP, A76

  process     base      with-patch9  speed-up
     1      39.240 ms    45.066 ms    0.871x
     2      52.877 ms    58.139 ms    0.909x
     3      61.929 ms    66.584 ms    0.930x
     4      75.471 ms    81.044 ms    0.931x

  2 MiB mTHP, A55

  process     base      with-patch9  speed-up
     1      79.622 ms    97.110 ms    0.820x
     2     108.788 ms   124.620 ms    0.873x
     3     142.355 ms   158.969 ms    0.895x
     4     169.331 ms   186.760 ms    0.907x

  2 MiB mTHP, A76

  process     base      with-patch9  speed-up
     1      34.751 ms    41.953 ms    0.828x
     2      46.205 ms    51.839 ms    0.891x
     3      55.735 ms    62.377 ms    0.894x
     4      66.787 ms    73.708 ms    0.906x


Class group distribution before and after sorting:

  16 KiB mTHP

  objects/class  before sort  after sort
        1          88.66%       83.62%
        2           7.33%       10.91%
       3-4          4.00%        5.46%
       5-8          0.00%        0.00%
      9-16          0.00%        0.00%
      17-32         0.00%        0.00%

  64 KiB mTHP

  objects/class  before sort  after sort
        1          88.51%       70.43%
        2           8.05%       16.63%
       3-4          2.13%        8.48%
       5-8          0.76%        2.98%
      9-16          0.56%        1.48%
      17-32         0.00%        0.00%

  2 MiB mTHP

  objects/class  before sort  after sort
        1          88.50%       63.14%
        2           8.14%       18.48%
       3-4          2.14%       11.01%
       5-8          0.70%        4.88%
      9-16          0.35%        1.70%
      17-32         0.17%        0.79%

After sorting, over 81% of class groups contain only one or two objects.
The results above show that the sorting cost exceeds the class lock reduction
for this workload.

Leaving patch 9 out of the combined series for now may therefore be
preferable.

Hongfeng

