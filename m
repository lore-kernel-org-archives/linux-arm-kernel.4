Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93503606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EWF0H+UQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=O+HhCANX;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=npOon3RM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Lme5GqeQf5PYSlGbaQ0V8tTLhFkAaxy38Gz2PHtcqe4=; b=EWF0H+UQsWEStoo+QamDlP14oO
	6Cc5g+2LKKgcKiDSLCeDffhb722Hv6kxsmLFYp3tc70u/0PVjBBjTzdZZaJ/DiCXgh7IiOcZxTKm4
	M15LZmohAQZZi4AGHJVYuSNiDlsyDoAw3cyrSZx5QqBwRrqJ7zKaSnLcE42oekWoDZWG90eUzgGS6
	uXMcaQzzTTGIoIrSH0wjEPnM2QfAVlSn+R+bIqZOHLFAewOcWfJfyad8jXekKVWayjzFw/5Q2SwKq
	nQDrBZWWXQWrHRk4bK5p0Zp5XkqTN2sWUwKIKrcPFzNHsfEAZR72035OhhO2zLA/ihvOIpT5VgF8m
	5vLXDlLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFce-00000009CQW-1Pc5;
	Mon, 14 Dec 2026 23:38:24 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFbh-00000009Awd-1p5P
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 14 Dec 2026 23:37:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=Lme5GqeQf5PYSlGbaQ0V8tTLhFkAaxy38Gz2PHtcqe4=; b=O+HhCANXvPy3ECyM5aqqpYACNZ
	knyEdu0TIqJYZvTz36gdDWfCKpdFunn1kv+fs7bA4Hh9IBSB8fQA73L++uVwD8Yy2/R4Wde9cMqVG
	A0j5fmHc3IMgwIuXhNu5Swl3JEMWBt/Jg3pgAnbRC36z5mmhl9nus3KDM2X1Cuz1QHKmsbir/B827
	2xf+WwL6yAO3i5tUx7MACKdqWp5MLQm2PflrWlX1qIyoo9m4P3/PSQpgcpqQj5uO3lVBrkEyR482t
	KVe3RKTfXv7XawfKmHf3byBhfJbCYJI6Td4JEQLqkPbDmFkuwPBKOrkii5V2WdzsyFVeSl8pdzbzc
	+Esl35iQ==;
Received: from mail-ot1-x348.google.com ([2607:f8b0:4864:20::348])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFbd-000000058N9-0xAm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:37:22 +0000
Received: by mail-ot1-x348.google.com with SMTP id 46e09a7af769-85f37d25fa3so100354a34.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291438; x=1797896238; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lme5GqeQf5PYSlGbaQ0V8tTLhFkAaxy38Gz2PHtcqe4=;
        b=npOon3RMnjScWCkLQXSYxC4/wlmu0/HC7qIOiVxipr/aBsSoR25sTfb/BdCQkalIB1
         sV04Qur4tabsEM5uq/2kpW7pR+Gv+GfFXJQV+quEkU+dxjoOUZMMFB5TuGVaHyYJd1Ne
         WlbHDzckA/x0Rpj3a/sZvcVpAJVYaQHaSIs+XmERx9Y6j4jTg+DFvy56ye04gML+kSMY
         gepAWY7EeuZtS70EFD7AjN68GYNcZwy2G3Eh5bUvcobBijzFe6uhE32hQGNLmSrj5HSH
         PSKwhryvr6bNOL3K43MjWS1jfvlihC8N4pMNpPokyjM90StgH6knNBBlySGhVNLipyOy
         ZOzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291438; x=1797896238;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lme5GqeQf5PYSlGbaQ0V8tTLhFkAaxy38Gz2PHtcqe4=;
        b=KTeMsWYD9n7FpOAoSwF2yJyj6EjgwxLIwXxkwpxuidgjCBe6VhPPI9YyE7NG2hC/4y
         i0PlK2+A0Secnf4plXzrULACLT3lHCqYgMypFzNT0ai8uyXGpmsWFbl9/j13VEWU1wJM
         7zBLU/FFcFfRsGGBYYTBGuFr4Exunt86rnl19JfL3rG3YUfy7SzmtNGFD/RTvh+IA34q
         d2yX0I2NfVLqqANRFYSzZouOkFQQ/0f42V+h0mAKJmxj2A8MAUqd788kZA90MPSKJbc0
         L5VLfF5m5FHe4FimIuFooJL0NgBz0PlCAy2BoLOaE4eKHLcNbfBFciRcsZG5pUmelcrh
         JERQ==
