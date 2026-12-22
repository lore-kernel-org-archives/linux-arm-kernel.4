Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC17E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 23:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A5z4hcQh;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H/RlfaAy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Mt/WScwXx4PnEaJR5pKehtjsqHOSkiKlTYu2xR84UAc=; b=A5z4hcQhFcw4TXir3xC6NVfIyh
	NIMLDXDt+UK6VEiXepblqD5kzjp+MVVzBCDfAvTYQSZL0crxnrAhqYoATOGDM1ohX2Hhn4fu24QNU
	TQGFO5dx6MZSNet1yyKa0Kwa7XO098HXzcGFfvhLv+E9uHZ23D66tJube28IIlvwWYomqtDIgUO6H
	Ny42l3fHK/VkyTGjNjSsLfttUcCSaG7sIXFxVPfw6ve9bAE0b53PdyWmrRF4z6/nX5gG15BRW9xSh
	68a0GMHWGDqeGkulvYVGQgk95FE8sTRzDF4Tzlmr9H9bbMd7/A7UaPeapmvoVrLxlbx8l3CYPqRUH
	tgLGKPhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg91j-0000000Blfg-1mFr;
	Tue, 22 Dec 2026 23:12:15 +0000
Received: from mail-oi1-x245.google.com ([2607:f8b0:4864:20::245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg91g-0000000BlfH-1Izk
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 23:12:13 +0000
Received: by mail-oi1-x245.google.com with SMTP id 5614622812f47-4dc57e2a3f2so1679330b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 15:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797981130; x=1798585930; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mt/WScwXx4PnEaJR5pKehtjsqHOSkiKlTYu2xR84UAc=;
        b=H/RlfaAy06rsGz6409NCaO28d8Xg7ihL1UaQWJ7gWjetjxxbZ1dOnfhO743Ol9BdDX
         4qLXVz0lXwoNI+ceeVwlcCedCQ0axlJydVgS+PzrQtdqOiqXO7DVk0F71ggE+rhZ8brD
         CwUftqXSl0dxRjUrVRj/zs0it3TsmmCLlHa6296ankmYt/J7CK8PJ9qUWs7OUciFKLZs
         XOLZKqJKGzWqUMjiy6Vd8wKjgWuoqqVs1nBUc8V3hJRDOEZiUf2h4ChNFWQjxBaG6Wb3
         a3tIRxKJNoGduCeOqyGExIp3MEN4lvJP1lYmLNKOhvHGF9sjyxv8RcpaAvv0PQOVAbO7
         o09Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981130; x=1798585930;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mt/WScwXx4PnEaJR5pKehtjsqHOSkiKlTYu2xR84UAc=;
        b=1bE8yJ55LgC5uGPX7O2i50SD/PLCu5dveWnDTChZyA1eLnGnNv/FW3+0tJm6JrQqXs
         sJlAgZhet1c/CeS2o0N5YbdroVfWfflHOqKEUdcCXYBLd7DEiVPU2h/QVz1tOQfMgiTA
         IvMg0MlF+yMoVTft9FHG7jHRyT+wmdPDwrvnbnD9kPDGylnDABHmN9EOtYx3rmoZ7ZUp
         cu+aefEkQW1lkDxm5WFlfVWxiqYJsRf0rGi2ulHtG5S8FzL2GiGmvh5cGStMIUHy/BtX
         b65VgaZIFmzs2ia5MioOXq8px0UXDPq49932GXBwaatXNn8cYX7kniZE4T9P5IllVrVp
         tOJA==
X-Forwarded-Encrypted: i=1; AL+hErErE4qy+mWOdtEm+dJ6+/AWL+9lFJXZl1a8AiiMKP/JOQFGjoJhuX8W+UsZXb3fKPaz7Eltp0iskbp+5yGUxcmg@lists.infradead.org
X-Gm-Message-State: AB4q+uFhpBOHESmFmXVEvBzGOBkveG7W0j4oPNgsTmQE/VuZi0WyD5lp
	iPoO1bt1BDkAc827xCvj6Qs1UrwBOPOE5FqzVGyt1hKyN2LWuHaCvwVIuudh2cXGi5gW1xcLKpY
	y5s2qOA==
X-Received: from oacpl10.prod.google.com ([2002:a05:6871:d28a:b0:506:90b3:5c07])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c234:b0:586:73a8:c8df
 with SMTP id 5614622812f47-5899ebcbc9cmr3384243b6e.57.1797981130042; Tue, 22
 Dec 2026 15:12:10 -0800 (PST)
Date: Tue, 22 Dec 2026 23:12:06 +0000
In-Reply-To: <20261222001419.2966196-1-weihsu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222001419.2966196-1-weihsu@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222231206.482365-1-weihsu@google.com>
Subject: [PATCH v2] ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>, Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Wei-chung Hsu <weihsu@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_151212_392911_E8FE97AD 
X-CRM114-Status: GOOD (  13.79  )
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
X-Spam-Status: No, score=-28.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit af92793e52c3 ("slab: Introduce kmalloc_nolock() and
kfree_nolock().") introduced lockless slab allocation backed by 64-bit
freelist cmpxchg. BPF subsequently adopted kmalloc_nolock() for
bpf_timer and bpf_wq allocations in commit 5fb750e8a9ae ("bpf: Replace
bpf_map_kmalloc_node() with kmalloc_nolock() to allocate bpf_async_cb
structures."), for task and cgroup local storage in commit f484f4a3e058
("bpf: Replace bpf memory allocator with kmalloc_nolock() in local
storage"), and for socket and inode local storage in commit 5063e7758899
("bpf: Use kmalloc_nolock() universally in local storage").

On 32-bit ARM, mm/slab.h leaves system_has_freelist_aba undefined unless
both system_has_cmpxchg64 and CONFIG_HAVE_ALIGNED_STRUCT_PAGE are
enabled, so SLUB clears __CMPXCHG_DOUBLE and __kmalloc_nolock_noprof()
unconditionally returns NULL on non-debug caches. That breaks
kmalloc_nolock() callers (including BPF local storage, bpf_timer,
bpf_wq, and BPF program streams) on 32-bit ARM.

ARMv6K and ARMv7-A (!CONFIG_GENERIC_ATOMIC64, i.e., CPU_32v6K && !CPU_V6
&& !CPU_V7M && AEABI) already provide lock-free hardware 64-bit
ldrexd/strexd compare-exchange via arch_cmpxchg64_relaxed() in
arch/arm/include/asm/cmpxchg.h and already select
ARCH_HAVE_NMI_SAFE_CMPXCHG.

Define system_has_cmpxchg64() and select HAVE_ALIGNED_STRUCT_PAGE under
!CONFIG_GENERIC_ATOMIC64 (matching arch/arm/include/asm/atomic.h) so
SLUB enables __CMPXCHG_DOUBLE and native NMI-safe kmalloc_nolock().

struct page size impact (measured on ARMv7 multi_v7_defconfig):
- CONFIG_MEMCG=n, CONFIG_SLAB_OBJ_EXT=n: sizeof(struct page) stays
  32 bytes (already 8-byte aligned; 0 bytes overhead).
- CONFIG_MEMCG=y or CONFIG_SLAB_OBJ_EXT=y: sizeof(struct page) grows
  from 36 to 40 bytes (+4 bytes per 4 KiB page, or +1 MiB per GiB RAM).

Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
CONFIG_SLUB_KUNIT_TEST=y: slub_test passes (9 passed, 0 failed, 3
skipped; test_kmalloc_nolock_and_friends_kprobe: 16029/16029
kmalloc_nolock() allocations succeeded, 0 failures, 0 slab errors).
Verified Kconfig and compile-tested mm/slub.o across ARMv7 (ARM,
Thumb-2, UP, with/without CONFIG_MEMCG), ARMv6K (bcm2835_defconfig),
ARMv5 (multi_v5_defconfig), ARMv7-M (stm32_defconfig), and OABI
(assabet_defconfig).

Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Cc: stable@vger.kernel.org
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
Changes in v2:
- Use !GENERIC_ATOMIC64 in arch/arm/Kconfig and #ifndef CONFIG_GENERIC_ATOMIC64
  in arch/arm/include/asm/cmpxchg.h instead of duplicating the CPU_32v6K &&
  !CPU_V6 && AEABI condition (per bpf-ci AI review), matching asm/atomic.h.
- Point Fixes: tag to commit af92793e52c3 ("slab: Introduce kmalloc_nolock()
  and kfree_nolock().") so stable kernels back to 6.18.y pick up the fix,
  and clarify the progression of BPF kmalloc_nolock() commits in the
  commit message (per Sashiko AI review).
- Link to v1: https://lore.kernel.org/all/20261222001419.2966196-1-weihsu@google.com/

 arch/arm/Kconfig               | 1 +
 arch/arm/include/asm/cmpxchg.h | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 0cc289a71..aaa00cb42 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -82,6 +82,7 @@ config ARM
 	select GENERIC_SMP_IDLE_THREAD
 	select HARDIRQS_SW_RESEND
 	select HAS_IOPORT
+	select HAVE_ALIGNED_STRUCT_PAGE if !GENERIC_ATOMIC64
 	select HAVE_ARCH_AUDITSYSCALL if AEABI && !OABI_COMPAT
 	select HAVE_ARCH_BITREVERSE if (CPU_32v7M || CPU_32v7) && !CPU_32v6 && BITREVERSE
 	select HAVE_ARCH_JUMP_LABEL if !XIP_KERNEL && !CPU_ENDIAN_BE32 && MMU && (!PREEMPT_RT || !SMP)
diff --git a/arch/arm/include/asm/cmpxchg.h b/arch/arm/include/asm/cmpxchg.h
index 9beb64d30..d4b39d826 100644
--- a/arch/arm/include/asm/cmpxchg.h
+++ b/arch/arm/include/asm/cmpxchg.h
@@ -280,6 +280,10 @@ static inline unsigned long long __cmpxchg64(unsigned long long *ptr,
 
 #define arch_cmpxchg64_local(ptr, o, n) arch_cmpxchg64_relaxed((ptr), (o), (n))
 
+#ifndef CONFIG_GENERIC_ATOMIC64
+#define system_has_cmpxchg64()		1
+#endif
+
 #endif	/* __LINUX_ARM_ARCH__ >= 6 */
 
 #endif /* __ASM_ARM_CMPXCHG_H */
-- 
2.98.0.rc2.307.g244b56dba8-goog


