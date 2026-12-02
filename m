Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1163606A692
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 18:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qki0TX5x;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t9EbRfTO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m7+xJ+TLw0nfHogOVNz1l0bpHdbP7lacd2TPvehS5I0=; b=Qki0TX5xPAPCAh
	MMreAeMeyNoJTkhPevf2vuR/9X2GNBTSChrFb1Z4XnUvhIFFgkQAKYsKwpFIfClm8GdhiBk36f+Sz
	rIT3HKrkU1G24FgbGq3+tSfz8mWj8RthN2TXYezEG7h2NigZkw/0U/gVacFXiXWZ6Sv2P2MSu5oVT
	RznYH/xNwu2rYb3opWMPY9ZHlTZaaCubEQy/OHwtgYjisD6JcytQrEIgxVP3a7mdu5dulXFtID6w0
	X7bQxlL5pKlkuca2q5GfwjG3haSxBA1EUAp5vnc9SR/m9WzH2ovUYimhWx5J5KZM6oQUvvRsITRgV
	2AvOg4KcoqpP1CNYoRSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmYt-0000000C1ox-0XRn;
	Wed, 02 Dec 2026 15:48:03 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmYp-0000000C1oA-3DrX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:48:01 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CB54B1570;
	Wed,  2 Dec 2026 07:47:55 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 25BB83F7D8;
	Wed,  2 Dec 2026 07:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796226478; bh=PPgOxyglWeEP1P53oMK30oyfIqWsNCm3I6IsH8EIdjI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=t9EbRfTOZEQo1IMAPkf474eKxJ0/mDzCTyKDRYTgrlus1d2QWppdyfFE/OsakHW2w
	 uh6pmh30bzX4ph9gH53218D5213gRbyNG9yTEH5AbYD/12v6nXrUQ9cCIqu8PLpNnZ
	 xa92kOaiRmNt4WaFmTV3VacP8t6Ydi/Ub9bQsDEI=
Message-ID: <e9dff2e8-90fb-4233-b917-1e08e453c0ac@arm.com>
Date: Wed, 2 Dec 2026 15:47:52 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/8] arm64: Unmap FF-A lent memory from direct map
To: Vincent Donnefort <vdonnefort@google.com>, catalin.marinas@arm.com,
 will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org,
 m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: mark.rutland@arm.com, hch@lst.de, ryan.roberts@arm.com,
 sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org,
 thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com,
 linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org,
 iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261111110738.872947-1-vdonnefort@google.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261111110738.872947-1-vdonnefort@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_074759_899894_663CF16F 
X-CRM114-Status: GOOD (  30.03  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/11/2026 11:07 am, Vincent Donnefort wrote:
> This series is a follow-up to the discussion that has started here [1].
> 
> When memory is lent to the Secure world via FF-A, CPU speculative
> accesses from NS to the lent pages can still occur as long as it retains
> a cacheable mapping to it.
> 
> Ideally, lent memory would be "no-map" but that would mean giving up
> MiBs of useful memory, so let's try to do better with the help of a CMA
> pool.
> 
> On arm64, modifying the direct map at runtime is generally restricted
> because the linear map defaults to block mapping and splitting blocks at
> runtime may trigger fatal page fault, unless the CPU implements BBML3
> or the entire direct map was mapped at page granularity from boot.
> Forcing last-level mappings system-wide incurs a severe penalty we want
> to avoid. Instead, this series introduces targeted last-level mappings
> for designated memory regions, along with a generic "lendable-dma-pool"
> CMA driver to manage unmapping and remapping on lend/reclaim transitions:

This has a lot of conceptual overlap with the ongoing CoCo work here:

https://lore.kernel.org/r/20261202095446.2029567-1-aneesh.kumar@kernel.org

Delegating memory to a Secure TEE should be the exact same thing as 
delegating memory to a CCA guest in terms of kernel housekeeping - a 
page goes into a different PAS and we can (and must) no longer touch it, 
that's that. Shared memory is actually in the same boat too, it's just 
"delegated" from a guest back to the host, and while the guest does 
still touch the memory in this case, it's still a change of PAS (from 
Realm back to NS) with a potentially similar degree of linear map 
manipulation.

I appreciate that there are still differences, like some TEEs only being 
prepared to share specific fixed ranges of memory, that justify some new 
DT bindings and/or other specific discovery mechanisms, but beyond that 
can we please try to converge on a single common abstraction of memory 
state, rather than have multiple different implementations of the same 
thing? Not to mention the potential for conflicts - what happens if a 
CCA guest wants to interact directly with a TEE and tries to delegate a 
Realm IPA through this standalone dma-pool mechanism?

To me this still looks suspiciously like all the previous 
vendor-specific "secure heap" proposals in a trenchcoat...

Thanks,
Robin.