X-Forwarded-Encrypted: i=1; AL+hErGEi9+Q7yJnOpbs7DQzeaLErnJwAf0b9b2nuZIGQzOvLz/yJeLQdWndUv8hK0AB7EpPflCagTPuZ17I9xcG6V02@lists.infradead.org
X-Gm-Message-State: APuU4Z9oRjzfpWR+Pkd5QxvUCn1268vXwuSO95O0oql4yBC9Sfg6Qz5M
	iOSsrnlfdOC+vLwhafjgBaXjCXrlIreTaQQ3Ys7nUzY0L7tw5hiCQXuCS4NwwwxpyHbZ3xghtK8
	5Nf/MFVZJOA==
X-Received: from oocjp20-n2.prod.google.com ([2002:a05:6820:a714:20b0:70b:9242:11d4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a4a:e907:0:b0:71a:f390:ae50
 with SMTP id 006d021491bc7-71c624f5eeamr7230743eaf.84.1797291437863; Mon, 14
 Dec 2026 15:37:17 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:27 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-15-irogers@google.com>
Subject: [RFC PATCH v4 14/15] selftests/perf_events: Enable FDE-less PLT stub
 test on s390
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_233721_325769_C43BD213 
X-CRM114-Status: GOOD (  11.18  )
X-Spam-Score: -7.6 (-------)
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
X-Spam-Status: No, score=-27.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable HAVE_PLT_STUB_TEST on __s390x__ in unwind_user_cfi.c by adding
synthetic canonical 64-bit s390x .plt and .plt0 stubs lacking .eh_frame
FDEs and clobbering the preferred frame pointer (r11) in
cfi_plt_caller().  This exercises signal-interrupted PLT stub recovery
via s390's unwind_user_cfi_plt_frame() hook.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../selftests/perf_events/unwind_user_cfi.c   | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tools/testing/selftests/perf_events/unwind_user_cfi.c
index d67eea2346de..d8574eca1be6 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -4,7 +4,7 @@
  *
  * Verifies that deferred user-space stack unwinding (PERF_RECORD_CALLCHAIN_DEFERRED)
  * accurately walks user callchains compiled with -fomit-frame-pointer across:
- *   1. Standard SP-based frames with the frame-pointer register (%rbp / x29 / s0)
+ *   1. Standard SP-based frames with the frame-pointer register (%rbp / x29 / s0 / r11)
  *      explicitly clobbered to defeat FP unwinding
  *   2. Dynamic alloca()/VLA FP-based frames (DW_CFA_def_cfa_register)
  *   3. 64-byte aligned stack-realigned frames (DRAP on x86-64)
@@ -157,7 +157,7 @@ static __always_inline uintptr_t caller_return_ip(void)
 }
 
 #if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__) || \
-	defined(__riscv)
+	defined(__riscv) || defined(__s390x__)
 #define HAVE_PLT_STUB_TEST 1
 
 static uintptr_t expect_ip_plt_main;
@@ -256,6 +256,30 @@ asm(
 	".option pop\n"
 	".popsection\n"
 );
+#elif defined(__s390x__)
+asm(
+	".pushsection .text\n"
+	".p2align 4\n"
+	"plt_test_ret:\n"
+	"br %r14\n"
+	".p2align 4\n"
+	"plt_test_plt0:\n"
+	"stg %r1, 56(%r15)\n"
+	"larl %r1, plt_test_got\n"
+	"mvc 48(8,%r15), 8(%r1)\n"
+	"lg %r1, 16(%r1)\n"
+	"br %r1\n"
+	".p2align 4\n"
+	"plt_test_stub:\n"
+	"larl %r1, plt_test_got\n"
+	"lg %r1, 0(%r1)\n"
+	"br %r1\n"
+	"basr %r1, %r0\n"
+	"lgf %r1, 12(%r1)\n"
+	"jg plt_test_plt0\n"
+	".long 0\n"
+	".popsection\n"
+);
 #endif
 
 static volatile sig_atomic_t plt_sigsegv_hits;
@@ -286,6 +310,8 @@ static int cfi_plt_caller(int x)
 	register long bad_fp asm("x29") = 0x2468ace0L + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x2468ace0L + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x2468ace0L + x;
 #else
 	long bad_fp = 0x2468ace0L + x;
 #endif
-- 
2.56.1.987.g2ec0ab4260-goog


