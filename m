Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AE5606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 02:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CHTnjHIS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5DRaaPi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=; b=CHTnjHISB0W5iZ
	2j93tt1SZNMXBwVqVlbdFnL1pmUx9fTgS2HZ4Yv5/scYrZic+IxmMnLJv4nPRMuagTLMprsV1S7Tv
	itiwShdq4AiD0Z/AdcoReHr0zhjv7G+JjX953TD6YCyXpro7E9XkmkncI0OzTq6Bsj/XCc+CTiFlC
	7Q/ARipNNPW3/kDf/Z/FdL9Qf1fWnPEbPJYPHSlyw2X2ougNtHyHxPqPAlZQcoFQfmdt+UvS44iGD
	vohBvRPZx1qe9QyTCFZGlkQ/AyFQ1xCYqD+7P81LrcwCEyUEwX4zmM/7afZVQN7cFSyXNnNOOqcwh
	gs9YzZgXSFkTsH+Qu96Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIU-000000082C6-05sl;
	Tue, 08 Dec 2026 02:51:18 +0000
Received: from mail-pj2-x0b.google.com ([2607:f8b0:4864:39::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIK-0000000820j-4C8n
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 02:51:16 +0000
Received: by mail-pj2-x0b.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so982010a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 18:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698268; x=1797303068; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=E5DRaaPinGwHAAEqQO6dl1kYLS/nf8RPkytmqAv+kkKdNzsIUG6Y6YIYPSWM2Ff+SR
         WsklDeQN1auiaf8svP42DAHTspfHY3ig5qboPLSsgnf0IIq5F5sc6hNSsr2qt3QaFAoq
         k9XSbLiGSbcKzFi+FkS2+ARkwl05KSTKSbE9X53eX1UHOo3/wssZwf4BESIaHeyAdJOf
         xAoP8Ebgx2to9YEBEr7mTw9VCP3xrxJcShKxqkScpprWXLbfXKs3OzvbQKbu9oZZAT1y
         u2WC0FOuHkyktY6H8F1NHcky7EdIZSFDA22bnaRD9bRvZDOkaEvjS/vuX4YwnjQXZ7dU
         VGMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698268; x=1797303068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=msBnm4qpde+3DK2Eb9W1c+L538Uy7nj2wIw81i9+kQyxag/onZHMZJuES8S/hxtWEc
         3F9Jwe0RMx19aWcN6M9vfJsxAkZ9A+858IXC3IgTSUC/BOQZY2KzgeejqTGNSfyiZ3eX
         IdB5gdf22ZJMAhZRk5OMkBDH8fcFf5wE+hBcD2IUIe+rAaIHEszuPzPjxWkg9MXcnKu1
         17YldxsCJU/NwMzVhFy96Sih3mB/OSbQIi/Q5p/hm5g3MHDRl7CtolVHArrWDTZplGev
         lnXljMZK1/OuLDa5JWnIT0qi41RsE8kqR5TP/2ByqB39SCJnaxWW5ovsiMXY7Qo0/AVi
         D0Sg==
X-Forwarded-Encrypted: i=1; AL+hErEZcOX7Toemn8WwvmbhAlzzPjg21tYPGuCJbqxZnDXMlC3+ZSAmSkgSmy234MVN1F3bzCBmtcOfH06TuZ6E3Ah2@lists.infradead.org
X-Gm-Message-State: AB4q+uGoHHQNEbNnTwYcFpJLzA8OYgR3RBzSyzQwYAWis0E9DP8e0JLq
	BlaBj90vNn2GRJysu81hQ6/YgaDsgafIE9PPN0IAVWQywUxtyZxpnaf6
X-Gm-Gg: AZFdTZextMRLCjB7aP3tB4+aw4xtXVJKFkLKwv8nI/O00zR8neeA1zAtEEnHBDfxbBO
	8AsGUrcTu1ETJoMhla2BGGtDY1k/2uFG6PTMkxa4Bd0Rvp+oC2iICPcpfeIjpiaz0s+JIcTLAJm
	ny3z2BCI+PM2bkqXlfN0/TqMKREE+eHzsJrYWFj9kZAC7+TUEovMwJp9FAWBgGt0oxNcoXFd1hc
	qDXyAPdMjcjlNiwqt4z31dA7Enxt3Zjpv7GgmDpo3G61k73/SdLy9h3JpA+HGjxOfbszxi8ouef
	6mw7+Omaw1pBM/DJOqR2yUumW9eopfOBezKY9AVVtqMNjIttzsU52nXM4rcYp/39+fCWFsHR+1T
	20bFmfRlGxIbJ6lmmD+qSx3KhzyP50yLbYJOzGjiiru9FSWG9A06nfntmna/QnSj1NsYJNyx0uY
	yzeeb3lqwRV2FE4DkM6+LEfHObueanZHY7erH3aXJFigXS/qfnleOyrE7e0d8T5d3LHYgAUtNSy
	viPJ0LwrPUX65F0vQ/i7Bwx7tDML5J/eJhJz3Uw2muig+Q/kHp0EV11fdbs35tWgrQ0JHcBJojH
	Byq/8dEY68upN0KzNtw1NtfawczhfA3usfdSZ7cuRQ==
X-Received: by 2002:a17:90a:da83:b0:3b4:a63:d581 with SMTP id 98e67ed59e1d1-3b5e054c1d3mr10564285a91.7.1796698268356;
        Mon, 07 Dec 2026 18:51:08 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:07 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 6/8] of: reserved_mem: add dumpable flag to opt-in vmcore
Date: Tue,  8 Dec 2026 10:49:30 +0800
Message-ID: <20261208024932.2843062-7-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_185110_128838_8A23EF41 
X-CRM114-Status: GOOD (  12.70  )
X-Spam-Score: -1.8 (-)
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

Add a 'dumpable' flag to struct reserved_mem to decide whether a
reserved area should be included in the kdump vmcore. Non-dumpable
regions are later marked MEMBLOCK_NODUMP; the filtering itself happens
in memblock, keeping the arch kdump code independent of the DT API.

Most reserved regions are owned by devices and do not contain data
useful for kernel crash analysis, so dumpable default to false.
Reusable CMA regions are different: their pages are handed back to the
buddy allocator and may contain key data for crash analysis, so set
dumpable to true in rmem_cma_setup().

Suggested-by: Rob Herring <robh@kernel.org>
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 include/linux/of_reserved_mem.h | 1 +
 kernel/dma/contiguous.c         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/include/linux/of_reserved_mem.h b/include/linux/of_reserved_mem.h
index 7a940d1815b6..caac366bcb66 100644
--- a/include/linux/of_reserved_mem.h
+++ b/include/linux/of_reserved_mem.h
@@ -15,6 +15,7 @@ struct reserved_mem {
 	phys_addr_t			base;
 	phys_addr_t			size;
 	void				*priv;
+	bool				dumpable;
 };
 
 struct reserved_mem_ops {
diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 865d7cd2f0e1..ff92dfb09649 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -555,6 +555,7 @@ static int __init rmem_cma_setup(unsigned long node, struct reserved_mem *rmem)
 		dma_contiguous_default_area = cma;
 
 	rmem->priv = cma;
+	rmem->dumpable = true;
 
 	pr_info("Reserved memory: created CMA memory pool at %pa, size %ld MiB\n",
 		&rmem->base, (unsigned long)rmem->size / SZ_1M);
-- 
2.43.0


