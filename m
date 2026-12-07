Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF52606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 03:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=smBhmnDS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tMgcODD6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I408H55XVAiPAZrh41Qe0+Hq/0TRLFFhEXmZXD1mviM=; b=smBhmnDSPCY2xG
	O3RPS89D9ljdZQvKmK02HSVEP2yeD5EcN6O59v+OzBGTraFk/ZwlO9arj+slIOEK3On4/gmsdpGpC
	/GXTlqHmHVxeU/+JgyVv7cbiDJozMNKIB8D2Hq4/vntsekNvB919PkQObTS+SchulV2MLhoWgQlno
	gAcgNzpp2zX2x3T6+KZavppIRgvIBqg+XW/sIPyM3O/2xLiLvKrj8l7QixRQNRv0TJ4yQcOUHNyHA
	fGM950kRfkkxAqKTZeYa0+MN9TShTzDNBGwsPXwPC4Y5iuq6ElDi5WfE5o6G2rEN7wAXRxNGGYN8w
	8//QOC/DXdA+lXoWJqDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaP2t-00000004Vo0-2CZB;
	Mon, 07 Dec 2026 03:05:43 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaP2p-00000004Vl9-3Cff
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 03:05:40 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so166468b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 19:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612739; x=1797217539; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I408H55XVAiPAZrh41Qe0+Hq/0TRLFFhEXmZXD1mviM=;
        b=tMgcODD6F2uMntAv3d2CnW898xZgDfrKv9SX2EvZM4RbhF0GXQUG0hk5n+yoMYXdZt
         z1/1R60Vgt6/uQu/4ThWTrjs5rp1SvGUW8Y4Jdw+a5wcOWvGHsBajL0V8O/YcYTR9LNN
         4xhPZaDggQuUhimTJhythc9pE+6VdOvs1Rpd+6UAiCxjEkxcUFhAY41w7aXxveI8nNeu
         mz7hbuNOmvn9K6KT+iIXOShD1Z4Pq4HCLT4/2nZTwVeuNLpAfECOmDcX8YkLFOwVPsAS
         XSJ9Gqg6XIlkxnIpbZPXHvrh3+SJWqnaPmdwV1qF0lJ7zu6bDBMeHN/Ier3kGD61N5R+
         Bydg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612739; x=1797217539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I408H55XVAiPAZrh41Qe0+Hq/0TRLFFhEXmZXD1mviM=;
        b=CkdXmbv2eC9nKxEcxVpCWQVWeAulSWrLOS3MQE5tPvUIQFIo4/ZiUFxxzm7qvygF4c
         bvyJ2k+6HilEoMMFJo7Szq5wY8qX0tP48T4FW52Ykic71wWTD141L4s29bt7N4EAHDRB
         M4bB2PSJUWLEEuosoIfRiZ903FWFfkieXlTV57BaT6YF84ACwHpObh0RTgvHB3Buk6pO
         /YoE3NBsU2fkLysaDH4bdWJfqVT3SPABgj/fF5cncptXkdVGyF+dG7c6mDPR3nUE6Id8
         nCuNQ7i/s3Yr5cPH18fuBm5bLxmYAMmXwZli7tbseg4eWPlGQE1RzxIDbPSQerK9NJEG
         1jgg==
X-Forwarded-Encrypted: i=1; AL+hErFYp9vz43mWOQ4r1jSuER7yVntnpq/STI3G/lJWVH8uPW+Zk09glnFONkZeTS53c/4Ol5WoLYehRHXS/k1SS3ad@lists.infradead.org
X-Gm-Message-State: AB4q+uFgejNKrcDoe7LSF480eHlDS9jADrIUBD/oV2k3GA5GIcmb5P53
	2ai795cxMmBJ27wrBMHN18rwEimNpg21/4kVAZZxaH9H08GxmPddjuHy0ml65A==
X-Gm-Gg: AZFdTZfBgpMhD+6SqsoHNIdcD6nLAGjfv40xGAK5WUwiZ4kmj/nL5ahRYMDjro2o1YP
	f5/K/hXf/pAMaIlSvDYz9KvHgqpbhsrlKueKm4PsowNxbD45JMIJGIhtjf7/3rNrB2KXlV4YRQ7
	U3fKb3Gcb/i6Bk6JjAf1h21ZOLBQN3xy6DYh3ZflOkFFO1XmCU+H/9bAx21ecRn0p5BpxtVAsDC
	DhM+EktY6e82Q1qAYfiGa90yorB/i24sgzF0wbfnikWnTZRCfjBHmoSCUhk9qcOVfDT2vnDVp7f
	sNcMVSvbi3v9GVfhUtiTjrCGHBrlJcf6lh5VyhuXhI90ZfdHYf4UZFcwkLVLI+9Q3Z9UU42jniv
	vjtFNDe2u0REn2RHSX4XYBC5SrOr0JqOOrkCCMB8LOquqPYlf2fIPNqT/nUf6ykDtPufF++DZxZ
	YWeQ63XjStVwtfYH4GiEtYAV0OBur9f+nHAAaD2YQPF6OWlhxkBUukTgpL5V/nZ+Ygbec9YEGzc
	UwOQnUZ4Vz/40QdQkjxTKycAtG4gI8kDTSgI7QMFzW5rKoK9bvW3x17FIAYnFWcXJi43CVHPJni
	KXr/fVquxD1QPtRHQxO1JxxomOJSO+xtvoFQMXgTV/Xw/LL/vSXj/JDsEPKGY/OGrL0sDuK0NNq
	53MKcS56cd1nGhUf0Qco7aaFhYZTQWorQAXjkpvz3/F/kA0odr0+oR0yC+9Q+37iiyQQL9mrloA
	==
