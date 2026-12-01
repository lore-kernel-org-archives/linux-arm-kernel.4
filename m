Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5576B606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0mUpP8DN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZdlA7Ya
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5ioGfBK54xBAj7Vv4y+RvkMO+OM2JYQg34I2E7sMDLQ=; b=0mUpP8DN6xaHhv
	O2bfZ7pv9eZL7SC5CdSpox31cXOZDB98b4I0WqUgW4HiVYjFR1CPfPLGUbqt1NIkjbvjAF+bUEyiJ
	5/s8c9ucG9Na+mC9KSjKmk8lP1OIPRX77dAr95EV4U08y5SEWqSahfpe6dox7F0HlmLfA10ImsIBs
	SkI/lojqzwaVY6KXxscSGLM/1bIkzbymYQxJINFDaORFCwT3WgAWqL4DS2qbcvLr7jJfrW1DkqoeD
	EvIpdzaxzc+Ovd9DRHxhhewDndCuKHgMf1yI2rc4/KL5TrsyAtTOjPxv/PcLn6O6VNgfVTzjw3ItY
	XR3YuH0hyXS79jnDkXLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3E-00000006DJ1-07VF;
	Tue, 01 Dec 2026 01:53:00 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD34-00000006DDj-18Tj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:52:51 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so92728065e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089968; x=1796694768; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ioGfBK54xBAj7Vv4y+RvkMO+OM2JYQg34I2E7sMDLQ=;
        b=qZdlA7YaDS9NK2v/Uf+AE82SzLR9hJOghoUZIk3nhzIBdFychj9GtGXtAPacn2Md6V
         aoefSPotsLrGI07jXdH+kOMWNwsa5MHu5kMEHPUkL3UldodxIB0jvfDliAIlhpv632EC
         9pG7P++bre8loT1YsitsbbK2NoLxAi64nrV/78kQJneiN8rlXbsbEqCoeGqaj2Neh77v
         iq7zVZOY5THxrLI51gaYWjdnbBsHEAxv3T7KABhfTdLDgd9tlebinFKvlJnSKXhUfOoP
         7PC3fACSAO8VcQ2UpflMNrf8K15mj/cCsRXs/HP0z6bR992xheOVq7y0/wrvdq3Lec+2
         H4PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089968; x=1796694768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ioGfBK54xBAj7Vv4y+RvkMO+OM2JYQg34I2E7sMDLQ=;
        b=OZTxetjiI2kv5F6Q+91XCuRcXZIebq2UnTvpTl+EempAZuFhGZVVneBiNkG9OZf6SD
         MJQjcuTExpCZXMqxAQX4FezEFdV9CqRqWDLqu/NkJ47VHiHgbci7FmxF7EI3hYCP5vFU
         n3p6xYSLkVGTGHq3YWENekYEmaDDobr4R61bph7jcVjkim+X9TEJipdoEGkpZi0v+4ls
         U/5I9JssIlf43vJuuhGUcYfwWQ/NPyAAsda3uyOkrIQwyNFqEQLpZiVz+op8e8mHQ2NV
         cm0MU4Y1a9n0B9svBkcmMi+BE0veorP85r3u4ZTpu3Dp484LHdwbilQRVH5WA6C+zOyJ
         qW+w==
X-Gm-Message-State: APuU4Z+0D+UnCYQJU5XxJUkB/EhDY/Uuw1YZb4LWFn7p2GzkwVTJU9XH
	iVjTwAoiARCDFB63lFstqyAVOfWsHfsb9SNY6T2v93vvSHTuwSR3AkPjjKztugQiXXQUeTTs
X-Gm-Gg: AZFdTZcykDYYg7XkKMPQZ3QHU7iqJp5xj0a7jVfV6kRrbLmv3zimQeFP8YLSlAnP2oX
	nAl+DM3/CMzT9e9QQyVnz67AuDCA6rJ3+U/KHIKMznOPO4LW7rrjYBfm1QIH9hH8b4InlmpnWPt
	HDICtaPj1XFCf8AqBN6JRENvzfXqpPs+EQLeQJpkcjOrIYmSRdwrOinWdU9p7nfD5kdXBhteERb
	v+IQx0DpdaRQ2XGR5fGL9GTHmmrJ57iaoHYyi8AKuJKlF+2nSiaG/Qw5wNfP55YqWY0lLhbKf4N
	yE1agdQi0HHXPI7DFpN9K6YnS/fLBwEKWg3V/eXCybLW7zoS6oR5K1jiN3oPPOXT5j03UdOn7T8
	Bn1vSNYWL2uSEplRbpn+N5TBDEnEtIYmFiNe/LjibKIvvU8UScgHDNKZXq7mOJ9ivZosH316F7a
	aZShNvqtnRbc/ETsuFz30dXm9oWqqok4tr6aITickuB9lAh9MA3DkVteDdQGejRHbhIkNoLHETk
	R3SPw97t5yEzlZjHKr2tXonNJtyg1T8qTmd3hsz8Kfr+OMfmon+oqtQqbH0QrcH8bbpY8MniOiN
	R832tXd+9+m/5zNYg61QzSZep64Oh7oXHlVekg==
