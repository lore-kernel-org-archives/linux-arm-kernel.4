Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7199606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 12:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tZ3sYGuI;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CEq6T9Kp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CjctHkoU024FX2pieOCM5I9jO2Obhv7GvJQq0hswOJ4=; b=tZ3sYGuI9C5c55
	xdQlFNnapI76tlfUCG5I0OPbrvR4GQ3PPcOrDEuIrxc3BOJq62FGkDDkvWvqEouZP2V7feGKgT//Q
	GiPB0pG8dteSTIeAFovrrO85LC5XjXNn7YjWZm1BkvPO9JtahTRiSFedoEOLHJ22IiSyPHgk4YZKQ
	MabL6HnCUOPpG/MP2TUFM+E63fdsbeGJa7OCYO0xV4zkHQ+/jRii/zRPoZ3rWDvYEzFL7C1M+qZVw
	4RnvgU8gTESUoQN3wVPotqmdG0R2D4Mp+z8mu/LnwRFmIz25eR7uzD/cAefK6TADRXnMbeCCQsItb
	SYJi8cRhYEnWA/aA9k9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWnd-00000003yba-2Vtp;
	Tue, 29 Dec 2026 12:59:33 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWnb-00000003yas-0PbA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 12:59:32 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c526cd606f0so795283366b.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 04:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798549169; x=1799153969; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CjctHkoU024FX2pieOCM5I9jO2Obhv7GvJQq0hswOJ4=;
        b=CEq6T9KpXwnXar0kKf6dawIo51VKMMj0CIvWL8FdX66XZRxnroRULwkjOe44lQR/uY
         hhREKQM7/npietqp7qzIXvQyWlIZz5JtVCLyfdwZ0Ms5SrGMl4/Kt7XO+MxDAnHwoRyC
         ByApTRyVpy/895yvcVx9s0SPdheShkUEUB3Z1Vscl9V6kT7csv11/mOKmfnxDzUQD7jf
         4mlY3kb+ASLLLMMQjmae3jHvpniUuomnvvySicuKjSJAWjVPXxX0E75C8kWpm7/kLEw+
         8/R2bYuhdmr2xJ/hD8CtG1Xks1ZcOEdP/PVC4cZ1lGvuiuAA8EsaX5lUVqib0hSlq+3I
         lUwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549169; x=1799153969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CjctHkoU024FX2pieOCM5I9jO2Obhv7GvJQq0hswOJ4=;
        b=vfuR1lnjBjWHjZgUr0Bvu/W+dwzz4ym0R9LK6AjXDuJAtU6J5FT+rV7UCOVlc21Zxb
         jJpwTaWP/s9L/qlxBFEPr+XURUJxYCpPEr8sASHDeHtZBd4pwy6fnA9fxGkqpvuT0wcc
         BTkGn+LEicTGATgtpp+3WWvTN+B2bwyUwO8tHDAZAFts7LG5al60CbHbjozdBdfG24RS
         B2wDDKMKzkua3DUdfQKdYVpOhaa9j/qy3YXG9sBbwJlWXoIgcbg3vlPoWPBUV7J6rPsr
         waZaVA5SGYR39BtbPxCoNYrsJ05CeIkHnu6zQI12OG9h4MhJ0lrp1HaYvJJpPF+ZWtCz
         ZQ4A==
X-Gm-Message-State: AB4q+uGFpBI3EiFlWrisyxqgb9UtR0AE0q3NOp3M/Gn3+uWCr8oKUBVq
	UTSmA5MOTVlHPWD8fNtM5Yl6Vkdk4LUrrc2UERKvyO7FhF4TrXn78mvc
X-Gm-Gg: AZFdTZfOnHb0nazN9io/ReLIWAfJ3I2x5lw+O6R9g79refGi+ZfyazBOmmFjCPSa5AU
	KhnvVWGjBv6cQyP0wyNRNtKtwJA5ubFUtq3V5P+lI+grlEFfXp4+DBTK1LzxSDrC1h2oq/cWcu8
	lFal4AKp18SvXtoiqkO3BiKhFtnYlKaNcTdISkwly3X7P1mpqeT31Jc/py/HNcR26MNyJExJSbi
	p+EP+Mb5kRTVv3/ZtciqhrQMsqJrad7eRmB2NSHsSvljJLRLaEfAI/aCA+5x805h8SsSM9LSeb5
	jkv0J/71qv/69WEZnwR2BINtiQXnbhU4rzYiumiFJUFr3D4TO6iLIqVGsx/aAbY8uwUtZIeT/bj
	dDYpovPQ3cgmqoKgtUnN006Ya5LrSqFMd3hhWvwsa7ivAV5J7xyB2+TP9L87Umh+mGZbaaW1bEB
	JrK2v5zZC44LwYQEasDtphmPSU3zS92Wy+JT5yhZneVxnYgK9rbn2f+xKbjQqhlGMBUTMwm85PY
	WUQKIOmbA+myllzUWdTuMnNDKU/sXmITJ+v646OHG55R9MnglOZvYMSN83bpC9wvQdQgp5dkTkg
	Djlwy/CnIfdh9XCKAvfgglriFLZ8/mV+K6+TPDNVc10aqgrZJrTlJNh9PNfWenKbR/kT1Ezno8D
	GYUdLrm5xXnxfxdmQZXUV/IrTHll5rkNo2+jlKuL24KR4lJBzhKM/Qe3zxLw8D/7I86B8apZ7Ua
	DupREsFCV5NM673xCrbPGhDvr1h5TC0rkt7WzGOoEszFaA6gqbRfXGrKtY10go1w==
