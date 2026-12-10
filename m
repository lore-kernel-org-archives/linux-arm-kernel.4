Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6292A606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ytYVEJfB;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=hDOLp0zA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=r2ug6qW9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xacLMrxfQQGASfOfAKigzSGoxHxM9Ct3GXMGoFp1CYQ=; b=ytYVEJfBGxe18gbXoLfKBTX5ZB
	ISsBeu/m5P7GW5CFpJRJmNF+b7VRJWMifhQn4YIsHYBFM4WvpHoIhbas1Blcvb9uOjojUiSL2CH9N
	+a/WEN8QdMTjLI8UJ2wKHcNuTFNrd2OFIQaCS0HReWW8dV1wn89KcCFf/hD8gRC7SApc7XQ6Gv9bo
	AhcNmcGke1R19E6LcSPwgNszO4iaihmjBxWqh8dPYoktNKBgufyws7jzw3HeVrJpN06y+meNfEOKs
	llMKZz/kJs7rxkI8hRw0CzhpFe+hsB3hLneLPqeA+rsX1qPJ9tTlA9JjI6bnXzsGt+Xf1xHeXR19B
	v5YLAkbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcmS-0000000Et2K-3zJH;
	Thu, 10 Dec 2026 11:57:48 +0000
Received: from fhigh-a1-smtp.messagingengine.com ([103.168.172.152])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcmM-0000000EsuE-3tpU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:57:48 +0000
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 4BAAD140018C
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:57:39 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 06:57:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm2; t=1796903859; x=1796990259; bh=xacLMrxfQQGASfOfAKigz
	SGoxHxM9Ct3GXMGoFp1CYQ=; b=hDOLp0zA2HThKIEyAQetmmVAzND8KG3dZ5Dzh
	ANrZM+Dlqhc2jPa2lwySPbD4FmvH2hgQ8tj1nLSSWbJFJiLtXGMfq7sQ7WjlsMEb
	zx5tZEWM0V0aqfHWgaVugFFIfZs2jowized4StKn8j0fYCkWyJSkaK/jWBwoDdZh
	ooRUCdGcr05HKNbf3jkGQh9D+KtfgsVjorxfzU5f9dba0iSHy2U2rB8fksZKLmee
	i5oewdRGPZ/ZD4hLzmfKNnfzJbIjM/JqOt3DC06eMUgbHo4upDhjZvSiMyBJJdJU
	+8hLT7bLpxrXVvduRNIO2ZZ3qg/nR8VykI8qQqZKcx1O1UXOA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796903859; x=1796990259; bh=xacLMrxfQQGASfOfAKigzSGoxHxM9Ct3GXM
	GoFp1CYQ=; b=r2ug6qW9KyJaHkD/U6x3sa/+D/rVIqyT0WGZSR1s+Hci9tpFDQ4
	4X8Zh5Rx7uBy9T7+j33hbjRz1VhbDKSKVnOBqYR0uoJhx6nwVnl/xC6MBLWjbWHk
	CxdJwy8cToLGM22fESg/Zg/ktdoKxosi4/xNH4bvKDylMqqBw8g5cYNSRAFxD+8/
	+OKHKQdbUDj0e0w4dortjCVFrB4Tq/FRKqYR6PxXeddjBZcn3qKNv63XcL96iiOm
	n9ypWIiCG6kfSjQaUHh9vQ82bWRzHLlR98Lqh5ggE/rkOmdiO6yLofRFZtX92DAs
	oU72N8dR9C5DpbIIcZUb2MBNnDYU0Y1jcLw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796903859; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm2:rsa-sha256:QJBnpPWfIm8WHiQkKXtkfOwfHvPGor+XgVYFRuaLdIioaWC
	Oaun7VbB3IusAQrWv1/vGoSytBqNWTeR4ieZak7UUUJW4Z88SlXDcvhfBaYGD9iy
	6LHNXXj1mh87MXomqwuAWlRLAIOR+DGyb3v9eQAT5/zWceX451YB65dafvL0/t5P
	5pBo4w9XzkOricr7WLGMW+gu+CE8Bs7BKPjlBtCkf4CsRUaWfY5BcXj2/84Da0bQ
	U6W2S0w0A8Fl4+Kfeuw2SP+/YFv1SKGnKOmgRb3DvgeTh50ey8vFcvuCX3gKL6dE
	3dsDBZK2VHHpqP0JftfKfZxrLvLX9nU+IIqcmGA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:7d5FMd5D1l5gLIcFiQmgav9a5Cts2mpODELzRg52Z/E=:0CFlqOq+6WgCIH3fJ9TF+ngEHGqmKKgvfo5DkG2xAPA=;
