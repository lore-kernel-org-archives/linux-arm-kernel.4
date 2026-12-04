Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E83D606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 20:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1XYbVjBc;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nYsmMVdz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bV6P5B2jJJ2e2FI9uEiHu0GNhCRUq22bKK/HrUY2K2A=; b=1XYbVjBcTYYhKlGLZEfx/EWljP
	2mOtgdPu8QoZyJQFbdBDPN+1iErg0qzA+zckXxUnP7+brhsvyNjYb8XLpFeUYUJ2ce577Lp7Gug0j
	hMlI6UAx+0ueGFkDpiWjuEuBYB+Vwi9EzyCLH07fEUmGTZm0B7mgeIUn2FldctQxJAGKTmcuouyqH
	RbVa15B1jhE5ksWAm27JBH3m8Txq/HyZjQVvXqxEQwXSLXvaQQ/tAcYjvrxF2vmm2CrsJP+X9xPCT
	CuVC19Cs+dvXkGS8sJjafnNcQIVED69wlGEZRP4EBw2D7ITVvKgOGoWyuLPgkbW6llr7C5mUrtvPY
	d6fc/wrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaGS-00000001UUC-2otU;
	Fri, 04 Dec 2026 20:52:20 +0000
Received: from mail-ej1-x648.google.com ([2a00:1450:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaFx-00000001UMx-1HLP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 20:51:51 +0000
Received: by mail-ej1-x648.google.com with SMTP id a640c23a62f3a-c4d288b67ccso120170266b.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 12:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796417506; x=1797022306; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bV6P5B2jJJ2e2FI9uEiHu0GNhCRUq22bKK/HrUY2K2A=;
        b=nYsmMVdzCWJQ53g2la05KgM2uU/bLGRRhN2atx38N+uj1oQvOIhaAWDfN/tG57Ryfj
         0q+CNpw+0ys3FV7Rml5M86IVHXxEr7Kosgu64YS4ThTWMT4RBiut6LN9w8Exy8pnOtAz
         afJ8tukjr/DeHO/w2f4NYvQ5DPwvr2QapSA+tLtdKU1A3nXFEJjtTyYnhu+7gDOMPVBN
         giDI9M1Q/b39khe39hFMbW8Q2LdKgwi3bpO5krrU17BWOTGK867JP1OmnXUVXabrfOwq
         hlA0Rmqq9NkfBlVmVL5Rxw7eJXpIK5L6oUZESxEhnams9hbOBsp3aGTcbEd5xH1upPYj
         5eow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417506; x=1797022306;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bV6P5B2jJJ2e2FI9uEiHu0GNhCRUq22bKK/HrUY2K2A=;
        b=Nc65lw/GHaVKFqvhLSDToLZ+mxKs7gMgGutgX/EByelpWLSYDf1t1Jxbt/ojtajzNH
         UxAoU+GxGRHoawcPE8jkcrlS295cMfDez/PVc4HBoOqxfV+7xs3Fc+/n5dt821Gr+W/2
         sl80G7yjlDvreMWm8c/fLnTwyTZZmXIFKNpxFsCjgy1TXKZER4nHyKLMlF8KKVJ4IHNh
         CT2o9RY8OBI9K9LORNRn7NBqfZCz7wSYeZ++F4CjwaNCoEdzv358a58gUOCwDHRxTQ2E
         wgEJK3Pk5frlc8ghaOQTZtDLVrRfO+x6PHvutwdcJ58Qf0qW+T8z4gvE0J0W+VjPt5GF
         1v0g==
X-Gm-Message-State: APuU4Z8zt9o+GIUdi+zQquySX+wHF7JoHZyfLcfsxOynhshT4CSUj6jg
	d/HTA+wqxOtMbE3u2a60OnTj8t1v3x8x1MshE88PA3pYApFkSpeHL5u4F9EKGVUMuqDZLNWDAhi
	5ZQ==
X-Received: from ejcaf17.prod.google.com ([2002:a17:906:9991:b0:c4d:2eea:d319])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3d4c:b0:c46:2987:2169
 with SMTP id a640c23a62f3a-c52621f7076mr245740366b.24.1796417506191; Fri, 04
 Dec 2026 12:51:46 -0800 (PST)
Date: Fri, 04 Dec 2026 21:51:33 +0100
In-Reply-To: <20261204-is-ttbr1-untagged-v1-0-99ea9803d9a3@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261204-is-ttbr1-untagged-v1-0-99ea9803d9a3@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261204-is-ttbr1-untagged-v1-2-99ea9803d9a3@google.com>
Subject: [PATCH 2/2] arm64: Fix is_ttbr1_addr() with KASAN disabled
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_125149_745501_7B703BE0 
X-CRM114-Status: GOOD (  14.14  )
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
X-Spam-Status: No, score=-26.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To match hardware behavior, the helper should check:

    TCR_EL1.TBI1=3D0:                 addr  >=3D PAGE_OFFSET
    TCR_EL1.TBI1=3D1: __untagged_addr(addr) >=3D PAGE_OFFSET

However, by using arch_kasan_reset_tag(), KASAN support is treated as
synonymous with TBI1=3D1, which is wrong as TBI1 is also used by user MTE.

Therefore, replace the KASAN-specific macro with a manual switch, to be
kept in sync with proc.S (or anything else that would set TCR_EL1).

As a result, __kern_hyp_va() and other diagnostics now work properly
with non-canonically tagged addresses, even when KASAN is not supported.

This also removes the only arm64 direct caller of a KASAN arch hook, as
those are intended for arch-agnostic KASAN code, and enables processor.h
to drop kasan.h, helping with the circular includes caused by mte.h.

Fixes: 013bb59dbb7c ("arm64: mte: handle tags zeroing at page allocation ti=
me")
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/processor.h | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/processor.h b/arch/arm64/include/asm/pr=
ocessor.h
index 481f1999f7c1..244e915989c7 100644
--- a/arch/arm64/include/asm/processor.h
+++ b/arch/arm64/include/asm/processor.h
@@ -39,8 +39,8 @@
 #include <asm/alternative.h>
 #include <asm/cpufeature.h>
 #include <asm/hw_breakpoint.h>
-#include <asm/kasan.h>
 #include <asm/lse.h>
+#include <asm/memory.h>
 #include <asm/pgtable-hwdef.h>
 #include <asm/pointer_auth.h>
 #include <asm/ptrace.h>
@@ -366,8 +366,11 @@ static __always_inline bool is_ttbr0_addr(unsigned lon=
g addr)
=20
 static __always_inline bool is_ttbr1_addr(unsigned long addr)
 {
-	/* TTBR1 addresses may have a tag if KASAN_SW_TAGS is in use */
-	return arch_kasan_reset_tag(addr) >=3D PAGE_OFFSET;
+	/* Cases when TCR_EL1.TBI1 is set by __cpu_setup in mm/proc.S. */
+	if (IS_ENABLED(CONFIG_ARM64_MTE) || IS_ENABLED(CONFIG_KASAN_SW_TAGS))
+		addr =3D __untagged_addr(addr);
+
+	return addr >=3D PAGE_OFFSET;
 }
=20
 /* Forward declaration, a strange C thing */

--=20
2.56.1.915.g69d5ec7298-goog


