Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B971606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jwiPFMVd;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aNRBfl3f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gm5aVTxKW+/Xhv/f3n8F5HwdpXU/juwsUz385Qj6XuU=; b=jwiPFMVdt8jN1SabDt8vnpkKMt
	6Yd8Zmjxjn2Zx5BpzffG3BqGhwGhL48ygs+89e2O/W5X1EyNRr1zjmWEHBkuRFECA3/X56gFptyrK
	Khr6exLLBBXtbyQUHQb2Ig7gdKA98bkIfvQ4RUgxlidq3UydexH+aF+RC5h3TL/j2vtiG/qGnLIKu
	hG19KmtMk0e+5og6tSzF6gkYQJ4gJYeKa/lGT62OnO8w9nitf3xl/V28+Fwbnd+M5AaoKL51Svk3C
	Jx4LzM86a8Pn9iCi6uFBHlWKv25JljeY3P7gMeo/O3ArThxGVr/yO7swGOUqAEiRfkjilARxkIF9U
	+20JDCxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPMk-00000008T7J-0eQQ;
	Tue, 01 Dec 2026 15:01:58 +0000
Received: from mail-ej1-x648.google.com ([2a00:1450:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPMg-00000008T55-3tjB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:01:56 +0000
Received: by mail-ej1-x648.google.com with SMTP id a640c23a62f3a-c49b95262a5so847435766b.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137311; x=1796742111; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gm5aVTxKW+/Xhv/f3n8F5HwdpXU/juwsUz385Qj6XuU=;
        b=aNRBfl3ffRMCYFA93GHFIopE5I/VlzGw2iJ3EsPRjZeTXTpjkXnm63+0vXOnDClhKE
         lgxGhPw9w8h9Rd531PFts7sRWRtoaW8SSVHa3Zy5fzbsw+rjuweqYTvdJqd8NftJVTSf
         ODYf5JXTd/E8Qu021u+b7LwbFY5BAbIMwoXtQxvCYtMmUX0Wd9Go4BIHZedxHuqS7Vf6
         ORjjch3iMavihH2QHHkE9qIlnoC9VB36qT+gONUfPgSp3IzFgHeoi1mmTsVF/6QHJvLA
         jWAmxmGwjOUcntK5VHFnQF5gnQCuVppLRzn3l/VqE/MyC2qviM2hcr7sUwsBFkA44t+D
         q4xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137311; x=1796742111;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gm5aVTxKW+/Xhv/f3n8F5HwdpXU/juwsUz385Qj6XuU=;
        b=TITHMvWPx8w2vH25W/d4BkrJ4E1BuKheV2n9vM9Pzw6bi1HNGRHN2Sz1QmY+A0P0Wr
         n0/GPkd4zeGaTxJfwV0igmWTG+kJ9JYVOoHukAN35o/b1oYmw1N1XWUMFe89KfCXA3IJ
         YH+MGZuzq26htb61GBB2xHis59Y/KUiiL1yHIqVj2ZXeVe5EhNn0CZiq8T7eoX2yLfIP
         r96H8TePCjhFksjQ6kW9kbOrvD69pdEzRBxHjMN6Gp0mAtcxB3gbYg7OgoQZGAwczoE7
         KayTB9tfnUwKt6I1tpG9PO18oIEkDPOXtlUbo84+4HoBymq+bQqlqbRPytrZPea0oCVW
         T1fw==
X-Forwarded-Encrypted: i=1; AL+hErEq5SjLC56p4yQVAjOud1+QQL7SnQqLO81oqxGPOb9jI4FPgoxLhgc0/S7geIpWIGpRP/yIQJOrLG4IJaeYa5YE@lists.infradead.org
X-Gm-Message-State: APuU4Z9VXIOaEfszcBJIMGdbMFWdFWzwJ4v2RIia/AMsdyuFntqNlthF
	fD5nvV77GMHzVrZcNLs2hl2/RFhU4yzcT5/4TI5bSYp8XF3TIim3hx0VhU5BTWykdqQ1wgQPRoo
	ltA==
X-Received: from ejbdv22.prod.google.com ([2002:a17:906:b816:b0:c51:f2fd:e1a])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:eec2:b0:c51:f757:12ec
 with SMTP id a640c23a62f3a-c51f7574663mr857532766b.8.1796137303654; Tue, 01
 Dec 2026 07:01:43 -0800 (PST)
Date: Tue, 01 Dec 2026 16:00:56 +0100
In-Reply-To: <20261201-mte-page-optim-v1-0-322b9e4096c7@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-mte-page-optim-v1-0-322b9e4096c7@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-optim-v1-5-322b9e4096c7@google.com>
Subject: [PATCH 5/5] arm64: Use ARM64_HAS_DC_ZVA for MTE page tagging
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_070155_120344_99F9AD1F 
X-CRM114-Status: GOOD (  15.08  )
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
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use ARM64_HAS_DC_ZVA to static branch to either the STZGM- or DC-based
backend of mte_tag_clear_pages() and split __mte_tag_clear_pages
accordingly.

Do this from the thin mte-tagging.h inline wrapper so that clients
directly call into the appropriate routine. This gives an always-safe
mte_tag_clear_pages() since alternative_has_cap_likely() defaults to
false i.e. STZGM, which is always available when MTE2 is supported.

Note that we still read DCZID_EL0 to extract the block size, which a
later commit will optimize out.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h |  7 ++++++-
 arch/arm64/lib/mte.S                 | 26 +++++++++++++++++---------
 2 files changed, 23 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index 944636ef3559..eb93e4c44db6 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -8,6 +8,7 @@
 #ifndef __ASM_MTE_TAGGING_H
 #define __ASM_MTE_TAGGING_H
=20
+#include <asm/alternative-macros.h>
 #include <asm/mte.h>
=20
 #ifdef CONFIG_ARM64_MTE
@@ -22,10 +23,14 @@ static __always_inline void mte_tag_pages(void *addr, u=
nsigned long npages,
 }
=20
 void __mte_tag_clear_pages(void *p, unsigned long n, u64 t);
+void __mte_tag_clear_pages_dc(void *p, unsigned long n);
 static __always_inline void mte_tag_clear_pages(void *addr,
 						unsigned long npages, u8 tag)
 {
-	__mte_tag_clear_pages(mte_tagged(addr, tag), npages, tag);
+	if (alternative_has_cap_likely(ARM64_HAS_DC_ZVA))
+		__mte_tag_clear_pages_dc(mte_tagged(addr, tag), npages);
+	else
+		__mte_tag_clear_pages(addr, npages, tag);
 }
=20
 #else /* CONFIG_ARM64_MTE */
diff --git a/arch/arm64/lib/mte.S b/arch/arm64/lib/mte.S
index 7d971dd1a36e..962a8f4eb63c 100644
--- a/arch/arm64/lib/mte.S
+++ b/arch/arm64/lib/mte.S
@@ -25,14 +25,13 @@
 	.endm
=20
 /*
- * dczid_bs - set \bs to DCZID_EL0.BS and branch to \dzp_label when DZP=3D=
1.
+ * dczid_bs - set \bs to DCZID_EL0.BS.
  */
-	.macro	dczid_bs, bs, tmp, dczid, dzp_label
-	mrs	\dczid, dczid_el0
-	and	\bs, \dczid, #DCZID_EL0_BS_MASK
+	.macro	dczid_bs, bs, tmp
+	mrs	\tmp, dczid_el0
+	and	\bs, \tmp, #DCZID_EL0_BS_MASK
 	mov	\tmp, #4
 	lsl	\bs, \tmp, \bs
-	tbnz	\dczid, #DCZID_EL0_DZP_SHIFT, \dzp_label
 	.endm
=20
 /*
@@ -73,18 +72,27 @@ SYM_FUNC_END(__mte_tag_pages)
=20
 /*
  * Tag a page-aligned region and clear its data.
- *	x0 - region start (pre-tagged)
+ *	x0 - region start
  *	x1 - number of pages
  *	x2 - tag
  */
 	.p2align L1_CACHE_SHIFT
 SYM_FUNC_START(__mte_tag_clear_pages)
-	dczid_bs x5, x6, x7, 1f
-	blk_ops	dc, gzva, x0, x1, x5, x6
-1:
+	dczid_bs x5, x6
 	blk_ops	stzgm, x2, x0, x1, x5, x6
 SYM_FUNC_END(__mte_tag_clear_pages)
=20
+/*
+ * Tag a page-aligned region and clear its data (requires DCZID_EL0.DZP=3D=
0).
+ *	x0 - region start (pre-tagged)
+ *	x1 - number of pages
+ */
+	.p2align L1_CACHE_SHIFT
+SYM_FUNC_START(__mte_tag_clear_pages_dc)
+	dczid_bs x5, x6
+	blk_ops	dc, gzva, x0, x1, x5, x6
+SYM_FUNC_END(__mte_tag_clear_pages_dc)
+
 /*
  * Copy the tags from the source page to the destination one
  *   x0 - address of the destination page

--=20
2.56.1.839.g22a8290db9-goog


