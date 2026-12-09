Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF89606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 18:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u7nXwfaK;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tl4WFICN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2bzdRrTiEEW1jAdPvkD1FPTGMDzXzF7PxBIC0WCwTpY=; b=u7nXwfaKsUhW94M9gwtNgnALi+
	11ocIRjTZPmvmFrwsVIEsURrf3844a+OlrZe4PmaTttw9ZkG8QkUBrvUe2QKXrimhgdG75AlANn3g
	1Tx8PFkBn0NGEEwm0g3X6/TdALW8QalChYWUd7S1Cw4J/CkRZOhtlR7IF1uvTzEh/yLN6sAGU+Z6l
	ePJblE9Zfu1n12Yei9/tHxEU7hZaL34chTKIMNtzYx3CbUDgbqEBH3qgNdWn34F9DnQdhoiiDpIUM
	1H784xxvRL2N8KWu56G7qd+4ZOwBlzkiXVA1m+YISNCRZuxSAJ9dIu27IAKz0uDFME0XBMmphgIuV
	8ZSRtlEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMbp-0000000Czby-01hP;
	Wed, 09 Dec 2026 18:41:45 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMbk-0000000CzbS-1ZQY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 18:41:42 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EF2861476;
	Wed,  9 Dec 2026 10:41:35 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F190C3F871;
	Wed,  9 Dec 2026 10:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796841698; bh=N6H5rLjMW9OoQlGOMGG1KOfI2R0eyxbw+myl/zMy5pQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=tl4WFICNWcq9r4L6oaF/3/C/eaDLXu7mGD7WHjAkKDRr9lEkBIb11GD14ZUCcRSzl
	 IhYZke4h6dp79dt1ct48KjtcAjz3N1ylA9G5CelQyGPN+SDsahGpgSPynGP6n97+OE
	 uFT0mF1bKXk6HPmYWAdS2CaRiFvK+xOt8v8iq1KU=
Date: Wed, 9 Dec 2026 18:41:34 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the
 compat vDSO
Message-ID: <axmg3oYcGYkp9Z0w@arm.com>
References: <20261209092740.1055831-1-fuad.tabba@linux.dev>
 <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_104140_793993_5207B4E7 
X-CRM114-Status: GOOD (  26.91  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 09:00:04AM -0800, Linus Torvalds wrote:
> On Wed, 9 Dec 2026 at 01:27, Fuad Tabba <fuad.tabba@linux.dev> wrote:
> >
> > Commit 41503c80bfc1 ("arm64/nospec: implement __ternary_nospec() and
> > __ternary_nospec_eq()") added two inline asm helpers to asm/barrier.h
> > that take operands with the "rZ" constraint. The compat vDSO includes
> > that header and is built as AArch32 code, for which clang rejects the
> > constraint:
> 
> Oh, interesting. I just copied the array_index_mask_nospec() case, but
> obviously with the zero register case.

We got lucky I guess with this function as it didn't reach gas in the
compat vDSO build.

> So I get the feeling that pretty much *everything* in that header
> should be protected by that
> 
>   #ifdef __aarch64__
> 
> Or maybe this should all be written as macros? I do note that almost
> everything else in that file is macros, but the new __ternary_nospec
> stuff copied the array_index_mask_nospec() case which isn't...
> 
> IOW, I'd like this to be a bit more consistent and logical - because
> the bug happened simply due to copying existing practice.

Not a strong preference but I think a guard would be easier, covering
array_index_mask_nospec(). Even if we turn those into macros, they don't
make sense for arm32 vDSO.

There was a time when we had vdso/compat_barrier.h. It's still around
but I don't think it has any effect as we ended up including
asm/barrier.h directly and its macros get expanded before the compat
one.

I think we should limit how much we include in the vdso, or at least the
compat one. Something like below (claude helped crafting it and
testing). Not a fan of the guard in asm/barrier.h but we could introduce
a generic vdso/barrier.h and include that instead of asm/barrier.h in
the vdso code. Anyway, the quick hack, without dedicated vdso/barrier.h:

-------------8<-------------------------
diff --git a/arch/arm64/include/asm/barrier.h b/arch/arm64/include/asm/barrier.h
index a81bcdcf12bf..052ee1b35263 100644
--- a/arch/arm64/include/asm/barrier.h
+++ b/arch/arm64/include/asm/barrier.h
@@ -9,6 +9,14 @@
 
 #ifndef __ASSEMBLER__
 
+#ifndef __aarch64__
+/*
+ * The compat vDSO is built as AArch32 code and includes this header via
+ * vdso/helpers.h. Only give it the AArch32 barriers.
+ */
+#include <asm/vdso/compat_barrier.h>
+#else /* __aarch64__ */
+
 #include <linux/kasan-checks.h>
 
 #include <asm/alternative-macros.h>
@@ -255,6 +263,8 @@ do {									\
 	(typeof(*ptr))VAL;						\
 })
 
+#endif /* __aarch64__ */
+
 #include <asm-generic/barrier.h>
 
 #endif	/* __ASSEMBLER__ */
diff --git a/arch/arm64/include/asm/vdso/compat_barrier.h b/arch/arm64/include/asm/vdso/compat_barrier.h
index d7ebe7ceefa0..eb8d001f4261 100644
--- a/arch/arm64/include/asm/vdso/compat_barrier.h
+++ b/arch/arm64/include/asm/vdso/compat_barrier.h
@@ -7,29 +7,19 @@
 
 #ifndef __ASSEMBLER__
 /*
- * Warning: This code is meant to be used from the compat vDSO only.
+ * Warning: This code is meant to be used from the compat vDSO only, via
+ * asm/barrier.h.
  */
-#ifdef __arch64__
+#ifdef __aarch64__
 #error This header is meant to be used with from the compat vDSO only
 #endif
 
-#ifdef dmb
-#undef dmb
-#endif
+#define isb()		asm volatile("isb" : : : "memory")
+#define dmb(opt)	asm volatile("dmb " #opt : : : "memory")
 
-#define dmb(option) __asm__ __volatile__ ("dmb " #option : : : "memory")
-
-#define aarch32_smp_mb()	dmb(ish)
-#define aarch32_smp_rmb()	dmb(ishld)
-#define aarch32_smp_wmb()	dmb(ishst)
-
-#undef smp_mb
-#undef smp_rmb
-#undef smp_wmb
-
-#define smp_mb()	aarch32_smp_mb()
-#define smp_rmb()	aarch32_smp_rmb()
-#define smp_wmb()	aarch32_smp_wmb()
+#define __smp_mb()	dmb(ish)
+#define __smp_rmb()	dmb(ishld)
+#define __smp_wmb()	dmb(ishst)
 
 #endif /* !__ASSEMBLER__ */
 
diff --git a/arch/arm64/include/asm/vdso/compat_gettimeofday.h b/arch/arm64/include/asm/vdso/compat_gettimeofday.h
index a03e34b572f1..9ff3f4e074ae 100644
--- a/arch/arm64/include/asm/vdso/compat_gettimeofday.h
+++ b/arch/arm64/include/asm/vdso/compat_gettimeofday.h
@@ -14,8 +14,6 @@
 #include <asm/unistd_compat_32.h>
 #include <asm/errno.h>
 
-#include <asm/vdso/compat_barrier.h>
-
 #define VDSO_HAS_CLOCK_GETRES		1
 
 #define BUILD_VDSO32			1
-------------8<-------------------------

-- 
Catalin