X-ME-Sender: <xms:spMaa6mq4zcBosrwrSZD0Rw32W0YZXqSf7FI0zPcsDqsOUH1bRH78Q>
    <xme:spMaa44Wa_nEZMXBgfzLscGwkEOczXpGVmww66hWRngiLyi2Ub0PrjXGkXbLNAxzS
    NAf1luF8iDIJ7gZX8FmcoVvGIyCawwDS0vbcWr496xhx46-Eyjrab1I>
X-ME-Received: <xmr:spMaawVQjmGj7jb-1Yoc9Xk57GTe0Sh_ct0uzI1EVvpQR5MFS6CK-1GcnATR2pp6X6x4rnWY1LEeElFhi_g>
X-ME-Proxy-Cause: dmFkZTFWc3a/CTqa7LLypMLIyVHApSykDsTY7dtmj4kXo1l/hmqbHxISaetDkJeaBW7nDN
    goDQGVikUdJpU0gxJXNP6yatHX4S2eVs49HAlmtk5wsMrMNJd9O1TIG3USLqAMA+qt/czX
    ylGsHphdZntVW2hEyi2Q7lpKBE4vq84XtVlvDdkLVN5FLewrfmuMBCnrSlTV5hkJ9bbqwq
    80Z0seBn+B5rVUrct4Ks2UF8UsqmB2eUY4P0SI3jbC2XCQPom51mMsRQVa5VUrqiQhT7yd
    Xrh+MzFF6IQwEy1Zf+qbpS1D+Tin6LXAcr+rD03PhyhqivF4CddPZH0AEDaJgXRlNrPIa1
    qEdFGnGRhU/EbN9yKh4LiiKl2QP46e7kYIGspOkXGBnFqgAIp06xS71KqmWv5MuZk4xssV
    61I5/Z/CD+2Ch+7s/jl5pFfAF7FbCukFDEYPUnHnEB9iW4IdF7Xp2DVyKrN16wlxKivcM7
    jv4DYhl57IYMiCVw59sgzLsPhCum1Fdxyva/NO0f5g1n3lBTTQwBwv8kpq5Vux3Omg1zen
    JeRavW1n/eauD6lb5tFRL6HQAWPBaZfhPzomcy8Xe1Lcui8bS8zxeCtSqf6lrL2sZCRxOv
    ABdRnSQpY2LRA1Akf3B0uhUYuNQHmuw54xpJ3WP8HukgQKw0rcfq+xIWn84g
X-ME-Proxy: <xmx:spMaa09EJ0r548rzuUJquJTMM_84OObretknIGrN0QL-iC2gOcgBLg>
    <xmx:spMaa1gdpdOgd4Ac8kPPyOUrpL6VMoJK9J3UBNgx_GayrQ-AqEndWw>
    <xmx:spMaa7U_nHCF4gr2lwWM5UUOyR_0xwZmXq1tmgFIeFnd_M-EJNM87w>
    <xmx:spMaa5vCzp_BK8iQkfy8WoWfXFiowkKxKgG-TahypBUgryeiol7kDw>
    <xmx:s5Maa3ZYfKKOrCaXK44W8mCdLSrBoDx6plAIy43UwcHNjBh3S96h4kAD>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 06:57:33 -0500 (EST)
