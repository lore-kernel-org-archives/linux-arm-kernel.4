Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545C4606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fDdVJKjI;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O5wzLmpD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1QsmTJfcTTtgBySgvPYVll2vR+VXT019fVmwZe13OLI=; b=fDdVJKjIhKJoTFHt1cVxBQGG/q
	V371xv9FttUxNUz3gZDC4SPUgVuJZOKrwPHzDK0OZpF53goYnJwH1JyzVhoHMZXOHKhWgapMjhBmj
	RGWH5ibm6QvYS/HfkP9DcokB0bkNyuAK0WbQ2UGIArbByKq1YySvXNlA9maZNv6pGho1LBYkgOmXF
	RNVugyR+OL+OxRgCxYEiUa1rJCNrCvsTXfrhYMY1hIOUTNpeUJccjcj4Udvnm9ej7i/8LCsVXpKfA
	OhJet1CQyf6MyroYdtUBGozRcFUldirhYJAJ1Nqp3yGZcdt6Fw/mpz8fh4Ppr+1CBp20A5QeF1BJz
	ivyowA/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPT6-00000008UPB-3Ep1;
	Tue, 01 Dec 2026 15:08:32 +0000
Received: from mail-pj1-x1047.google.com ([2607:f8b0:4864:20::1047])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPSx-00000008UAY-0G9B
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:08:30 +0000
Received: by mail-pj1-x1047.google.com with SMTP id 98e67ed59e1d1-3b45655b428so11612627a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137701; x=1796742501; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1QsmTJfcTTtgBySgvPYVll2vR+VXT019fVmwZe13OLI=;
        b=O5wzLmpDj636HuURkeL9Q6lQeg5OJ041QM7uvFEORkJ4zfJ+4RPh22hp6zqgJF9dRp
         ONoY0WCdRHMXvbR53NTUXjL9iJaHNRvTDrckwQiL7ZwH0JGx9CjBGG9soXvb/W0BG7bC
         LZx7Grr9cUtZL/XfCtKODJejnORTsGGk0hMQ5P29lOlyubv/JUrGZAHQFLS0TYHqu3mD
         UTFfsHXjZCltB6lMJGzfx6S7t2sI73i86JLAE8dLSxgcUPuOv8OTGPK5uaAuhw+mBRcX
         osmMuktl06MlvIC47Z5y6uwoQkoKHLR5dEdQorw8PPddIHXtqL52M7J0qW6wzUOWs+99
         mmvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137701; x=1796742501;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1QsmTJfcTTtgBySgvPYVll2vR+VXT019fVmwZe13OLI=;
        b=X6KGBPi2yptwHn2RM3Q6eLOcBwcgC2qWgxDHnwKFQje3UqLWKgDcqMoTijwqY4dJfo
         1e+feGttN3YOhbmRarpgak4quTdf1T5Xc5sSt1WISB6ClW14grKuKlYbxEzsrm5WnXkd
         BYgp16RNxugMa7jTy7B0DlMoaRi9cZJFXOQgOFrOMU8LArH9BEV0dFTi7YnWaOAWAoGp
         arw1wmxYLHTfCcACD0Rlkgakn8MBXxTFIxOgJ62gnJxfDz09zatP2N5oyF6Byc7WvUnE
         3OZd1YzNnqNA+NBAW6K8a1X7KMZL8EVf2lkPk8bhC51zAQdVmv+BrsD26URrzJuelNp2
         3p0Q==
X-Forwarded-Encrypted: i=1; AL+hErFRWFiO+1Thpf4eN5NvwIN5T7HN/EPKz4zdA0iuFkoVvqVPkcrauHNIzqYlPzjvxqdwxiR5Jj/D5PKXT30LfIE+@lists.infradead.org
X-Gm-Message-State: APuU4Z9086orpxw/t3WaOXdHdhzgEAEp+WaUGTLvnTlayPHk9LPQeofB
	sht7621oog1WISfmphQwRGHvQ8zlWKmkml5irFDhLBZCEOmXRrSd9NKRx7/d90O9cXlHChqdMqK
	xh1cpXOOHoOG0D/ZMhLQpug==
X-Received: from pjbem21.prod.google.com ([2002:a17:90b:155:b0:3b4:e95:dc6])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4acc:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b41c9e4b1amr39311585a91.30.1796137701163;
 Tue, 01 Dec 2026 07:08:21 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:58 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-17-jthoughton@google.com>
Subject: [RFC PATCH v4 16/18] arm64: Drop BBML3 requirement for HVO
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
X-CRM114-CacheID: sfid-20261201_070823_161566_9083FE26 
X-CRM114-Status: GOOD (  13.07  )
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
2.56.1.839.g22a8290db9-goog


