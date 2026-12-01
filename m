Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC31606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KYNs+mNS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XpfY6ad
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9DVmMm3r/8GNgbxCaV2CyDCK1Kir27g9ikRaJrYBcW8=; b=KYNs+mNSY/+Ejz
	p0ogeD9Gvqre7+4SpQ1wdf1Mv1DCATzOjEU+Qv4fJ9/qq1235MA8VMVC7P6icxYCK6+J0oGUMsqv/
	hwmb5Y+vIDmRYWQ1Fjb4siE7HaUWl+1dgKGr8RGVYbgHUyllJu8KJ5IYbfAabmj5fV9+GCLGsUkyL
	mwbqNUo7HYVBrYwH1tsuL/TfkK59FhWXqy9cly2L3QAoLI+h6/32ljMbs8mu3G2afO5mUWAEjAYsM
	MwiqutYratKrraA5AV+XKAxoKeDHefJhSW0i98dFWugL54bAlWJFmk7wxbYfmkhg9tBDALg6Bx5vI
	/MZn9A5kMUpIiOn/4aHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4B-00000006EA3-2l8j;
	Tue, 01 Dec 2026 01:53:59 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3O-00000006DVW-09Of
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:11 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso102934375e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089988; x=1796694788; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9DVmMm3r/8GNgbxCaV2CyDCK1Kir27g9ikRaJrYBcW8=;
        b=0XpfY6adHa3OiZ7FVgXwYRDi5XJMeQHzcR5FCbs0HAHc85zhvYXuTw5Q5XmM0NpED+
         r2/EAWMVmTomO+Ck8y+nrvDqEY+TkYZJe0AV03gYMlfdlYfh73rCQC4Jg6gt64z55wcK
         yDjTP6nqr+t8Whws5DKBGjs0ZjW9Ie4sKIXLao3plPdHlOaruZ+M4xodnSff9Uhi6eCH
         l9fLgdFLIZHe0gpsiIUq4IVqMSDPB5NU9Fh6cTMcdKusdIrhNxT+YahwGIIidNGGUIVC
         H6cQ317KLjsUgoRmE0nXKV686lnc1s7g1LfBhr3ZMa9mcqGvFYRTNwzC5FFGM7Q4SLRT
         5sUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089988; x=1796694788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9DVmMm3r/8GNgbxCaV2CyDCK1Kir27g9ikRaJrYBcW8=;
        b=sqBUD4d1It+xWU+kxzfUuplyGQrjc6g9Qr7jsgcI2l6nDJlXwRkCgFaszA4wNfIJq7
         fUcBjXIMD0QAhINkB/2tzEufi/8N2amTz0ndY4qUgEV5rMwAOx5L2RblGaxgHq48feZx
         8TFY+rwCZ+FW/CmzkFUeFLPZssbytLpWvdWPPl5/ATjef/38M3JjEU/N6MvpdYO41rG3
         zZU52h5oUBqcps3/LkaQYsCCOM9etuYXNM4y8IwX94cRpKkoSyaYpTeGPj512QK8ivwz
         lQ4Ii4gtzTAkIyJtc4z2aZeGvCVrWgqMBquKm2ybeNSLQyRlGmFxfcuTXm9y06sPpZlg
         Un6w==
X-Gm-Message-State: APuU4Z9JE1QvyFEBbGRrizU28JfaOuQWUtj7vgIPPFo/mZZNu00N43TO
	fH+EjXDcXNFdITaT9TXnozCULyTtFg96Jq2EMYMEereDIwZZd5rWocwYJbDr4s04WyYTzoql
X-Gm-Gg: AZFdTZcFWDWnsRJ3JnEo6He64ZBlx1r8lks4aZ+BqYN48jbl70Y/bbN8zUbxz1HYeRJ
	91yADL3CoEY5mh6p50EMIqduvjXX285yvYpp8f2Tyrb769c4SEhnYpFVCIDA7kM82DSuMQZI0x2
	qYujHLmhrSzDK796gdl88b0YUvvz62dZ2izgX2vT5x/6vv4Hm2pwW5KdMzlfH/nfaYwLrJ8x2MP
	dDF40TEAhyjnpXdSJuGea6Ty3C3T5Fr5YRbKXPTcH53Y1BpyuAA3qB8W3WKpAXf68ipmA5NogJz
	wUL7Nc32ufof02KBw2LBKYozAWA38+pAoM0eNMgTN+d9xQSzUnIvid0BMwml9t1ddnVLENFsRqg
	4eL3gI7jgYrErdgIYsIcAyTdIqVa5nhoaA7cwb6JWmxKCGW5qgsudjn3wA84fDV/hPYxEpWNl4X
	9DZQFs97o8Bdq5RxsrCHAfFYtHQb5OZVEy9RwBfrxEN66CWKCwuAwCQvi6dmeUETkrOGJjvSek0
	+CqMW6JVZXDBvzFxKyXgPkt7M2K9nBodMhjhskarUiIsWJHm86OmjL17Rk+aU1yzxeoXogeen36
	XAI/cdVDi1P7fOaPZzyyaXQsLg0dq2AXhKGf3w==
