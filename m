Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FC2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VVdBA82V;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dpxf/2gp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6sTVhlx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7AM9anHABUyjW01W2EkvUFMeeU47wKCwrYw4qy5GYPM=; b=VVdBA82VIgjpdZ
	liPlvPOCgAQFKdl2pBsfGeSAMaJQySEJLxuLAXfncZJomipySrT4xi5m8t8s8vmA8Nr5T6kZoBm1z
	FfIFcDFxJL14eWB+rS4CQVdanfh/RXzvMzKGYE0hmWAPmWAXnbNGk0S4ssQ7MgPEKYBWRJA2qjzYx
	DakVXGPNFhpuWMKu/cUfe1Comwd4jvQXJdh7UM16Kz/kyQ3vh2b7M6odACAxs22NEDqTShgXjeXUh
	zigRS2mga866Q8yBUJ7gWd5xYew+Zls2mSDJDlyFXeVoafQ1jkevh8F5HsOpHSx313KaYcHl6cMIu
	HrSa7QcwR3hnsEOxIt1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgP2-0000000Amf3-1J6a;
	Wed, 02 Dec 2026 09:13:28 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgP1-0000000AmdI-0gmf
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 09:13:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=7AM9anHABUyjW01W2EkvUFMeeU47wKCwrYw4qy5GYPM=; b=dpxf/2gpND8HW6xrTtfFdOTwK/
	yTaTekwp+qTYrkUGXbBfYV8JYsm573+nVZbMWYHbu7dQ4oC0gCd4DIA8KopXUs84Q/zJILPNplhI/
	Gt8X5dFa6aXcfhe6Aw2y55tWEWBof5d3tfkJJhH/UiM410YotAMQgNm6DabVltLdarYJ+W04soc0x
	VcH1Zro3SYos4hiCODcuU099MSaJNtlBDvN5tVg8IxxCCMI0e6vsE5HlnKzJt+9L4pqY6pUkUpVxy
	IkWgXPMhIdpt3mOV2YbSk0JNruJ2fS7/DjAgnBcW0sUKu5Zws9yjyi2D/Kgee2w/2cukIuP1IPSAc
	QeNNPuBA==;
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgOx-0000000C3rb-3OIY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:13:25 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso2895329a91.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 01:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202801; x=1796807601; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AM9anHABUyjW01W2EkvUFMeeU47wKCwrYw4qy5GYPM=;
        b=e6sTVhlxVw6v2D+mOmYvCzQppwxt1oDTGXRpBtoOP4Vsoy7WYQ18S/dP2UBhOHn/7q
         TGoqAqCJ8hTfKrLiIacbFAzkNQJZ39YTV3OXhWG/b21kXqayYXZw9ZxHL9ENw5arr6hA
         1630Uy/JkMSJA6i1amvF88NVKr6I8/2EthihKgvEBP/ZtsTEV8Vw4d+oDI8fVAfLoD7p
         AEzbZ9wQV7rpW3OOudbeFfI3cU0LRsELa2wH2/unviXMtucjSY9czxXvRlqEJBxrGWHG
         tXUbNsgF49K2U9O5jRYYIe3rUqt6U7Yd4Qeo4A0LeXl2uA6Z/rF/Lr9j7FdFzUi5hDup
         vJog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202801; x=1796807601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7AM9anHABUyjW01W2EkvUFMeeU47wKCwrYw4qy5GYPM=;
        b=2CIww3h638Hl3JZP4XfLUYDk0CGTiGdvmS1m7MNKF9WwOvNPjXKZU62r/rEvhOzuvA
         sWJvRpzvMeTirEGirBwaew7VUZAt1T5+DoEefyYV7hfB/l1+1FJ1D5Zah4pXwmEDDH3s
         gGP2DG0V6WRUY6ag3i2CgNQ3pD7j00GbX9kbMmK3pn9uTXMxOpNto1KeY7bYyw1NA1w+
         yZf7kE4sJPiSnRv/d8VyLh1IYoOjzFlqB457ftr8CZI7DW5/gSKe/sRXih4EofntqbcI
         sC+DrZJ2OT+SK+khy5O7YyDtM5mRrL0shgnPst5I6FhMZlR4+s/wPcxkM29AvdeYr3Do
         WjxA==
