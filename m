Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3702B606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WXhU98LK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oT2CvWqCYzYIFqJrbjuFTCfDSk5pyw8lO2zMoPa+xmI=; b=WXhU98LK3PCK24
	FvSqmw9ALoRpuK2soWoqxm8/PnIzmZykTA8uy5o4EyKgVDVaGGnrjsHgIAzpWXVTVVIT9U6nKGalE
	PnDno+lDwdRYMmY1T7ZoVaaTYmYRuFNOcPYmUPVTIaqyRlRqVMUMWiEENQ3U1d6ULBf4MUxP6stAC
	X1YKHMyfkxBXDpi+n6x2+Jxt8jIBItAG3KMrSyqVxOpBV431gXM4XxXuuk8G0TijMs2NR9xotnaoM
	8wuPgxSLV6qO9p5ttKiGkmfM/9MVxAZxcWArhFA4PLG/yVtsmmCHcdyKZrMXw1/GrAIWlivizAyHd
	thKl2sA4wQXvw1Qi5vKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhSb-0000000G408-0TpQ;
	Thu, 10 Dec 2026 16:57:37 +0000
Received: from dggmsgout13.his.huawei.com ([124.71.94.104])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhSU-0000000G3xQ-3KMN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:57:32 +0000
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jlf4c1fNhz1rqpB
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 00:56:48 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id E4891406E4
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 00:57:18 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgD3LZXt2RprosU8Ag--.18013S3;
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
Subject: [PATCH bpf-next v2 1/3] arm64: cacheflush: Avoid migration between ISB and sending IPIs
Date: Thu, 10 Dec 2026 16:29:57 +0000
Message-ID: <1cf5a326c24d15fcebd1821878f1cc6b90647df4.1796919881.git.xukuohai@huaweicloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796919881.git.xukuohai@huaweicloud.com>
References: <cover.1796919881.git.xukuohai@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: cCh0CgD3LZXt2RprosU8Ag--.18013S3
X-Coremail-Antispam: 1UD129KBjvJXoWxZF4xJr1DXFyUJw4xWr1Dtrb_yoW5AF47pF
	Z3uws8tr4kWFyIk343JF42qryrZ34kJayfta43t34avw1YvFyjgrn3Kw1xXr1rZrZ5WF45
	ZanFvr98uFyDAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUP2b4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUGw
	A2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ew
	Av7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY
	6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14
	v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8ZVWrXw
	CIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x02
	67AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr
	0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUn89
	N3UUUUU==
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_085731_161559_0B2A7BE5 
X-CRM114-Status: GOOD (  16.22  )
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

flush_icache_range() ends its cache maintenance with a local ISB in
caches_clean_inval_pou(), then calls kick_all_cpus_sync() so every
other CPU refetches the text. The task can migrate between the ISB
and the IPI broadcast. In this case, the CPU that broadcasts the
IPIs misses both: the ISB ran on the old CPU, and the IPI skips the
sender. It can execute stale instructions it fetched before.

However, migration between the writing of instructions and calling
flush_icache_range() is safe. D-cache coherency carries the dirty
line to the point of unification, and the I-cache invalidation makes
the new instructions visible to every CPU, so it does not matter if
the CPU that performs the maintenance differs from the CPU that wrote
the text.

Disable migration across the ISB and the IPI broadcast.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/bpf/sashiko-outbox-252337@kernel.org/
Fixes: 3b8c9f1cdfc5 ("arm64: IPI each CPU after invalidating the I-cache for kernel mappings")
Signed-off-by: Xu Kuohai <xukuohai@huawei.com>
---
 arch/arm64/include/asm/cacheflush.h | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/cacheflush.h b/arch/arm64/include/asm/cacheflush.h
index 382b4ac3734d..bacbda9e4afc 100644
--- a/arch/arm64/include/asm/cacheflush.h
+++ b/arch/arm64/include/asm/cacheflush.h
@@ -10,6 +10,7 @@
 
 #include <linux/kgdb.h>
 #include <linux/mm.h>
+#include <linux/sched.h>
 
 /*
  * This flag is used to indicate that the page pointed to by a pte is clean
@@ -83,6 +84,17 @@ extern void sync_icache_aliases(unsigned long start, unsigned long end);
 
 static inline void flush_icache_range(unsigned long start, unsigned long end)
 {
+	/*
+	 * Disable migration so the CPU sending the IPIs is the one that
+	 * executes the local ISB. Migration between writing instructions and
+	 * calling flush_icache_range() is safe: D-cache coherency ensures
+	 * the dirty line is cleaned to the PoU, and the I-cache invalidation
+	 * makes the new instructions visible to all CPUs, so it does not
+	 * matter if the CPU that performs the maintenance differs from the
+	 * CPU that wrote the text.
+	 */
+	migrate_disable();
+
 	caches_clean_inval_pou(start, end);
 
 	/*
@@ -97,12 +109,12 @@ static inline void flush_icache_range(unsigned long start, unsigned long end)
 	 * just means that KGDB will elide the maintenance altogether! As it
 	 * turns out, KGDB uses IPIs to round-up the secondary CPUs during
 	 * the patching operation, so we don't need extra IPIs here anyway.
-	 * In which case, add a KGDB-specific bodge and return early.
+	 * In which case, skip the extra IPIs.
 	 */
-	if (in_dbg_master())
-		return;
+	if (!in_dbg_master())
+		kick_all_cpus_sync();
 
-	kick_all_cpus_sync();
+	migrate_enable();
 }
 #define flush_icache_range flush_icache_range
 
-- 
2.43.0