X-Received: by 2002:a17:90b:5544:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b5e05d618dmr8430130a91.18.1796612738857;
        Sun, 06 Dec 2026 19:05:38 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm20061413a91.0.2026.12.06.19.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:05:38 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	puranjay@kernel.org,
	xukuohai@huaweicloud.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH bpf-next 7/7] selftests/bpf: Test JITed calls of subprogs
Date: Mon,  7 Dec 2026 03:04:54 +0000
Message-ID: <20261207030454.1522917-8-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
References: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_190539_840222_1166485E 
X-CRM114-Status: GOOD (  17.42  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexei Starovoitov <ast@kernel.org>

Check that a call in tail position is a jump on x86, that it stays a call
when the callee gets a pointer to the stack, and the short frame on arm64.
Check that a callback loads the arena base for the subprogs that it calls,
and that insns are not combined when there is a jump to the second one.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 .../selftests/bpf/prog_tests/verifier.c       |   6 +
 .../bpf/progs/verifier_jit_subprog.c          | 184 ++++++++++++++++++
 2 files changed, 190 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_jit_subprog.c

diff --git a/tools/testing/selftests/bpf/prog_tests/verifier.c b/tools/testing/selftests/bpf/prog_tests/verifier.c
index c9645cfb5a7f..2a96a3fb6e62 100644
--- a/tools/testing/selftests/bpf/prog_tests/verifier.c
+++ b/tools/testing/selftests/bpf/prog_tests/verifier.c
@@ -77,6 +77,7 @@
 #include "verifier_iterating_callbacks.skel.h"
 #include "verifier_jeq_infer_not_null.skel.h"
 #include "verifier_jit_convergence.skel.h"
+#include "verifier_jit_subprog.skel.h"
 #include "verifier_jumps_ahead.skel.h"
 #include "verifier_kfunc_packet_access.skel.h"
 #include "verifier_kfunc_uninit.skel.h"
@@ -321,6 +322,11 @@ void serial_test_verifier_jit_inline(void)
 		run_not_blinded("verifier_jit_inline", verifier_jit_inline__elf_bytes);
 }
 
+void serial_test_verifier_jit_subprog(void)
+{
+	run_not_blinded("verifier_jit_subprog", verifier_jit_subprog__elf_bytes);
+}
+
 void test_verifier_jumps_ahead(void)          { RUN(verifier_jumps_ahead); }
 void test_verifier_kfunc_packet_access(void)  { RUN_TESTS(verifier_kfunc_packet_access); }
 void test_verifier_kfunc_uninit(void)         { RUN_TESTS(verifier_kfunc_uninit); }
