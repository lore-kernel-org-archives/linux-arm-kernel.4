Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443BE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 07:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ip0w4VDX;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=n+HlGsdo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uwPy/cDSuols5Si9jxjEyaRLk2kQlqmWwC5RVHr7qpc=; b=Ip0w4VDXI9QvFt2l6jWR2YyOPG
	RJlH60JLWw0B/g1XLYWpYpGDHdC6LgIFSLFKZmu6QFLRI19F28+MSwveczU/rPQX9Js0IJFsE0FNy
	V76y5LFnUJ6gPFcoZo9bg/8unBhMwfYaG/mDjGCDDAr6o/B3Aa009KGdbqaXCKrm2dXe0JSOZrH9p
	CvKGE1Kq/npzpotJWEwe4mvu6fo0cJxfpUV8kqm2+jCtlLPabGjZ+zGFt3dk1phVlvBKiBeQQueDh
	f4RAG77T6Kx01tlR+6ERgVKXen6dGKHo9ITLl1N4upSXYhhmZbOwOKOEZrbgPoYkgSyv79fRHfIL8
	hw6hxyLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXTA-00000007JXQ-08pz;
	Mon, 21 Dec 2026 07:06:04 +0000
Received: from canpmsgout12.his.huawei.com ([113.46.200.227])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXT5-00000007JWM-37qB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 07:06:02 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=uwPy/cDSuols5Si9jxjEyaRLk2kQlqmWwC5RVHr7qpc=;
	b=n+HlGsdoIBUfFNaFmz/I/ew3RDkJjrsgXrOQk9X58nWRbg9l7UWvaaEWoniOboMqRyw7ixLzU
	jjHLuotCU6qsH1df+qGaIQEki2sw7UYSqPLgwDmLl6lTtP+8Ngybu32RqX822D6GJq2LaBz7dgH
	RcFiICfEcuEoXrHYs7EcPqE=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jt8Ps3NcBznTwB;
	Mon, 21 Dec 2026 15:04:17 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 5DD3940578;
	Mon, 21 Dec 2026 15:05:54 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 15:05:53 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<kees@kernel.org>, <shuah@kernel.org>, <maz@kernel.org>,
	<thomas.weissschuh@linutronix.de>, <ebiggers@kernel.org>, <tglx@kernel.org>,
	<kmal@cock.li>, <yeoreum.yun@arm.com>, <linusw@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <linux-kselftest@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH 2/2] selftests: sud_test: Support aarch64
Date: Mon, 21 Dec 2026 15:06:07 +0800
Message-ID: <20261221070607.1793569-3-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221070607.1793569-1-ruanjinjie@huawei.com>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_230600_324221_23BC60B8 
X-CRM114-Status: GOOD (  10.10  )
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: kemal <kmal@cock.li>

Support aarch64 to test "Syscall User Dispatch" feature with
sud_test selftest testcase.

On a Firecracker microVM (KVM, pinned vCPUs), sud_test passes 7/7 and
sud_benchmark shows the same interception overhead across vCPU counts
(median run of 3):

        vCPUs   Avg syscall time        Overhead
          2     332ns -> 351ns         5.7% (+19ns)
          4     334ns -> 353ns         5.6% (+19ns)
          8     333ns -> 352ns         5.6% (+19ns)

        # ./sud_test
        TAP version 13
        1..7
        # Starting 7 tests from 1 test cases.
        ok 1 global.dispatch_trigger_sigsys
        ok 2 global.bad_prctl_param
        ok 3 global.dispatch_and_return
        ok 4 global.bad_selector
        ok 5 global.disable_dispatch
        ok 6 global.direct_dispatch_range
        ok 7 global.dispatch_range
        # PASSED: 7 / 7 tests passed.
        # Totals: pass:7 fail:0 xfail:0 xpass:0 skip:0 error:0

        # ./sud_benchmark
        Calibrating test set to last ~5 seconds...
        test iterations = 15000000
        Avg syscall time 332ns.
        Enabling syscall trapping.
        Caught sys_ff00
        trapped_call_count 1, native_call_count 0.
        Avg syscall time 351ns.
        Interception overhead: 5.7% (+19ns).

Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>
Signed-off-by: kemal <kmal@cock.li>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 tools/testing/selftests/syscall_user_dispatch/sud_benchmark.c | 2 +-
 tools/testing/selftests/syscall_user_dispatch/sud_test.c      | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/syscall_user_dispatch/sud_benchmark.c b/tools/testing/selftests/syscall_user_dispatch/sud_benchmark.c
index 073a03702ff5..6059abe75cb3 100644
--- a/tools/testing/selftests/syscall_user_dispatch/sud_benchmark.c
+++ b/tools/testing/selftests/syscall_user_dispatch/sud_benchmark.c
@@ -41,7 +41,7 @@
  * out of the box, but don't enable them until they support syscall user
  * dispatch.
  */
-#if defined(__x86_64__) || defined(__i386__)
+#if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__)
 #define TEST_BLOCKED_RETURN
 #endif
 
diff --git a/tools/testing/selftests/syscall_user_dispatch/sud_test.c b/tools/testing/selftests/syscall_user_dispatch/sud_test.c
index b855c6000287..3ffea2f4a66d 100644
--- a/tools/testing/selftests/syscall_user_dispatch/sud_test.c
+++ b/tools/testing/selftests/syscall_user_dispatch/sud_test.c
@@ -192,6 +192,10 @@ static void handle_sigsys(int sig, siginfo_t *info, void *ucontext)
 	((ucontext_t *)ucontext)->uc_mcontext.__gregs[REG_A0] =
 			((ucontext_t *)ucontext)->uc_mcontext.__gregs[REG_A7];
 #endif
+#ifdef __aarch64__
+	((ucontext_t *)ucontext)->uc_mcontext.regs[0] = (unsigned int)
+			((ucontext_t *)ucontext)->uc_mcontext.regs[8];
+#endif
 }
 
 int setup_sigsys_handler(void)
-- 
2.34.1


