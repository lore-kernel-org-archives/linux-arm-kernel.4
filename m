Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30396606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bVilO509;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0vNocK5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d2V/Yb04V/EqdD2jG6y+/m8OGD7evQGCvSRZMIbJkJs=; b=bVilO509HmGPdM
	LAEOw5NGHGEtT44u1Eh8viae8mT2WWFOMUAg8xlZU7PHxRGmvvDpar6THWc7Bs5w2QinIRmU01dTp
	IJc/ZBINcuFHPQODMymeNYFjk+ZwIBSlhn8iZHcCi7mUqbgLvanHSkBA0OWk9QTUl67tl1cQScMpq
	ojDc6QhKJYHuvGEobX0rkZyVAu86Zi6N/t/dgXae7ApULJEvsrrbOzpopKaEeLhW+3qNVnjGltYMH
	R6o+IslczVN+/e0r0ey+7kzRExHWhazJs1Z/OKsYOVe/layHJaqtkbnBSApALkabhGq0a7IzW8E0G
	DL32aRWSOURTjiGIeqUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2ct-0000000AOF2-2szr;
	Tue, 08 Dec 2026 21:21:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2ch-0000000AOCl-3SkI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 21:21:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 90601453FA;
	Tue,  8 Dec 2026 21:21:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21F9E1F00A18;
	Tue,  8 Dec 2026 21:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764879;
	bh=d2V/Yb04V/EqdD2jG6y+/m8OGD7evQGCvSRZMIbJkJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B0vNocK52nwfGFy6rmFFENax/aR9WqjpqFCqfLZ1ymVCeMT7H4w9JC5l8x7LXQTZv
	 qlJ06QbbomRXCChlMR8HCtVWdSSc/WXwneQd6pU5AvuPev4+ZEHan1mr6iQqq2QkA+
	 XOvg7ED98fB+OnrW4mZCtex0+fnjd4edOh2VjE4OVnKF5HioGM4wBslWQmsWvHk+jl
	 WX4IfoxVCCOsfkkvTAAx2BkAUG4eUpZr3pN6ICzz8RxGBqNw9uf57k6Hwz3CRCU6XL
	 Jk8kmVQU/zFLSNayvCk/RczK8dGYSbFTdcFdWG0yYnrfAzCitv7gXd+NoP6lcTZwiY
	 uuEaNKDnAIl+g==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	live-patching@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	ojeda@kernel.org,
	david.laight.linux@gmail.com,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v4 07/31] arm64: Make the percpu and cmpxchg helpers __always_inline
Date: Tue,  8 Dec 2026 13:19:59 -0800
Message-ID: <20261208212023.2149318-8-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208212023.2149318-1-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64, the this_cpu_*() operations are implemented by the
__percpu_*() helpers in <asm/percpu.h>, raw_cpu_ptr() reads the per-CPU
offset with __kern_my_cpu_offset(), and cmpxchg() and xchg() end in the
__cmpxchg_case_*() and __xchg_case_*() helpers in <asm/cmpxchg.h>.
These are plain inline functions. Code that must not be traced uses
them:

 - __bpf_spin_lock() calls queued_spin_lock(), which takes the lock with
   atomic_try_cmpxchg_acquire(), and unit_free() in bpf_mem_alloc calls
   llist_add(), which uses try_cmpxchg();

 - __bpf_tramp_enter() and __bpf_tramp_exit() call percpu_ref_get()
   and percpu_ref_put(), which use this_cpu_add() and this_cpu_sub();

 - __srcu_read_lock_fast() and __srcu_read_unlock_fast(), used by
   tracepoints and by rcu_read_lock_trace() in the BPF trampoline, use
   this_cpu_inc();

 - __migrate_disable() and __migrate_enable(), called by the BPF
   trampoline before the recursion check, use arch_raw_cpu_ptr().

An out-of-line copy of any of these helpers is untraced only because
inline implies notrace. Make them __always_inline, which implies
notrace, together with __cmpxchg128*() and __cmpwait_case_*() in
<asm/cmpxchg.h>. No functional change.

Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/arm64/include/asm/cmpxchg.h | 18 ++++++++++--------
 arch/arm64/include/asm/percpu.h  | 17 +++++++++--------
 2 files changed, 19 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/include/asm/cmpxchg.h b/arch/arm64/include/asm/cmpxchg.h
index 6cf3cd6873f5..b8707f052bbf 100644
--- a/arch/arm64/include/asm/cmpxchg.h
+++ b/arch/arm64/include/asm/cmpxchg.h
@@ -19,7 +19,8 @@
  * acquire+release for the latter.
  */
 #define __XCHG_CASE(w, sfx, name, sz, mb, nop_lse, acq, acq_lse, rel, cl)	\
