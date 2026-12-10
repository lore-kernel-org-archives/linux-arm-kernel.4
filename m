Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFC2606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jDJ2+bEw;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gWY+Wems
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g+YsAu1r25YKMqocjwtoUdKEUfQ3YEMr+mzb3zpQaMs=; b=jDJ2+bEwP+Ow0U1kNoMuAAMgR1
	hch3z3WO5VNrnMGq+CzM22OLzYbqaLlNIeh5f3kYXDsj6afex0Ta9GB3WlZzKOkDem3l2leHZM7ID
	Ozg9Se93Q2rVMvgr2vkkBZqGTLNdheYx6zgRsp5M3+uBasEnN9aacDACsOgiT7nqOXUW4nZMWRRsm
	JoAs+FlCh795AxDw5ByWPcg/hyYLY6zM0O3W/+Sr4ZLcldQPzQMPly2RJ4xNtsU/lzFUDYHnxBiJz
	ciS0i/cUhu9vxd2JS8HQMKpfXPlj5PctsV/qpw/0kGgXWzmLu/11I2l5gD0wxZEMySvkWSXE4xIJB
	iOhzvpNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJq-0000000GB3N-1CWU;
	Thu, 10 Dec 2026 17:52:38 +0000
Received: from mail-wm1-x345.google.com ([2a00:1450:4864:20::345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJj-0000000GAwx-2sT8
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:52:32 +0000
Received: by mail-wm1-x345.google.com with SMTP id 5b1f17b1804b1-4a204f135ffso496065e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925150; x=1797529950; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+YsAu1r25YKMqocjwtoUdKEUfQ3YEMr+mzb3zpQaMs=;
        b=gWY+Wemsj9y4dad1kh4Le738ZlLOF08g1X1FJWjpQvx7Pf+IyzX+phruP4H7KL6Fai
         M1asBgBDAdolbqecumMLbDrX/gSP+tKCKrS606kyYcaQlKxtBQ01i2wbkIzdFdT7gxwO
         GwKUbi7fm8FgQJMbpyi8OtEeHO5A0ljF+hnapD3AN7E+VoeTwQGKxIeXgR9E3WcnkU9g
         pG3wcJlAJ+ydWsWxeV1sad3ZJg4EvQ3llkONcnH+klYpcmNe776bNIV6CLwSWHROAI9k
         7t9guJUrUMOG/jeTnfRkLHGK8+MYi6bOj1+NYdC+TiG7QEaEnJUF8DXH3J278mwwf+rp
         y0fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925150; x=1797529950;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g+YsAu1r25YKMqocjwtoUdKEUfQ3YEMr+mzb3zpQaMs=;
        b=DreDJ76sMsipMicb5TCwtJtCeQrfHHwcnQ/4r3u/5HVuK+YcVyTs7MAH98OKohyEgi
         eANSYSX3CxDgQXEXZ/8muQkB2oQ525gajkq8PH55rutd8YvrgWr68QNqaw99RTQ8xvHC
         ii7S6SOlkJFBmrwdhy38ur/OdufYB6YH9QGYAaWWDW9FgrwkvwecXXxEg9PwrkO0a2h4
         RLzMohAwwCcrXs9C2TB608WsQ5nrAbpcN3R7wg/f6VvZS8gfu8yyrBXpscTNVc7P/BbZ
         7TLK927mo6y/Mzx7+ec11XhtsavMKXCqGUzzyUX3650UbKOdtNJOIreM4UcxprI5rqQM
         UJjA==
X-Forwarded-Encrypted: i=1; AL+hErF4Edc+GaLwpqg2kUtCbg1eKlgV1qTr7VrqKvy3qRdwj7kM5pOoFNu+UNyZF5gcYcKl5nJ6m5ki1X9W7sQ8aJVO@lists.infradead.org
X-Gm-Message-State: APuU4Z/XVQ6CBVP7Ep4jwYXZ+osJZPum2Zh1HlSd8ioG9Ixiwv8px5rB
	tieC9fw3uJLXLla8f/4xklp/shoNoBjm7l2QbeG5rkuQdf8fPBz/FiL2UDrmRf2lWOJkH8lENNb
	cGkVg9iQ2VC+3lBn0OMsbgg==
X-Received: from wmbz15.prod.google.com ([2002:a05:600c:c08f:b0:4ae:362d:4d6c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e47:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bc27a0d510mr1891225e9.12.1796925149957;
 Thu, 10 Dec 2026 09:52:29 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:07 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-8-vdonnefort@google.com>
Subject: [PATCH v4 7/9] arm64: Extract non-splitting direct map helpers
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_095231_751778_8AECCA52 
X-CRM114-Status: GOOD (  12.20  )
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The direct map API set_direct_map_invalid_noflush() and
set_direct_map_default_noflush() are gated with can_set_direct_map().
While can_set_direct_map() is globally false, it is still possible to
set the direct map without the need to split any block mapping for
specific regions marked with MEMBLOCK_PTEMAP.

Add the unchecked __set_direct_map_default_noflush() and
__set_direct_map_invalid_noflush() helpers so it is possible to set the
direct map on MEMBLOCK_PTEMAP regions.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/mm/pageattr.c | 58 +++++++++++++++++++++++++++++++---------
 1 file changed, 46 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
index 7e476caafd5e..07d3dd932459 100644
--- a/arch/arm64/mm/pageattr.c
+++ b/arch/arm64/mm/pageattr.c
@@ -167,8 +167,8 @@ bool __init direct_map_is_ptemap(struct page *page, unsigned long numpages)
 						      NULL, NULL);
 }
 
-static int update_range_prot(unsigned long start, unsigned long size,
-			     pgprot_t set_mask, pgprot_t clear_mask)
+static int __update_range_prot(unsigned long start, unsigned long size,
+			       pgprot_t set_mask, pgprot_t clear_mask)
 {
 	struct page_change_data data;
 	int ret;
@@ -176,10 +176,6 @@ static int update_range_prot(unsigned long start, unsigned long size,
 	data.set_mask = set_mask;
 	data.clear_mask = clear_mask;
 
-	ret = split_kernel_leaf_mapping(start, start + size);
-	if (WARN_ON_ONCE(ret))
-		return ret;
-
 	lazy_mmu_mode_enable();
 
 	/*
@@ -194,6 +190,18 @@ static int update_range_prot(unsigned long start, unsigned long size,
 	return ret;
 }
 
+static int update_range_prot(unsigned long start, unsigned long size,
+			     pgprot_t set_mask, pgprot_t clear_mask)
+{
+	int ret;
+
+	ret = split_kernel_leaf_mapping(start, start + size);
+	if (WARN_ON_ONCE(ret))
+		return ret;
+
+	return __update_range_prot(start, size, set_mask, clear_mask);
+}
+
 static int __change_memory_common(unsigned long start, unsigned long size,
 				  pgprot_t set_mask, pgprot_t clear_mask)
 {
@@ -316,28 +324,54 @@ int set_memory_valid(unsigned long addr, int numpages, int enable)
 					__pgprot(PTE_PRESENT_VALID_KERNEL));
 }
 
-int set_direct_map_invalid_noflush(struct page *page, unsigned int numpages)
+static int __set_direct_map_invalid_noflush(struct page *page,
+					    unsigned int numpages)
 {
 	pgprot_t clear_mask = __pgprot(PTE_PRESENT_VALID_KERNEL);
 	pgprot_t set_mask = __pgprot(PTE_PRESENT_INVALID);
 
+	return __update_range_prot((unsigned long)page_address(page),
+				   PAGE_SIZE * numpages, set_mask, clear_mask);
+}
+
+int set_direct_map_invalid_noflush(struct page *page, unsigned int numpages)
+{
+	unsigned long start = (unsigned long)page_address(page);
+	int ret;
+
 	if (!can_set_direct_map())
 		return 0;
 
-	return update_range_prot((unsigned long)page_address(page),
-				 PAGE_SIZE * numpages, set_mask, clear_mask);
+	ret = split_kernel_leaf_mapping(start, start + PAGE_SIZE * numpages);
+	if (WARN_ON_ONCE(ret))
+		return ret;
+
+	return __set_direct_map_invalid_noflush(page, numpages);
 }
 
-int set_direct_map_default_noflush(struct page *page, unsigned int numpages)
+static int __set_direct_map_default_noflush(struct page *page,
+					    unsigned int numpages)
 {
 	pgprot_t set_mask = __pgprot(PTE_PRESENT_VALID_KERNEL | PTE_WRITE);
 	pgprot_t clear_mask = __pgprot(PTE_PRESENT_INVALID | PTE_RDONLY);
 
+	return __update_range_prot((unsigned long)page_address(page),
+				   PAGE_SIZE * numpages, set_mask, clear_mask);
+}
+
+int set_direct_map_default_noflush(struct page *page, unsigned int numpages)
+{
+	unsigned long start = (unsigned long)page_address(page);
+	int ret;
+
 	if (!can_set_direct_map())
 		return 0;
 
-	return update_range_prot((unsigned long)page_address(page),
-				 PAGE_SIZE * numpages, set_mask, clear_mask);
+	ret = split_kernel_leaf_mapping(start, start + PAGE_SIZE * numpages);
+	if (WARN_ON_ONCE(ret))
+		return ret;
+
+	return __set_direct_map_default_noflush(page, numpages);
 }
 
 int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
-- 
2.56.1.987.g2ec0ab4260-goog