From: FUJITA Tomonori <tomo@flapping.org>
To: ojeda@kernel.org
Cc: a.hindborg@kernel.org,
	acourbot@nvidia.com,
	aliceryhl@google.com,
	ardb@kernel.org,
	arnd@arndb.de,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	chrisi.schrefl@gmail.com,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	gary@garyguo.net,
	guptarud@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux@armlinux.org.uk,
	lossin@kernel.org,
	tamird@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev,
	rust-for-linux@vger.kernel.org,
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Subject: [PATCH v1] rust: core_builtins: Implement __aeabi_uldivmod() for arm
Date: Thu, 10 Dec 2026 20:57:26 +0900
Message-ID: <20261210115726.68522-1-tomo@flapping.org>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_035743_273728_8192D433 
X-CRM114-Status: GOOD (  19.18  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: FUJITA Tomonori <fujita.tomonori@gmail.com>

On 32-bit ARM, core calls __aeabi_uldivmod() for u64 division, for
example to format integers. The kernel does not provide it, so the
calls from core are redirected to __rust__aeabi_uldivmod(), a stub that
panics. As a result, printing a u64 value of 1000 or more, such as
pr_info!("{}", 1000u64), crashes the kernel:

  rust_kernel: panicked at rust/core_builtins.rs:92:1:
  __aeabi_uldivmod called: `u64` division/modulo should not be used
  ------------[ cut here ]------------
  kernel BUG at rust/helpers/bug.c:7!
  Internal error: Oops - BUG: 0 [#1] SMP ARM

Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
from core are redirected, so u64 division in kernel code still fails to
link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
and the remainder in {r2, r3}. A normal Rust function cannot return
values this way, so the function is written in assembly.

Add a KUnit test that formats u64 values on ARM.

PPC32 has the same problem with __udivdi3() when the kernel is built
with CONFIG_CC_OPTIMIZE_FOR_SIZE. It is not fixed here.

Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
 rust/core_builtins.rs | 39 ++++++++++++++++++++++++++++++++++++---
 rust/kernel/fmt.rs    | 11 +++++++++++
 2 files changed, 47 insertions(+), 3 deletions(-)

diff --git a/rust/core_builtins.rs b/rust/core_builtins.rs
index 5eaabff87601..5b3748a513da 100644
--- a/rust/core_builtins.rs
+++ b/rust/core_builtins.rs
@@ -9,6 +9,10 @@
 //! runtime for simplicity to catch mistakes, instead of performing surgery
 //! on `core.o`.
 //!
+//! Some builtins need to be implemented instead of panicking. For instance,
+//! on ARM, `core` uses `u64` division to format integers, so
+//! `__aeabi_uldivmod` is implemented here.
+//!
 //! The stubs are here and not in `compiler_builtins`, because the compiler
 //! would otherwise decide to convert calls to [`panic!`] into
 //! `core::intrinsics::abort`, i.e. a trap that would print no message -- please
@@ -88,10 +92,39 @@ extern "C" fn $ident() {
     __aeabi_dcmpun,
 });
 
+// `core` uses `u64` division, for example to format integers, and the kernel
+// does not provide `__aeabi_uldivmod`. Only calls from `core` are redirected
+// here (see `redirect-intrinsics` in `rust/Makefile`), so other code that uses
+// `u64` division still fails to link.
+//
+// `__aeabi_uldivmod` returns the quotient in r0:r1 and the remainder in r2:r3.
+// A normal `extern "C"` function cannot return a value this way, so it is
+// written in assembly. It calls `div64_u64_rem()`.
 #[cfg(target_arch = "arm")]
-define_panicking_intrinsics!("`u64` division/modulo should not be used", {
-    __aeabi_uldivmod,
-});
+core::arch::global_asm!(
+    ".pushsection .text",
+    ".globl __rust__aeabi_uldivmod",
+    ".type __rust__aeabi_uldivmod,%function",
+    "__rust__aeabi_uldivmod:",
+    ".fnstart",
+    ".save {{r4, lr}}",
+    "push {{r4, lr}}",
+    ".pad #16",
+    // div64_u64_rem() takes the pointer to the remainder as the third
+    // argument. r0-r3 hold the two u64 arguments, so it is passed on the
+    // stack at [sp]. The remainder is stored at [sp, #8].
+    "sub sp, sp, #16",
+    "add r4, sp, #8",
+    "str r4, [sp]",
+    "bl div64_u64_rem",
+    "ldr r2, [sp, #8]",
+    "ldr r3, [sp, #12]",
+    "add sp, sp, #16",
+    "pop {{r4, pc}}",
+    ".fnend",
+    ".size __rust__aeabi_uldivmod, . - __rust__aeabi_uldivmod",
+    ".popsection",
+);
 
 #[cfg(target_arch = "powerpc")]
 define_panicking_intrinsics!("`u64` division/modulo should not be used", {
diff --git a/rust/kernel/fmt.rs b/rust/kernel/fmt.rs
index 29582b053ab1..a63c5689975c 100644
--- a/rust/kernel/fmt.rs
+++ b/rust/kernel/fmt.rs
@@ -295,4 +295,15 @@ fn test_ptr_formatting() -> core::result::Result<(), crate::error::Error> {
 
         Ok(())
     }
+
+    // On 32-bit ARM, `core` formats `u64` with `__aeabi_uldivmod()`, which is
+    // implemented in `rust/core_builtins.rs`.
+    #[cfg(CONFIG_ARM)]
+    #[test]
+    fn test_u64_formatting() -> core::result::Result<(), crate::error::Error> {
+        let cstr = CString::try_from_fmt(fmt!("{}", u64::MAX))?;
+        assert_eq!(cstr.to_str()?, "18446744073709551615");
+
+        Ok(())
+    }
 }

base-commit: 9950642ea42be282b78454b9462c58f554983f88
-- 
2.43.0


