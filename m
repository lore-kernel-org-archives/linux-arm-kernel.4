Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09D3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 12:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v0gP0flt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVs3STgv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VagU5hPKJmpi5Pa1Vv/YrL4Ncg54lgYD6y0scX2Gt2g=; b=v0gP0flt+nMPUxYGyQ0sjOnw8u
	5/UXfM73/DrvWOwvwDDS3vpc6ykqUqbcrZ+kWQ3evQdjW75yZoI1P+Peiq+bKWhx+0p2XXD00ZCRK
	0yoiq/gN/1asLwxs/oqH7OAW/NYGNYTmR+/qItc6uXojoWC0v3VGaMw2Dxx9w3Krm0twY1hZkc9a1
	6Eekkr6PNtkb6YcoVvQEF+s/CtaTn3chsDI8S4ZHBMxTeJL9Pz1QXFR/P7j5RS1aqqvszlgqA+HQl
	wR2PxSBVHrrZAHvHNoaLWXi1s/a2VX/Zf+mBEvQ7WF7LJqFT8GNfowNOD7NBHhUEQh0c7E5sE05S+
	m+t8EG+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVzt-00000003vIX-2WEe;
	Tue, 29 Dec 2026 12:08:09 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVzr-00000003vHd-1U7D
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 12:08:08 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c525b413cceso1012787066b.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 04:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798546085; x=1799150885; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VagU5hPKJmpi5Pa1Vv/YrL4Ncg54lgYD6y0scX2Gt2g=;
        b=qVs3STgvPBYR2LTycWAjCRNPduz2+aR8EosZnbOkvQO5f+LaCt/BFXapKOf3opmOVT
         6F11vop2Y1ZCacSTJVN3oQi8OnAbq8ut8ddPp/TPuEfi13CnXuLpwjEG5qkXOzhirqSn
         YGYZWMbmonx/OzyR75Xqm2+4/ys1KH06hkslloTeVKn9+FfZWYJLZAcFay4pNZrAl26Z
         HM2/s2ADWojNilpZ0AN6VbdO5uXp2gjTsgD20uD/gQintYEiGp3pKH/IFOHKcDzE6Kjm
         /hZq2HQNnyTKTpNlTIqXuvT6DQDg0VmMM7xqyVYD+KE1811Z3vTPBnzBCFMAoUxGRKr0
         LaAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546085; x=1799150885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VagU5hPKJmpi5Pa1Vv/YrL4Ncg54lgYD6y0scX2Gt2g=;
        b=WYuxVj0Cav52SuwBD8vOUw/2lG0115Mh7RoBP8M3wxLmtN0cnvo5GZ33XPcwium0E6
         FAT9dfE7t0hH/P53CscdcFSQIwBAuKyCU+PaszR3o0e56sZXWcx+uEnFyTcRdCDUi1EW
         vuPo4VNYgaIJsoBK7HR70NMXx/lXU7fz8gsPpAkiI3wnhYXPaVKXVDM5ORJisVGyjr+v
         os47kRwJl22Vy0F09Tn1vCRnSdNM0ziDj+eporqbNZY0/TyoO3PR8Q/djJTmcRJS5G2B
         /73q8K9hy6SoMNB5S9rzoLawu3GLTGleNAngyubQWnxl1YrssG/YCcQNXv6Gsntijjsc
         Hzew==
X-Gm-Message-State: AB4q+uEm33Yhey+dYRDr0km7i1vCAq74qlyGlMnxi29XpB1wuU+O72kk
	HjwED3OdNLGi2648gN6L8Kd7HbYDCkLs/EDroa7Fz3p18of9WWmnfxFc
X-Gm-Gg: AZFdTZfQTDHiuJLokpf8vZWSHR5tS/yF24oxxoi+JKPqCp80EoqfOgA9mEazAm58Ygz
	WDJpaQp5m7iHat07YrE+sdWlxDqi93eNxI95nC4yJIrrMqRwPd4VbTLaCUEsVLHc/aPepatjh41
	6+6PDPMUli4ZsgVHSpoVVyRbcYqcic5srL+XZhgv//K41akaAllBbYXG9kBl2K8znkZB1Aq+4PV
	ntP64z5wh5ySg6V6CwA46vnHoU9m/PjQCJUdHZPWcacXzovg1L3ksp1buPmEvp4ZRroEDIAiYRf
	Q98a/Zy7cm8ylbbGjH0t8siZQ3g9LwHVHVFINKMNoMgSr8M+cXFjHHS7ghn/Y3oeTU2gsIuitBf
	54BF81Jw8232uPmDjz/Zq2e78Zq7nGFTphvcBrRt34A9dNjAG6EmGTYzKGG/G8MalzNNfUVn6Ve
	5nFPeMKx5hpbA+goHwihcTjj7WjrZCj0CnSB1EsMoZGFS9z3pF6JLYmnoHNaVulNSUVkQqoW8IJ
	Ri4hQwEPyXsJ1yF090ttoJqFa4VOfUSiQzxVDfilAC9Lj7wEP/F5N081b7goSS+3fRCE17nX/BN
	tkPWqglry7yGpsmjt7MTKh4FJPxG1ZH0H7KsIa2+0XhMhVlk2SvskYhyUr9HZqPDG3tI4VP4SV8
	4yRhtKUK0/Zpqmhx7fjLMmb+qe8X7ezBQF24sedpL6yFjFDwdVWDpJAeMQU9Cs8S1V43igu1I1P
	ozsyr9O3ABkh5J3go+3w4prWWzG8ikPym3+Ax0T2bf
X-Received: by 2002:a17:907:3d55:b0:c52:490d:70e0 with SMTP id a640c23a62f3a-c59ea80ee3cmr1261498066b.37.1798546084860;
        Tue, 29 Dec 2026 04:08:04 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a3f4116b2sm305632966b.69.2026.12.29.04.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:08:04 -0800 (PST)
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
	stable@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf] bpf, arm32: Mask the shift count for register shifts
Date: Tue, 29 Dec 2026 15:07:58 +0300
Message-Id: <20261229120758.854973-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_040807_423329_C058BC65 
X-CRM114-Status: GOOD (  14.33  )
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
helpers.

The mask is applied at the call sites because emit_alu_r() is also used
for the 64-bit ALU operations, so it cannot tell a 32-bit shift from a
64-bit one.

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
 arch/arm/net/bpf_jit_32.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
index 16ae9c435c61..72bf82fa9ab1 100644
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
@@ -984,6 +991,12 @@ static inline void emit_a32_lsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	if (rt != tmp2[1])
+		emit(ARM_MOV_R(tmp2[1], rt), ctx);
+	emit(ARM_AND_I(tmp2[1], tmp2[1], 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do LSH operation */
 	emit(ARM_SUB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_RSB_I(tmp2[0], rt, 32), ctx);
@@ -1008,6 +1021,12 @@ static inline void emit_a32_arsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	if (rt != tmp2[1])
+		emit(ARM_MOV_R(tmp2[1], rt), ctx);
+	emit(ARM_AND_I(tmp2[1], tmp2[1], 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do the ARSH operation */
 	emit(ARM_RSB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_SUBS_I(tmp2[0], rt, 32), ctx);
@@ -1033,6 +1052,12 @@ static inline void emit_a32_rsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	if (rt != tmp2[1])
+		emit(ARM_MOV_R(tmp2[1], rt), ctx);
+	emit(ARM_AND_I(tmp2[1], tmp2[1], 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do RSH operation */
 	emit(ARM_RSB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_SUBS_I(tmp2[0], rt, 32), ctx);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.34.1


