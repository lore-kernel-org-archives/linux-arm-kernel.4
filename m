Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC29606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 21:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S+WpD4yZ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bgUxSNYN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=d5J5JZye12liJkiG82wwLoVHI1/UMIR3c4vQAYZit04=; b=S+WpD4yZ2ByvCCwMTIjvdIuwu8
	T1j2ilT26S2pzB4xQLado5Xky4I/j5azNVXGTB1tsx9KiFO5+uuUAnbX+K9XJvhsHcyQMWsiSmRVu
	pb87Js4IPBIVdPX8Ltn6lpf4pfSbmQ01cz5xJsSEfuPnBNTgUjLo/dIfEvSqzOUwkOFaSSy+HYndu
	5KrLr+ZI/eaqEcQM8VVzgi2Eo67Uykv+GhOP25FUIFHee23n5drN5uO8aTfNDDcMJZqllJcIwes8v
	j6323vtB+qCl5HV8mjsSVVMQefX55dFw2IgYmewpa6gqCmVh0yNE39Ae2iR5xV4UyR9gHbsYam0VJ
	bsr8JqyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaTA-00000001V6e-41uF;
	Fri, 04 Dec 2026 21:05:28 +0000
Received: from mail-wm1-x345.google.com ([2a00:1450:4864:20::345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaT6-00000001V66-40Xr
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 21:05:27 +0000
Received: by mail-wm1-x345.google.com with SMTP id 5b1f17b1804b1-4a204f135ffso8352675e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 13:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796418323; x=1797023123; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d5J5JZye12liJkiG82wwLoVHI1/UMIR3c4vQAYZit04=;
        b=bgUxSNYN3oh0ZypW/Lh+6PGXZhkO/fb7d6gy8gMh0MF4sNH9s/s5dKmj2AbGPaV8gF
         wSPvlZ120PJH7QI6AUv68rWR2OmafAc9bl5ddHRjQuD3XL7QDyITrk1Omy/AaWdxAcF1
         TRu+9mpFx+hA14Ldo1lhXCLmhLsxeWx2CUihXB/uxRh9wyPfQ31z0q/iY3KagN8g/JbB
         zM/A6U251NvsJC7Ox+PxKbQGnMeJO7WOEjsmAS/szq9K1O/fGUrWpNRvgalR4EN4rMWJ
         +tfAZ6L6Y6Cbp0pIzRJzi3vvVf7cnecbbnNKRvSpxtIE3KbGq5MwdgpWSYVjDYVoR+PJ
         Q0GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418323; x=1797023123;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d5J5JZye12liJkiG82wwLoVHI1/UMIR3c4vQAYZit04=;
        b=CSNWcN8xuGR7E0k7z5rDppVIaCpOczwEFVOFt2yEu/fMuEOvSpAQq7q3CP7hL4MsBd
         e/+yIGLXgAT0sVdXxDgVe8wPrRO0bJjGnWKazuRdpF+UeKXrSpc3ChMDXAEPu5J0kd7l
         BR9GTTYRBFIE9R/2CawOHivAgHgW3r5OaD0iOOzq3uMCHCL1zxyOPCGEWZZ3by2Ul5m9
         LF159owxsf5ViuaelBgZQ6vGUKa/yWnzkjULQHW3d03bhBGa4RVsv79KPqWfHsv3/Yx1
         gkDD+DOazMFwaCHpNDXuCeX6Ws1gplOeKT9UmfG+E1cR8Z+AhQJ7J4hwXs3trbDDIQx1
         gl0g==
X-Forwarded-Encrypted: i=1; AL+hErH5oX7021cUMZXfIrBpS5RoQLo6G6CdDQ79cvTuxI/Z+CLf2TKrgASr0Z6FClKmW/TIhepb3884S3tLGuXDktuY@lists.infradead.org
X-Gm-Message-State: APuU4Z+EhZcLIrEMBwMotnKwhLuFqPVBcdmGkDSLxyrmFn0Rg0/S52UH
	v6u+uWs9KdUrWM3xCIh2rd7ewM/2cteIUgw6Mpcw5bBgO4Xdh6L/By2dLPsYHDoc61w80goSn0g
	rpw==
X-Received: from wmbb13.prod.google.com ([2002:a05:600c:588d:b0:4bb:e308:d8de])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:8b5c:b0:4a1:7e77:c382
 with SMTP id 5b1f17b1804b1-4bbeb8bd7c1mr57533665e9.5.1796418322597; Fri, 04
 Dec 2026 13:05:22 -0800 (PST)
Date: Fri, 04 Dec 2026 22:05:14 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAkrE2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMT3dySVN2MxKKU1DzdnJR0XdNESzNzk2RjizQTcyWgpoKi1LTMCrC B0bG1tQDfo/PrYAAAAA==
X-Change-Id: 20261204-mte-harden-ldg-5a9674c38f47
X-Mailer: b4 0.14.3
Message-ID: <20261204-mte-harden-ldg-v1-1-a0a5d0360f6f@google.com>
Subject: [PATCH] arm64: Harden MTE inline assembly helpers
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_130525_014419_54CA6B3C 
X-CRM114-Status: GOOD (  13.59  )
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

Currently, nothing prevents the compiler from treating LDG as a pure
function of its input and reordering it w.r.t. memory accesses. For
example, it could treat a LDG-STG-LDG sequence to the same address as
LDG-LDG-STG and CSE it into LDG-STG (or similarly STG-LDG)!

We could fix this with the "memory" clobber but that would signal to the
compiler that LDG might alter values in memory, forcing unnecessary data
reloads across it. Similarly, 'volatile' would prevent the compiler from
folding successive LDGs to the same address, which should be sound.

Instead, indicate that the operand is a memory address ("Q"), which has
the same ordering requirements w.r.t. memory accesses without discarding
already-loaded values. Ideally, we'd want to be able to indicate to the
compiler that LDG supports an immediate offset but there's no way to do
that as "m" requires the instruction to support all the modes of LDR.

Similarly, use 'volatile' on IRG to indicate that it has architectural
side effects (PRNG engine) such that successive IRGs wouldn't be folded.

Fixes: 2cb34276427a ("arm64: kasan: simplify and inline MTE functions")
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-kasan.h | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/mte-kasan.h b/arch/arm64/include/asm/mt=
e-kasan.h
index de910f1c19e1..3bca8455ff90 100644
--- a/arch/arm64/include/asm/mte-kasan.h
+++ b/arch/arm64/include/asm/mte-kasan.h
@@ -100,8 +100,9 @@ static inline u8 mte_get_ptr_tag(void *ptr)
 /* Get allocation tag for the address. */
 static inline u8 mte_get_mem_tag(void *addr)
 {
-	asm(__MTE_PREAMBLE "ldg %0, [%0]"
-		: "+r" (addr));
+	asm(__MTE_PREAMBLE "ldg %0, %1"
+		: "+r" (addr)
+		: "Q" (*(const u8 *)addr));
=20
 	return mte_get_ptr_tag(addr);
 }
@@ -111,8 +112,8 @@ static inline u8 mte_get_random_tag(void)
 {
 	void *addr;
=20
-	asm(__MTE_PREAMBLE "irg %0, %0"
-		: "=3Dr" (addr));
+	asm volatile(__MTE_PREAMBLE "irg %0, %0"
+		     : "=3Dr" (addr));
=20
 	return mte_get_ptr_tag(addr);
 }

---
base-commit: ca56f6d71fa68eee3fe05ba7fc1109d0ae994435
change-id: 20261204-mte-harden-ldg-5a9674c38f47

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


