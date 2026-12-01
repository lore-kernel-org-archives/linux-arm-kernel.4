Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49273606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=syUSbp3/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOCfDUB+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YQ8tpgkGXN/kDMbotfejBBbO7CeOMhsyV78vxfXuSMQ=; b=syUSbp3/hcetBN
	Dy6g3pRMQkk0XELTwFERlt3042VItR3plkSsKbybuG1sd98Yat5VtOvE3nPI8/0JA7G24hHeO13Ti
	2SrkseYFxjNZj4AOk/rSxlOyxWoXrvG2IQNG89b1j8guzQQuaUiBHkePpr2R2bN3mtTcCqiRcAz4O
	1mQYAgEa+QZ7Dzf0sE4bRpzljrknyaVRyFcZaE3c/O0QKLazyd6/klzlHjF/nfgFIUyOR42FfM+zj
	TTyMFekjw0CWsI0AxZI3TpIIwlK+g3ZjCl466O+Jq9ykcXFU3ObNq02B2ny367ptdS/rlGlTc1QKh
	iEiKVDlgJWhL5sW6V8Jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4B-00000006E9f-1orb;
	Tue, 01 Dec 2026 01:53:59 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3N-00000006DUb-1bYB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:10 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso102934325e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089987; x=1796694787; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQ8tpgkGXN/kDMbotfejBBbO7CeOMhsyV78vxfXuSMQ=;
        b=dOCfDUB+MqraYhpJZgdZKIyUBRFkPAHGMG6ypFTXAZbuobTyWfJMRnjVzex1IMQ3YI
         a5gkFPFvdQk4awe/vB8x5wpzkgF9ucaBx5Q0YpzUOJcn25C3kyO581Xc9ZC2Osf/gZRC
         rhfpLLJ4Ac0r6BmDJ4TvSGFJg7VzOctqsmribu23rRKuyqkjrAoPYe+cT+1RkE0JfL2K
         4fAIiFh0hO+EbLvM34kvabjvdkrqRWu89GrShGVM5jCYXqHwtW5+OkqPaBXE8N1V4ZHM
         T0U5rhaxFrMYMHaWUlh8x1b5z2Ay3CJIOoumkfEDSbj7rJtOttxpyN5UXbAwqnsOBbKo
         8VxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089987; x=1796694787;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQ8tpgkGXN/kDMbotfejBBbO7CeOMhsyV78vxfXuSMQ=;
        b=j3mtJ5miEwFP5Jm4cMis9kFA5wLyLzbnkp+Jroswta2AbqvXHT7TN09jTN1AeKwTdg
         qB6ySeH+9FVmP3muhEBXL5IlLKfe6tRfXRR6+VZLbsoOkldpVaUxNUtrKO0n3MISC3tH
         e2jCmZXC3jyxEcCTsXzmXuVDthwkXZVYEWr+RrwNpA+FVOKn7f5rAfpdTud+BXnCji0M
         D8h6KD1dzYkABRJWoFHP5/Y5elvQPQO4eSzenTXQuYGJFoK/6E0qI5xDDoK6N2lCrM6P
         nZwjrMMr0XXqhYKe4v+Zichagiu7q811ROkkx3PSIihH63bA5qfSJn5WaIq0e4nw51bQ
         hc6g==
X-Gm-Message-State: APuU4Z8TeltpzmK4dwhdp9L7ti01ul5iLGhXfEzqaCwFncXvwH6rhJ3r
	cDjLN7YRm9eUK2Rj+N8cIuaiZgvYS6YKzrCPc/QX4H2zXWSoiW4Vn9TZi6MBM9DBKUS+3TES
X-Gm-Gg: AZFdTZdAv3A/97dXsm73I8rYwa1YTwYhza5udnR95JtzBPhr5/a3NDcu07ab2ymKc8W
	J3qvYhkJnw2zom+SeddG9POTZO37deUF/I+KRsMFJ4HEBPZvn7wnVSQ4e4mctKj4L1h7MYN9fGo
	eHnvCBMs2k8uVhayc6z/ZQV7MVoojgqCmkgEomCvCOuxaDiMdwmREdNi/XH/qrr+vW1N3hKK5G9
	9cJ2ui23/m6iJjRfcjWL3Wtj/zlvpW//G7M+zL2rvizZTtDQD6hnuLGr7ZmxNILTpOR11BPG1ER
	gfVr0WNm81qWYpplTfhygpzVSTP/EQGvDPW6UrH60Pjj8FBzGOARb8okkP5SBmrCmM0IRWfMCa0
	ZV4zLjUqYUHHF5VYwGTXBZ/dNpgEW/fTM4B/vd7JznQfgLyKAw1I0f+Buh29ubyI8Jz2Q2N4+HG
	bPpF6PRtDySAxTQMzizr2A7a+kGKrKYvveFPCOaM39iGQEA0LAwixi1qkyv8NIFcg/vHhrxqWOB
	m3jfUTL/JZReoR7vq1wYwcYBO3yblZlJQJAg5aGwKE9tfmv/LskDZCv4qpM0ATHdaO0A6KcOFHQ
	yhHky6RRdV382unRClwXGn9nDIlkMv7L3g4IDw==
X-Received: by 2002:a05:600c:45d4:b0:4bb:6994:abf0 with SMTP id 5b1f17b1804b1-4bb88817d91mr735997215e9.23.1796089987202;
        Mon, 30 Nov 2026 17:53:07 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:06 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Baoquan He <bhe@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	kexec@lists.infradead.org
Subject: [RFC PATCH v2 13/43] crash: Check crash_notes size against PAGE_SIZE_MIN
Date: Tue,  1 Dec 2026 01:51:45 +0000
Message-ID: <20261201015240.1017259-14-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175309_430890_F7450979 
X-CRM114-Status: GOOD (  14.22  )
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

With boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in BUILD_BUG_ON().

In crash_notes_memory_init(), check the size of the per-CPU crash notes
buffer against PAGE_SIZE_MIN. If it fits in the smallest possible page
it fits in whichever page size is chosen at boot.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Acked-by: Baoquan He <bhe@redhat.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 6f90d8bafde4f6460bc1e449ffd28bd649a85e4a)
---
 kernel/crash_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf899..c7eb72748fee 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -576,7 +576,7 @@ static int __init crash_notes_memory_init(void)
 	 * Break compile if size is bigger than PAGE_SIZE since crash_notes
 	 * definitely will be in 2 pages with that.
 	 */
-	BUILD_BUG_ON(size > PAGE_SIZE);
+	BUILD_BUG_ON(size > PAGE_SIZE_MIN);
 
 	crash_notes = __alloc_percpu(size, align);
 	if (!crash_notes) {

