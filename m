Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C7E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 22:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T7M990n9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Atb+Cd6G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RLuBkxCjGnVY3h+Jb9e00/IzotqN6iPUgEpkEhufHUs=; b=T7M990n9wFqXOCb3M3n5ULdAyn
	GmSHDOpm5+NCzlvHPRo3ICh9UAYawUVRvXDyx41E44t8T9SGRmNxBkw4J6+Zmsc6uUQM9vCT9tozn
	5c7f0JIpLO4J+lzWJ/oSnyr4PwsTAwEsqznzWor5+wW/jR/8Q7CORmwYktgRoDbJNwRykVYd+U63e
	JyliImrhZpLjyvQkyH++Dis6XJlONbyZlenp7aXalSi12JfLHsjzha9WICyd0aEdH0gXTkZCkSVUw
	6oEfTsvMgo8QBla867/b9/GGfcT1kIKDdsA8yGjA1kfCdmLvxlWRGZesg/Bc6pit6LMw5fkCRBWf8
	StIV0Ypw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifp1-00000004iu0-1vqY;
	Tue, 29 Dec 2026 22:37:35 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifoy-00000004itE-47Pj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 22:37:34 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so10591494a12.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 14:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583851; x=1799188651; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RLuBkxCjGnVY3h+Jb9e00/IzotqN6iPUgEpkEhufHUs=;
        b=Atb+Cd6GSx29IcPz2fJiC9oE7/SiK0oPnGSuF7L3ao493iY5y1uDjnx8yIGsgFEqAW
         uDN7jUc0N5tKkzk9lWLTvBVWAuSdj/20rZDSbPITEm+rXMUqVq5jjnrQwohiTCeuU1q8
         ACt3VOh3LgjU20esT+bHuCqkLlxx4QrnNDDviy1NUnZFjx/N00ecNWvPppyBIKzw/BwL
         BEA4Gt+7Z3XfmacH78l1c8eTKglEowetgTAtG1cuq8Ot6kzeirz8cZ7/HkKjRlMyR3ej
         ukpPKAykKgxVI13XRbVeKZbDxj8IoZ0sZ8CCznib8ku/9sPONziln/nyiiza4rWUzhgp
         j3+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583851; x=1799188651;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLuBkxCjGnVY3h+Jb9e00/IzotqN6iPUgEpkEhufHUs=;
        b=V6FCM0PyJU8N+snQDzeZT0ZOxYs24QZO+Q7f4l6f5HW+y4ZJsyeLvOfMLFLsbnyDj3
         yIGbDPegI9d2PsFGtQ425TjHU2RapH0nIk7Va2h3ARoi1bLj7ZEFF9BwKipvx8plnePY
         IYBC5yIBFcijugO/Jv8RcjicBAe9EQroZm+uhpqjOiq+kLcJxVcgZzXCqLmdHGp0i+0M
         CpvG2bcAVbqK9odFQ/do+EnYHpSak5KsqL2Ca6OVTfSCWbb8zC5/wYXf61eyM1/xazEz
         HIh/T0sr7bVNfIWPNQV42YbS8baXzQITo1Z3fH1DJ0oUldTewakht+EvWpmx6Zi41fyR
         ihzg==
X-Forwarded-Encrypted: i=1; AL+hErHTGxh1gORvTv1Xom4oZSZFr297aA28buhUh/CwgXlnrgjM+/E4VY8v3gz5ukfXP5pKRPvR5UsTzcgvjo7lJBiA@lists.infradead.org
X-Gm-Message-State: AB4q+uFzS4shF8EFX5ihMtexotpgrZhcGGTn1EWgf3OdM4+8Bd4/YgOL
	wGW6bzEROzBiF8ZA3O1hp7oOHiK/6gwtYsMWngTzTFTo08bXZtsfZRax
X-Gm-Gg: AZFdTZeCz6Wy68iH0Y+6dFtWlUpmTMvjP5rMY1XW9Q1NgIFhQqf2MZfUfJZ3Gq6KgSy
	iZoe3HEqWj7hzt6MRJE72KXfr7dVdco0LtLImD6Kji6HzOjVsime0w+N7reoJr98Rv9RH3UrHW8
	2kVcYPYMt4QWMOAXrv6B4FTX0XoPpPtv2J2wYCW1aiM/5Et4l4prd4GiL4nr7Ib9rWLKuu1UDxg
	Y0hE4jeid1KNGajuACnRg1Z+VGftOPkqZUNKsU64wHcd5yFLQSy+w2Co1LJ9B6DX9miT2cHrWe/
	orfg1YHu/KKMrw0Z8nKgXTKyWXvhWVCHn+1q0m1Y/qbn83fwQJytqdVVwvxD0vkdTGq+w4NWMn8
	eJu8AbL237cGZs6TTe6JkfVEV9UlzmFVOzjUEyBtd9dSZLdkALiFDLBmdneCH/2hyCFJqZKTqTm
	kE0qGUC5nzR8HZDpDhF3HvhzAQosSd9gXfthGS4R75yBGkMyteeENMYs2fk/GD5J+2XEIqfa/eD
	OrjTO7ZQJRB8OAxd6uJP3ZIJuMPvVn27BgEdIoRIPubRsTgTISM2LSs09IgiEcg9Z0SDjzPkrAl
	Uv0f41Fru7xK8TFI/Fw7WZ+q3DwQZMmiI1tzwp7jP3Tqb8XWBqjnWskGvj8psoQg7BZZO3eeKk0
	ky8rtgiMbkDQKyuVA3cUp/cmmZFt87X3RnZx/7tdpNbLUs2OX3jO6WU9f9D3+MI+cZq610lqzci
	j+tsequJCO2sK1bjPrmnE+FJCQZqoeIU53NLZoxZSO
