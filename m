Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37929606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UkJfwOlH;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jrfX4eeC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7PZ1DPXQI31bbZTsuXtRqAigiuVHvCZHbQibPlOovu0=; b=UkJfwOlHpvKu2QrD593Vp/Rq2B
	5AfrjT59oL4xa6944dVUEZTQjCanupheCcsWGKAngeqYeCV2M/EA9V7xRnk7kWGLYtu28uEonfyx5
	pxPZ0WfawpgCKE1nhsr4GBPu3376Ij4D0nnPAkcAsVn6lpfiqrJl7WWNgNiRhPWWcnClwXCpHYUF0
	8TW5IxVXH3DLnqbTW/FF343vjm9u/IHPNAine1ACMIkHRbvezmipGLqW8Vx+rJuTHnpRhlT9Lzjjt
	dYIFztDIVyYGi/GfU7AmJyRglQalYihsdju49lXKawk9+d0E0B9Wj8vSKCRi3UpIp0Xd80DVdWJn3
	cOrI9AXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPSr-00000008U86-3sS0;
	Tue, 01 Dec 2026 15:08:17 +0000
Received: from mail-pj1-x1046.google.com ([2607:f8b0:4864:20::1046])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPSo-00000008U2V-1dWa
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:08:15 +0000
Received: by mail-pj1-x1046.google.com with SMTP id 98e67ed59e1d1-3b0a13ae043so12858956a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137692; x=1796742492; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7PZ1DPXQI31bbZTsuXtRqAigiuVHvCZHbQibPlOovu0=;
        b=jrfX4eeCw7UNv7EETdIZYjlUCNNf91qmeSR4ccM/7MR3KV+NqG981TXsR6UM20ggUF
         Obyw9Ba7Vr3/oimxIPw7JEd3H8LbyNcwfJHfFwWwmOPwNTztVK541N51Q+uDDiz/1w0C
         Pk6mryGKwrr0KRtAZfAjWdnm8XeuDlVlQsSi5tDGPyP7v8y1b89uI7XCsBnm3dFmBt3m
         dAReVQ9hCRh26ayEd9FyGeIEVGybxjCjz2XDShOWf6xeAjL3rovEJ9cv+h5eb+CrHkY4
         lUjz7eVj1ZL5DfvBfRT/7CajPT26bGMbUkDnXOIRiJDJ5Yyx2sSEWldlFQdJ770GWxtm
         IN/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137692; x=1796742492;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7PZ1DPXQI31bbZTsuXtRqAigiuVHvCZHbQibPlOovu0=;
        b=SpXGrnyTPsqlZbBsRoqHsjHaLquKWMWcydetd79J5093JzD8Sz86n8klZk1IvWL7pt
         rT2HLj4S4zIqRYor1jsI0BdJqKvDpUb9u8YeU4W7SPlh+MkWZr4yjWuzzWWuAJA/fwjJ
         Gt3DAtTe2V55cucflY5y6sYlacSB9xZOrEy6THjumTSv/iSQKN1naLDIxOp+8BKw/bUS
         WLTnA1QMUxgllAjanKF3JoyG1/v2hv73DmCFeT3D3jcwd+yO5GOvtqM9SG0XnHokiDBq
         suYd3pHZjCfWemetPwf+LWbxJO7qw+oJHeMHaV5x3WvkvrbX/mdA1GTj51nhvOOmoAFx
         eE3g==
X-Forwarded-Encrypted: i=1; AL+hErGMcPwDog6LIVYCsIQGUzxnkd2tXqCXFlMEd+06XcDhBDcg8/avu2mOFbg7z2x+ki/nwjawGVLRLKT495ZY11s8@lists.infradead.org
X-Gm-Message-State: APuU4Z+iXz9jQxPWYwXeHlnvpuI8J1RbAzynT50nzo5Hpp9/u1VTvssO
	swe6+vhiJeVc7QMna47CkywA/XVL6EE0c10GNRITOUkoRGVWsGCxr0nkLu04J3L/lDTPM7OTyPR
	P5o1Qu73rsnbYUTJW6EJyOw==
X-Received: from pgp3-n1.prod.google.com ([2002:a05:6a02:62c3:10b0:cdd:ad4c:6247])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2f8f:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b41c9325b1mr36999020a91.40.1796137692260;
 Tue, 01 Dec 2026 07:08:12 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:47 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-6-jthoughton@google.com>
Subject: [PATCH v4 05/18] hugetlb_vmemmap: Allow architectures to dynamically
 disallow HVO
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_070814_481730_3D8166A8 
X-CRM114-Status: GOOD (  16.31  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For arm64, only some platforms support HVO. Add an arch hook,
arch_supports_vmemmap_remap(), to prevent HVO from taking effect if the
architecture lacks support. The hook is not HugeTLB-specific, so it can
also be used by other users of in-place vmemmap remapping (e.g. FS-DAX).

Check it in hugetlb_vmemmap_optimizable_size(), so that hstates are not
reported or treated as optimizable (e.g. by report_hugepages() and the
HugeTLB allocation and freeing paths) when the architecture does not
support HVO.

It may be the case that arch_supports_vmemmap_remap() returns false at
first but eventually returns true. This is the case on arm64, where
support depends on a system-wide CPU capability that is not yet known
when bootmem hugepages are allocated. Such architectures cannot pre-HVO
bootmem hugepages, so they must disable the section-based vmemmap
optimization in their vmemmap population path with
section_vmemmap_optimization_disable(). Their bootmem hugepages are then
optimized when they are gathered instead.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 include/linux/pgtable.h | 16 ++++++++++++++++
 mm/hugetlb_vmemmap.h    |  2 ++
 2 files changed, 18 insertions(+)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 13edae56c7e0..1ecfef54a2db 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -481,6 +481,22 @@ static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
 }
 #endif
 
+#ifndef arch_supports_vmemmap_remap
+/*
+ * arch_supports_vmemmap_remap - Whether in-use vmemmap mappings may be remapped.
+ *
+ * Vmemmap optimizations, such as the HugeTLB vmemmap optimization (HVO),
+ * remap vmemmap page table entries while they are in use. Architectures that
+ * can only do this under certain runtime conditions may override
+ * this hook. It may return false early during boot and true later. Once
+ * it becomes true, it must not start returning false.
+ */
+static inline bool arch_supports_vmemmap_remap(void)
+{
+	return IS_ENABLED(CONFIG_VMEMMAP_OPTIMIZATION);
+}
+#endif
+
 #ifndef __HAVE_ARCH_PTEP_SET_ACCESS_FLAGS
 extern int ptep_set_access_flags(struct vm_area_struct *vma,
 				 unsigned long address, pte_t *ptep,
diff --git a/mm/hugetlb_vmemmap.h b/mm/hugetlb_vmemmap.h
index 8b28063d78cc..5d4ad1b1d423 100644
--- a/mm/hugetlb_vmemmap.h
+++ b/mm/hugetlb_vmemmap.h
@@ -48,6 +48,8 @@ static inline unsigned int hugetlb_vmemmap_optimizable_size(const struct hstate
 
 	if (!is_power_of_2(sizeof(struct page)))
 		return 0;
+	if (!arch_supports_vmemmap_remap())
+		return 0;
 	return size > 0 ? size : 0;
 }
 #else
-- 
2.56.1.839.g22a8290db9-goog


