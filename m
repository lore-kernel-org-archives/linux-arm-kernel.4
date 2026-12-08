Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1354606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H2p+hRLF;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SnCXRQSc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4hk6N2lX8gV2+a55LDiz94YXnoEEMecL5hd+JoQvqVU=; b=H2p+hRLFXD2zAUiTxTlcx2/Hsn
	20z9UPGVviQYhUaIsPgJdHZ+kb54hgm8iKnOQeOJF2wjMFSP+qyAujBzMMM7lrgK/4dbdjT3mSZna
	q7RjcrXbgt2Lv55OLglXaahiatTTmq1wcPu9aYx7mm2LX+t+UVq0JduXknyTOBDAW9C3gqq/8Cf0m
	P5OjSWgOUdtCWc3H8T0hjeY2nfwsr6nXWpBEUWClKqdB4/sKfq3VtMK47Tb7LQnhdZjAxNIrQBlYr
	5DLvTjG6GUH2/Z56npd4ekawhtsVQT986QlRXi8NnzvYjmFfyQwMij+fD2WBGP6qTqNxuDG6go2ex
	Q6Fjab0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawe6-00000009JaO-0RaY;
	Tue, 08 Dec 2026 14:58:22 +0000
Received: from mail-ej1-x645.google.com ([2a00:1450:4864:20::645])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawdg-00000009JKK-0ine
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:58:05 +0000
Received: by mail-ej1-x645.google.com with SMTP id a640c23a62f3a-c542cf1dd12so315358866b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 06:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741871; x=1797346671; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4hk6N2lX8gV2+a55LDiz94YXnoEEMecL5hd+JoQvqVU=;
        b=SnCXRQSc4Dr96AHqi4kQ+iutnnvx8FUcil2lwvAMxCKxG1Eby9l9SkLvlOkcOySirJ
         CrVwJ2HTczYeongKKbAZS6WTkiBr8btLou1kGutjTpuxK3zpgN5ii1vqsXhC8ILNUFt2
         pYkjNCcY7Hq+Efda5fKvbr6in7Suo3rQg2RPnjUWI5PCow7vfnQ86900oVN9IAOu7lY/
         UiD29rEpfZTXwuOcAVAZNNT1N9jQPBIHCRi9v2TjCjt6cSeEnn3chMosL4RYjWoX4llK
         YjkLLXjwNuNjGalLYKfOGgYHSjn4MnA+6Fhz6+F7SV1suQZZiRMyoSDmkNDeWk34ZSEJ
         kbsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741871; x=1797346671;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hk6N2lX8gV2+a55LDiz94YXnoEEMecL5hd+JoQvqVU=;
        b=Mc6zzyPbwSkbRBj0EF+c3BhCfJQw+U9IGOgPDOWY6+K4InKycRNs+PL0OvXb+JRuc9
         GZSh6cI5/mQeuUy371ysnBQZNRcWI6fdkNl7JZ2M4lZVPYNtJN3+Q0B733JI0Jkp+9Mb
         NP9AH+tXFEstwF5PAgtYAJnzRacfYTZj85LgIYrDPMHb1DUelwpL7IcpIWzdyBd4mAZ8
         VIIVTtKElBmhVbtlShRg4SHuCQ5BFfLIrdYflFZjRJ4wgx+kjf34ed7yMB10ZlIL1djt
         aKPucQ6ZInVlo8QheIzg0mjuaPvCFkhmoyHGgDUWTPBVNxqTiqdeed0WUbPTitpF/9Po
         CdLQ==
X-Forwarded-Encrypted: i=1; AL+hErGiHFOZSsKJb3bMD24O3Vg9xBfZIVn0pq0B4w4iiBYdstsaTN55kWmLsZT3f6TKNeK5CpRsKEBy+G7sH4a0PNzf@lists.infradead.org
X-Gm-Message-State: APuU4Z8L4XnH2dVI1ip9zvpmPCjkxwHopdZvGfG6mRDU/Z8KjB2oOYMz
	JWg7qx7EH+Q5r5gujIey7YStWpxlSG8oiEwS+OoFrYRjiGozku2T+mucbrbMXAMsNnVqLSihTKV
	czg==
X-Received: from ejbgx21.prod.google.com ([2002:a17:906:f1d5:b0:c52:6baa:3945])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:9c8a:b0:c40:b59:f
 with SMTP id a640c23a62f3a-c5262542f24mr897973066b.47.1796741871360; Tue, 08
 Dec 2026 06:57:51 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:52 +0100
