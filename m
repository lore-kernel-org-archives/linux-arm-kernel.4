Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52607606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xR2S6wb7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CzaiHFmZHjhbTQNS7zeyxHblhxAfaFP1sQwUGXWyVNc=; b=xR2S6wb7EtFldnYbkQftFM02WA
	3rQY+gDtjfVOY3uYA+b9SDdlQ7tUncNaU5nuX8IC+obIJqRYuWiWGf8mwrbJ7+5sxY1KDUaWsD6TW
	l9z533yZB6piaHy39+sddQiBcHjJ9tfpdXtUxho7eIPBrUYvUlzPc9ePGgp4FRI7fZx8MvaYcgMWW
	G+4rGNB3Q5XicU/XEfEhST153BBh49eTVot9J0GVHW+h4E5SiCrl9ywFqkQ8V7jRG/ycDln1x7P1Y
	hi9GmsnL31i3gbHnkfcgW3DdqYHszaQnQudYEWT9Fa5fqLlQcGJajzqqeMeqJuieX6nPYRO9qRMRF
	wMMEOitw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhSb-0000000G40I-10nC;
	Thu, 10 Dec 2026 16:57:37 +0000
Received: from dggmsgout12.his.huawei.com ([124.71.93.112])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhSV-0000000G3xO-1Bwa
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:57:33 +0000
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jlf4b63Kkz1yRt
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 00:56:47 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id CD78E406E4
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 00:57:18 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgD3LZXt2RprosU8Ag--.18013S2;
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
Subject: [PATCH bpf-next v2 0/3] bpf, arm64: Reduce instruction sync IPIs
Date: Thu, 10 Dec 2026 16:29:56 +0000
Message-ID: <cover.1796919881.git.xukuohai@huaweicloud.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: cCh0CgD3LZXt2RprosU8Ag--.18013S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZFW8Jw4kJry3Jr4UCry3urg_yoW5tr1kpa
	43Zw13Jr4kWrW7t3sxJ3y8WryfGw48t345Jry2q34Fyrs8AryUWr15KFyIyrWYkry3Ar1j
	qrn8Kr15GryUuaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv2b4IE77IF4wAFF20E14v26ryj6rWUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG
	6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFV
	Cjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0E
	n4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I
	0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8
	ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAF
	wI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa
	7IU0s2-5UUUUU==
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_085731_648677_AF9E5193 
X-CRM114-Status: GOOD (  10.26  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64, instruction sync broadcasts IPIs to all online CPUs. A BPF
program with multiple subprograms can trigger this synchronization
once for every subprogram during loading. Populating a struct_ops map
triggers one broadcast per callback. Freeing a BPF image broadcasts
to invalidate text that nothing can execute.

For prog loading, batch the multiple subprog IPIs into one IPI after
every subprog is JITed. For struct_ops, change the per-callback IPI to
a per-page IPI, since a struct_ops map has at most 8 trampoline image
pages. For the free path, the IPI is not needed since the freed image
is not used by anyone before it is reallocated, and the reallocation
path broadcasts its own IPI, so remove this unnecessary IPI on the
free path.

Patch 1 fixes a bug discovered by sashiko: a task can migrate between
the local ISB and the IPI broadcast in flush_icache_range(), leaving
the broadcasting CPU without a context sync.

Patch 2 does the batch IPI.

Patch 3 removes the unnecessary IPI on the free path.

IPI broadcasts before and after this series:

                                before  after
  ----------------------------  ------  ------
  load a prog with N subprogs   N       1
  free it                       N       0
  struct_ops map with M progs   M       1 per image page
  update of a trampoline        1       1

N counts the main function.

Benchmarked the following cases on arm64 KVM guests with 16, 32 and 64
vCPUs, latency in usecs,

- prog load: load and close a socket-filter program with 64 subprogs in a
  in a loop for 20 sec. Measure the bpf_prog_load() syscall latency.

avg (us), lower is better:

              before  after
  ----------  ------  ------
  16 vCPU      10464    5449
  32 vCPU      15305    5474
  64 vCPU      24725    5657

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU      19552   10040
  32 vCPU      26080   13745
  64 vCPU      35146   14333


- struct_ops: create and destroy a struct_ops map with 4 callbacks in a
  loop for 20 sec. Measure the bpf_map__attach_struct_ops() latency.


avg (us):

              before  after
  ----------  ------  ------
  16 vCPU        356     158
  32 vCPU        620     236
  64 vCPU       1373     395

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU        451     216
  32 vCPU        789     326
  64 vCPU       1593     480

- cbpf filter churn: cpus/2 processes attach a cBPF filter to 256 sockets
  and close them in a loop for 20 sec, while one more process attaches a
  filter every msec. Measure the setsockopt(SO_ATTACH_FILTER) latency of
  this once-per-msec process.

avg (us):

              before  after
  ----------  ------  ------
  16 vCPU        171     143
  32 vCPU        276     242
  64 vCPU        442     415

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU        364     207
  32 vCPU       2586     679
  64 vCPU       5353    1102

v2:

- Fix migration between isb and remote cpu synchronization (sashiko)
- Switch per-struct_ops IPI to per-page IPI for struct_ops (Alexei)
- Append benchmark numbers (Alexei)

v1: https://lore.kernel.org/bpf/cover.1796545068.git.xukuohai@huawei.com/

Xu Kuohai (3):
  arm64: cacheflush: Avoid migration between ISB and sending IPIs
  bpf, arm64: Batch instruction sync IPI for prog and trampoline images
  bpf, arm64: Remove instruction sync when invalidating freed image

 arch/arm64/include/asm/cacheflush.h    | 35 ++++++++++++++++++++------
 arch/arm64/include/asm/text-patching.h |  3 ++-
 arch/arm64/kernel/patching.c           | 32 +++++++++++++++++++----
 arch/arm64/net/bpf_jit_comp.c          | 20 +++++++++++++--
 include/linux/bpf.h                    |  7 ++++++
 kernel/bpf/core.c                      |  8 ++++++
 kernel/bpf/dispatcher.c                |  1 +
 7 files changed, 91 insertions(+), 15 deletions(-)

-- 
2.43.0


