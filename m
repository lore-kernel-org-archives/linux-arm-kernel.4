Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20015606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bU9FTknl;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HBgBuCyS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tOrj3kmQggkMDzxgdW7kk8iW8pQGbK17PdfMYv4iD50=; b=bU9FTknlFuNw2Kyc54TfMXIrGn
	qLUjqakrifZeUYhOpg45TmUSz+GDIlmUq27MVmGLo883yvq3HST1qTs4CEYFgP6zRRi/NOkKu+ZTE
	Yg92ICu+36Xq3wCYgw+IttmdQvt1UdEGBwq3FUT5+ZbqvNv0GFTAzevc44fI/fYAhG5NTVB5cfr+h
	PWKcIj3wSH8qIEvsG0V6Zyc3nSStttXcgDcp5DV4A3Oqal7zRmdu/sA7HfkDNZexweaYVkJufQuLh
	JyXZTTV0ztmoMeTort8Y34xVA4GLnvzSvsZAAFCtCSzT+jkcMJAKedh590nydC2qEmNn8kKjugxPD
	b9UOzkjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJh-0000000GAvY-0TWl;
	Thu, 10 Dec 2026 17:52:29 +0000
Received: from mail-wm1-x346.google.com ([2a00:1450:4864:20::346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJe-0000000GAuF-3kod
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:52:28 +0000
Received: by mail-wm1-x346.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so701385e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925144; x=1797529944; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tOrj3kmQggkMDzxgdW7kk8iW8pQGbK17PdfMYv4iD50=;
        b=HBgBuCySH5a7fPmjTwKsKjo2Tjc7beEKADQ31FbQgJ1PQpO8vAtCgxDaJDB3YdaXzj
         bttkC6A+SdT+lPgBTupjuEnIZR84Xh9hq0oPTiYnbI9w/Z3rJW6Ei+YdkfmLP+WvA+m8
         qhsfJ4FrR/7eCuzLvHpL0c06G3gYTr6VG0J0GyteK4AOW7bCLqZwVOJDWZUv1hsLOc+Z
         HCRvh/0WmWpRVXMq0CjZ0GFpwyHf5MsvpC+GcH2uYUx+Y64dU5tBsHbm6i6TCZUHIVNo
         PIsdYmQ+fjQ5hjLYL9QLRoE+hbQtox7SUt7wjGof8O4A58bt9LhbbTi5qHVbPHWV8n98
         4kLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925144; x=1797529944;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tOrj3kmQggkMDzxgdW7kk8iW8pQGbK17PdfMYv4iD50=;
        b=BLlB05DS+73/ku02Tx4CfoBu4e7PrBswsUrAbwe895XiZb6+A7uY+3AYybR4+Skj15
         5M04BfKroujSkGZ59js9+6qSpZM9f4y7Ep36EjgV86JPhUGGzE+pAF5n8cpv2prqg1ji
         AqowTaMpyesm9p4eJuIV/5E3w3aof0oQemkgFu4G046He4IQAqMB4FN/RvaxaYkGv6JY
         HeWjvtmp4Ptrg8fON/x63GWyUOkV5/DHgvQpBqw81VfMwzm5Bl7HeiqI9iRhD0btRJM8
         Psf/Ki9mtOg+ATxdxp+hw4TwD0T/JSH2weOd6WYI+ahhe0rsrpKSp6Tt0lveEd6g3wcI
         oJUA==
X-Forwarded-Encrypted: i=1; AL+hErGrxc4xHdoF/0EVND0y0Pi9oFb3ZHc7brG2oV16dGErNiClpXpX1a+I6in15qmCZTI6RmoJXB+N3X/jf64kl4h4@lists.infradead.org
X-Gm-Message-State: APuU4Z+QupBY0cgFMDFc/qCS4S/Ujumbxre5kwb32ugaRZtg8clLMlf1
	oMecPi16mZLmSfTLv6nJyCej+/6tK64Y0h5CZ11tSjjXo+YwCVF9qU9EZfEoazSZqHAy8x1iUYm
	b92bWikfOIJU07WSgNyVrbA==
X-Received: from wmbjw11.prod.google.com ([2002:a05:600c:574b:b0:4bc:1299:841a])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:34c8:b0:4bc:31e:98ef with SMTP id 5b1f17b1804b1-4bc27a0d9cbmr2086705e9.9.1796925143480;
 Thu, 10 Dec 2026 09:52:23 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:00 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-1-vdonnefort@google.com>
Subject: [PATCH v4 0/9] arm64: Unmap FF-A lent memory from direct map
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_095227_012895_706CE36F 
X-CRM114-Status: GOOD (  18.63  )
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series is a follow-up to the discussion that has started here [1].

When memory is lent to the Secure world via FF-A, CPU speculative
accesses from NS to the lent pages can still occur as long as it retains
a cacheable mapping to it.

Ideally, lent memory would be "no-map" but that would mean giving up
MiBs of useful memory, so let's try to do better with the help of a CMA
pool.

On arm64, modifying the direct map at runtime is generally restricted
because the linear map defaults to block mapping and splitting blocks at
runtime may trigger fatal page fault, unless the CPU implements BBML3
or the entire direct map was mapped at page granularity from boot.
Forcing last-level mappings system-wide incurs a severe penalty we want
to avoid. Instead, this series introduces targeted last-level mappings
for designated memory regions, along with zap_direct_map() and
restore_direct_map() to unmap and remap pages on lend/reclaim
transitions:

1. memblock:
   - Introduce MEMBLOCK_PTEMAP to force PTE mappings only for a specific region.

2. dma-mapping:
   - Introduce the "lendable-dma-pool" CMA reserved-memory driver, which marks
     its region with MEMBLOCK_PTEMAP.

3. arm64 direct map support:
   - Introduce zap_direct_map() and restore_direct_map() to unmap and restore
     pages from the direct map (with hibernation protection), supporting both
     MEMBLOCK_PTEMAP regions and globally modifiable direct maps
     (can_set_direct_map()).

4. OP-TEE support:
   - Hook OP-TEE dynamic protected memory allocation (tee_shm_alloc_dma_mem()) to
     zap_direct_map() and restore_direct_map().

Testing:
========

Tested with QEMU v8 using OP-TEE OS (built with CFG_CORE_DYN_PROTMEM=y)
under both SMC and FF-A transports [2]

static void dump_direct_map(const char *label)
{
	printf("\n=== %s ===\n", label);
	fflush(stdout);
	system("sed -n '/Linear Mapping start/,/Linear Mapping end/p' /sys/kernel/debug/kernel_page_tables");
	fflush(stdout);
}

int main(int argc, char *argv[])
{
	int heap_fd;
	int dmabuf_fd;
	struct dma_heap_allocation_data data = { 0 };
	size_t size = 1024 * 1024; /* 1MB */

	if (argc > 1)
		size = strtoul(argv[1], NULL, 0);

	dump_direct_map("BEFORE ALLOCATION");

	heap_fd = open("/dev/dma_heap/protected,secure-video", O_RDWR);
	if (heap_fd < 0) {
		perror("open /dev/dma_heap/protected,secure-video");
		return 1;
	}

	printf("\nOpened /dev/dma_heap/protected,secure-video\n");
	printf("Allocating %zu bytes of protected memory via DMA heap...\n", size);

	data.len = size;
	data.fd_flags = O_RDWR | O_CLOEXEC;
	if (ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC, &data) < 0) {
		perror("ioctl DMA_HEAP_IOCTL_ALLOC");
		close(heap_fd);
		return 1;
	}

	dmabuf_fd = data.fd;
	printf("Successfully allocated %zu bytes! dmabuf_fd = %d\n", size, dmabuf_fd);

	dump_direct_map("DURING LEND (EXPECT HOLE IN DIRECT MAP)");

	printf("\nReleasing dmabuf_fd...\n");
	close(dmabuf_fd);
	close(heap_fd);

	dump_direct_map("AFTER RECLAIM (RESTORED DIRECT MAP)");

	return 0;
}

[1] https://lore.kernel.org/all/20260807-tegra-vpr-v4-7-5510d16af89e@nvidia.com/
[2] https://optee.readthedocs.io/en/latest/building/gits/build.html#qemu-v8

Changelog:

v4:
  - Replace dma_{zap,restore}_direct_map() with generic {zap,restore}_direct_map()
    in <linux/set_memory.h> and move range tracking and hibernation protection to
    arch/arm64/mm/pageattr.c so non-CMA callers can share the interface.
  - Use PAGE_ALIGN_DOWN() and clarify the commit message in
    "arm64: Add support for MEMBLOCK_PTEMAP" (Mike).
  - Do not restore OP-TEE dynamic protected memory if reclaim_protmem()
    fails (Sashiko).
  - Drop Sumit's v3 tags on "dma-mapping: Introduce lendable-dma-pool" and the
    OP-TEE patch due to the API and error-handling rework.
  - Rebase onto v7.4-rc4.

v3 (https://lore.kernel.org/all/20261111110738.872947-1-vdonnefort@google.com/):
  - Replace "arm,ffa-lend-pool" and OP-TEE "memory-region" DT binding with generic
    "lendable-dma-pool" compatible with "linux,cma-default" (Sumit).
  - move conflict check to flag-setting time in memblock_setclr_flag()
    (Mike)
  - Rebase onto v7.4-rc1.

v2 (https://lore.kernel.org/all/20260921110050.3977591-1-vdonnefort@google.com/):
  - Rename MEMBLOCK_LLMAP to MEMBLOCK_PTEMAP (Mike)
  - Warn on conflicting MEMBLOCK_NOMAP and MEMBLOCK_PTEMAP flags (Mike)
  - Drop DT "ll-map" property and mark MEMBLOCK_PTEMAP from ffa_lend_pool_setup() (Rob, Thierry)
  - Drop "reusable" and "no-map" property checks from ffa_lend_pool_setup() (Rob)
  - dt-bindings: Document arm,ffa-lend-pool (Rob)
  - Rework the Optee support with a separate ffa_lend_pool.c file.
  - use walk_kernel_page_table_range_lockless() for
    can_set_direct_map_range() to fix folded page table (Sashiko)
  - Add missing TLB flush in ffa_prepare_lend()
  - Disable hibernation
  - Rebase on linux-next (next-20260918) to use the new set_direct_map*() ranges (Mike)

v1 (https://lore.kernel.org/all/20260902104712.2399797-1-vdonnefort@google.com/)

Vincent Donnefort (9):
  memblock: Introduce MEMBLOCK_PTEMAP
  arm64: Add support for MEMBLOCK_PTEMAP
  dma-contiguous: Expose rmem_cma_ops
  dt-bindings: reserved-memory: Add lendable-dma-pool
  dma-mapping: Introduce lendable-dma-pool
  arm64: Introduce direct_map_is_ptemap()
  arm64: Extract non-splitting direct map helpers
  arm64: Introduce zap_direct_map() and restore_direct_map()
  optee: Unmap dynamic protected memory from direct map

 .../reserved-memory/lendable-dma-pool.yaml    |  58 +++
 arch/Kconfig                                  |   5 +
 arch/arm64/Kconfig                            |   1 +
 arch/arm64/include/asm/set_memory.h           |   4 +
 arch/arm64/mm/mmu.c                           |  22 +-
 arch/arm64/mm/pageattr.c                      | 355 +++++++++++++++++-
 drivers/tee/optee/protmem.c                   |  55 ++-
 include/linux/memblock.h                      |   9 +
 include/linux/set_memory.h                    |  18 +
 kernel/dma/Kconfig                            |   4 +
 kernel/dma/Makefile                           |   1 +
 kernel/dma/contiguous.c                       |   4 +-
 kernel/dma/contiguous.h                       |  10 +
 kernel/dma/lendable.c                         |  78 ++++
 mm/memblock.c                                 |  39 +-
 15 files changed, 630 insertions(+), 33 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
 create mode 100644 kernel/dma/contiguous.h
 create mode 100644 kernel/dma/lendable.c


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.987.g2ec0ab4260-goog


