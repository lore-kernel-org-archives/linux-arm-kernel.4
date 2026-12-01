Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E73606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PJoK1BFD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8lzHnUB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=F7HRlWDdlbIYjyPPJNpGsd8duaCBolNp0PAESzGG8k0=; b=PJoK1BFDRqYZ45
	O2g1NiZhKIaA/IWB3nIKL18Sp3a8dy+VnntcxmB67uKtxnl1L+4ILydujFPbfJaVe11Qy6tjj6FwZ
	CbYIL1Wqvx7UCK/xtTlwPg/qYPHlc6+MxRJbiROINPFhhgKIWS8jbCQnJFCgKoYuyw+XaC/1bho7F
	lxhMU2sCbeskoSyuPtbZFnPsKvjlwQpcFeYkffZymkwPvaXyt8UH/L4Ic7X0X/HGOn0W+ZiLIjIDd
	pJ6BL+DkcwErl9ewQKx+HMXHxafNKHsDgxkhg9Hneovyswe2Lybmb96Vli1bMbmX/N9tXPCCKV5P6
	2c6+dUbWSLyh34Uu4XrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD5i-00000006GIL-1F1d;
	Tue, 01 Dec 2026 01:55:34 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD42-00000006E2Z-1ZC3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:54:01 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so118108135e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090028; x=1796694828; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F7HRlWDdlbIYjyPPJNpGsd8duaCBolNp0PAESzGG8k0=;
        b=k8lzHnUBIKmRXq/heKQPXa0ej6+l3m/ptNgcvrbzLrepCgyScbg7NumPtkR39SqS1z
         hEPBn6R6tchotsZEsoeFCOto8uKp/Hf4evhnbUfKCGV7/xUpI60CSDKdtK4hwebhe4Lo
         JuPgzMpA7pIeAmT99UyA2tmz8XJkuGczqx5iF7v9xqDPGU8OmyfwCrmOt2ylyiFpyIv4
         R0VfGciZXYosJmOJQbFdf661Q2Kp4doZTqOSlijpENbRVLg2AK75AsvORUU7QYYwRgeH
         8ZgffWkizPP2YYncn2O2C/RBKM6nv8czyKhTDS7v5SIUeJxM67didQTAWGRa5TUDTJ2B
         fHhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090028; x=1796694828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F7HRlWDdlbIYjyPPJNpGsd8duaCBolNp0PAESzGG8k0=;
        b=PT5tLNI3fjLoGt2WDFUGBtWKZPJgOQTb3Zz77Lh/kmfu0h9Lf+ZDgPwBlZhNTz4SP5
         SM0pMjW26pigZgpjE2foGTfGJQcfgFdobOeK7K+dFczjdLddAb4nupCpvq8+OJiJmSXj
         uF6K+w3ojwLdKHvaXGD15aCMsoAnjEs+fLqeoOEUfDSxfbsRPAeakemuGX1Q0YSFA9oY
         m9e/2EYnErhDwqcxX8jcaA9wtJZ6TgAQTzxu1FfiHQ4id9Km6A7b+tojhwym32uDU1Si
         trRqM0tXFOVwbxfjB/GwbvuiD/P+7p6V9PmZewSWuQ5syLK05KL8LzXzLap43/fP0kCQ
         N5fw==
X-Gm-Message-State: APuU4Z8ZSv0rz+luqE8fCv4IRyp/J3tcXuuBWxUJWwfI2mtj1vEY1XNj
	JtlCYrZl7hzrUtVc8CkvzeCxySKSJ6apCOBciur8FiqZJECMiFfOpaSjTqiti1CqBzi65zge
