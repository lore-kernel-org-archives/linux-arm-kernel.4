Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B61A7606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s59aZc8d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EO2jd5T+CjpPtB2LW+KxOjX+aljMo2MsxZBE5Gin4XQ=; b=s59aZc8dOxntMe
	wSlOKE0KuMn6KRYEhJM3aeo/ctf8VoR9FiIlZaAD7BlqL2f9Tb0QqERhZzeScZEfoe2UPCqsRyPlq
	5faKrNcCHLh8PPlWIocqXZXwXEaS4RPzemDFJQvaNdJITmoSehHC7ig9ZBqaiF8Butqqqs/AF/pVg
	U1MpjMeM2v/CeFNkjfV5+prfBH5Tdr5e/lmKwpwasrYK8ZEq9ZHZvIVylFP6Tgy8Qp7yfSHDspryK
	Pnit3KAf79L6WmUCTmQyHK/rp4N7Qm15vUsTy5oZgVJxudUCbOYU7qTVxVQhk3NKYQZso+yQTfjSO
	pyBIjFuz0GVnLdLWXp2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhSX-0000000G3yZ-09K7;
	Thu, 10 Dec 2026 16:57:33 +0000
Received: from dggmsgout11.his.huawei.com ([124.71.93.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhST-0000000G3xP-46EP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:57:32 +0000
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jlf4Z4p8dz1c1Rw
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 00:56:46 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 2C3C0409E0
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 00:57:19 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgD3LZXt2RprosU8Ag--.18013S5;
	Fri, 11 Dec 2026 00:57:18 +0800 (CST)
From: Xu Kuohai <xukuohai@huaweicloud.com>
To: bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Barry Song <baohua@kernel.org>
Subject: [PATCH bpf-next v2 3/3] bpf, arm64: Remove instruction sync when invalidating freed image
Date: Thu, 10 Dec 2026 16:29:59 +0000
Message-ID: <ab1180edf5f7b1292ad730016ad70ad5324e3279.1796919881.git.xukuohai@huaweicloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796919881.git.xukuohai@huaweicloud.com>
References: <cover.1796919881.git.xukuohai@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: cCh0CgD3LZXt2RprosU8Ag--.18013S5
X-Coremail-Antispam: 1UD129KBjvJXoWxZFykCF1fKF45Wr4fWFyUZFb_yoWrCF1kpF
	nIvwn3Jr48Wr4UJF93Jw4UXr1rtanIgry3XryDWay0yF15Ary5GF1rKF1Iyay5Aryjkr4Y
	vryq9ry3XFyUJFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPIb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUWw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ew
	Av7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY
	6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14
	v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8ZVWrXw
	CIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x02
	67AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r
	1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jx
	CztUUUUU=
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_085730_338211_7139A85C 
X-CRM114-Status: GOOD (  14.95  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xu Kuohai <xukuohai@huawei.com>

bpf_arch_text_invalidate() fills a freed image with break instructions
and broadcasts instruction sync IPIs. The IPI is not needed since the
freed image is not used by anyone before it is reallocated, and the
reallocation path broadcasts its own sync IPI, so remove this
unnecessary IPI on the free path.

IPI broadcasts before and after this patch:

                                before             after
  ----------------------------  -----------------  -----------------
  load a prog with N subprogs   1                  1
  free it                       N                  0
  struct_ops map with M progs   1 per image page   1 per image page
  update of a trampoline        1                  1

N includes the main function.

Benchmarked the following cases on arm64 KVM guests with 16, 32 and 64
vCPUs, latency in usecs,

- prog load: load and close a socket-filter program with 64 subprogs in a
  in a loop for 20 sec. Measure the bpf_prog_load() syscall latency.

avg (us), lower is better:

              before  after
  ----------  ------  ------
  16 vCPU       6702    5449
  32 vCPU       7328    5474
  64 vCPU       7454    5657

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU      15964   10040
  32 vCPU      17398   13745
  64 vCPU      17317   14333

- struct_ops: create and destroy a struct_ops map with 4 callbacks in a
  loop for 20 sec. Measure the bpf_map__attach_struct_ops() latency.

avg (us):

              before  after
  ----------  ------  ------
  16 vCPU        168     158
  32 vCPU        231     236
  64 vCPU        395     395

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU        260     216
  32 vCPU        319     326
  64 vCPU        493     480

Removing the free-path IPI does not affect the struct_ops test latency,
since the progs are freed after the detach, outside the timed region. The
numbers are unchanged, as expected.

- cbpf filter churn: cpus/2 processes attach a cBPF filter to 256 sockets
  and close them in a loop for 20 sec, while one more process attaches a
  filter every msec. Measure the setsockopt(SO_ATTACH_FILTER) latency of
  this once-per-msec process.

avg (us):

              before  after
  ----------  ------  ------
  16 vCPU        187     143
  32 vCPU        294     242
  64 vCPU        446     415

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU        498     207
  32 vCPU       3292     679
  64 vCPU       4618    1102

Signed-off-by: Xu Kuohai <xukuohai@huawei.com>
---
 arch/arm64/include/asm/text-patching.h | 2 +-
 arch/arm64/kernel/patching.c           | 4 ++--
 arch/arm64/net/bpf_jit_comp.c          | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/text-patching.h b/arch/arm64/include/asm/text-patching.h
index cdec93e57377..33d4ebe9686c 100644
--- a/arch/arm64/include/asm/text-patching.h
+++ b/arch/arm64/include/asm/text-patching.h
@@ -8,7 +8,7 @@ int aarch64_insn_read(void *addr, u32 *insnp);
 int aarch64_insn_write(void *addr, u32 insn);
 
 int aarch64_insn_write_literal_u64(void *addr, u64 val);
-void *aarch64_insn_set(void *dst, u32 insn, size_t len);
+void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len);
 void *aarch64_insn_copy(void *dst, void *src, size_t len);
 void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len);
 
diff --git a/arch/arm64/kernel/patching.c b/arch/arm64/kernel/patching.c
index 82706c6e4b3a..8a12204d9ffe 100644
--- a/arch/arm64/kernel/patching.c
+++ b/arch/arm64/kernel/patching.c
@@ -190,12 +190,12 @@ noinstr void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len)
  *
  * Useful for JITs to fill regions of RX memory with illegal instructions.
  */
-noinstr void *aarch64_insn_set(void *dst, u32 insn, size_t len)
+noinstr void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len)
 {
 	if ((uintptr_t)dst & 0x3)
 		return NULL;
 
-	return __text_poke(text_poke_memset, dst, &insn, len, true);
+	return __text_poke(text_poke_memset, dst, &insn, len, false);
 }
 
 int __kprobes aarch64_insn_patch_text_nosync(void *addr, u32 insn)
diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index cf95f6e74411..4082e092b1fd 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -356,7 +356,7 @@ static void jit_fill_hole(void *area, unsigned int size)
 
 int bpf_arch_text_invalidate(void *dst, size_t len)
 {
-	if (!aarch64_insn_set(dst, AARCH64_BREAK_FAULT, len))
+	if (!aarch64_insn_set_nosync(dst, AARCH64_BREAK_FAULT, len))
 		return -EINVAL;
 
 	return 0;
-- 
2.43.0