X-Received: by 2002:a17:907:3e84:b0:c51:3b09:f7f8 with SMTP id a640c23a62f3a-c59ea808329mr1321846066b.25.1798549168719;
        Tue, 29 Dec 2026 04:59:28 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3312sm881888466b.42.2026.12.29.04.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:59:28 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	netdev@vger.kernel.org,
	linux@armlinux.org.uk,
	puranjay@kernel.org,
	illusionist.neo@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf v2] bpf, arm32: Mask the shift count for register shifts
Date: Tue, 29 Dec 2026 15:59:22 +0300
Message-Id: <20261229125922.860042-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229120758.854973-1-utkuerol71@gmail.com>
References: <20261229120758.854973-1-utkuerol71@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_045931_162519_B06695D2 
X-CRM114-Status: GOOD (  15.97  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ARM shift instructions take the count from Rs[7:0], so a count of 32
shifts everything out and a count of 64 shifts by 64, while BPF requires
the count to be masked with 31 for 32-bit and with 63 for 64-bit
operations. The JIT passes the count through unmasked, so the result
differs from the interpreter.

For example, with the classic socket filter

    ldi #1
    ldx #32
    lsh x
    ret a

the interpreter returns 1 and the JIT returns 0. The filter was attached
as uid 65534, so attaching it needs no privileges. ARSH leaks the sign
bit instead: 0x80000000 arsh 32 gives 0x80000000 in the interpreter and
0xffffffff on the JIT.

The upper half of a 32-bit result is already correct, bpf_jit_needs_zext()
is true and the verifier inserts the zero extension, so this is a wrong
value and not an out-of-bounds access.

Mask the count with 31 in the 32-bit path and with 63 in the 64-bit
helpers. The 64-bit helpers build the shift from two 32-bit shifts with
a split at a count of 32, so an unmasked count of 64 or more would take
the wrong branch; masking with 63 keeps the split correct.

The 32-bit register shifts reach emit_alu_r() through
emit_a32_alu_r64(); the 64-bit shifts have their own helpers. The mask
is applied in these callers rather than in emit_alu_r(), which has no
scratch register and would have to clobber the source, possibly a live
BPF register, to mask it there.

The same bug exists on powerpc64 and powerpc32; fixes for both are on the
list:

https://lore.kernel.org/bpf/20261228182723.664809-1-utkuerol71@gmail.com/
https://lore.kernel.org/bpf/20261229001500.742424-1-utkuerol71@gmail.com/

This was found by differential testing of the JIT against the interpreter
after the same problem was found on powerpc32 and powerpc64, and fixed
with the assistance of an AI coding tool (Claude Code). Tested under
qemu-system-arm with BPF_JIT=y and BPF_JIT_ALWAYS_ON=n, over three boots
each. On a battery of 1152 32-bit ALU programs, 31 differed before and
none after. On 6075 programs with 64-bit shifts by register, 954 differed
before and none after.

Fixes: 39c13c204bb1 ("arm: eBPF JIT compiler")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Changes in v2:
 - Drop the redundant ARM_MOV_R in the three 64-bit shift helpers.
   ARM_AND_I() takes a separate source register, so the move is not
   needed. Noted by the CI review.
 - Correct the commit message: emit_alu_r()'s shift cases are reached
   only for 32-bit shifts; the reason to mask in the callers is the lack
   of a scratch register in emit_alu_r(). Noted by the CI review.
 arch/arm/net/bpf_jit_32.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
index 16ae9c435c61..c0d81ff2224f 100644
--- a/arch/arm/net/bpf_jit_32.c
+++ b/arch/arm/net/bpf_jit_32.c
@@ -829,6 +829,13 @@ static inline void emit_a32_alu_r64(const bool is64, const s8 dst[],
 
 		rs = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 
+		/* Rs[7:0] is the shift count, BPF requires count & 31 */
+		if (BPF_OP(op) == BPF_LSH || BPF_OP(op) == BPF_RSH ||
+		    BPF_OP(op) == BPF_ARSH) {
+			emit(ARM_AND_I(tmp2[0], rs, 0x1f), ctx);
+			rs = tmp2[0];
+		}
+
 		/* ALU operation */
 		emit_alu_r(rd[1], rs, true, false, op, ctx);
 		if (!ctx->prog->aux->verifier_zext)
@@ -984,6 +991,10 @@ static inline void emit_a32_lsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	emit(ARM_AND_I(tmp2[1], rt, 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do LSH operation */
 	emit(ARM_SUB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_RSB_I(tmp2[0], rt, 32), ctx);
@@ -1008,6 +1019,10 @@ static inline void emit_a32_arsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	emit(ARM_AND_I(tmp2[1], rt, 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do the ARSH operation */
 	emit(ARM_RSB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_SUBS_I(tmp2[0], rt, 32), ctx);
@@ -1033,6 +1048,10 @@ static inline void emit_a32_rsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	emit(ARM_AND_I(tmp2[1], rt, 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do RSH operation */
 	emit(ARM_RSB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_SUBS_I(tmp2[0], rt, 32), ctx);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.34.1