X-Received: by 2002:a05:6402:916:b0:6d4:a781:15a4 with SMTP id 4fb4d7f45d1cf-6d4a7812077mr10654805a12.22.1798583850608;
        Tue, 29 Dec 2026 14:37:30 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm7205112a12.12.2026.12.29.14.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:29 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	linux@armlinux.org.uk,
	puranjay@kernel.org,
	illusionist.neo@gmail.com
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	linux-arm-kernel@lists.infradead.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf] bpf, arm32: Do not increment tailcall count when prog is NULL
Date: Wed, 30 Dec 2026 01:37:25 +0300
Message-Id: <20261229223725.1655672-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_143733_045665_0BC101C2 
X-CRM114-Status: GOOD (  14.86  )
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

The JIT stores the incremented tail_call_cnt before it checks the prog
array slot for NULL, so a tail call to an empty slot uses up one of the
MAX_TAIL_CALL_CNT tail calls although nothing was called. The interpreter
stopped doing that in commit 3733f4be2870 ("bpf: Do not increment
tailcall count when prog is NULL").

As a result, a program that does 33 tail calls to an empty slot and then
one to a populated slot reaches the target in the interpreter, but falls
through on the JIT. The limit is reached too early, never too late.

Move the increment and the store after the NULL check. The counter now
stays live in TMP_REG_1 across the prog lookup, so do the lookup in
TMP_REG_2. That holds at most copies of the array pointer and the index,
which are not used after the prog pointer is loaded. The number of
emitted instructions does not change.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-arm
(cortex-a15) with BPF_JIT=y and BPF_JIT_ALWAYS_ON=n, over three boots each.
With 33, 34 and 40 tail calls to an empty slot before the valid one, the
JIT differed from the interpreter before and matches it after. The limit of
33 successful tail calls is unchanged. The path for CPUs older than ARMv5TE
was not tested.

Fixes: 39c13c204bb1 ("arm: eBPF JIT compiler")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/arm/net/bpf_jit_32.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
index c0d81ff2224f..fe256f3578f5 100644
--- a/arch/arm/net/bpf_jit_32.c
+++ b/arch/arm/net/bpf_jit_32.c
@@ -1414,7 +1414,6 @@ static int emit_bpf_tail_call(struct jit_ctx *ctx)
 	/*
 	 * if (tail_call_cnt >= MAX_TAIL_CALL_CNT)
 	 *	goto out;
-	 * tail_call_cnt++;
 	 */
 	lo = (u32)MAX_TAIL_CALL_CNT;
 	hi = (u32)((u64)MAX_TAIL_CALL_CNT >> 32);
@@ -1422,9 +1421,6 @@ static int emit_bpf_tail_call(struct jit_ctx *ctx)
 	emit(ARM_CMP_I(tc[0], hi), ctx);
 	_emit(ARM_COND_EQ, ARM_CMP_I(tc[1], lo), ctx);
 	_emit(ARM_COND_CS, ARM_B(jmp_offset), ctx);
-	emit(ARM_ADDS_I(tc[1], tc[1], 1), ctx);
-	emit(ARM_ADC_I(tc[0], tc[0], 0), ctx);
-	arm_bpf_put_reg64(tcc, tmp, ctx);
 
 	/* prog = array->ptrs[index]
 	 * if (prog == NULL)
@@ -1432,18 +1428,23 @@ static int emit_bpf_tail_call(struct jit_ctx *ctx)
 	 */
 	BUILD_BUG_ON(imm8m(offsetof(struct bpf_array, ptrs)) < 0);
 	off = imm8m(offsetof(struct bpf_array, ptrs));
-	emit(ARM_ADD_I(tmp[1], r_array, off), ctx);
-	emit(ARM_LDR_R_SI(tmp[1], tmp[1], r_index, SRTYPE_ASL, 2), ctx);
-	emit(ARM_CMP_I(tmp[1], 0), ctx);
+	emit(ARM_ADD_I(tmp2[0], r_array, off), ctx);
+	emit(ARM_LDR_R_SI(tmp2[1], tmp2[0], r_index, SRTYPE_ASL, 2), ctx);
+	emit(ARM_CMP_I(tmp2[1], 0), ctx);
 	_emit(ARM_COND_EQ, ARM_B(jmp_offset), ctx);
 
+	/* tail_call_cnt++, only once the tail call is known to succeed */
+	emit(ARM_ADDS_I(tc[1], tc[1], 1), ctx);
+	emit(ARM_ADC_I(tc[0], tc[0], 0), ctx);
+	arm_bpf_put_reg64(tcc, tc, ctx);
+
 	/* goto *(prog->bpf_func + prologue_size); */
 	BUILD_BUG_ON(offsetof(struct bpf_prog, bpf_func) >
 		     ARM_INST_LDST__IMM12);
 	off = offsetof(struct bpf_prog, bpf_func);
-	emit(ARM_LDR_I(tmp[1], tmp[1], off), ctx);
-	emit(ARM_ADD_I(tmp[1], tmp[1], ctx->prologue_bytes), ctx);
-	emit_bx_r(tmp[1], ctx);
+	emit(ARM_LDR_I(tmp2[1], tmp2[1], off), ctx);
+	emit(ARM_ADD_I(tmp2[1], tmp2[1], ctx->prologue_bytes), ctx);
+	emit_bx_r(tmp2[1], ctx);
 
 	/* out: */
 	if (out_offset == -1)
-- 
2.34.1