diff --git a/tools/testing/selftests/bpf/progs/verifier_jit_subprog.c b/tools/testing/selftests/bpf/progs/verifier_jit_subprog.c
new file mode 100644
index 000000000000..fca989ab5132
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/verifier_jit_subprog.c
@@ -0,0 +1,184 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+#include "../../../include/linux/filter.h"
+#include "bpf_misc.h"
+
+#if defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64)
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARENA);
+	__uint(map_flags, BPF_F_MMAPABLE);
+	__uint(max_entries, 1);
+} arena SEC(".maps");
+
+__u64 arena_val SEC(".addr_space.1") = 42;
+unsigned long unknown_one = 1;
+unsigned long unknown_zero;
+
+#define __subprog __naked __noinline __used static unsigned long
+
+/* It overwrites r6 - r9 and the stack below the frame of its caller, and returns *r1 */
+__subprog callee(void)
+{
+	asm volatile (
+		"r6 = 6; r7 = 7; r8 = 8; r9 = 9;"
+		"*(u64 *)(r10 - 8) = r6;"
+		"*(u64 *)(r10 - 16) = r6;"
+		"r0 = *(u64 *)(r1 + 0);"
+		"exit;"
+	);
+}
+
+__subprog jumps(void)
+{
+	asm volatile (
+		"r6 = 1; r7 = 1; r8 = 1; r9 = 1;"
+		"*(u64 *)(r10 - 8) = r9;"
+		"call callee;"
+		"exit;"
+	);
+}
+
+SEC("tc")
+__description("call in tail position is a jump")
+__success __retval(10042)
+__arch_x86_64
+__jited("func #1")
+__jited("...")
+__jited("	nopl	(%rax,%rax)")
+__jited("	pushq	%rbp")
+__jited("...")
+__jited("	popq	%rbx")
+__jited("	leave")
+__jited("	jmp	0x{{.*}}")
+__arch_arm64
+__jited("func #1")
+__jited("...")
+__jited("	stp	x29, x30, [sp, #-0x40]!")
+__jited("	mov	x29, sp")
+__jited("...")
+__jited("	ldp	x29, x30, [sp], #0x40")
+__naked void tail_position(void)
+{
+	asm volatile (
+		"r6 = 1000; r7 = 2000; r8 = 3000; r9 = 4000;"
+		"*(u64 *)(r10 - 8) = 42;"
+		"r1 = r10;"
+		"r1 += -8;"
+		"call jumps;"
+		"r0 += r6; r0 += r7; r0 += r8; r0 += r9;"
+		"exit;"
+		::: __clobber_all
+	);
+}
+
+__subprog passes_fp(void)
+{
+	asm volatile ("*(u64 *)(r10 - 8) = 42; r1 = r10; r1 += -8; call callee; exit;");
+}
+
+SEC("tc")
+__description("call in tail position gets a pointer to the stack")
+__success __retval(42)
+__arch_x86_64
+__jited("func #1")
+__jited("...")
+__jited("	callq	0x{{.*}}")
+__jited("	leave")
+__arch_arm64
+__naked void tail_position_fp(void)
+{
+	asm volatile ("call passes_fp; exit;" ::: __clobber_all);
+}
+
+__subprog load_arena(void)
+{
+	asm volatile (
+		"r1 = %[arena_val] ll;"
+		".8byte %[cast];" /* r1 = addr_space_cast(r1, 0, 1) */
+		"r0 = *(u64 *)(r1 + 0);"
+		"exit;"
+		:
+		: __imm_addr(arena_val),
+		  __imm_insn(cast, BPF_RAW_INSN(BPF_ALU64 | BPF_MOV | BPF_X, BPF_REG_1, BPF_REG_1,
+						BPF_ADDR_SPACE_CAST, 1))
+	);
+}
+
+__subprog arena_cb(void)
+{
+	asm volatile ("r6 = r2; call load_arena; *(u64 *)(r6 + 0) = r0; r0 = 0; exit;");
+}
+
+SEC("tc")
+__description("callback loads the arena base for a subprog")
+__success __retval(42)
+__arch_x86_64 __arch_arm64
+__naked void arena_callback(void)
+{
+	asm volatile (
+		"*(u64 *)(r10 - 8) = 0;"
+		"r1 = 1;"
+		"r2 = %[arena_cb] ll;"
+		"r3 = r10;"
+		"r3 += -8;"
+		/* unknown flags, bpf_loop() is not inlined */
+		"r4 = %[unknown_zero] ll;"
+		"r4 = *(u64 *)(r4 + 0);"
+		"call %[bpf_loop];"
+		"r0 = *(u64 *)(r10 - 8);"
+		"exit;"
+		:
+		: __imm_addr(arena_cb),
+		  __imm_addr(unknown_zero),
+		  __imm(bpf_loop)
+		: __clobber_all
+	);
+}
+
+SEC("tc")
+__description("jump to the second insn of a pair")
+__success __retval(116)
+__arch_x86_64
+__jited("	leaq	0x8(%rdi), %rsi")
+__arch_arm64
+__naked void jump_into_pair(void)
+{
+	asm volatile (
+		"r7 = %[unknown_one] ll;"
+		"r7 = *(u64 *)(r7 + 0);"
+		"r1 = 100;"
+		"r2 = r1;"
+		"r2 += 8;"
+		"r3 = r2;"
+		"if r7 == 1 goto 1f;"
+		"r3 = r1;"
+	"1:"	"r3 += 8;"
+		"r0 = r3;"
+		"r4 = r7;"
+		/* ZF is set at 2: */
+		"if r7 == 1 goto 2f;"
+		"r4 &= 3;"
+	"2:"	"if r4 != 0 goto 3f;"
+		"r0 = 1;"
+	"3:"	"exit;"
+		:
+		: __imm_addr(unknown_one)
+		: __clobber_all
+	);
+}
+
+#else
+
+SEC("tc")
+__skip("not supported")
+__success
+int jit_subprog(void)
+{
+	return 0;
+}
+
+#endif
+
+char _license[] SEC("license") = "GPL";

