Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840EA606A6B5
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 20:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UL65G8Os;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=p05yn5zP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8WYf9yaHla8tZ+S60HU6M9f/T6jFcZioGfZCkvkatw0=; b=UL65G8Os6eSA/P
	7+i3ZdKRQwrdX9lINVFkGgu2pgBnxJo8qQiWsZ5y7NBYn0+39v/fWU+ysFKKSBU9jqtSFphKD9hH4
	bmSmtUoR2zwnTYAv73Hg76XyVkR+Q+9YYpD+jQmJDDmwQX1vjPWsjfW+331CeAAozLk1QP+IfReDX
	Nf7kJwgce8SRrLS5rEAAWpJKOpsraLyOasPUmUzjCdZrHnMFgQC1bZNvSxJlXZoVVE72QD2UNJvdk
	rDSi3gBN7fbfaRUsL5363CMmI47HH/Uxrb5DKcF2Nh87hBEb2enDWmJlwmdejXPonug53YqV+67b2
	A+7X0IgOGrK91t5ILioQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhuv0-00000001HQ1-48IZ;
	Sun, 27 Dec 2026 20:32:39 +0000
Received: from smtpout.efficios.com ([2607:5300:400:ed00::31e5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhuux-00000001HOb-1uOb
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 20:32:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1798403550;
	bh=8WYf9yaHla8tZ+S60HU6M9f/T6jFcZioGfZCkvkatw0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=p05yn5zPLMceB0ej0Fr0+j2JfYQSdAuv5kLlOaxgXfS0cjr3YYe5nOeT3YTGrtrTf
	 Zrzzl90N0N8TTAvLOIslMPtb25R9DRkQuSZATO6NYAb+qE0GPPcF+p0LVoR3ANVyEi
	 10IV0uxnlfXAipkiRcgjvYnUXN6HJEmq7PcKNPwz56e6nxQdm6zcMmO/jDS6pblGAc
	 fA5rRUfIFblZEmGbJ79ojqGPnYfJOjmhWarxoyooZu4hNUDl075CHTtwlzIXjfhxfO
	 2FsDu3OcmaFodxt9JV8WhlqjKIuUsSC43F98h+lJFN3oqOtyVwQaEJZFLKekbfxMs7
	 hIncchbMurnyQ==
Received: from thinkos.internal.efficios.com (unknown [146.71.12.245])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jyB3f21wvzkb1;
	Sun, 27 Dec 2026 15:32:30 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alan Stern <stern@rowland.harvard.edu>,
	Andrea Parri <parri.andrea@gmail.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>,
	lkmm@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Helge Deller <deller@gmx.de>,
	linux-parisc@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>,
	Joel Fernandes <joelagnelf@nvidia.com>
Subject: [RFC PATCH 1/4] locking/barriers: Introduce smp_wmb__before_release()
Date: Sun, 27 Dec 2026 15:32:23 -0500
Message-ID: <09e0c91e1698a864e9bd9dea5aef5439d0677077.1798403086.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_123235_566317_10F3C642 
X-CRM114-Status: GOOD (  22.63  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A store-release orders the earlier accesses before itself. It does not
order them before the stores which come later. This matters when an object
is published with a store-release, and a later store of the same CPU
publishes it again through another pointer:

  obj->value = 42;
  smp_store_release(&a->next, obj);
  WRITE_ONCE(b->next, obj);

A CPU which finds the object through b->next may not see its value. The
updaters of the RCU lists and of the rbtree can do this.

An smp_wmb() before the store-release gives this order. But it would be a
second barrier on most architectures with weakly ordered stores, such as
powerpc and riscv. Their store-release already has a barrier before its
store, which also orders the later stores. x86, s390 and sparc keep stores
in order.

Only arm64 and parisc need more. Their store-release is a single store
instruction, which does not order the later stores.

Add smp_wmb__before_release() for this. It is a write barrier on arm64 and
parisc, and is empty on the other architectures.

On parisc, the store-release is an ordered store. A plain store is weakly
ordered, because the kernel does not set PSW[O]. The PA-RISC 2.0 manual
(appendix G) gives no order between an ordered store and a later weakly
ordered store.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org # v3.15+
---
 Documentation/memory-barriers.txt | 24 ++++++++++++++++++++++
 arch/arm64/include/asm/barrier.h  |  3 +++
 arch/parisc/include/asm/barrier.h |  6 ++++++
 include/asm-generic/barrier.h     | 33 +++++++++++++++++++++++++++++++
 scripts/checkpatch.pl             |  1 +
 5 files changed, 67 insertions(+)

diff --git a/Documentation/memory-barriers.txt b/Documentation/memory-barriers.txt
index 61b7317bcf2eb..b87dd7793e1d6 100644
--- a/Documentation/memory-barriers.txt
+++ b/Documentation/memory-barriers.txt
@@ -1884,6 +1884,30 @@ There are some more advanced barrier functions:
      compiler barrier in a UP compilation.
 
 
+ (*) smp_wmb__before_release();
+
+     This is for use just before a store-release, such as smp_store_release().
+     A store-release orders the earlier accesses before itself, but it does not
+     order them before the stores which come later.  With this barrier, the
+     earlier stores are also ordered before all the stores which come after the
+     store-release.
+
+     As an example, consider a piece of code that publishes an object, then
+     publishes it again through another pointer:
+
+	obj->value = 42;
+	smp_wmb__before_release();
+	smp_store_release(&a->next, obj);
+	WRITE_ONCE(b->next, obj);
+
+     A CPU which finds the object through b->next, and follows this pointer,
+     sees obj->value == 42.  Without the barrier, it may not.
+
+     This is an empty macro on the architectures whose store-release already
+     gives this order.  Always use it with a store-release: no order is
+     guaranteed without one.
+
+
  (*) smp_mb__before_atomic();
  (*) smp_mb__after_atomic();
 
diff --git a/arch/arm64/include/asm/barrier.h b/arch/arm64/include/asm/barrier.h
index 1f7a4908dca5f..ff0e5bcfec071 100644
--- a/arch/arm64/include/asm/barrier.h
+++ b/arch/arm64/include/asm/barrier.h
@@ -166,6 +166,9 @@ static __always_inline unsigned long __ternary_nospec_eq(unsigned long x,
 #define __smp_rmb()	dmb(ishld)
 #define __smp_wmb()	dmb(ishst)
 
+/* STLR does not order the stores which come after it. */
+#define __smp_wmb__before_release()	__smp_wmb()
+
 #define __smp_store_release(p, v)					\
 do {									\
 	typeof(p) __p = (p);						\
diff --git a/arch/parisc/include/asm/barrier.h b/arch/parisc/include/asm/barrier.h
index 519b1903c5ed3..6ea7c6b1382b2 100644
--- a/arch/parisc/include/asm/barrier.h
+++ b/arch/parisc/include/asm/barrier.h
@@ -30,6 +30,12 @@
 #define __smp_rmb()	mb()
 #define __smp_wmb()	mb()
 
+/*
+ * An ordered store does not order the weakly ordered stores which come after
+ * it (PA-RISC 2.0 Architecture, appendix G, "Ordering Requirements").
+ */
+#define __smp_wmb__before_release()	__smp_wmb()
+
 #define __smp_store_release(p, v)					\
 do {									\
 	typeof(p) __p = (p);						\
diff --git a/include/asm-generic/barrier.h b/include/asm-generic/barrier.h
index b99cb57dfcccc..0d6f07361e044 100644
--- a/include/asm-generic/barrier.h
+++ b/include/asm-generic/barrier.h
@@ -135,6 +135,16 @@
 #define __smp_mb__after_atomic()	__smp_mb()
 #endif
 
+/*
+ * Empty by default. The default is correct when __smp_store_release() has a
+ * barrier before its store, or when the architecture keeps stores in order.
+ * Define it as a write barrier when __smp_store_release() is a single store
+ * instruction which does not order the later stores.
+ */
+#ifndef __smp_wmb__before_release
+#define __smp_wmb__before_release()	do { } while (0)
+#endif
+
 #ifndef __smp_store_release
 #define __smp_store_release(p, v)					\
 do {									\
@@ -219,6 +229,29 @@ do {									\
 #define virt_store_release(p, v) do { kcsan_release(); __smp_store_release(p, v); } while (0)
 #define virt_load_acquire(p) __smp_load_acquire(p)
 
+/**
+ * smp_wmb__before_release() - Order later stores after earlier stores
+ *
+ * A store-release orders the earlier accesses before itself, but not before the
+ * stores which come later. Use this just before a store-release. The stores
+ * before it are then ordered before the store-release and before all the stores
+ * after the store-release.
+ *
+ * Use it to publish an object which a later store can publish again through
+ * another pointer.
+ *
+ * Always use it with a store-release: no order is guaranteed without one. A
+ * store between the two is ordered before the store-release, but not before the
+ * later stores.
+ */
+#ifndef smp_wmb__before_release
+#ifdef CONFIG_SMP
+#define smp_wmb__before_release()	do { kcsan_wmb(); __smp_wmb__before_release(); } while (0)
+#else
+#define smp_wmb__before_release()	do { } while (0)
+#endif
+#endif
+
 /**
  * smp_acquire__after_ctrl_dep() - Provide ACQUIRE ordering after a control dependency
  *
diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index b8b64f7201915..c796520b9571f 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -6771,6 +6771,7 @@ sub process {
 		my $barrier_stems = qr{
 			mb__before_atomic|
 			mb__after_atomic|
+			wmb__before_release|
 			store_release|
 			load_acquire|
 			store_mb|
-- 
2.47.3