X-Forwarded-Encrypted: i=1; AL+hErHXuRq9H/V8zNyZaeGLkljPJkIBYzdiPb1P3PUuM/eRZ77YiAcd+g3ukUOmcjafHBtJ/Cpeb4fcyVYWYdsXuMYI@lists.infradead.org
X-Gm-Message-State: APuU4Z8KaIGd8+mozOw81kr0AsJgo27ZJQGDIGLlKseuoG1kdEWFdZs7
	fQKbX2NWh3jhsLJy+K8llqBf/7uO7kgkjfTBJOXQATTGNJytgxDT5kni
X-Gm-Gg: AZFdTZc6RFtKfcemqI0KjF0EhqU6JMZcJ/xP+HV1XmV5hBk5ks/56Y87xx/oZo8ZDQ+
	xkOVAuqYlq1aIvosr5hszLsk8u7+3MUd26FWGHKyh113N/+xjNMI4cHR6P3f78Hwf9aWbsShIv/
	fJLGfiraf8WbCSE0mf2glzjYzuSR+UyENEOMAxEol9d0cqOnHqhg2IUGXPugRV5MA/dbzrcypjI
	qCpH5az+PMyJv1O3DWDCeU+tsLo66vZ5qwVf1mb4XjGfPR11W5Y62brLoljo/mmbYI4MFafWDyJ
	gQBNI585JMce60Xbplk5Zlf7onNmB3Cq6l8HFLsFEQX/rWcLqQxV8u+/MuIp0zjMTgSMYXUSMUm
	rWELHsRxm42+ZzabrAavK2WGgt6B7N++HBmW2ivXiEjAMuQtAs9IPZN78I7+orHFyPxhHR1ZeNR
	aYe+RZaCKFnGe45viTfgt52P+5isaMjVvVrCXJlMha+5bLQHEBAg9jz3fJzAJj5+d/f6we5e1vH
	xZ9HiJKK7CdOzcCAKUReaFNBkamZRoZuz8mqrXLwOZko4E6vDp5IHm/3vwVAz+j3KwtKEYOu9vZ
	3k0FBHk2FPuV6AQOXkOLoZggkw6P+50uYYcvSXDiZ3FtPmi6ley2OH5IMQ==
X-Received: by 2002:a17:90a:e7d0:b0:3ab:2737:3392 with SMTP id 98e67ed59e1d1-3b41c95fa25mr39527699a91.53.1796202801044;
        Wed, 02 Dec 2026 01:13:21 -0800 (PST)
Received: from mi-OptiPlex-7060.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65347467a91.16.2026.12.02.01.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:13:20 -0800 (PST)
From: Wen Jiang <jiangwenxiaomi@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mm@kvack.org
Cc: Barry Song <baohua@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Leo Yan <leo.yan@arm.com>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wen Jiang <jiangwen6@xiaomi.com>
Subject: [RFC PATCH 4/4] mm/vmalloc: page align huge vmalloc sizes
Date: Wed,  2 Dec 2026 17:12:12 +0800
Message-Id: <20261202091212.363755-5-jiangwenxiaomi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_091323_920289_B65E6F17 
X-CRM114-Status: GOOD (  15.27  )
X-Spam-Score: -0.2 (/)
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

From: Wen Jiang <jiangwen6@xiaomi.com>

__get_vm_area_node() rounds the size of a huge vmalloc area up to its
mapping size, e.g. a 2.1MB kvmalloc() on arm64 reserves and backs 4MB,
wasting almost 2MB of memory. The rounding was needed because each
huge page allocation filled a whole block, so the page count had to be
a multiple of the block size.

Now that the allocation falls back level by level and each level only
asks for whole blocks that fit the remainder, the tail of an area can
be backed by smaller blocks or base pages. Round the size up to
PAGE_SIZE only. The alignment of the area is unchanged, as it is
passed separately.

Keep the rounding for VM_REQUIRE_HUGE_VMAP, which must be backed by
huge pages entirely.

Suggested-by: Barry Song <baohua@kernel.org>
Assisted-by: LLM
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
---
 mm/vmalloc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 5edc6bd20969b..f5d9f61892b2a 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -3313,7 +3313,10 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
 	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
 		return NULL;
 
-	size = ALIGN(size, 1ul << shift);
+	if (flags & VM_REQUIRE_HUGE_VMAP)
+		size = ALIGN(size, 1ul << shift);
+	else
+		size = PAGE_ALIGN(size);
 	if (unlikely(!size))
 		return NULL;
 
-- 
2.34.1