X-Gm-Gg: AZFdTZcOV/q1wNBmkhrqbJGRxRARycH9ctyRAuYI0V1E14EdYlLsxC2H2eomIALO+pn
	+MpxRke1MIN6GBwyieI8YpJmLaV9PyqKypmVpsFwCb6SPPulJQYFeQ2SnL5R40kt/fxOZAr3kA6
	Bi+U0kd8E1gNVP12GNaMQLsm5lBL8gf8eb48n6oyki1ndyoAB9X9Vamo406p+SnvF5s8+voLWyZ
	U93B5BS2S0KyN8KoGS2Axj02HmNzvbOaY6iemt2ACRoij0m3ugvBZ53c+u2j1JcCpZVQsAWW9QD
	5yVqos+Y3gbMKfx/byY/mHDv/2wk1VtdWEJaX7YFn32Sdt4UtrnkND3rG+70c5n9Sq8tlgOZDdu
	9IRpCzSC2pTiS+IplxbxHg3KuNRtQGuSnaI0R/uQJpaC1iwWny2y09hj1rfgLpsy1rVsPjG2UfM
	n0Q5eEVnktZJvZRHQNUaepMfcHYaY4Hv1x8BJF1wJmSgvCVykh1QPudnbW+slNgqn7DJxaw+Ebq
	wEOlIG8JCZraCnqlOHVt5NfCAURFZ1gZy+81KAmCAJuJPqLAfTZB3E7ZZd5prB7yG97SNGK84iu
	yia8fLBn1/5216In17UGIupRtnaK4P8UNeOK+w==
X-Received: by 2002:a05:600c:8b11:b0:4bb:6871:8f21 with SMTP id 5b1f17b1804b1-4bb88822346mr726386905e9.23.1796090028514;
        Mon, 30 Nov 2026 17:53:48 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:48 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 38/43] mm: Use fixed sizes for shmem str_dup and swap cache PFN bits
Date: Tue,  1 Dec 2026 01:52:10 +0000
Message-ID: <20261201015240.1017259-39-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175350_457882_42C69351 
X-CRM114-Status: GOOD (  14.10  )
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

From: Eric Curtin <eric.curtin@docker.com>

str_dup in mm/shmem.c is a static buffer sized with PAGE_SIZE, and
SWAP_CACHE_PFN_BITS in mm/swap.h is computed from PAGE_SHIFT. Neither is
a compile-time constant with arm64 boot-time page size selection.

Size str_dup as SZ_4K, along with the matching length check in
setup_thp_shmem(), which is large enough for the command line option
that it copies. Compute SWAP_CACHE_PFN_BITS with PAGE_SHIFT_MIN, as the
smallest page size needs the most PFN bits.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 54043747407a2dc56dcd60bc2b1f29ce193ee804)
---
 mm/shmem.c | 4 ++--
 mm/swap.h  | 7 ++++---
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index a5713109c843..757b0906caae 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -5942,7 +5942,7 @@ static int __init setup_transparent_hugepage_tmpfs(char *str)
 }
 __setup("transparent_hugepage_tmpfs=", setup_transparent_hugepage_tmpfs);
 
-static char str_dup[PAGE_SIZE] __initdata;
+static char str_dup[SZ_4K] __initdata;
 static int __init setup_thp_shmem(char *str)
 {
 	char *token, *range, *policy, *subtoken;
@@ -5951,7 +5951,7 @@ static int __init setup_thp_shmem(char *str)
 	int start, end, nr;
 	char *p;
 
-	if (!str || strlen(str) + 1 > PAGE_SIZE)
+	if (!str || strlen(str) + 1 > SZ_4K)
 		goto err;
 	strscpy(str_dup, str);
 
diff --git a/mm/swap.h b/mm/swap.h
index d5bf21f517dc..6dab19c1fac9 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -12,12 +12,13 @@ struct swap_iocb;
 struct swap_memcg_table;
 struct swap_io_ctx;
 
+/* Worst case (most PFN bits) for boot-time page size. */
 #if defined(MAX_POSSIBLE_PHYSMEM_BITS)
-#define SWAP_CACHE_PFN_BITS (MAX_POSSIBLE_PHYSMEM_BITS - PAGE_SHIFT)
+#define SWAP_CACHE_PFN_BITS (MAX_POSSIBLE_PHYSMEM_BITS - PAGE_SHIFT_MIN)
 #elif defined(MAX_PHYSMEM_BITS)
-#define SWAP_CACHE_PFN_BITS (MAX_PHYSMEM_BITS - PAGE_SHIFT)
+#define SWAP_CACHE_PFN_BITS (MAX_PHYSMEM_BITS - PAGE_SHIFT_MIN)
 #else
-#define SWAP_CACHE_PFN_BITS (BITS_PER_LONG - PAGE_SHIFT)
+#define SWAP_CACHE_PFN_BITS (BITS_PER_LONG - PAGE_SHIFT_MIN)
 #endif
 
 /* Swap table marker, 0x1 means shadow, 0x2 means PFN (SWP_TB_PFN_MARK) */