In-Reply-To: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261208-mte-better-tco-v1-6-58c53f87610a@google.com>
Subject: [PATCH 6/8] arm64: Check MTE state only once in nofault access
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_065801_732503_A8C40557 
X-CRM114-Status: GOOD (  20.36  )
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

Only check system_uses_mte_async_or_asymm_mode() once per use of the
__{get,put}_kernel_nofault() macros: if true, unconditionally set TCO
without any superfluous ALTERNATIVE(ARM64_MTE).

This shrinks the generated code, simplifies the macro, and improves code
correctness (no theoretical race between completion of the macro and
updates to the static branches) and readability.

Mark the MSR as clobbering "memory" so that the compiler does not
reorder it with the potentially-faulting access or the surrounding
regular kernel accesses.

Adapt load_unaligned_zeropad() in the same way.

Drop the now-unused __mte_{enable,disable}_tco_async() helpers.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-kasan.h      | 25 ----------------
 arch/arm64/include/asm/uaccess.h        | 52 +++++++++++++++++++++--------=
----
 arch/arm64/include/asm/word-at-a-time.h | 24 +++++++++++----
 3 files changed, 53 insertions(+), 48 deletions(-)

diff --git a/arch/arm64/include/asm/mte-kasan.h b/arch/arm64/include/asm/mt=
e-kasan.h
index 5b834dfb7588..5a10ec2ac6f9 100644
--- a/arch/arm64/include/asm/mte-kasan.h
+++ b/arch/arm64/include/asm/mte-kasan.h
@@ -48,23 +48,6 @@ static inline void mte_enable_tco(void)
 	asm volatile(ALTERNATIVE("nop", SET_PSTATE_TCO(1), ARM64_MTE));
 }
=20
-/*
- * These functions disable tag checking only if in MTE async mode
- * since the sync mode generates exceptions synchronously and the
- * nofault or load_unaligned_zeropad can handle them.
- */
-static inline void __mte_disable_tco_async(void)
-{
-	if (system_uses_mte_async_or_asymm_mode())
-		mte_disable_tco();
-}
-
-static inline void __mte_enable_tco_async(void)
-{
-	if (system_uses_mte_async_or_asymm_mode())
-		mte_enable_tco();
-}
-
 /*
  * These functions are meant to be only used from KASAN runtime through
  * the arch_*() interface defined in asm/memory.h.
@@ -197,14 +180,6 @@ static inline void mte_enable_tco(void)
 {
 }
=20
-static inline void __mte_disable_tco_async(void)
-{
-}
-
-static inline void __mte_enable_tco_async(void)
-{
-}
-
 static inline u8 mte_get_ptr_tag(void *ptr)
 {
 	return 0xFF;
diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uacc=
ess.h
index ab76e3f89be1..7f1ac7280c8d 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -287,24 +287,32 @@ do {									\
 #define get_user	__get_user
=20
 /*
- * We must not call into the scheduler between __mte_enable_tco_async() an=
d
- * __mte_disable_tco_async(). As `dst` and `src` may contain blocking
- * functions, we must evaluate these outside of the critical section.
+ * We must not call into the scheduler between setting and clearing TCO.
+ * As `dst` and `src` may contain blocking functions, we must evaluate
+ * these outside of the critical section.
  */
 #define __get_kernel_nofault(dst, src, type, err_label)			\
 do {									\
-	__label__ __gkn_label;						\
+	__label__ __gkn_label, __gkn_label_tco;				\
 	__typeof__(dst) __gkn_dst =3D (dst);				\
 	__typeof__(src) __gkn_src =3D (src);				\
 	type __gkn_val;							\
-	__mte_enable_tco_async();					\
-	__raw_get_mem("ldr", __gkn_val,					\
-		      (__force type *)(__gkn_src), __gkn_label, K);	\
-	__mte_disable_tco_async();					\
+	if (system_uses_mte_async_or_asymm_mode()) {			\
+		asm volatile(SET_PSTATE_TCO(1) ::: "memory");		\
+		__raw_get_mem("ldr", __gkn_val,				\
+			      (__force type *)(__gkn_src),		\
+			      __gkn_label_tco, K);			\
+		asm volatile(SET_PSTATE_TCO(0) ::: "memory");		\
+	} else {							\
+		__raw_get_mem("ldr", __gkn_val,				\
+			      (__force type *)(__gkn_src),		\
+			      __gkn_label, K);				\
+	}								\
 	*((type *)(__gkn_dst)) =3D __gkn_val;				\
 	break;								\
+__gkn_label_tco:							\
+	asm volatile(SET_PSTATE_TCO(0) ::: "memory");			\
 __gkn_label:								\
-	__mte_disable_tco_async();					\
 	goto err_label;							\
 } while (0)
=20
@@ -383,23 +391,31 @@ do {									\
 #define put_user	__put_user
=20
 /*
- * We must not call into the scheduler between __mte_enable_tco_async() an=
d
- * __mte_disable_tco_async(). As `dst` and `src` may contain blocking
- * functions, we must evaluate these outside of the critical section.
+ * We must not call into the scheduler between setting and clearing TCO.
+ * As `dst` and `src` may contain blocking functions, we must evaluate
+ * these outside of the critical section.
  */
 #define __put_kernel_nofault(dst, src, type, err_label)			\
 do {									\
-	__label__ __pkn_err;						\
+	__label__ __pkn_err, __pkn_err_tco;				\
 	__typeof__(dst) __pkn_dst =3D (dst);				\
 	__typeof__(src) __pkn_src =3D (src);				\
 	type __pkn_val =3D *((type *)(__pkn_src));			\
-	__mte_enable_tco_async();					\
-	__raw_put_mem("str",  __pkn_val,				\
-		      (__force type *)(__pkn_dst), __pkn_err, K);	\
-	__mte_disable_tco_async();					\
+	if (system_uses_mte_async_or_asymm_mode()) {			\
+		asm volatile(SET_PSTATE_TCO(1) ::: "memory");		\
+		__raw_put_mem("str", __pkn_val,				\
+			      (__force type *)(__pkn_dst),		\
+			      __pkn_err_tco, K);			\
+		asm volatile(SET_PSTATE_TCO(0) ::: "memory");		\
+	} else {							\
+		__raw_put_mem("str", __pkn_val,				\
+			      (__force type *)(__pkn_dst),		\
+			      __pkn_err, K);				\
+	}								\
 	break;								\
+__pkn_err_tco:								\
+	asm volatile(SET_PSTATE_TCO(0) ::: "memory");			\
 __pkn_err:								\
-	__mte_disable_tco_async();					\
 	goto err_label;							\
 } while(0)
=20
diff --git a/arch/arm64/include/asm/word-at-a-time.h b/arch/arm64/include/a=
sm/word-at-a-time.h
index d7a3b69dc8c6..be51e81e1f9d 100644
--- a/arch/arm64/include/asm/word-at-a-time.h
+++ b/arch/arm64/include/asm/word-at-a-time.h
@@ -10,6 +10,9 @@
 #include <linux/bitops.h>
 #include <linux/wordpart.h>
=20
+#include <asm/mte-kasan.h>
+#include <asm/sysreg.h>
+
 struct word_at_a_time {
 	const unsigned long one_bits, high_bits;
 };
@@ -41,12 +44,10 @@ static inline unsigned long zero_bytemask(unsigned long=
 bits)
  * and the next page not being mapped, take the exception and
  * return zeroes in the non-existing part.
  */
-static inline unsigned long load_unaligned_zeropad(const void *addr)
+static __always_inline unsigned long __load_unaligned_zeropad(const void *=
addr)
 {
 	unsigned long ret;
=20
-	__mte_enable_tco_async();
-
 	/* Load word from unaligned pointer addr */
 	asm(
 	"1:	ldr	%0, %2\n"
@@ -55,9 +56,22 @@ static inline unsigned long load_unaligned_zeropad(const=
 void *addr)
 	: "=3D&r" (ret)
 	: "r" (addr), "Q" (*(unsigned long *)addr));
=20
-	__mte_disable_tco_async();
-
 	return ret;
 }
=20
+static inline unsigned long load_unaligned_zeropad(const void *addr)
+{
+	unsigned long ret;
+
+	/* We handle synchronous exceptions so only use TCO in non-sync MTE. */
+	if (system_uses_mte_async_or_asymm_mode()) {
+		asm volatile(SET_PSTATE_TCO(1) ::: "memory");
+		ret =3D __load_unaligned_zeropad(addr);
+		asm volatile(SET_PSTATE_TCO(0) ::: "memory");
+		return ret;
+	}
+
+	return __load_unaligned_zeropad(addr);
+}
+
 #endif /* __ASM_WORD_AT_A_TIME_H */

--=20
2.56.1.987.g2ec0ab4260-goog