X-Received: by 2002:a05:600c:1911:b0:4ba:38a9:85e3 with SMTP id 5b1f17b1804b1-4bb8880eecbmr743857985e9.12.1796089968076;
        Mon, 30 Nov 2026 17:52:48 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:47 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 02/43] vmlinux.lds: Align page-aligned sections to PAGE_SIZE_MAX
Date: Tue,  1 Dec 2026 01:51:34 +0000
Message-ID: <20261201015240.1017259-3-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175250_388368_18F21EEF 
X-CRM114-Status: GOOD (  18.41  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

Data that must be page aligned is laid out at build time, so it cannot
be aligned to a PAGE_SIZE that is only known at boot.

Use PAGE_SIZE_MAX for the alignment in vmlinux.lds.h (init text, rodata,
nosave, BTF, bss, percpu and the other page-aligned sections), in
__page_aligned_data and __page_aligned_bss, and in
DECLARE/DEFINE_PER_CPU_PAGE_ALIGNED(). This keeps the data aligned for
whichever page size is selected at boot.

PAGE_SIZE_MAX equals PAGE_SIZE when the page size is fixed, so there is
no change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit bb504904abc5ead0ce74f9e9c7d868f4f13c3815)
---
 include/asm-generic/vmlinux.lds.h | 38 +++++++++++++++----------------
 include/linux/linkage.h           |  4 ++--
 include/linux/percpu-defs.h       |  4 ++--
 3 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index 3eb732942d69..2a86599cb620 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -13,7 +13,7 @@
  *	. = START;
  *	__init_begin = .;
  *	HEAD_TEXT_SECTION
- *	INIT_TEXT_SECTION(PAGE_SIZE)
+ *	INIT_TEXT_SECTION(PAGE_SIZE_MAX)
  *	INIT_DATA_SECTION(...)
  *	PERCPU_SECTION(CACHELINE_SIZE)
  *	__init_end = .;
@@ -23,7 +23,7 @@
  *	_etext = .;
  *
  *      _sdata = .;
- *	RO_DATA(PAGE_SIZE)
+ *	RO_DATA(PAGE_SIZE_MAX)
  *	RW_DATA(...)
  *	_edata = .;
  *
@@ -397,10 +397,10 @@
  * Data section helpers
  */
 #define NOSAVE_DATA							\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	__nosave_begin = .;						\
 	*(.data..nosave)						\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	__nosave_end = .;
 
 #define CACHE_HOT_DATA(align)						\
@@ -603,7 +603,7 @@
 		*(.text.unknown .text.unknown.*)			\
 		TEXT_SPLIT						\
 		TEXT_UNLIKELY						\
-		. = ALIGN(PAGE_SIZE);					\
+		. = ALIGN(PAGE_SIZE_MAX);				\
 		TEXT_HOT						\
 		*(TEXT_MAIN .text.fixup)				\
 		NOINSTR_TEXT						\
@@ -677,7 +677,7 @@
  */
 #ifdef CONFIG_DEBUG_INFO_BTF_INLINE
 #define BTF_INLINE							\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.BTF.inline : AT(ADDR(.BTF.inline) - LOAD_OFFSET) {		\
 		BOUNDED_SECTION_BY(.BTF.inline, _BTF_inline)		\
 	}
@@ -693,7 +693,7 @@
 #define BTF_LINK_SIZE	(64 - 4 + 32 + 4)
 #endif
 #define BTF_INLINE_LINK						\
-	. = ALIGN(PAGE_SIZE);					\
+	. = ALIGN(PAGE_SIZE_MAX);				\
 	.BTF.inline.link : AT(ADDR(.BTF.inline.link) - LOAD_OFFSET) { \
 		__start_BTF_inline_link = .;				\
 		BYTE(0)						\
@@ -706,13 +706,13 @@
 
 #ifdef CONFIG_DEBUG_INFO_BTF
 #define BTF								\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.BTF : AT(ADDR(.BTF) - LOAD_OFFSET) {				\
 		BOUNDED_SECTION_BY(.BTF, _BTF)				\
 	}								\
 	BTF_INLINE							\
 	BTF_INLINE_LINK						\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.BTF_ids : AT(ADDR(.BTF_ids) - LOAD_OFFSET) {			\
 		*(.BTF_ids)						\
 	}
