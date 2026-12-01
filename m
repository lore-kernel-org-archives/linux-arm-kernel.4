Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C432B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a5ykmK5W;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7pVT84I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4vWf09/4CL7GBplk3tVX2ZZ56BDOnx7T79MLnGfJ/jk=; b=a5ykmK5WEone+A
	EoCeEBBIDIw3LOXGt/yX9xpcFQfho7ps+K36i493T5Z5YOfnQcfw2vx+2Y8y6uUYo9QAvu8e9k1Tb
	CpXwpGypv9hyeji8rIyTqnV5MSAMkHa+Cy8mk35Udk/J9CbwL+18G8ODm9vBDEHB8kq+KsaEGhaRU
	ZOywBzYpMPAl3FDxcSEy7+qZ1tYSwI74RuHxuYu/TYavADvOgyFJvu4AbcQ/pIicU/OM5kQibD69b
	GhSYK8Q4bARjDpPjoLfxqDQT9Ay6AmzoUEYUwYr+HX8ucJqZ6Cdb3S0ySnkiE/ffE1BsF6+piGAjV
	YuFaWLeT715iuDUp7n4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD5g-00000006GGf-1jrj;
	Tue, 01 Dec 2026 01:55:32 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD41-00000006E2U-1xLa
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:59 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so445362f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090027; x=1796694827; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4vWf09/4CL7GBplk3tVX2ZZ56BDOnx7T79MLnGfJ/jk=;
        b=O7pVT84I1sKdAzfpho+vMfR39vfbaLehBYPo+xV8/R7Hr8Waw9ZoUJTe+S54/RpYWr
         KNwVMzArkYWhxiXkySTwB4+pRzobCLzViMRUCCExH2rGKPIAnrVP1DXGCVdXjwoDwB0A
         qSSdXMzoHVX1DsUBax60X9pRH6lsOnY6MzsrNuxD5ygjgd9cl9rhF35Zwn/OeODjnrl9
         BxJXkz84MrDR3mHGaKvKro6/3tGGZvDeGJCOBX6GdXKDmqX92VzvUJB4vUMNabaIHDUm
         uvSgSSvd7k6NYR2dxMqtC2OK3fgebfbQIPFRpD+8SnDgIYEoHj/WMu54M6ppIdxReFis
         4nnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090027; x=1796694827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4vWf09/4CL7GBplk3tVX2ZZ56BDOnx7T79MLnGfJ/jk=;
        b=Xm/RMGiKA1/lEO2T26Fv5vsCMOpnkvQEO7XKBskooolaPv7iOiQqq/hniPa54LqDZ3
         N+cKq3Qr7qMtiHuWoojnfGHFD+P2Pm0zcnkfaoXjJAjWpQu5Qdaey2LVTaAzwlIVTuYD
         od7AEkJ1xCfpxHJyWdGyscuwX9ZJr2PxQKjz9b25204jwfBjceiqXDCWHNuBvjPfhqBb
         k1qRVIRZqbXfhpbAwkU67OkV9pQmXQhwh+b7evrwxfn+4kEx/oROpu2CGEyGtQTvbA3u
         8185MNWFghy92t5Cq4jxlDwnTPat7tFVIHMXFawLoHcO7NBqIM0sVhWxdoG+4fgrq0WZ
         7bJQ==
X-Gm-Message-State: APuU4Z/0sSlstgGyP7RfqT1Mp1bpgWMMciqG/XMTC/aGQnQDb4oIEos7
	tQrRTXpXiPQhzVWLq1pjQsHRL4d1a4pBT+r2oRf9hsYFEf5Qw/HE7DFAKB3Rglg537ayihHH
X-Gm-Gg: AZFdTZetQwuRr6cGCb+Y9z8crGKGAnHQ+IWa/7YXbDzibMLaZ4iU5LMoeImKnHSMYef
	L0Ck8aPNb25cGDXN7Pe0AMmdfAQJgn4QbivDYGpM7x6GU2CPAA0Oyc8hAFCU24juD/aH6dI8ev8
	c740idBS8SUOgyUkdw9pvPMV4XtxebVzj97Rl3jNs8ZX76Z6ocoQvJmtRW0xVjAK+h9/DbaY2rJ
	hkRiop89PphlLZktAq14jikXEDPL+J7pKUeRL/hwSRCeMCJ3OKJtZpzuCFLtb1ilo4eAEiq5CtG
	T1RCUzAVUdKECnsO/MJs6C6FRts00LPW4VkG4Gk4Ep21moLhevJ//2heI7QT7ro+KjVfgfJaNT3
	t45/QwXAeUgmyS6bUyFMl+I52L7QP++nNs86Ef7c20HsK4DjXzeAkT+QOAZkjWkXJ9Ia/x5/Cz5
	YRPDa9o3mNVKXkP6pbBYGPAWPhBuQbO0jMwHmpsaJbs8ijA5LmbwWZVPFNAB3gF8gmHgvzXZWye
	8SFdhW9vK79pb1iqby2Mbd9hxdZWgfYyGhZSFW7kTqK73LMrFdjYcuM+6WOQYetH70pMtPv9GXS
	XAOPSqMyrt9m86Jh7qsIIHrgr7h1gVsGKV8F2g==
