Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83183606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X3CYK+TW;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RaIGL4bk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zBVRINbexuWRlJ2nNz6HHVqYJs1H9HshBzgzHF4brlU=; b=X3CYK+TWI6fei4GrbZurEWtyXK
	6pd/gU57KwKn5CdMYM5OGDizW/bih6c6xNfqUMTPhSIzghjMRNYmAfeU8tds+JSvZuWfeVv3ZU2PP
	hohpsqkePPpsuzjpZG8N8YnjTf6xJtv2fYs77ODuFPJdOVAkpCYDV3Keca8Q+r6BJYwMKj7CLexLU
	2PPc4JgvkZWP00bv7Ifp4O/LEv0D+/eC42CNYRAvg+slKaNDv7jacFo3T0NLa2Efe3cz0H84F6/tH
	eYbdPb86Zz1cvvoasAyo0eW7w+is6yPAFigDpRp0XH5W7GYJKJps9Y8p2l3bXwAYDotLSil4C1Vac
	5aiJsLTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawe6-00000009Jb2-2KJN;
	Tue, 08 Dec 2026 14:58:32 +0000
Received: from mail-ej1-x645.google.com ([2a00:1450:4864:20::645])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawdk-00000009JLM-2qMR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:58:05 +0000
Received: by mail-ej1-x645.google.com with SMTP id a640c23a62f3a-c514c051a65so422969466b.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 06:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741874; x=1797346674; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zBVRINbexuWRlJ2nNz6HHVqYJs1H9HshBzgzHF4brlU=;
        b=RaIGL4bkWBhbaHZZ32ZSOvTKAYT9+RXnCJz8xiw8X2DekvZsMPQjrWQ/uZEX3d3VH1
         ICzW+bMJ3HCoPlG5fuKndTLUPwy4oYpddaPwqj4s0DpOz/MPhjlZCwXuTwG9RMhE/cH6
         6Q1hBup/4pGMKVWvJvEEnMgzhKTTnMRY/0Ps09GzYeKhhuK9p/pwG1E0Bk+/NwCAh/g+
         gMMcYaNdtKDcV85cUa8jlwldVUGSdo8Jtc1OXBxF8jm/QujHb+WW6AsNdl+SnHOgz2f3
         FlqT5CSA3GR/gO15sLYcC3/w+0ZUKkiESuQO6bdwVkzBNyEhqqMejmy6+hAg2DmPIibf
         unkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741874; x=1797346674;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBVRINbexuWRlJ2nNz6HHVqYJs1H9HshBzgzHF4brlU=;
        b=f9K+uYLjanQsyOpSsGWdyhROqAkCGCdUjKt9N+ZdnClWh1CFTEp2FMxxtNNdmKbny4
         c5tJp5aD4lIhKBXD3cVFevxBQ6G4P1yaZUTxoB4Vc7QnGKFvGyHIq4SuhFL/6VPtNjg+
         zUqSsw6gM3NUydTiFNFCe1LsVcpJ7kOE5dqtDgzQFryCmm9Xszq6RgphYMQaeUImLfrw
         MFhRWVLmyQGOMF21ysZoFDye/vBVYJkqXN0c4USxNa0W7oRCZ5SsYFOMt3uNpXHYIFZO
         Np92kAVD5qniMhWRvhZtNdH2jQJIgoRWa8qWwz0+xgYcjQd0qHaf0/t/YmLrnYPHKQKd
         jqsw==
X-Forwarded-Encrypted: i=1; AL+hErEkb1rVtpop5xmbKn//xQu9fDH2SVbMc6b2UpMfS5sBK4b90utKcSI2QftRV1xauibN43AYDe2XYdk944ikLdsH@lists.infradead.org
X-Gm-Message-State: APuU4Z/WT9lXKPQenpn4nlHiYdzm+ztIDhtXFa1ih4QuDYOikbwqm6La
	dwEgDg+fcN5sASAAS++Kwr4oPjsHwvU2FjLwRUANc6ex1hQi+fWoF/X1ipOWjHx3heyAxYgWfsf
	iJA==
X-Received: from ejbwr9.prod.google.com ([2002:a17:907:7009:b0:c54:2c97:fdb4])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3d89:b0:c55:8652:d131
 with SMTP id a640c23a62f3a-c558652d5fcmr131780066b.10.1796741873718; Tue, 08
 Dec 2026 06:57:53 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:54 +0100
In-Reply-To: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261208-mte-better-tco-v1-8-58c53f87610a@google.com>
Subject: [PATCH 8/8] arm64: Move arch_suppress_tag_checks*() to kasan.h
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_065801_840983_E7273529 
X-CRM114-Status: GOOD (  14.74  )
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
X-Spam-Status: No, score=-27.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit e34f1e2ee098 ("kasan: drop empty tagging-related defines"),
the workaround using the macro indrection isn't necessary anymore and
KASAN helpers can be declared as proper C functions so do so.

