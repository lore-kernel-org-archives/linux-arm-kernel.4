Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5349B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 02:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jdI+6H+L;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IU/Hbskj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=; b=jdI+6H+LNI38vg
	IIJ5f1QrmFA5mAwlxIvj0io0ovHhD2L261Lb9Yfy0KIeAX2zJyC2Z0/fPMFen8LsPkJbqW0dEL249
	b3sHK0NjP2T9YfT7ER4QPJ1OKuseVtroy2LmXTsiCB6A/T8aZbmfwobU1VFEFPafdCeV1by4V6N0t
	ozGvDVK+yegP1wwxFwasJyRSsZ05OXg++m9ydaoEj3AN/MP//ilpsqfxjsros1mrbwLlr+Ci4aa2P
	0enHdWzMLTLHVGE2NjiEJvbvzriZB4JB5dKx2Wx30Aqe59QGoZLZxdpZp306sXY94nO339rqAdOa9
	M+exWwaDvlV2eBdTnBXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIs-000000082fC-3ynP;
	Tue, 08 Dec 2026 02:51:43 +0000
Received: from mail-pj2-x0b.google.com ([2607:f8b0:4864:39::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIl-000000082Wt-1VR1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 02:51:41 +0000
Received: by mail-pj2-x0b.google.com with SMTP id 98e67ed59e1d1-3b426133d98so1230764a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 18:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698294; x=1797303094; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
        b=IU/Hbskj3XMw6Sjmtt7zBiaqur88eY8kHbGSXABNZF9UE19CU9pKBYDm96IlcyeYJf
         hLDa4o6GNNe4QP5AWA59rVCQ+OULm1dwfhYAYusg5s34KMRN2wpc3xP3prXU7+fj+Vd/
         EzNrQBBIx81EcIqCDwpQJihTxJTyxWOCVBKyU5LCTaVMX58Z3SLP1VGyLV5pb9Oz0ghZ
         FFUcovpuyvzOuQhki5RcpK6InfV8c5GCQkE9i+NlDXy/C6GmOU8MH8ieDsErPSB0ZEwT
         9AWw/pmaehZSYye6b3bjUTG6VJEmddju/pSvqOQqW4dqnOEGD0Jx2WJ3e/Dds2QngBiI
         MLNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698294; x=1797303094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
        b=v5aCuG1sjuBLIPvnbx49FRn65oHBIU/P4Wa6CIAyyGFwSwaeT/2Z5MYQa5M3xVO0Y8
         yxSz5ucFWolJZ0Kgd7Z34DXno8VciYAdE0spOQElXc6PHnKd+G/QKkHmsSYOa2P0DpaQ
         s5Ua6yWudA10Ps0cmrKiR5mDc6gSCpM8GKsIPVpwniwkhoGpVymKrfoX9a1JEK530ZE0
         BoflLBqvGE6RM/2e22Wfio/1mJpGSVJg4qA0fdYbjHqNzLwR08PTCBhAYubhy2h+ne8C
         7IG9MwZoQeoNhcTTllPElrfzFkFgRI+aq3EGO7Kbs0YtdSSubR+DwBsUni6dOxU7163x
         Q8ww==
X-Forwarded-Encrypted: i=1; AL+hErF/jgRA+CJhqt32wKxoBP8StC+kug+Wxp1KNj1owc0K0tETwb7dKAT4e86tAjt4xL6ksXGDPkfh9hprCBClPBBQ@lists.infradead.org
X-Gm-Message-State: AB4q+uHEtZsi7NwLXsalXeIc3BTjW+8f/n8P9EFrT9VQL9ET8+QcMKgf
	cAdiR5mbcvE73ulp/quls3P2TBA0JFnfRc+1CQU8D2cGtxEKqsX1T6YB
X-Gm-Gg: AZFdTZfXvD+jlPw8Zu0xjlsTJgM1B/PVsAZGFFyJOYfp+0E5dAWFu/Pb5fXSXQVFClh
	nCGLNrgm1cVuapdZiwyMkevJmiG0SRW1jQ6EdYfRritZxFyrPzN5aM8R7CFSQNLwozDNuKzqYQi
	WW6wH01D9FrOGu637NIeP4Ns/T5iC0TfP1KPnZmGnC0VLNSAq0wKpTqocM5sGFrtuBG4ay+DOkm
	J4GU+0AhbvM83IXXe46cTAqdfQ8e5CmFtV7rUiGQqfsozaMIPU5wZDIup+NOIrKktj9gtujphNz
	D2FmD2tFuSNHLWADPOKOnuz8LMaIRU4D3exFu/z3YKZZYEFWfgFHhQ9PDB9Dh/K7838KpfefUOa
	pib+U4FE0h3Y1CIQErpMgvC27tqnadCgybUoWgvvFZDWfoyfC+qKi8Hpf8EKHK3jSHqSN8FyZOK
	3VyJHvjib9KZ0v3Pp/ajrLIS0uyyQ4pWGnIFhin8WL0A0W91mV593T0xRL30Q9lZM5cZ4XGiU20
	t9rXs9Iq+gRz/ei3s4o+pyqN7Sch6oue2+IGIHllg/WKiKlkPCIex+LWfD4JplNGbbBNi7N33+U
	+pThn/NUMSyy8lfO6L0dIU1Iq4jD+2PddD3bMV4SyQ==
X-Received: by 2002:a17:90b:53ce:b0:3ad:eb15:aed9 with SMTP id 98e67ed59e1d1-3b5e0536f8bmr11213344a91.9.1796698294473;
        Mon, 07 Dec 2026 18:51:34 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.51.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:33 -0800 (PST)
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
Subject: [PATCH v11 8/8] crash_core: skip MEMBLOCK_NODUMP regions when building vmcore ELF header
Date: Tue,  8 Dec 2026 10:49:32 +0800
Message-ID: <20261208024932.2843062-9-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_185135_445998_7734C63D 
X-CRM114-Status: GOOD (  10.34  )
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

Reserve regions (for GPU, DSP, ...) carry no data useful for crash
analysis. Exclude MEMBLOCK_NODUMP regions from the vmcore ELF header to
reduce vmcore size and capture time. crash_should_skip_region() now also
returns true for MEMBLOCK_NODUMP.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
---
 kernel/crash_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index 394a0bbcd01e..edb3947fc313 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -283,10 +283,10 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 }
 
 #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
-/* Exclude NOMAP regions from the vmcore. */
+/* Exclude NOMAP and NODUMP regions from the vmcore. */
 static bool crash_should_skip_region(struct memblock_region *reg)
 {
-	return memblock_is_nomap(reg);
+	return memblock_is_nomap(reg) || memblock_is_nodump(reg);
 }
 
 unsigned int __weak arch_get_system_nr_ranges(void)
-- 
2.43.0


