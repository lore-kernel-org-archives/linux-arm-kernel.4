Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D149C606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 06:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b0MKmtnq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bkr6dlts
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PBlLGInyCqP7WQBpNNUB72sEYmt5J8Df/XwA6/WWVho=; b=b0MKmtnqhDC99hWjtx91r+stsF
	Myb84YUGIgLvW0H8yWv90WsGyLD+/t44c6vn/1OcEVDHSNiwTSa3mGUgQu6AGSB9DJ0ckD7lYUAO/
	tTuoDFmfMWNeKznzreVCuv/3UMXlhGiUa0XqkxEXrrHweD4IYREYNMtUVp/D68lvWZy+4qauxMkF3
	ZdNPk9h/qVcfWX9K/ZkddO35l8xi0ZbWSV4pc4L81ja3Rq5lPmeQsIj0GBRvcaSy+aLZb0b7UzFQi
	9DVWRjd7pCXnsNt5YniE9ldAYn5XdeAyhjCP/37AIik/wfPACc3wg+XJdZyrL1rYJlIgQ1pWPc2jz
	uQGnHcKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjQE-000000024bJ-3d8X;
	Sat, 05 Dec 2026 06:39:02 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjQC-000000024aV-2MoJ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 06:39:01 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-386bd881d39so2982402eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 22:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452740; x=1797057540; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PBlLGInyCqP7WQBpNNUB72sEYmt5J8Df/XwA6/WWVho=;
        b=bkr6dlts0srlurykC1I+zLxWbJctpDxkyCMMELuqit54BG7jGTH/uJ+felbHex0VmV
         bwGf/2MSXZ0FJBNNX+HsJhnkGL1UJT5pvpwV3I5KmqopVI2pNnjVHIL+aFYIyszM6S5Z
         rikazw6GYmu74CZ+Tm7+a/6pl/WENI7b+qd+6EyMGSuvWli9Dmph1NsQ1Eeo+C90B070
         I/YBbJPYriTkAF6p1mpQgkrQ9Uo5ynxFk3NZOEEO7ZQ3758hCu1D74ftxkG6j3GLlkxt
         /ytlgDHTXALFHuKzJarV5z14dQS4uDJhj+rwWcYvrwTyCkCU3ld5TV0YcJjLR6EJx7B8
         avwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452740; x=1797057540;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PBlLGInyCqP7WQBpNNUB72sEYmt5J8Df/XwA6/WWVho=;
        b=QP6d9AfH+0ZM+3HUE3BkU08XIYERle5PGhLxuhNqM53ooKKfhl1bDYcMsa5+qGr323
         qhAN972U946bt2bw8jywIG4TBdIql+uPjXQGagSArLDjHVYr8uvCKXVD9iyUZKgcuezA
         xNxkk6R/zcDCem6sm7HUyeiMcYAt7Ayx3i5CF25O5oWjKE0ynFP7R4Gi9eoTZschjbK8
         xK88iM2bw+5y39ZsNUI1+NmcUUe4yj2kzbB7uTGAUkhSWLu4YEPR7pxpiwwy06K14ios
         Phv0y4uHniQ0o52j/2n1z/bm3hxf0LSfLSYLDgokmbWZ0F/HghBN8ciP7hSPqKt/k7Po
         2ttw==
X-Forwarded-Encrypted: i=1; AL+hErGKdgXLQCACxIrXoaL2eBfqSj9AvfogDzBuGhA8/klY0JTO44Nq6HOfMnVroIMQJWsCP8s/8Of0shpQU8a7JR/Q@lists.infradead.org
X-Gm-Message-State: AB4q+uF86udRRtE8uiKm1udAd9SDylKPVWQLJefKnxpeQPVOzATBD1y/
	5EHPPRI2aK8y3UuSSg+dnmrAknD77yaEkeGIryrmzSs/uotZeeFE8r/M9v9sBlxk