X-Received: by 2002:a05:600c:3e1a:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bb8881921cmr694373655e9.25.1796090027055;
        Mon, 30 Nov 2026 17:53:47 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:46 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Andy Lutomirski <luto@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 37/43] vdso: Lay out the data pages in VDSO_PAGE_SIZE units
Date: Tue,  1 Dec 2026 01:52:09 +0000
Message-ID: <20261201015240.1017259-38-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175349_753273_89CBFFFD 
X-CRM114-Status: GOOD (  23.70  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Curtin <eric.curtin@docker.com>

The vDSO is built with CONFIG_PAGE_SHIFT, so the data page layout it
uses can differ from the runtime PAGE_SIZE when the page size is chosen
at boot. The kernel side must lay out and map the data pages exactly as
the vDSO code expects.

Add VDSO_PAGE_SHIFT and VDSO_PAGE_SIZE, defined from CONFIG_PAGE_SHIFT,
and use them for the vDSO data layout: the VDSO_ARCH_DATA_* sizes, the
vdso_u_* symbol offsets, vdso_initdata, the vvar mapping length, and the
timens page offsets in gettimeofday.c. Indexes of the vDSO data pages
are converted to PAGE_SIZE page offsets with the new VDSO_PGOFF() macro
when addressing vdso_data_pages, and vvar_fault() shifts the faulting
page offset back to a vDSO data page index. The static assertions on
the size of struct vdso_time_data and struct vdso_rng_data use
PAGE_SIZE_MIN.

For a compile-time page size VDSO_PAGE_SIZE equals PAGE_SIZE and the
layout does not change.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit a870d11aaf0fbcb9e4c7d19f8169832cc676b685)
---
 include/vdso/datapage.h | 10 +++++-----
 include/vdso/page.h     |  4 ++++
 lib/vdso/datastore.c    | 34 +++++++++++++++++++---------------
 lib/vdso/gettimeofday.c |  4 ++--
 4 files changed, 30 insertions(+), 22 deletions(-)

diff --git a/include/vdso/datapage.h b/include/vdso/datapage.h
index 09897f76ae07..d999f10032b6 100644
--- a/include/vdso/datapage.h
+++ b/include/vdso/datapage.h
@@ -164,8 +164,8 @@ extern struct vdso_time_data *vdso_k_time_data;
 extern struct vdso_rng_data *vdso_k_rng_data;
 extern struct vdso_arch_data *vdso_k_arch_data;
 