X-Received: by 2002:a05:600c:3b94:b0:4bb:6f41:39be with SMTP id 5b1f17b1804b1-4bb8880ca3cmr853728775e9.15.1796089988292;
        Mon, 30 Nov 2026 17:53:08 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:07 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Subject: [RFC PATCH v2 14/43] arm64: Make INIT_DIR_SIZE and INIT_IDMAP_DIR_SIZE usable from C
Date: Tue,  1 Dec 2026 01:51:46 +0000
Message-ID: <20261201015240.1017259-15-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175310_103853_99694476 
X-CRM114-Status: GOOD (  12.02  )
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

From: Ryan Roberts <ryan.roberts@arm.com>

INIT_DIR_SIZE and INIT_IDMAP_DIR_SIZE use the symbols _end and
kimage_limit as the end of the kernel image. In the linker script these
resolve to integers holding the link-time virtual address. In C they
resolve to the address of the symbol in the image as loaded, which can
differ from the address it was linked at, so combining them with
KIMAGE_VADDR gives the wrong image size.

Add KIMAGE_VADDR_END and KIMAGE_VADDR_LIMIT, which compute the link-time
virtual address of _end and kimage_limit as _AT(u64, sym) - _AT(u64,
_text) + KIMAGE_VADDR. This is valid both in the linker script and in C.
Use them in INIT_DIR_SIZE and INIT_IDMAP_DIR_PAGES.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 39baea4f61f9134940df5053a53befa0a894270f)
---
 arch/arm64/include/asm/kernel-pgtable.h | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/kernel-pgtable.h b/arch/arm64/include/asm/kernel-pgtable.h
index 229ee7976f69..91f3b6691c9f 100644
--- a/arch/arm64/include/asm/kernel-pgtable.h
+++ b/arch/arm64/include/asm/kernel-pgtable.h
@@ -34,6 +34,9 @@
 #define IDMAP_LEVELS		ARM64_HW_PGTABLE_LEVELS(IDMAP_VA_BITS)
 #define IDMAP_ROOT_LEVEL	(4 - IDMAP_LEVELS)
 
+#define KIMAGE_VADDR_END	(_AT(u64, _end) - _AT(u64, _text) + KIMAGE_VADDR)
+#define KIMAGE_VADDR_LIMIT	(_AT(u64, kimage_limit) - _AT(u64, _text) + KIMAGE_VADDR)
+
 /*
  * A relocatable kernel may execute from an address that differs from the one at
  * which it was linked. In the worst case, its runtime placement may intersect
@@ -55,10 +58,10 @@
 	+ EARLY_LEVEL(3, (lvls), (vstart), (vend), add) /* each entry needs a next level page table */	\
 	+ EARLY_LEVEL(2, (lvls), (vstart), (vend), add)	/* each entry needs a next level page table */	\
 	+ EARLY_LEVEL(1, (lvls), (vstart), (vend), add))/* each entry needs a next level page table */
-#define INIT_DIR_SIZE (PAGE_SIZE * (EARLY_PAGES(SWAPPER_PGTABLE_LEVELS, KIMAGE_VADDR, _end, EXTRA_PAGE) \
+#define INIT_DIR_SIZE (PAGE_SIZE * (EARLY_PAGES(SWAPPER_PGTABLE_LEVELS, KIMAGE_VADDR, KIMAGE_VADDR_END, EXTRA_PAGE) \
 				    + EARLY_SEGMENT_EXTRA_PAGES))
 
-#define INIT_IDMAP_DIR_PAGES	(EARLY_PAGES(INIT_IDMAP_PGTABLE_LEVELS, KIMAGE_VADDR, kimage_limit, 1))
+#define INIT_IDMAP_DIR_PAGES	(EARLY_PAGES(INIT_IDMAP_PGTABLE_LEVELS, KIMAGE_VADDR, KIMAGE_VADDR_LIMIT, 1))
 #define INIT_IDMAP_DIR_SIZE	((INIT_IDMAP_DIR_PAGES + EARLY_IDMAP_EXTRA_PAGES) * PAGE_SIZE)
 
 #define INIT_IDMAP_FDT_PAGES	(EARLY_PAGES(INIT_IDMAP_PGTABLE_LEVELS, 0UL, UL(MAX_FDT_SIZE), 1) - 1)

