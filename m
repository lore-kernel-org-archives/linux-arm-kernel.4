Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5916A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 00:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dkgUeOIq;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nHDMReLP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eh5duoE3jXveRhwNn/3WG2yAkrKsiU4a0dsV36c3qKU=; b=dkgUeOIqdsRZlMCReF5dveO54S
	8Bl1b5cR6d4/vRax+ZNcWkXj4Vy/wap1nQO47j74cYV/neGUv+ZTyqfFDVbjvnnccJrTJf6ftiaPq
	3iAdvBsQSDAtUMcoZFVmItUzE+Tn/GuSI/Af5styveOg0Rdk5KqrYYb5ZkubNW68+N/O0zQzRnzDM
	WPWm1ZUCq+uGyrM37AnDuCvoFeYs9/1mNIzAVsyoWHaJQmpWwkJSypYX+JGQwfKZu7EOadoYqWcht
	waW9oJSfQIWQJ9pKFxNd+v0rBFjVLzqOdoEMhR/yw7/JG6zkfGOEEFIkzQ/i7KKNS29k31rEFCDcw
	UJzkUrQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfnWM-00000009NJX-0pwC;
	Tue, 22 Dec 2026 00:14:26 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfnWK-00000009NJB-003w
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 00:14:25 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so324284eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 16:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797898462; x=1798503262; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eh5duoE3jXveRhwNn/3WG2yAkrKsiU4a0dsV36c3qKU=;
        b=nHDMReLP2t3m1Zv8n15TvetOtGgpAcOUyh4mnvMXeeQVawROLNEcAFQQQmprsyH3Nl
         ZUCKtT/MW7XQ+9PlRA9EiD9zpXDtXTTekzJVdO5dJYwSLIuylYklCwXOaOzBBtO1lMdV
         27FY46kqUzyKcE4rYOA7YCwOrZJqmEggllHwj5Y/le5uMUVL+fzMHVTII6hA7dUPIq9j
         OcZun3phF+4VTrBAcDbo8JxR1FW8qaA66OPZc1M9zc/ljQvUlcW+hSWlzQVGLeaN48fF
         0lk8i+NssJqF80LGKutj3bU9csGGHJpfwiWdpx00ZYXw+OR0DE3UkuO9BtjyAKqUfKCm
         jS8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898462; x=1798503262;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eh5duoE3jXveRhwNn/3WG2yAkrKsiU4a0dsV36c3qKU=;
        b=uL6qTiLghkMSXtp93d4EOVVRFQ3OnU5Qg+fOOdqF70KfG6yJ+J3NG1NFSVfahffytM
         XZGzjMnFlqxj6JtPCFw5aLZLXbMH27UJjKpIaHz6uYV6nnfKyyMLN/GWx1Apr15RCyEf
         Pea7WmlPYtABImk2krptqBBgu8DO2L3j1BVmYIb9vz3H5cFXYnrjlNuqlQxaDIMih7xK
         VYyVuRA4M04eWQz58FTAWINGl0CzMBytE5LrtTokB+mGXBrmxZyDsacyN28lzwaaMYvV
         iA7tLBkrkLi1TjUZXp7psBvPJ8CX0g8lKm+L36upj4FuXWDYQhcL/R0Hrqx8kzpnczFG
         o0UQ==
X-Forwarded-Encrypted: i=1; AL+hErG1hVQlIN7hvMP3KCOBrNq3cRsSTfFBKjGyqDuLM0Sbal/RUxgFfBwAzyXNwapZuAiJKl2Urh69fCUbmehnS0bO@lists.infradead.org
X-Gm-Message-State: AB4q+uGLcs9Inz483KmaBAydnklh3VpWoqz6VLRlvsU2r7C3IJ9tEaon
	80Z/SJNiipDDcAJIPCLD/onbxmY1MUIn7Z78SGn0fGcxzOc7MNjYYobJlUqe/SOvWYImqVobf08
	N42HK2w==
X-Received: from dybry4.prod.google.com ([2002:a05:7301:4d04:b0:386:9a0b:1f64])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:72cd:b0:378:1191:43ca
 with SMTP id 5a478bee46e88-38b182dd204mr313412eec.18.1797898461456; Mon, 21
 Dec 2026 16:14:21 -0800 (PST)
Date: Tue, 22 Dec 2026 00:14:19 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222001419.2966196-1-weihsu@google.com>
Subject: [PATCH] ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>, Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Wei-chung Hsu <weihsu@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_161424_069494_15FE5404 
X-CRM114-Status: GOOD (  11.31  )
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
X-Spam-Status: No, score=-28.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 5063e7758899 ("bpf: Use kmalloc_nolock() universally in local
storage") switched all BPF local storage allocations (socket, inode,
task, and cgroup storage) to kmalloc_nolock(), joining bpf_timer and
bpf_wq allocations in kernel/bpf/helpers.c.