-static inline u##sz __xchg_case_##name##sz(u##sz x, volatile void *ptr)		\
+static __always_inline u##sz							\
+__xchg_case_##name##sz(u##sz x, volatile void *ptr)				\
 {										\
 	u##sz ret;								\
 	unsigned long tmp;							\
@@ -104,9 +105,10 @@ __XCHG_GEN(_mb)
 #define arch_xchg(...)		__xchg_wrapper( _mb, __VA_ARGS__)
 
 #define __CMPXCHG_CASE(name, sz)			\
-static inline u##sz __cmpxchg_case_##name##sz(volatile void *ptr,	\
-					      u##sz old,		\
-					      u##sz new)		\
+static __always_inline u##sz						\
+__cmpxchg_case_##name##sz(volatile void *ptr,				\
+			  u##sz old,					\
+			  u##sz new)					\
 {									\
 	return __lse_ll_sc_body(_cmpxchg_case_##name##sz,		\
 				ptr, old, new);				\
@@ -132,8 +134,8 @@ __CMPXCHG_CASE(mb_, 64)
 #undef __CMPXCHG_CASE
 
 #define __CMPXCHG128(name)						\
-static inline u128 __cmpxchg128##name(volatile u128 *ptr,		\
-				      u128 old, u128 new)		\
+static __always_inline u128 __cmpxchg128##name(volatile u128 *ptr,	\
+					       u128 old, u128 new)	\
 {									\
 	return __lse_ll_sc_body(_cmpxchg128##name,			\
 				ptr, old, new);				\
@@ -211,8 +213,8 @@ __CMPXCHG_GEN(_mb)
 })
 
 #define __CMPWAIT_CASE(w, sfx, sz)					\
-static inline void __cmpwait_case_##sz(volatile void *ptr,		\
-				       unsigned long val)		\
+static __always_inline void __cmpwait_case_##sz(volatile void *ptr,	\
+						unsigned long val)	\
 {									\
 	unsigned long tmp;						\
 									\
diff --git a/arch/arm64/include/asm/percpu.h b/arch/arm64/include/asm/percpu.h
index 3cc316091d66..a0412d7e7a68 100644
--- a/arch/arm64/include/asm/percpu.h
+++ b/arch/arm64/include/asm/percpu.h
@@ -37,7 +37,7 @@ static inline unsigned long __hyp_my_cpu_offset(void)
 		    "mrs " dst ", tpidr_el2",				\
 		       ARM64_HAS_VIRT_HOST_EXTN)
 
-static inline unsigned long __kern_my_cpu_offset(void)
+static __always_inline unsigned long __kern_my_cpu_offset(void)
 {
 	unsigned long off;
 
@@ -129,7 +129,7 @@ static inline unsigned long __kern_my_cpu_offset(void)
 #endif
 
 #define PERCPU_RW_OPS(w, sfx, sz)						\
-static inline unsigned long __percpu_read_##sz(void __percpu *pcp)		\
+static __always_inline unsigned long __percpu_read_##sz(void __percpu *pcp)	\
 {										\
 	u16 *gprs = &current_thread_info()->pcpu_gprs;				\
 	unsigned long off;							\
@@ -149,7 +149,8 @@ static inline unsigned long __percpu_read_##sz(void __percpu *pcp)		\
 	return val;								\
 }										\
 										\
-static inline void __percpu_write_##sz(void __percpu *pcp, unsigned long val)	\
+static __always_inline void							\
+__percpu_write_##sz(void __percpu *pcp, unsigned long val)			\
 {										\
 	u16 *gprs = &current_thread_info()->pcpu_gprs;				\
 	unsigned long off;							\
@@ -167,7 +168,7 @@ static inline void __percpu_write_##sz(void __percpu *pcp, unsigned long val)	\
 }
 
 #define __PERCPU_OP_CASE(w, sfx, name, sz, op_llsc, op_lse)		\
-static inline void							\
+static __always_inline void						\
 __percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
 {									\
 	u16 *gprs = &current_thread_info()->pcpu_gprs;			\
@@ -200,7 +201,7 @@ __percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
 }
 
 #define __PERCPU_RET_OP_CASE(w, sfx, name, sz, op_llsc, op_lse)		\
-static inline u##sz							\
+static __always_inline u##sz						\
 __percpu_##name##_return_case_##sz(void __percpu *pcp, unsigned long val)	\
 {									\
 	u16 *gprs = &current_thread_info()->pcpu_gprs;			\
@@ -270,7 +271,7 @@ PERCPU_RET_OP(add, add, ldadd)
 #undef PERCPU_RET_OP
 
 #define PERCPU_XCHG_OP(w, sfx, sz)					\
-static inline unsigned long						\
+static __always_inline unsigned long					\
 __percpu_xchg_case_##sz(void __percpu *pcp, u##sz val)			\
 {									\
 	u16 *gprs = &current_thread_info()->pcpu_gprs;			\
@@ -307,7 +308,7 @@ __percpu_xchg_case_##sz(void __percpu *pcp, u##sz val)			\
 }
 
 #define PERCPU_CMPXCHG_OP(w, sfx, sz)					\
-static inline unsigned long						\
+static __always_inline unsigned long					\
 __percpu_cmpxchg_case_##sz(void __percpu *pcp,				\
 			   u##sz old,					\
 			   u##sz new)					\
@@ -463,7 +464,7 @@ PERCPU_CMPXCHG_OP(x,  , 64)
 
 #define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
 
-static inline u128
+static __always_inline u128
 __percpu_cmpxchg_128(void __percpu *pcp, u128 old, u128 new)
 {
 	u16 *gprs = &current_thread_info()->pcpu_gprs;
-- 
2.53.1-Meta