X-Gm-Gg: AZFdTZdUUoTayHQt/V/+NIEN4kTunoErcGtb9UvePMsHi60Okmz7QE4fsnn7LeFYKI2
	mzqearH6nisgC5WzmQh6MorrI+GxCEjIVI/qtoSQRx1IHswJl5f1wkEKX7y/nV1J5cdy90EN/T0
	h/ZTwoOpFoV2Fvr7m7q187jdTvVzHK8ZjIxeHBLUsCCpra1IcY6TKjrNbwOW6VC9D7yQBu5Hhz1
	UANwncP1fenKiMJPBp7nT4gHyRJ9Kzf13EwgtiVFtyUi5U3SHYrdeIV4NYNgQFqObC6Ku0LVk5J
	y+ETYYVTREfYxj7SHL8UiKqMF3kuYfYj5zq3F0FabApL3cTZ8TbwH1woejs3Y027epAwt9j/lqv
	rTSnI5qXROYYGr7ZlLljrfJDtRm5I4WaqMPkvOkY5bfx9vJKXg2eS7zIBAd2vZ1yalFSGys/gPp
	qR5ORhHhhOONXsS3zmK9c2ckQ3iTS0gMRFD4alUVV6OFzEZ6QeN4CTviIxR74zJmMuRvamU5X1d
	HtmpI7Qyf24pr/IQz5aVewF47ov89ExKfKquaUrIlgiL3cLjqgksyxZLtXNJMM/Kg/HT9dxicsJ
	GHWfXZN0WU+1oW6Kbo9BlqIZAvmNABDhIkuk5FkpgTDtx63iy75xomDahtH8baXqraI=
X-Received: by 2002:a05:7301:4717:b0:387:7d6:a91e with SMTP id 5a478bee46e88-387520d06e3mr3922828eec.6.1796452739670;
        Fri, 04 Dec 2026 22:38:59 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm16639448eec.3.2026.12.04.22.38.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:38:59 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Russell King <linux@armlinux.org.uk>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ARM: dma-mapping: Align atomic pool size to PAGE_SIZE
Date: Fri,  4 Dec 2026 22:38:49 -0800
Message-Id: <20261205063849.2524585-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_223900_608314_4F138CEA 
X-CRM114-Status: GOOD (  15.73  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The coherent_pool= boot option stores an arbitrary value in
atomic_pool_size. When the kernel has no default CMA area,
atomic_pool_init() passes that value to __alloc_remap_buffer(), which
forwards it to __dma_alloc_buffer().

__dma_alloc_buffer() requires a page aligned size. With a sub-page
value such as coherent_pool=1K it allocates one order-0 page. The loop
that frees excess pages then frees that page. __dma_clear_buffer()
writes to it after it is freed. Sizes that are not a multiple of the
page size overrun the clear into freshly freed pages in the same way.

The value comes from a boot option set by the user. The harm is limited
to that case and this is a robustness fix.

Round atomic_pool_size up with PAGE_ALIGN in atomic_pool_init() so the
page allocation, the remap and the gen_pool registration all use a
page aligned size.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3 and
    checked against the source with Claude Opus 5.5. I reviewed the patch
    and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (arm multi_v7_defconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.

 arch/arm/mm/dma-mapping.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm/mm/dma-mapping.c b/arch/arm/mm/dma-mapping.c
index fb2eb0ed7bb8..d46da5e6d988 100644
--- a/arch/arm/mm/dma-mapping.c
+++ b/arch/arm/mm/dma-mapping.c
@@ -207,6 +207,13 @@ static int __init atomic_pool_init(void)
 	atomic_pool = gen_pool_create(PAGE_SHIFT, -1);
 	if (!atomic_pool)
 		goto out;
+
+	/*
+	 * The pool is backed by whole pages, and __dma_alloc_buffer()
+	 * requires a page aligned size.
+	 */
+	atomic_pool_size = PAGE_ALIGN(atomic_pool_size);
+
 	/*
 	 * The atomic pool is only used for non-coherent allocations
 	 * so we must pass NORMAL for coherent_flag.

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1