> 
> 1. memblock:
>     - Introduce MEMBLOCK_PTEMAP to force PTE mappings only for a specific region.
> 
> 2. dma-mapping:
>     - Introduce the "lendable-dma-pool" CMA reserved-memory driver, along with
>       generic dma_zap_direct_map() and dma_restore_direct_map() APIs to unmap
>       pages from the direct map and restore them.
> 
> 3. arm64 direct map support:
>     - Implement the "lendable-dma-pool" hooks.
> 
> 4. OP-TEE support:
>     - Hook OP-TEE dynamic protected memory allocation (tee_shm_alloc_dma_mem()) to
>       dma_zap_direct_map() and dma_restore_direct_map().
> 
> Testing:
> ========
> 
> Tested with QEMU v8 using OP-TEE OS (built with CFG_CORE_DYN_PROTMEM=y)
> under both SMC and FF-A transports [2]
> 
> static void dump_direct_map(const char *label)
> {
> 	printf("\n=== %s ===\n", label);
> 	fflush(stdout);
> 	system("sed -n '/Linear Mapping start/,/Linear Mapping end/p' /sys/kernel/debug/kernel_page_tables");
> 	fflush(stdout);
> }
> 
> int main(int argc, char *argv[])
> {
> 	int heap_fd;
> 	int dmabuf_fd;
> 	struct dma_heap_allocation_data data = { 0 };
> 	size_t size = 1024 * 1024; /* 1MB */
> 
> 	if (argc > 1)
> 		size = strtoul(argv[1], NULL, 0);
> 
> 	dump_direct_map("BEFORE ALLOCATION");
> 
> 	heap_fd = open("/dev/dma_heap/protected,secure-video", O_RDWR);
> 	if (heap_fd < 0) {
> 		perror("open /dev/dma_heap/protected,secure-video");
> 		return 1;
> 	}
> 
> 	printf("\nOpened /dev/dma_heap/protected,secure-video\n");
> 	printf("Allocating %zu bytes of protected memory via DMA heap...\n", size);
> 
> 	data.len = size;
> 	data.fd_flags = O_RDWR | O_CLOEXEC;
> 	if (ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC, &data) < 0) {
> 		perror("ioctl DMA_HEAP_IOCTL_ALLOC");
> 		close(heap_fd);
> 		return 1;
> 	}
> 
> 	dmabuf_fd = data.fd;
> 	printf("Successfully allocated %zu bytes! dmabuf_fd = %d\n", size, dmabuf_fd);
> 
> 	dump_direct_map("DURING LEND (EXPECT HOLE IN DIRECT MAP)");
> 
> 	printf("\nReleasing dmabuf_fd...\n");
> 	close(dmabuf_fd);
> 	close(heap_fd);
> 
> 	dump_direct_map("AFTER RECLAIM (RESTORED DIRECT MAP)");
> 
> 	return 0;
> }
> 
> [1] https://lore.kernel.org/all/20260807-tegra-vpr-v4-7-5510d16af89e@nvidia.com/
> [2] https://optee.readthedocs.io/en/latest/building/gits/build.html#qemu-v8
> 
> Changelog:
> 
> v3:
>    - Replace "arm,ffa-lend-pool" and OP-TEE "memory-region" DT binding with generic
>      "lendable-dma-pool" compatible with "linux,cma-default" (Sumit).
>    - move conflict check to flag-setting time in memblock_setclr_flag()
>      (Mike)
>    - Rebase onto v7.4-rc1.
> 
> v2 (https://lore.kernel.org/all/20260921110050.3977591-1-vdonnefort@google.com/):
>    - Rename MEMBLOCK_LLMAP to MEMBLOCK_PTEMAP (Mike)
>    - Warn on conflicting MEMBLOCK_NOMAP and MEMBLOCK_PTEMAP flags (Mike)
>    - Drop DT "ll-map" property and mark MEMBLOCK_PTEMAP from ffa_lend_pool_setup() (Rob, Thierry)
>    - Drop "reusable" and "no-map" property checks from ffa_lend_pool_setup() (Rob)
>    - dt-bindings: Document arm,ffa-lend-pool (Rob)
>    - Rework the Optee support with a separate ffa_lend_pool.c file.
>    - use walk_kernel_page_table_range_lockless() for
>      can_set_direct_map_range() to fix folded page table (Sashiko)
>    - Add missing TLB flush in ffa_prepare_lend()
>    - Disable hibernation
>    - Rebase on linux-next (next-20260918) to use the new set_direct_map*() ranges (Mike)
> 
> v1 (https://lore.kernel.org/all/20260902104712.2399797-1-vdonnefort@google.com/)
> 
> Vincent Donnefort (8):
>    memblock: Introduce MEMBLOCK_PTEMAP
>    arm64: Add support for MEMBLOCK_PTEMAP
>    dma-contiguous: Expose rmem_cma_ops
>    dt-bindings: reserved-memory: Add lendable-dma-pool
>    dma-mapping: Introduce lendable-dma-pool
>    arm64: Introduce direct_map_is_ptemap()
>    arm64: Add support for lendable-dma-pool
>    optee: Add support for lendable-dma-pool
> 
>   .../reserved-memory/lendable-dma-pool.yaml    |  58 +++++
>   arch/arm64/Kconfig                            |   1 +
>   arch/arm64/include/asm/set_memory.h           |   6 +
>   arch/arm64/mm/dma-mapping.c                   |  71 +++++
>   arch/arm64/mm/mmu.c                           |  22 +-
>   arch/arm64/mm/pageattr.c                      | 121 ++++++++-
>   drivers/tee/optee/protmem.c                   |  48 +++-
>   include/linux/dma-map-ops.h                   |   9 +
>   include/linux/dma-mapping.h                   |  16 ++
>   include/linux/memblock.h                      |   9 +
>   kernel/dma/Kconfig                            |   3 +
>   kernel/dma/Makefile                           |   1 +
>   kernel/dma/contiguous.c                       |   4 +-
>   kernel/dma/contiguous.h                       |  10 +
>   kernel/dma/lendable.c                         | 243 ++++++++++++++++++
>   mm/memblock.c                                 |  39 ++-
>   16 files changed, 630 insertions(+), 31 deletions(-)
>   create mode 100644 Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
>   create mode 100644 kernel/dma/contiguous.h
>   create mode 100644 kernel/dma/lendable.c
> 
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4


