Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3D3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 22:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=27KJliGY;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BxJm+xOa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4gWvwbfwyRbSBLoUq5dtVCExWO0la3RqHAvuTgFWsII=; b=27KJliGYiOMXpqVCI4IHBVt5z3
	KDJkDY1XuvsNHzZTko5xNK2iwwY+gdssFlbs6PF9d23+s4GoXH/6ipHUKfP3f5vK/QSIrkIS/5ilH
	kNftexsdwcj/I6Ohwj6/NAsvsatjDriZsD4C3NzfrrqA4NoyIEKBsBiKethSlUkfuXhMF2GES6qIk
	nb67hmFSyh+OzZRfhGuH1peTaLvdVyT5RZRfYZsKDtbVQNT1Uwhc4+U/t9qdQVDDPqORXR58fLeV6
	ACnQdDr/et+Ab/NIL1mthDgxHQOJYIUZKSitRbJl7gjBKGdCIyhnBDIujTsqgBfNS3xqZc2YN/yBx
	jsybRKMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcVO0-00000003hHR-0LMq;
	Sat, 12 Dec 2026 22:16:12 +0000
Received: from mail-dl1-x1248.google.com ([2607:f8b0:4864:20::1248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcVNx-00000003hH4-2jCf
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 22:16:11 +0000
Received: by mail-dl1-x1248.google.com with SMTP id a92af1059eb24-1b620482f57so993156c88.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 14:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797113768; x=1797718568; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gWvwbfwyRbSBLoUq5dtVCExWO0la3RqHAvuTgFWsII=;
        b=BxJm+xOatvspstihftWammoplrcnu+VO/6htK+rUTTRWlnb2Y/pIhT8IW01KqX2qOI
         yMLWwGfUAEgS8FCGBqgccBeX5khYRKj7Kk73L6Du/8sKxiWHK+NopuZIXOl5i5zAe96A
         gayOsy1lS8GZL0SUv7Hfi16E5bAQAN4wOYpdiX8vv31vqUIwQ6TG81GOCF3g1E3IaRW1
         02g3f5d/sK+D+SzDiZhRbaz4rgqKbNP521/Uz74eBDY04v8+MmlUcgX+8LtlnevOk7kP
         1Ymp1w30iDSC/F7Anvp+wBC7SslTSIZoaDTwSLwtSWEg1D30+DZBiDNkOGLsnZKwrINa
         ojKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797113768; x=1797718568;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4gWvwbfwyRbSBLoUq5dtVCExWO0la3RqHAvuTgFWsII=;
        b=mPFDoeUT10QhPUCLQblwufkLgTB2ezSH3FcybjXMudwKpYvsxzoZX8f6cm8yvO8dbP
         CHUtNqsHGLE9tJBpJP4x7IixG8bu2jUu2H91ccLb3t3VA2H3LKqMk+jAyAHAXz+asHpe
         f8fkCydvr5xgnm1VbGb0DmD90biqCkrAHSCw7S7TFcs8WmwM1/yw+u+DBx7IMznSbKDS
         4HUHeJI7plHmisbgPEeyOelkf+/9mNTky+I2HZ02ujS71xn4kFcXc+wmzy6KO8o8IpId
         HVtk7fSsJ+gywJwqIJx+/dlKxZyj/NZwcPW1htnVtcM1eJa1L7Oxbh++2OW+YsT9/IdG
         /sqA==
X-Forwarded-Encrypted: i=1; AL+hErEuHLVoC+cIZQ38oRKSrGMLDZ5bXlErwxCTLSfzYguH22XyWqVCer0irdilT1NHDsAWJe407nY7IUT2m+yVIMLw@lists.infradead.org
X-Gm-Message-State: APuU4Z+lDHpN63mC1oKvj0NHLXmEOJ4/p5FWcCiLKv/wp9JjddNOXqWn
	9iHFVJFMM62eINtufgb5hEhAZnkQIY90pFJP65YS5Wyqp9q4jGas+WdPOr98xmBmc2EiK+3p8hI
	Lp0haHvmAyQJaBMg6IHZYTQ==
X-Received: from dldyr3-n2.prod.google.com ([2002:a05:701b:4503:20b0:1b2:43f5:b296])
 (user=nilayvaish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b15c:20b0:1b5:f6c7:1069 with SMTP id a92af1059eb24-1b62532db4dmr1263953c88.15.1797113767625;
 Sat, 12 Dec 2026 14:16:07 -0800 (PST)
Date: Sat, 12 Dec 2026 14:16:04 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212221604.2988466-1-nilayvaish@google.com>
Subject: [PATCH] arm64: mte: dump the tags of all pages of a hugetlb folio
From: Nilay Vaish <nilayvaish@google.com>
To: catalin.marinas@arm.com, will@kernel.org
Cc: mark.rutland@arm.com, david@kernel.org, yang@os.amperecomputing.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Nilay Vaish <nilayvaish@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_141609_695728_5D260BCF 
X-CRM114-Status: GOOD (  15.78  )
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
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hugetlb keeps its MTE state in the folio flags only:
folio_set_hugetlb_mte_tagged() sets PG_mte_tagged on the head page and
leaves the tail pages alone. mte_dump_tag_range() nevertheless calls
page_mte_tagged() on every page it dumps, which tests the per-page flag.
That is false for every tail page of a hugetlb folio, so a core dump
has the tags of the head page only and the tags of the rest of the
folio are missing. page_mte_tagged() also warns when it is called on a
hugetlb page.

Decide on folio_test_hugetlb_mte_tagged() for hugetlb folios, and use
page_mte_tagged() only for other pages.

Tested with QEMU (virt,mte=on) by dumping core from a process that has
a tagged 2 MiB hugetlb page mapped: before the change the warning fires
and the core file has the tags of 1 of the 512 pages; after it the core
file has the tags of all 512 and there is no warning.

Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
Reported-by: Catalin Marinas <catalin.marinas@arm.com>
Closes: https://lore.kernel.org/r/axw2cp8WM4Pohou_@arm.com
Cc: stable@vger.kernel.org
Signed-off-by: Nilay Vaish <nilayvaish@google.com>
---

Notes:
    This patch was written with the help of an AI coding assistant (Gemini).

 arch/arm64/kernel/elfcore.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kernel/elfcore.c b/arch/arm64/kernel/elfcore.c
index b735f4c2fe5e..bfae42d63b50 100644
--- a/arch/arm64/kernel/elfcore.c
+++ b/arch/arm64/kernel/elfcore.c
@@ -31,6 +31,8 @@ static int mte_dump_tag_range(struct coredump_params *cprm,
 
 	for (addr = start; addr < start + len; addr += PAGE_SIZE) {
 		struct page *page = get_dump_page(addr, &locked);
+		struct folio *folio;
+		bool tagged;
 
 		/*
 		 * get_dump_page() returns NULL when encountering an empty
@@ -46,8 +48,15 @@ static int mte_dump_tag_range(struct coredump_params *cprm,
 		/*
 		 * Pages mapped in user space as !pte_access_permitted() (e.g.
 		 * PROT_EXEC only) may not have the PG_mte_tagged flag set.
+		 * hugetlb keeps the flag on the folio, not on each page.
 		 */
-		if (!page_mte_tagged(page)) {
+		folio = page_folio(page);
+		if (folio_test_hugetlb(folio))
+			tagged = folio_test_hugetlb_mte_tagged(folio);
+		else
+			tagged = page_mte_tagged(page);
+
+		if (!tagged) {
 			put_page(page);
 			dump_skip(cprm, MTE_PAGE_TAG_STORAGE);
 			continue;

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog


