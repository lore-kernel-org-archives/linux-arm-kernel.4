Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F18606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 03:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FMvhGCzD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZUIL4mX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K/i4PmipvoBrLbJ6c46sXmdQYtxIDTJgXRbG/9lwe/4=; b=FMvhGCzDCrtjgf
	qVc9qu/qX5i4iTKpK0r+nOPUVnbT6Ga2OuvZkz0jqbozO8t2ITAqZ5hUj16DS4riFHDTj/uFP7vHK
	pKuqf1djdQAb1EC+ts6tXhL3y5B9B57SHlWDzshbPiFr2wjWTtB5TV5/dLdX3yhznzxzkYnHmyFwj
	scihbZf9Q3PX60SI2B2FcbH8XwNnITvxM/jx6SfVFxkt0AN8OOzentIP5KlWouKhlx6W6aAMSpGTO
	qLCGtuH7V5M9s733rRN7vc37HPieL3/PkaLAy4lY+3rp6hou3AWWX0dMEn7alj2BOnBUBqQheFy+O
	Wlxhb9dUS62cgf2wrggQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaP2S-00000004VVI-1dYo;
	Mon, 07 Dec 2026 03:05:16 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaP2M-00000004VSK-0kVl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 03:05:11 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso475386b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 19:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612709; x=1797217509; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/i4PmipvoBrLbJ6c46sXmdQYtxIDTJgXRbG/9lwe/4=;
        b=HZUIL4mXJRkfhwuz4U6argIpcufDUP8dFPwY8/wqrZpnlNT/DbLkBZv/oqA/k56a/c
         RwSgzAFnKpeaH0C0oKG9rOHQ3yjyoRGFKwFNJvae/EvyoO/i5YE4bJrzKnatenNxVYBv
         lyVk3BDBLudsoXX6OgCyGPJ1IfxQgHXRXE3zXn1lfXUv6LlXtgE1g4u1lbgolR4b4J6X
         GVTIDa4/l3OIBJlOX3v9w2ix/qM1nievTbnZXEkuuB45gwAZA8OzhO+geOhrkQMSwNXM
         Q4HvH6n226Y7tGe7UZvZnnFQcYGO4aB+HvcBtn6lgKzyVugcff241Ft32WJz90bqE/N6
         wyMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612709; x=1797217509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K/i4PmipvoBrLbJ6c46sXmdQYtxIDTJgXRbG/9lwe/4=;
        b=KxIZDvXJsIYEqxaFoD6cgbvd4DlYBX5gQFoPYEJXf3/fgGsGGAlG/emjRHalKnagUQ
         +TLjobJS1iPvAYXXqIeK6x0cpIsQCDXJpf3gbospIitPgvzWj8GfE1j5u94pjGG5czy+
         1AApHgAnI+1LZisWoY6mJv2ShYAEWN3hy2EqauxZLPlL6Y+/VGqA/lPXbCim/F5bEMVE
         11dKxjX7JilParp7tTdknIQ13xU8YdBXPkyg2tm8Boz9gRN7widuKYHuTZvzlJ20vK2z
         QYzyWQjIkZviTCD1oV35Odljrbpxu1bPMphbagcs8/LZSAKScY6TWW1kpyjJJfVae6MN
         SImQ==
X-Forwarded-Encrypted: i=1; AL+hErFe0HhvwNGAeVFtfYq7fdNaFkYjOXR+BhCI0ZPNCujfKehYlYCjYyWBfvZ2/gibJJEa1ogn784tsjEvfRw/DLii@lists.infradead.org
X-Gm-Message-State: APuU4Z8lVbXNjirmytYk+A1AveykmjOz0gfdLg/ukuV8TibK/zhCYBAO
	6GEWll/mLE9tMY0AUZ9x/rnpGEmks89W4NPTQU/yZq6BFY+0WqBqgrPZ
