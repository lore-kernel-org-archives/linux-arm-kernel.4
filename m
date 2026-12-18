Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1EB606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 17:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=taKmrX5l;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OphrfgCz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=E3vg5aGPBwj1nUB8An9OmkdgZBKubSTcZMc4tt/pIGQ=; b=taKmrX5laG2xt3MyHKToDCXgGx
	Fw9aNpXccq/BwrSxhs/GpYeS8kkvmGh8SRQbyi3kkyLwUz8w/QVOOHveBW+wC8MvI3EMRGHW1mhDi
	ju9QtBu1k8Cp96fZAaJH1NmjrVwjVnvkMMPT3IdA1qGZO7lodJsvLf+4OpvN+60aD1JQdE5/iTm/q
	DdeRtOrmQlzW86KPgNxXJtpTMTVFwd1L+qimD+3tRo2bauS6IReDU1pzLSj+ncRNwV/9yPsWUVnEw
	sTkGOK94odzxGfnznXb60kRnFlcIr51PnknAw1TExsHSxeVfludWGZpCRPphX1x3ki1kn2NItrBQT
	fYkUClmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebxi-00000003IMR-1mmD;
	Fri, 18 Dec 2026 17:41:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebxf-00000003ILu-3pHn
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 17:41:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EEEFF605CB;
	Fri, 18 Dec 2026 17:41:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7CCE1F000D9;
	Fri, 18 Dec 2026 17:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615702;
	bh=E3vg5aGPBwj1nUB8An9OmkdgZBKubSTcZMc4tt/pIGQ=;
	h=Date:From:To:Cc:Subject;
	b=OphrfgCzo/DzH9N0FsDSW7jePkXunQ+HUfhSynORRrBY+tHHYcWF3oVW0JBn0xDVO
	 Tn49za22smJw7fqtkt7oxKCU3PxcjFJKxsmHRsJ64Lx6Ex57m6zTaGWqcT3D0ce3ev
	 YBNEFts1I/4O8DB/NLt8Um7fXXdKRyDIbrariRLpU8caBJx6yHxNnPQmWFkcfgV1XL
	 kGCQhWYxKAYQwTAzK8cDNXUxW3EeFUssGIeKpA04QaKyKcX5tocj3O+oHeEN44CUY1
	 dPsHElZB58ljmUAmk/2ZYOyppNj8phfySCFUKGeeN7xve2kX7+Cva9Q9g4qMfvq+oD
	 eDkigl5cyctfA==
Date: Fri, 18 Dec 2026 09:41:42 -0800
From: Kees Cook <kees@kernel.org>
To: Wei-chung Hsu <weihsu@google.com>
Cc: Shuah Khan <shuah@kernel.org>, Russell King <linux@armlinux.org.uk>,
	Arnd Bergmann <arnd@arndb.de>, linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: [PATCH] selftests/seccomp: Test a traced syscall(-1) on arm32
Message-ID: <20261217224244.1431528-1-kees@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

negative_ENOSYS skips 32-bit ARM, also under a tracer or a seccomp filter,
so nothing notices that a traced syscall(-1) returns its first argument
there, and not -ENOSYS.

Run that part on ARM too. What remains skipped still raises SIGILL: any
negative syscall that is not traced, and negative ones other than -1. Give
the latter a test of its own, and have both say why they get skipped.

Tested on 32-bit ARM in QEMU, where both variants of the traced test fail
now, and pass if syscall_trace_enter() sets -ENOSYS first.

Written with an LLM's help.

Signed-off-by: Kees Cook <kees@kernel.org>
---
Both variants of TRACE_syscall.negative_ENOSYS fail on arm32 until
Wei-chung Hsu's fix[1] is in, so this should follow it landing.

[1] https://lore.kernel.org/all/20261209223459.3959288-1-weihsu@google.com/

 tools/testing/selftests/seccomp/seccomp_bpf.c | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/seccomp/seccomp_bpf.c b/tools/testing/selftests/seccomp/seccomp_bpf.c
index 66bb53bad93bc..32f17197f0222 100644
--- a/tools/testing/selftests/seccomp/seccomp_bpf.c
+++ b/tools/testing/selftests/seccomp/seccomp_bpf.c
@@ -2234,27 +2234,38 @@ FIXTURE_TEARDOWN(TRACE_syscall)
 	teardown_trace_fixture(_metadata, self->tracer);
 }
 
+static void expect_ENOSYS(struct __test_metadata *_metadata, long nr)
+{
+	errno = 0;
+	EXPECT_EQ(-1, syscall(nr));
+	EXPECT_EQ(errno, ENOSYS);
+}
+
 TEST(negative_ENOSYS)
 {
 #if defined(__arm__)
-	SKIP(return, "arm32 does not support calling syscall -1");
+	SKIP(return, "arm32 raises SIGILL for untraced negative syscalls");
 #endif
 	/*
 	 * There should be no difference between an "internal" skip
 	 * and userspace asking for syscall "-1".
 	 */
-	errno = 0;
-	EXPECT_EQ(-1, syscall(-1));
-	EXPECT_EQ(errno, ENOSYS);
+	expect_ENOSYS(_metadata, -1);
 	/* And no difference for "still not valid but not -1". */
-	errno = 0;
-	EXPECT_EQ(-1, syscall(-101));
-	EXPECT_EQ(errno, ENOSYS);
+	expect_ENOSYS(_metadata, -101);
 }
 
 TEST_F(TRACE_syscall, negative_ENOSYS)
 {
-	negative_ENOSYS(_metadata);
+	expect_ENOSYS(_metadata, -1);
+}
+
+TEST_F(TRACE_syscall, other_negative_ENOSYS)
+{
+#if defined(__arm__)
+	SKIP(return, "arm32 raises SIGILL for negative syscalls other than -1");
+#endif
+	expect_ENOSYS(_metadata, -101);
 }
 
 TEST_F(TRACE_syscall, syscall_allowed)

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2

