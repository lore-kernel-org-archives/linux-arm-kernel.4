Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB07606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OFpzjb75;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=gzg7x1Th;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDnjkpQw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fOFcp9Zt3c4qHP0DrFujoZxFYsgdnHsJVoxLIAczb0I=; b=OFpzjb75ufKaWI
	uTveP+pkAP0CHPbONw5DPWwMjz7ZxRc1lpxYIIcnEuqvU6vTz92lv44+gJ6EYxbD7xT2O35/KqFbr
	c1n6sfK5FR7sMxoLsdf4yxJkr0/ldxaV3pnPTsKprn24QAO/BFLCMM9kjVy7IyrHfkiZcjyvG9JgA
	R4fMZzNOBdyJo5hEGknccBmleWpOdXth6v/HLlAQI0ycM7h6rvElOc2Xn/jiHiUsmjCUrU8lt9goz
	RjWFPhsLmDSeniWnnBFo0p321Gk0PwRkDEXKeeFl7Y2wLqesTA2csLnlgDRse88Tjl2cyt+ktYPXt
	aMEfiv5DIyPE3cRoNSkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4R-00000006EiJ-243r;
	Tue, 01 Dec 2026 01:54:15 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3v-00000006Dw2-1QSH
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 01:53:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=fOFcp9Zt3c4qHP0DrFujoZxFYsgdnHsJVoxLIAczb0I=; b=gzg7x1The7BbAo6udYNsNz24O9
	t1POsn6QLUrgExteqBLiSXXA8t73NDRXS42EL8aTpb/e2a4GOWuJqrxxg0tU7ggDqMI3XT3Tc30gj
	rbHwbJYvZ3MWdxS26lSIRCiVo2lXj4sLfe23qBS5jM/bN1OCUG/z7zbc0Bc2A14VaarUtCJx8ztUn
	p6GLwEQGLzjmZ4mX/iH1CFVw1OtlGGcHAVmB0cW3HXqIFSb+VxavOn2Z4mtSV/iy4i7mz4MSPzAQd
	jmMrvVT+WDpZiBgFbuJWXhsm8ZVV3N1nDdbh7QxWRBecyhfkooMontFwSnmyTyNnx7HAaKrKu9C6H
	1rfbGmAA==;
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3n-0000000Du2W-3Ujc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:37 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so142491925e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090008; x=1796694808; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fOFcp9Zt3c4qHP0DrFujoZxFYsgdnHsJVoxLIAczb0I=;
        b=SDnjkpQwOffPNHl76N8O9lNkEaKLX64Dhw2ubo67PwbOy3ZYHGpotVwGZlfycAEYet
         NFUtLtGeneWOD9vJArx/uv9RiqV4k8na99hU5Wt72soNLhrbPoKjEnaErgfxTiYyx3/e
         bSuKiAkNgLZWFL9xmeoixiFSHY3R8eNAbwpnvzYc8xOAyPkAenbpMPlmA39OWsk68k4r
         jDV/rzz6M7nJgmxpcfVYa/C3euVPYiUqwGXevbOiXswhr9Z51DkC0KYJ/FT/jWMh7rcn
         uLkNS8wRmLkmcNc1Z9UOgY/pSFthivRQv9zFUoz693C2u4IxWso2mpdsG7gr1JoMd4zx
         Mv4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090008; x=1796694808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fOFcp9Zt3c4qHP0DrFujoZxFYsgdnHsJVoxLIAczb0I=;
        b=z9cty3SyyPDLt9h/eEmDFxw1x0MBElWY6MV4YtNbf33hInDYEg3o0NG6psTyKgBnMc
         KcK/UGK7kyBqLcxzUJIs/RYRET5/E5C6bke1OdoB7vrsXj+oZvQ8vwH1rXuXGkGDNmU7
         /o6HK1JngZAzptwfjEXk1XTxGXnLZO7Baq2ywNFuxxl9qog+/wEPEblHIKAWRhQ9ji9n
         jHDIoSh/jqk61AQDCoiQoN/PChL6zWz2u1lIxNmRZsPC1A6Uvqrx/J0k+MUs62/SURuC
         DpmoQo+CYh7dSeplbmUtVdwAMnABSk3+I5nbHidpkLc+skq1sGzQ0FjovLEEKoKZ22cV
         cQgg==
X-Gm-Message-State: APuU4Z+Mv1h5KdqNVk8cglkobh1B0UeJKeevgtXcOhCO6astpeLAchbe
	dzmiAcoOum/Fp0JW447JG3gPz8/TLkVao8hGtsB2sfhHuGv27dk/QGOtc322LgZERt6DevWw