Move them out of memory.h and into the KASAN-specific header. Get rid of
the !IS_ENABLED(CONFIG_KASAN_HW_TAGS) and ALTERNATIVE(ARM64_MTE), since
both were unnecessary as HW_TAGS is always true when the symbols are
called and ARM64_MTE is always available when HW_TAGS is in use.

Note that we select kasan.h over mte-kasan.h, as the first step of a
migration away from the latter, which violates the standard mm<-->arch
isolation split (note that mm/kasan/kasan.h directly includes it) and
also leaks into the rest of arm64 (see mte.c and mte.h depending on it,
making most of arm64 depend on it transiently). Having KASAN arch
routines in asm/kasan.h solves both of these issues.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/kasan.h     | 15 +++++++++++++++
 arch/arm64/include/asm/memory.h    |  2 --
 arch/arm64/include/asm/mte-kasan.h | 22 ----------------------
 3 files changed, 15 insertions(+), 24 deletions(-)

diff --git a/arch/arm64/include/asm/kasan.h b/arch/arm64/include/asm/kasan.=
h
index b167e9d3da91..4f40401a0647 100644
--- a/arch/arm64/include/asm/kasan.h
+++ b/arch/arm64/include/asm/kasan.h
@@ -8,6 +8,7 @@
 #include <asm/memory.h>
 #include <asm/mte-kasan.h>
 #include <asm/pgtable-types.h>
+#include <asm/sysreg.h>
=20
 #define arch_kasan_set_tag(addr, tag)	__tag_set(addr, tag)
 #define arch_kasan_reset_tag(addr)	__tag_reset(addr)
@@ -22,5 +23,19 @@ void kasan_init(void);
 static inline void kasan_init(void) { }
 #endif
=20
+#ifdef CONFIG_KASAN_HW_TAGS
+
+static inline void arch_suppress_tag_checks_start(void)
+{
+	set_pstate_tco(1);
+}
+
+static inline void arch_suppress_tag_checks_stop(void)
+{
+	set_pstate_tco(0);
+}
+
+#endif /* CONFIG_KASAN_HW_TAGS */
+
 #endif
 #endif
diff --git a/arch/arm64/include/asm/memory.h b/arch/arm64/include/asm/memor=
y.h
index a2b7a33966ff..4d11e41aeb87 100644
--- a/arch/arm64/include/asm/memory.h
+++ b/arch/arm64/include/asm/memory.h
@@ -314,8 +314,6 @@ static inline const void *__tag_set(const void *addr, u=
8 tag)
 #define arch_enable_tag_checks_async()		mte_enable_kernel_async()
 #define arch_enable_tag_checks_asymm()		mte_enable_kernel_asymm()
 #define arch_enable_tag_checks_write_only()	mte_enable_kernel_store_only()
-#define arch_suppress_tag_checks_start()	mte_enable_tco()
-#define arch_suppress_tag_checks_stop()		mte_disable_tco()
 #define arch_force_async_tag_fault()		mte_check_tfsr_exit()
 #define arch_get_random_tag()			mte_get_random_tag()
 #define arch_get_mem_tag(addr)			mte_get_mem_tag(addr)
diff --git a/arch/arm64/include/asm/mte-kasan.h b/arch/arm64/include/asm/mt=
e-kasan.h
index 5a10ec2ac6f9..e69d75a3359d 100644
--- a/arch/arm64/include/asm/mte-kasan.h
+++ b/arch/arm64/include/asm/mte-kasan.h
@@ -34,20 +34,6 @@ static inline bool system_uses_mte_async_or_asymm_mode(v=
oid)
=20
 #ifdef CONFIG_ARM64_MTE
=20
-static inline void mte_disable_tco(void)
-{
-	if (!IS_ENABLED(CONFIG_KASAN_HW_TAGS))
-		return;
-	asm volatile(ALTERNATIVE("nop", SET_PSTATE_TCO(0), ARM64_MTE));
-}
-
-static inline void mte_enable_tco(void)
-{
-	if (!IS_ENABLED(CONFIG_KASAN_HW_TAGS))
-		return;
-	asm volatile(ALTERNATIVE("nop", SET_PSTATE_TCO(1), ARM64_MTE));
-}
-
 /*
  * These functions are meant to be only used from KASAN runtime through
  * the arch_*() interface defined in asm/memory.h.
@@ -172,14 +158,6 @@ int mte_enable_kernel_store_only(void);
=20
 #else /* CONFIG_ARM64_MTE */
=20
-static inline void mte_disable_tco(void)
-{
-}
-
-static inline void mte_enable_tco(void)
-{
-}
-
 static inline u8 mte_get_ptr_tag(void *ptr)
 {
 	return 0xFF;

--=20
2.56.1.987.g2ec0ab4260-goog