X-Gm-Gg: AZFdTZfTMLK6YkJJCAQ/11w8iaFV4Ow9SDzeGqRZ3wx3jK1kH0LKdh8jUVdTjrGItkw
	oZ13R7s/mUCdY0ZlnpphWK768FuZkPoAiNnMoY2HSBzc949K/xgr+aMYaHN4AGQ/hO8hjIkZzWO
	oqpA3JPZoNRgF40wmGv4tz7qERlF5CldnpBzYARVtGnWIyxfnxkXo1oI/SddfmbeMvGXZIkxrtz
	hmye9VqLAS3Vu353EYqDzLnOw8qf/R6w/f7HksX32zetxPEU4YCZgMHQcdEKON7IMiBUjuiQOC/
	kZq558z8p+4Fm4LkSQ8UnS3yRTpsSWLmGJaLGoBpXw9IJmCpeF6uZsjBdlrCFKtm6v0x+LfFSg6
	3oKv+ZZblRTbtRl3Ec7bApaLv2NuTXnZ9IzD2AcqoUtr0tbGVy5cCU5gmrelNABJBUzGXLfhD6X
	WNALlO16SDjgEe96roCPE/Y8MzTlgo8UiyuSMK6nzvNos1mfBa2czSlnTp4hFynkm0ONbJp7VX4
	n77Lrv3JCQij3j//BdryjakMdTvKmyxFxfOgeLF0sCuG2FIh3QQqG4pkhhWH2lgjMoEYfiAHOqE
	s6vBZmzvw0kuqBeMxMsDbvFizwHXNGaf2e00ZucS0XMEL2Lt69cpYX86bZhR5fqNWZ3qyWQJgZM
	dZqTN1wr2DXvUo8uyYm4EFku4di9dSAVpwApzke277T8Dpv0U3ieJAZuOXha0NsxH8I1DwMK6GI
	I=
X-Received: by 2002:a05:6a00:929f:b0:886:458a:42e9 with SMTP id d2e1a72fcca58-8de2e9c21demr7793658b3a.49.1796612708774;
        Sun, 06 Dec 2026 19:05:08 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de138818e7sm4875368b3a.54.2026.12.06.19.05.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:05:08 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	puranjay@kernel.org,
	xukuohai@huaweicloud.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH bpf-next 2/7] bpf, x86: Emit short prologue for subprogs
Date: Mon,  7 Dec 2026 03:04:49 +0000
Message-ID: <20261207030454.1522917-3-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
References: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_190510_242607_A8E6EA35 
X-CRM114-Status: GOOD (  13.43  )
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

The prologue of a subprog has ENDBR, CFI hash and the insns for tail
calls. A subprog with aux->direct_calls_only is never a target of an
indirect branch and doesn't need the first two. The last one is needed
only when a tail call can be reached.

  old: endbr64                 new: nopl (5 bytes)
       nopl (5 bytes)               push rbp
       nopl (3 bytes)               mov rbp, rsp
       push rbp
       mov rbp, rsp
       endbr64

Keep 5 byte nop for fentry and freplace. Keep the space for the CFI hash
too, since bpf_func is at a fixed offset, but fill it with int3.

It's 11 bytes per subprog with IBT. test_xdp_noinline is 4.4% smaller.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 arch/x86/net/bpf_jit_comp.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 8f7948e2fee8..4dfdde673e54 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -530,6 +530,21 @@ static void emit_prologue_tail_call(u8 **pprog, bool is_subprog)
 	*pprog = prog;
 }
 
+/* No indirect branch comes here, and no tail call: no hash, no ENDBR */
+static void emit_short_prologue(u8 **pprog, u32 stack_depth)
+{
+	u8 *prog = *pprog;
+
+	for (int i = 0; i < cfi_get_offset(); i++)
+		EMIT1(0xCC);
+	emit_nops(&prog, X86_PATCH_SIZE);
+	EMIT1(0x55);             /* push rbp */
+	EMIT3(0x48, 0x89, 0xE5); /* mov rbp, rsp */
+	emit_sub_rsp(&prog, round_up(stack_depth, 8));
+
+	*pprog = prog;
+}
+
 /*
  * Emit x86-64 prologue code for BPF program.
  * bpf_tail_call helper will skip the first X86_TAIL_CALL_OFFSET bytes
@@ -2773,9 +2788,12 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 
 	detect_reg_usage(insn, insn_cnt, callee_regs_used);
 
-	emit_prologue(&prog, image, stack_depth,
-		      bpf_prog_was_classic(bpf_prog), tail_call_reachable,
-		      bpf_is_subprog(bpf_prog));
+	if (bpf_prog->aux->direct_calls_only && !tail_call_reachable)
+		emit_short_prologue(&prog, stack_depth);
+	else
+		emit_prologue(&prog, image, stack_depth,
+			      bpf_prog_was_classic(bpf_prog), tail_call_reachable,
+			      bpf_is_subprog(bpf_prog));
 
 	bpf_prog->aux->ksym.fp_start = prog - temp - cfi_get_offset();
 	bpf_prog->aux->ksym.fp_end = U32_MAX;