X-Gm-Gg: AZFdTZfRuCzYgKk0ABTuiVjBExJs00MNwUYWp3kV0lkbiD+kOeAG4R4U04u9t0G+E7w
	a7dYJOC0xDWZOcdyCnARciHXfccO2bU/9lhhbiej85ncgewUUaZ/bgnOrZAccR1zOwApMNltoMw
	ksDYEg8SS9+Z0z9CyFzDXzEr7H3CZWqnxBRa5O1WNb4CR/bFGxeCD1TXsXENhoEYlAIRHjam2yX
	yhweTXhPMdqY89yKDlyhGFuwX2+j3xDoA1mAvy3FLfnuKtv3/WJcEH+YbQTJalAuCIq2sCIoGCM
	lxU+VqTp+Jx27AJGnsliTbpPvOs64a923RC65tQ5tB9OrjHujW+IH/GjaZAkV5XuVlBIMVJ5+aP
	b4Plk2aY1Cb5TOcn/zuxx9JWTbWFRfn13r8zinRS0VTdxPPymGtLcETSQ4H0+bfw73hsy/xfyo/
	6ySN8YGPEkZ7z5fgO5I0rPr0UQ7LvUzqDxFxb8WLt1FVLhMh7kQRX45S679TfhSHXzyzbiUn8oc
	aL6OGauucHmD7A/iQiN4b8QlA5zrblQRAMeRZ/7knF8pOrkkMz/Cz/40OwjjtdKWyriYbn1BhSq
	DqY3MoMWhtHYSXfZkbs57hdp98JQT46vKSotIW/kNZGy3RuYR1T0vwSUgtM=
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr753067695e9.15.1796090008135;
        Mon, 30 Nov 2026 17:53:28 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:27 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 25/43] arm64: Size and align the zero page and FDT ptes for PAGE_SIZE_MAX
Date: Tue,  1 Dec 2026 01:51:57 +0000
Message-ID: <20261201015240.1017259-26-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_015335_924133_2B05CA80 
X-CRM114-Status: GOOD (  14.11  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

The zero page and the page table buffer used to map the FDT during early
boot have to be big enough and aligned for whichever page size is
selected at boot, so declare them for PAGE_SIZE_MAX instead of
PAGE_SIZE. This affects empty_zero_page and its declaration in
linux/pgtable.h, and the ptes array in map_fdt().

For a compile-time page size PAGE_SIZE_MAX equals PAGE_SIZE and there is
no functional change. For a boot-time page size, unused memory could be
freed once the page size is known, but that is not done here.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 5394b3c8ab37b41a0e4943c2b0f8220fc63a07a6)
---
 arch/arm64/kernel/pi/map_kernel.c | 2 +-
 include/linux/pgtable.h           | 2 +-
 mm/mm_init.c                      | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kernel/pi/map_kernel.c b/arch/arm64/kernel/pi/map_kernel.c
index fa3549701927..16f12fa8c890 100644
--- a/arch/arm64/kernel/pi/map_kernel.c
+++ b/arch/arm64/kernel/pi/map_kernel.c
@@ -213,7 +213,7 @@ static void __init remap_idmap(bool use_lpa2, int page_shift)
 
 static void *__init map_fdt(phys_addr_t fdt, int page_shift)
 {
-	static u8 ptes[INIT_IDMAP_FDT_SIZE_MAX] __initdata __aligned(PAGE_SIZE);
+	static u8 ptes[INIT_IDMAP_FDT_SIZE_MAX] __initdata __aligned(PAGE_SIZE_MAX);
 	static bool first_time __initdata = true;
 	u64 limit = (u64)&ptes[INIT_IDMAP_FDT_SIZE_MAX];
 	phys_addr_t efdt = fdt + MAX_FDT_SIZE;
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 66d369870a74..e3544dd7871d 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -2075,7 +2075,7 @@ static inline unsigned long zero_pfn(unsigned long addr)
 	return zero_page_pfn;
 }
 
-extern const uint8_t empty_zero_page[PAGE_SIZE];
+extern const uint8_t empty_zero_page[PAGE_SIZE_MAX];
 extern struct page *__zero_page;
 
 static inline struct page *_zero_page(unsigned long addr)
diff --git a/mm/mm_init.c b/mm/mm_init.c
index d99af80ec752..0abbe36f5667 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -62,7 +62,7 @@ unsigned long zero_page_pfn __ro_after_init;
 EXPORT_SYMBOL(zero_page_pfn);
 
 #ifndef __HAVE_COLOR_ZERO_PAGE
-const uint8_t empty_zero_page[PAGE_SIZE] __aligned(PAGE_SIZE);
+const uint8_t empty_zero_page[PAGE_SIZE_MAX] __aligned(PAGE_SIZE_MAX);
 EXPORT_SYMBOL(empty_zero_page);
 
 struct page *__zero_page __ro_after_init;