@@ -807,9 +807,9 @@
 	. = ALIGN(bss_align);						\
 	.bss : AT(ADDR(.bss) - LOAD_OFFSET) {				\
 		BSS_FIRST_SECTIONS					\
-		. = ALIGN(PAGE_SIZE);					\
+		. = ALIGN(PAGE_SIZE_MAX);				\
 		*(.bss..page_aligned)					\
-		. = ALIGN(PAGE_SIZE);					\
+		. = ALIGN(PAGE_SIZE_MAX);				\
 		*(.dynbss)						\
 		*(BSS_MAIN)						\
 		*(COMMON)						\
@@ -1046,9 +1046,9 @@
  */
 #ifdef CONFIG_AMD_MEM_ENCRYPT
 #define PERCPU_DECRYPTED_SECTION					\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	*(.data..percpu..decrypted)					\
-	. = ALIGN(PAGE_SIZE);
+	. = ALIGN(PAGE_SIZE_MAX);
 #else
 #define PERCPU_DECRYPTED_SECTION
 #endif
@@ -1132,7 +1132,7 @@
  */
 #define PERCPU_INPUT(cacheline)						\
 	__per_cpu_start = .;						\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	*(.data..percpu..page_aligned)					\
 	. = ALIGN(cacheline);						\
 	__per_cpu_hot_start = .;					\
@@ -1156,7 +1156,7 @@
  * sharing between subsections for different purposes.
  */
 #define PERCPU_SECTION(cacheline)					\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.data..percpu	: AT(ADDR(.data..percpu) - LOAD_OFFSET) {	\
 		PERCPU_INPUT(cacheline)					\
 	}
@@ -1173,15 +1173,15 @@
  * All sections are combined in a single .data section.
  * The sections following CONSTRUCTORS are arranged so their
  * typical alignment matches.
- * A cacheline is typical/always less than a PAGE_SIZE so
+ * A cacheline is typical/always less than a PAGE_SIZE_MAX so
  * the sections that has this restriction (or similar)
- * is located before the ones requiring PAGE_SIZE alignment.
- * NOSAVE_DATA starts and ends with a PAGE_SIZE alignment which
+ * is located before the ones requiring PAGE_SIZE_MAX alignment.
+ * NOSAVE_DATA starts and ends with a PAGE_SIZE_MAX alignment which
  * matches the requirement of PAGE_ALIGNED_DATA.
  *
  * use 0 as page_align if page_aligned data is not used */
 #define RW_DATA(cacheline, pagealigned, inittask)			\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.data : AT(ADDR(.data) - LOAD_OFFSET) {				\
 		INIT_TASK_DATA(inittask)				\
 		NOSAVE_DATA						\
diff --git a/include/linux/linkage.h b/include/linux/linkage.h
index 53fe1f48fd28..3673440789c3 100644
--- a/include/linux/linkage.h
+++ b/include/linux/linkage.h
@@ -36,8 +36,8 @@
 		  __stringify(name))
 #endif
 
-#define __page_aligned_data	__section(".data..page_aligned") __aligned(PAGE_SIZE)
-#define __page_aligned_bss	__section(".bss..page_aligned") __aligned(PAGE_SIZE)
+#define __page_aligned_data	__section(".data..page_aligned") __aligned(PAGE_SIZE_MAX)
+#define __page_aligned_bss	__section(".bss..page_aligned") __aligned(PAGE_SIZE_MAX)
 
 #ifndef __bss_pgtbl
 #define __bss_pgtbl		__page_aligned_bss
diff --git a/include/linux/percpu-defs.h b/include/linux/percpu-defs.h
index dbe3267a0a13..9e15c10ca6a5 100644
--- a/include/linux/percpu-defs.h
+++ b/include/linux/percpu-defs.h
@@ -153,11 +153,11 @@
  */
 #define DECLARE_PER_CPU_PAGE_ALIGNED(type, name)			\
 	DECLARE_PER_CPU_SECTION(type, name, "..page_aligned")		\
-	__aligned(PAGE_SIZE)
+	__aligned(PAGE_SIZE_MAX)
 
 #define DEFINE_PER_CPU_PAGE_ALIGNED(type, name)				\
 	DEFINE_PER_CPU_SECTION(type, name, "..page_aligned")		\
-	__aligned(PAGE_SIZE)
+	__aligned(PAGE_SIZE_MAX)
 
 /*
  * Declaration/definition used for per-CPU variables that must be read mostly.