-#define VDSO_ARCH_DATA_SIZE ALIGN(sizeof(struct vdso_arch_data), PAGE_SIZE)
-#define VDSO_ARCH_DATA_PAGES (VDSO_ARCH_DATA_SIZE >> PAGE_SHIFT)
+#define VDSO_ARCH_DATA_SIZE ALIGN(sizeof(struct vdso_arch_data), VDSO_PAGE_SIZE)
+#define VDSO_ARCH_DATA_PAGES (VDSO_ARCH_DATA_SIZE >> VDSO_PAGE_SHIFT)
 
 enum vdso_pages {
 	VDSO_TIME_PAGE_OFFSET,
@@ -179,19 +179,19 @@ enum vdso_pages {
 #else /* !__ASSEMBLER__ */
 
 #ifdef CONFIG_VDSO_GETRANDOM
-#define __vdso_u_rng_data	PROVIDE(vdso_u_rng_data = vdso_u_data + 2 * PAGE_SIZE);
+#define __vdso_u_rng_data	PROVIDE(vdso_u_rng_data = vdso_u_data + 2 * VDSO_PAGE_SIZE);
 #else
 #define __vdso_u_rng_data
 #endif
 
 #ifdef CONFIG_ARCH_HAS_VDSO_ARCH_DATA
-#define __vdso_u_arch_data	PROVIDE(vdso_u_arch_data = vdso_u_data + 3 * PAGE_SIZE);
+#define __vdso_u_arch_data	PROVIDE(vdso_u_arch_data = vdso_u_data + 3 * VDSO_PAGE_SIZE);
 #else
 #define __vdso_u_arch_data
 #endif
 
 #define VDSO_VVAR_SYMS						\
-	PROVIDE(vdso_u_data = . - __VDSO_PAGES * PAGE_SIZE);	\
+	PROVIDE(vdso_u_data = . - __VDSO_PAGES * VDSO_PAGE_SIZE);\
 	PROVIDE(vdso_u_time_data = vdso_u_data);		\
 	__vdso_u_rng_data					\
 	__vdso_u_arch_data					\
diff --git a/include/vdso/page.h b/include/vdso/page.h
index bc47186c07fc..b79e1c8c8363 100644
--- a/include/vdso/page.h
+++ b/include/vdso/page.h
@@ -14,6 +14,10 @@
 
 #define PAGE_SIZE	(_AC(1,UL) << CONFIG_PAGE_SHIFT)
 
+/* Granule of the vDSO data layout; constant even with boot-time PAGE_SIZE. */
+#define VDSO_PAGE_SHIFT	CONFIG_PAGE_SHIFT
+#define VDSO_PAGE_SIZE	(_AC(1,UL) << VDSO_PAGE_SHIFT)
+
 #if !defined(CONFIG_64BIT)
 /*
  * Applies only to 32-bit architectures.
diff --git a/lib/vdso/datastore.c b/lib/vdso/datastore.c
index 1426bf4e0c12..74ad8d71f6c8 100644
--- a/lib/vdso/datastore.c
+++ b/lib/vdso/datastore.c
@@ -8,32 +8,35 @@
 #include <linux/vdso_datastore.h>
 #include <vdso/datapage.h>
 
-static u8 vdso_initdata[VDSO_NR_PAGES * PAGE_SIZE] __aligned(PAGE_SIZE) __initdata = {};
+/* Convert a vDSO data page index to a PAGE_SIZE page offset. */
+#define VDSO_PGOFF(i)	((unsigned long)(i) << (VDSO_PAGE_SHIFT - PAGE_SHIFT))
+
+static u8 vdso_initdata[VDSO_NR_PAGES * VDSO_PAGE_SIZE] __aligned(VDSO_PAGE_SIZE) __initdata = {};
 
 #ifdef CONFIG_GENERIC_GETTIMEOFDAY
 struct vdso_time_data *vdso_k_time_data __ro_after_init =
-	(void *)&vdso_initdata[VDSO_TIME_PAGE_OFFSET * PAGE_SIZE];
+	(void *)&vdso_initdata[VDSO_TIME_PAGE_OFFSET * VDSO_PAGE_SIZE];
 
-static_assert(sizeof(struct vdso_time_data) <= PAGE_SIZE);
+static_assert(sizeof(struct vdso_time_data) <= PAGE_SIZE_MIN);
 #endif /* CONFIG_GENERIC_GETTIMEOFDAY */
 
 #ifdef CONFIG_VDSO_GETRANDOM
 struct vdso_rng_data *vdso_k_rng_data __ro_after_init =
-	(void *)&vdso_initdata[VDSO_RNG_PAGE_OFFSET * PAGE_SIZE];
+	(void *)&vdso_initdata[VDSO_RNG_PAGE_OFFSET * VDSO_PAGE_SIZE];
 
-static_assert(sizeof(struct vdso_rng_data) <= PAGE_SIZE);
+static_assert(sizeof(struct vdso_rng_data) <= PAGE_SIZE_MIN);
 #endif /* CONFIG_VDSO_GETRANDOM */
 
 #ifdef CONFIG_ARCH_HAS_VDSO_ARCH_DATA
 struct vdso_arch_data *vdso_k_arch_data __ro_after_init =
-	(void *)&vdso_initdata[VDSO_ARCH_PAGES_START * PAGE_SIZE];
+	(void *)&vdso_initdata[VDSO_ARCH_PAGES_START * VDSO_PAGE_SIZE];
 #endif /* CONFIG_ARCH_HAS_VDSO_ARCH_DATA */
 
 static struct page *vdso_data_pages __ro_after_init;
 
 void __init vdso_setup_data_pages(void)
 {
-	unsigned int order = get_order(VDSO_NR_PAGES * PAGE_SIZE);
+	unsigned int order = get_order(VDSO_NR_PAGES * VDSO_PAGE_SIZE);
 
 	/*
 	 * Allocate the data pages dynamically. SPARC does not support mapping
@@ -51,16 +54,16 @@ void __init vdso_setup_data_pages(void)
 	split_page(vdso_data_pages, order);
 
 	/* Move the data already written by other subsystems to the new pages */
-	memcpy(page_address(vdso_data_pages), vdso_initdata, VDSO_NR_PAGES * PAGE_SIZE);
+	memcpy(page_address(vdso_data_pages), vdso_initdata, VDSO_NR_PAGES * VDSO_PAGE_SIZE);
 
 	if (IS_ENABLED(CONFIG_GENERIC_GETTIMEOFDAY))
-		vdso_k_time_data = page_address(vdso_data_pages + VDSO_TIME_PAGE_OFFSET);
+		vdso_k_time_data = page_address(vdso_data_pages + VDSO_PGOFF(VDSO_TIME_PAGE_OFFSET));
 
 	if (IS_ENABLED(CONFIG_VDSO_GETRANDOM))
-		vdso_k_rng_data = page_address(vdso_data_pages + VDSO_RNG_PAGE_OFFSET);
+		vdso_k_rng_data = page_address(vdso_data_pages + VDSO_PGOFF(VDSO_RNG_PAGE_OFFSET));
 
 	if (IS_ENABLED(CONFIG_ARCH_HAS_VDSO_ARCH_DATA))
-		vdso_k_arch_data = page_address(vdso_data_pages + VDSO_ARCH_PAGES_START);
+		vdso_k_arch_data = page_address(vdso_data_pages + VDSO_PGOFF(VDSO_ARCH_PAGES_START));
 }
 
 static vm_fault_t vvar_fault(const struct vm_special_mapping *sm,
@@ -74,7 +77,8 @@ static vm_fault_t vvar_fault(const struct vm_special_mapping *sm,
 	page = vdso_data_pages + vmf->pgoff;
 	timens_page = find_timens_vvar_page(vma);
 
-	switch (vmf->pgoff) {
+	/* Only the first page of each vDSO data page holds data. */
+	switch (vmf->pgoff >> (VDSO_PAGE_SHIFT - PAGE_SHIFT)) {
 	case VDSO_TIME_PAGE_OFFSET:
 		if (!IS_ENABLED(CONFIG_GENERIC_GETTIMEOFDAY) || !timens_page)
 			break;
@@ -85,7 +89,7 @@ static vm_fault_t vvar_fault(const struct vm_special_mapping *sm,
 		unsigned long addr;
 		vm_fault_t err;
 
-		addr = vmf->address + VDSO_TIMENS_PAGE_OFFSET * PAGE_SIZE;
+		addr = vmf->address + VDSO_TIMENS_PAGE_OFFSET * VDSO_PAGE_SIZE;
 		err = vmf_insert_page(vma, addr, page);
 		if (unlikely(err & VM_FAULT_ERROR))
 			return err;
@@ -101,7 +105,7 @@ static vm_fault_t vvar_fault(const struct vm_special_mapping *sm,
 		 */
 		if (!IS_ENABLED(CONFIG_TIME_NS) || !timens_page)
 			break;
-		page = vdso_data_pages + VDSO_TIME_PAGE_OFFSET;
+		page = vdso_data_pages + VDSO_PGOFF(VDSO_TIME_PAGE_OFFSET);
 		break;
 	case VDSO_RNG_PAGE_OFFSET:
 	case VDSO_ARCH_PAGES_START ... VDSO_ARCH_PAGES_END:
@@ -122,7 +126,7 @@ const struct vm_special_mapping vdso_vvar_mapping = {
 
 struct vm_area_struct *vdso_install_vvar_mapping(struct mm_struct *mm, unsigned long addr)
 {
-	return _install_special_mapping(mm, addr, VDSO_NR_PAGES * PAGE_SIZE,
+	return _install_special_mapping(mm, addr, VDSO_NR_PAGES * VDSO_PAGE_SIZE,
 					VM_READ | VM_MAYREAD | VM_DONTDUMP |
 					VM_MIXEDMAP | VM_SEALED_SYSMAP,
 					&vdso_vvar_mapping);
diff --git a/lib/vdso/gettimeofday.c b/lib/vdso/gettimeofday.c
index a324b2f2ec6c..e3ea7df41fe4 100644
--- a/lib/vdso/gettimeofday.c
+++ b/lib/vdso/gettimeofday.c
@@ -136,13 +136,13 @@ bool vdso_get_timestamp(const struct vdso_time_data *vd, const struct vdso_clock
 static __always_inline
 const struct vdso_time_data *vdso_timens_data(const struct vdso_time_data *vd)
 {
-	return (void *)vd + PAGE_SIZE;
+	return (void *)vd + VDSO_PAGE_SIZE;
 }
 
 static __always_inline
 const struct vdso_clock *vdso_timens_clock(const struct vdso_clock *vc)
 {
-	return (void *)vc + PAGE_SIZE;
+	return (void *)vc + VDSO_PAGE_SIZE;
 }
 
 static __always_inline