On 32-bit ARM, mm/slab.h leaves system_has_freelist_aba undefined unless
both system_has_cmpxchg64 and CONFIG_HAVE_ALIGNED_STRUCT_PAGE are
enabled, so SLUB clears __CMPXCHG_DOUBLE and __kmalloc_nolock_noprof()
unconditionally returns NULL on non-debug caches. That breaks
kmalloc_nolock() callers (including BPF_MAP_TYPE_SK_STORAGE, bpf_timer,
and bpf_wq) on 32-bit ARM.

ARMv6K and ARMv7-A (CONFIG_CPU_32v6K && !CONFIG_CPU_V6 && CONFIG_AEABI)
already provide lock-free hardware 64-bit ldrexd/strexd compare-exchange
via arch_cmpxchg64_relaxed() in arch/arm/include/asm/cmpxchg.h and
already select ARCH_HAVE_NMI_SAFE_CMPXCHG. Guarding with
CPU_32v6K && !CPU_V6 && AEABI matches the exact inverse of
CONFIG_GENERIC_ATOMIC64 in arch/arm/Kconfig.

Define system_has_cmpxchg64() and select HAVE_ALIGNED_STRUCT_PAGE under
CPU_32v6K && !CPU_V6 && AEABI so SLUB enables __CMPXCHG_DOUBLE and
native NMI-safe kmalloc_nolock().

struct page size impact (measured on ARMv7 multi_v7_defconfig):
- CONFIG_MEMCG=n, CONFIG_SLAB_OBJ_EXT=n: sizeof(struct page) stays
  32 bytes (already 8-byte aligned; 0 bytes overhead).
- CONFIG_MEMCG=y or CONFIG_SLAB_OBJ_EXT=y: sizeof(struct page) grows
  from 36 to 40 bytes (+4 bytes per 4 KiB page, or +1 MiB per GiB RAM).

Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
CONFIG_SLUB_KUNIT_TEST=y: slub_test passes (9 passed, 0 failed, 3
skipped; test_kmalloc_nolock_and_friends_kprobe: 16029/16029
kmalloc_nolock() allocations succeeded, 0 failures, 0 slab errors).
Compile-tested mm/slub.o across ARMv7 (ARM, Thumb-2, UP, with/without
CONFIG_MEMCG), ARMv5 (multi_v5_defconfig), and OABI (assabet_defconfig).

Fixes: 5063e7758899 ("bpf: Use kmalloc_nolock() universally in local storage")
Cc: stable@vger.kernel.org
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
 arch/arm/Kconfig               | 1 +
 arch/arm/include/asm/cmpxchg.h | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 0cc289a71..fb65649eb 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -82,6 +82,7 @@ config ARM
 	select GENERIC_SMP_IDLE_THREAD
 	select HARDIRQS_SW_RESEND
 	select HAS_IOPORT
+	select HAVE_ALIGNED_STRUCT_PAGE if CPU_32v6K && !CPU_V6 && AEABI
 	select HAVE_ARCH_AUDITSYSCALL if AEABI && !OABI_COMPAT
 	select HAVE_ARCH_BITREVERSE if (CPU_32v7M || CPU_32v7) && !CPU_32v6 && BITREVERSE
 	select HAVE_ARCH_JUMP_LABEL if !XIP_KERNEL && !CPU_ENDIAN_BE32 && MMU && (!PREEMPT_RT || !SMP)
diff --git a/arch/arm/include/asm/cmpxchg.h b/arch/arm/include/asm/cmpxchg.h
index 9beb64d30..35e86ea2d 100644
--- a/arch/arm/include/asm/cmpxchg.h
+++ b/arch/arm/include/asm/cmpxchg.h
@@ -280,6 +280,10 @@ static inline unsigned long long __cmpxchg64(unsigned long long *ptr,
 
 #define arch_cmpxchg64_local(ptr, o, n) arch_cmpxchg64_relaxed((ptr), (o), (n))
 
+#if defined(CONFIG_CPU_32v6K) && !defined(CONFIG_CPU_V6) && defined(CONFIG_AEABI)
+#define system_has_cmpxchg64()		1
+#endif
+
 #endif	/* __LINUX_ARM_ARCH__ >= 6 */
 
 #endif /* __ASM_ARM_CMPXCHG_H */
-- 
2.98.0.rc2.307.g244b56dba8-goog


