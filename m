Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B4B0606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n1BwZ8pM;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gWHxXXj4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DBY1XrtCS1KHfvavCXv3jqGDZJ5l3RejET3/Zepibt8=; b=n1BwZ8pMIdOXlJLBAHMkLhZ9Ks
	WzYUqabwRRSDuSIWiVbpKqgQeOypgeh0PmulNQORAK/P72tJgvp0LV8wmgXLwJu0+Lm+hVID8YzZi
	MYu6QTAuzNThLjs0POqfXHSGS+AZiW7LDY6Got+diB0j6T/v7Z1jD2jRAIbDsiFslrkmN4WFAX+zJ
	u4UIN7Sc+53MWbxJAm7/IFz95U58r8ciE29MLCUj4QmdIXMbWFefJGNAu4HKehaXge1IYsXOFKKQp
	7XecnGBcITtVF3frKnm6q85FZyl08/EUbw/dDEe3oVhGFIgLc4gnRWY/9oN9CIH4OMaNxHakJACGF
	jC4/TkmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmn-0000000DmAC-00Pz;
	Thu, 10 Dec 2026 03:25:37 +0000
Received: from mail-pj1-x1047.google.com ([2607:f8b0:4864:20::1047])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmF-0000000DlSf-3QPH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:25:07 +0000
Received: by mail-pj1-x1047.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso1394349a91.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873102; x=1797477902; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DBY1XrtCS1KHfvavCXv3jqGDZJ5l3RejET3/Zepibt8=;
        b=gWHxXXj4cBQQdEOSYwImGpAzLASD9piI50pAoSTfGYgBnyceyMdkBiLpHostTnmWdY
         6A/rSwSI/NhGzgoCfnmJDbdx4TVe0LWJ5gq6x8R2Djg9ayqxe3gnk+/hxC1ejM5xqkLK
         k4FagKZBHzhZ7PX4VW6U3qf4DJ5n7g8ZxRDdX+PRL/VpJOhN783+thWIru/wBqvL++ki
         gHRVsh+scFKyiKEV3eyZSGJ9wXQSe3c5AkCmpCKDfoEd9VX9zQcm2DT2IQRpgT5nhsQ3
         XXXU1FuHvGENbDyk8fxx8VgBmoNqPzgJkZi14qu8yKHVFxjKcmgUhpaE5eifdhgCBePS
         aDFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873102; x=1797477902;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBY1XrtCS1KHfvavCXv3jqGDZJ5l3RejET3/Zepibt8=;
        b=c5wB+3v3xZn8XPe8k2fXkSkPWANRFxz3cmNXdOuYbraXpTwbmLKHz6QlC70Eek224W
         eKUUNWs3eLC64JKjR+pNkKYkj0uUukqJzPrxIe7OCc/GtDD73QPC1xwbUcHbNTQKjjQo
         Qm+UlW0VFswQl4aUaoASW6vrAgyGq2y12fosntytB9HaPfN/bo4HdV4I3ee5EUYdd85g
         3PaHRaD66d2Ub1SSasC2OXFL4RLkvyDmqiSsr5R/UPrBAfY27cT1FiWVS/nfBc1p/03v
         rIIHjjtG1AFr7tmQNjCK2UNAYv8eK5FT7WWIqSNSdswES4pfm14A+MHqXVkbORn9lR85
         52zg==
X-Forwarded-Encrypted: i=1; AL+hErEZpAZZcW/5MenXo2GnXAhcCU+/xKdV8pHebA4ZLbkliG/Cmi07ohEZE0sy0CAYfT3t3PDkoHLmxt8hAkyi2W0W@lists.infradead.org
X-Gm-Message-State: AB4q+uFoUkkCBxNxZev5QA4TJr5JQm5gsCuVhyvmX8QdzZAvmXhsr3vM
	bn3H4d/PzGDdNc6A3hGx9ro93+0HYR+2qiXFfuSol6Hch71VwVXRAeIC+SLcaxh7DhWQxoTkja2
	4UcNopGlY/T7AX88Dee43Dg==
X-Received: from pjbbt1.prod.google.com ([2002:a17:90a:f001:b0:3b0:994b:db90])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1a91:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b86f0eb867mr5208765a91.8.1796873102058;
 Wed, 09 Dec 2026 19:25:02 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:24 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-17-jthoughton@google.com>
Subject: [RFC PATCH v5 16/18] arm64: Drop BBML3 requirement for HVO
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
X-CRM114-CacheID: sfid-20261209_192503_933532_EADB06FD 
X-CRM114-Status: GOOD (  12.52  )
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

With PMD updates being done with the Access Flag trick, BBML3 is no
longer needed.

Dropping this requirement vastly widens the pool of systems this
optimization is valid for.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/kernel/cpufeature.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index 5259c620c0ac..73b5f0130b38 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2076,12 +2076,10 @@ static bool has_bbm_through_af(const struct arm64_cpu_capabilities *caps, int sc
 	}
 
 	/*
-	 * We need BBML3 to support Block -> Table transitions without taking
-	 * faults, and we need HW AF support to support changing the OA without
-	 * taking faults. Both are properties of the local CPU (BBML3 support
-	 * may only be known from its MIDR), so this is checked on every CPU.
+	 * We need HW AF support to support changing the vmemmap mapping level
+	 * and OA without taking faults. This is checked on every CPU.
 	 */
-	return cpu_supports_bbml3() && has_cpuid_feature(caps, scope);
+	return has_cpuid_feature(caps, scope);
 }
 
 static void cpu_enable_pan(const struct arm64_cpu_capabilities *__unused)
-- 
2.56.1.987.g2ec0ab4260-goog


