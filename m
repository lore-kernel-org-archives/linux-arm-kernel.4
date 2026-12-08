Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE73606A686
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uja9j6QT;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UBlqu11O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EVeynIFdhlo5b0re/2CZ/Zoo67FnaTeL91/uUr5Lanc=; b=Uja9j6QTHH8yzHjiF4ljDnigVD
	CwGlPjCGU0l5F0nZ5bWkZS9ZmcWwTe8Z7Ry1VLSa65K/V1Nv/p0yWxC8R3zFHJ1svtCQuxMr0gDCT
	Qh/HyeRzeWKRHFV6TgegiDHaf5qEZyaNX0dYq56JCCDgYMjUVYjij8a7JasiKK/avng7rxPvBtUmV
	i9Nn+m4lYSUYDV7HskxbifuVHsAPjNn0e59XMqUcB77ISW5bmRz5XpTtpWcUVuOo5/PSpcyXZqYMn
	XLlYa0+tBcLyvcPTxNfW/6n+CfRopgqiUvTtzgEyWCeGb4gJESJrlyohkmZH/WrpsSShvyaho7Jbi
	uOPzeG4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawdn-00000009JPK-1M4V;
	Tue, 08 Dec 2026 14:58:03 +0000
Received: from mail-wm1-x346.google.com ([2a00:1450:4864:20::346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawdZ-00000009JH2-0zQF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:57:52 +0000
Received: by mail-wm1-x346.google.com with SMTP id 5b1f17b1804b1-4a359c7f47bso38535455e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 06:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741866; x=1797346666; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EVeynIFdhlo5b0re/2CZ/Zoo67FnaTeL91/uUr5Lanc=;
        b=UBlqu11Otkn30KK/vERXSfWxtiBNY45RyQnyezgMljLxVzYwt5o9mkZEfj4m65BiYv
         /DTOnUpuMkaPtKh9IiniV/hc66QbjPZj8JWpfhyITcvdf6UlT1pM4d3ucY2U0qglGNY7
         gzJkgsAQe9a3zJRQuruO2JZb9KgKxO1ncTWsU4hoiGuGLNLVFRmSioDwWFP75xsaImvv
         pRaOJmrbzAcvIuUHmrNRe371i4cioj8/B+CN2E5NSr5sHC1orgENnMj/1bzOvK0dOgJI
         uPl5SjX5hWLb9bwlCHu3kPDkz/FJSXxO8OkdPSA7+g/dm0mwPbfosreJXIT43DdCln21
         Ollw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741866; x=1797346666;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EVeynIFdhlo5b0re/2CZ/Zoo67FnaTeL91/uUr5Lanc=;
        b=XnX0v7L06b6rflJCTMSIZZWRqtcWJXjoo+FrvE4ENZUdJq+uQ6tqg46Np0pYvSnKRq
         phtbitcJ8FepbWhsEcsP1YAF9U67Tmz8rUM60GtN6yYeV0LpHKV6qwZ9oAUEKs8XXbJZ
         6rg9JvtyTtuo0fS3KfQMsGIcBMQaB4q1ohvjmDOwoLQDhBganiU3cSHulhJBiATIYamc
         echgCDNLy4Vb3TSaArG24B64rl/PpSPaQtJFQQcNIeLZtEJsDl32XAzGesKuASKmVl0G
         MOMGS3OaB60wARAMi/DapAKIPV7hog5Xr/vbxi6vVurZCM3PNwM/bVIi0ciZVZaQ/hkg
         tvEw==
X-Forwarded-Encrypted: i=1; AL+hErFihmVSRwyjkgAyWNRMmJAqs11Q6myKoAfZWuLk5ViI2k2UWXKQySckgeAEZ36Ja6WopmWQOxRR/Ocu9ydNCFo9@lists.infradead.org
X-Gm-Message-State: APuU4Z/mzQgsivLAzlVS+e9XKSAXKw5qKlokMHEu/xhYQCmU2tGP8fgP
	K65BUDu7grXMDZeBOUhyAcA6uN2JIQadqIpoHexo3BBlYCCwKDu2z85tBhMfgie1dBKT+Vlgh2e
	HHA==
X-Received: from wmjl3.prod.google.com ([2002:a7b:c343:0:b0:4bb:76bb:3497])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:3113:b0:4bb:6f41:39be
 with SMTP id 5b1f17b1804b1-4bbeb8b1578mr307792875e9.15.1796741866438; Tue, 08
 Dec 2026 06:57:46 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:48 +0100
In-Reply-To: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261208-mte-better-tco-v1-2-58c53f87610a@google.com>
Subject: [PATCH 2/8] arm64: Skip TCO toggle on uaccess with EL1 MTE off
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_065749_300297_5D0B9271 
X-CRM114-Status: GOOD (  16.37  )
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

PSTATE.TCO toggling can be expensive but uaccess_*_privileged() (used in
futex(), for example) were doing it unconditionally when built with
KASAN_HW_TAGS and running on MTE-capable CPUs. This was unnecessary when
'kasan=3Doff', adding overhead despite the care taken to keep TCO set in
mte_disable_tco_entry().

Instead, only toggle TCO if EL1 accesses risk triggering tag faults.

Name the new helpers by following the example of __uaccess_*_hw_pan().
Specifically, this favors a simpler terminology ("re-enabling MTE")
over confusing double-negations ("disabling the override").

Relocate the comment explaining the use of TCO during privileged uaccess
out of the KASAN header and next to the code it documents.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-kasan.h | 17 -----------------
 arch/arm64/include/asm/uaccess.h   | 21 +++++++++++++++++++--
 2 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/arch/arm64/include/asm/mte-kasan.h b/arch/arm64/include/asm/mt=
e-kasan.h
index de910f1c19e1..5b834dfb7588 100644
--- a/arch/arm64/include/asm/mte-kasan.h
+++ b/arch/arm64/include/asm/mte-kasan.h
@@ -34,23 +34,6 @@ static inline bool system_uses_mte_async_or_asymm_mode(v=
oid)
=20
 #ifdef CONFIG_ARM64_MTE
=20
-/*
- * The Tag Check Flag (TCF) mode for MTE is per EL, hence TCF0
- * affects EL0 and TCF affects EL1 irrespective of which TTBR is
- * used.
- * The kernel accesses TTBR0 usually with LDTR/STTR instructions
- * when UAO is available, so these would act as EL0 accesses using
- * TCF0.
- * However futex.h code uses exclusives which would be executed as
- * EL1, this can potentially cause a tag check fault even if the
- * user disables TCF0.
- *
- * To address the problem we set the PSTATE.TCO bit in uaccess_enable()
- * and reset it in uaccess_disable().
- *
- * The Tag check override (TCO) bit disables temporarily the tag checking
- * preventing the issue.
- */
 static inline void mte_disable_tco(void)
 {
 	if (!IS_ENABLED(CONFIG_KASAN_HW_TAGS))
diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uacc=
ess.h
index 9f5bd9c69c24..fbd848955fb3 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -16,6 +16,7 @@
  */
 #include <linux/bitops.h>
 #include <linux/kasan-checks.h>
+#include <linux/kasan-enabled.h>
 #include <linux/string.h>
=20
 #include <asm/asm-extable.h>
@@ -132,9 +133,25 @@ static inline void __uaccess_enable_hw_pan(void)
 	asm(ALTERNATIVE("nop", SET_PSTATE_PAN(1), ARM64_HAS_PAN));
 }
=20
+static inline void __uaccess_disable_mte(void)
+{
+	/*
+	 * Privileged uaccess uses TCF so a bad user address tag could trigger a
+	 * kernel MTE fault. LDTR/STTR don't have this risk as they use TCF0.
+	 */
+	if (kasan_hw_tags_enabled())
+		asm volatile(SET_PSTATE_TCO(1) ::: "memory");
+}
+
+static inline void __uaccess_enable_mte(void)
+{
+	if (kasan_hw_tags_enabled())
+		asm volatile(SET_PSTATE_TCO(0) ::: "memory");
+}
+
 static inline void uaccess_disable_privileged(void)
 {
-	mte_disable_tco();
+	__uaccess_enable_mte();
=20
 	if (uaccess_ttbr0_disable())
 		return;
@@ -144,7 +161,7 @@ static inline void uaccess_disable_privileged(void)
=20
 static inline void uaccess_enable_privileged(void)
 {
-	mte_enable_tco();
+	__uaccess_disable_mte();
=20
 	if (uaccess_ttbr0_enable())
 		return;

--=20
2.56.1.987.g2ec0ab4260-goog


