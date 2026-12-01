Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF08606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oJnaMElG;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OYtx1z6L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hd+/I8tJW320zbW85BRBMTMYMFualKeTAwXVRnG0m+o=; b=oJnaMElGd/Y83UIZi/d9VGwMBo
	abQmGhVpDHiPXmGoAv6S+E0PN97lGSzQlaxfERiJmBwJAGJwAwc0E9FTaKCQr/S5llUDdY5UysFNf
	Jm14Te6YBIs+8cAxgGqeecTecVhXZOvwdswQIzxFibztVO8X1LSUy4zTk7zAfUHRxHLDD6zED5kn9
	gHrG6DVG2oA5Xv+2jWEt6Ax/Cmq/ziIpKqKeB3wH+PwGClqMSKPy2phAi0DuEUv1bgJGhgVvZs1hn
	5I+cvLLZyMe77DjrOVKOkgNBRFBj6XfDJ0jIdmoQqpHiSuCfq9Fhp1vufdTNrW0Q8ZI4cuUkUGQ+t
	IlnbhfTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPBL-00000008QsO-0SPD;
	Tue, 01 Dec 2026 14:50:11 +0000
Received: from mail-wr1-x447.google.com ([2a00:1450:4864:20::447])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPBG-00000008Qqj-2DLG
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:50:07 +0000
Received: by mail-wr1-x447.google.com with SMTP id ffacd0b85a97d-490c1867460so6342275f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 06:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136604; x=1796741404; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hd+/I8tJW320zbW85BRBMTMYMFualKeTAwXVRnG0m+o=;
        b=OYtx1z6LHKsjOQY5HSnAt4a9Q9qYsKg9zueVFCCa+ipMQl0+o/iyRkPXPYYpiB4O47
         Yi+vl102fjPdqQsYrQFT6j25GCEyFKTQz8SsZERhRaLQVydvAk2VSxFoOcT121eeEZrh
         bpDLSiWnwhcdIiHKJCSjJ4add0n7WF8b/eHSO/hpv9rQZxM30BM88MZvkh435ljcA5NQ
         1/nbAQOzXr/FxvSTWizk4mobUIIYnN/rOvP661eY5cg1rA1gU+cSmErQksW13NLcIoi7
         flOYctE8IYIsbD++5I0e8VOi4EWza+DuD6L+RlhcRUQBaSFXcSLUj1ELO2DNn73AK2XP
         sjGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136604; x=1796741404;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hd+/I8tJW320zbW85BRBMTMYMFualKeTAwXVRnG0m+o=;
        b=wmKxuZVn+OjWTM6Fqr173NDjcfRTcJZ7VjP13E3tMlW1Vte+sUYyQbBbYJ4VIm54tW
         3/dQs+KxS24HNve4s4tizF+YsRdL5AHCjkBfLPpW6mpT0nu+UQ1xxEUfMyWgn8yD5N6s
         NtDjae8bj6bwo6+rfhLnTvRyKEH60lAhy9eptsy79xDVpSnqBzlA8hLK4a/YdhegltbZ
         jboFpjFfhOz74+0NweLKwvTMYzln8pHZShsN9ODqePyaRBFd2nBTqtwLz8tbgNXvLQat
         Z6LCO4dAto/AccpyrqIeL0o9KSoG3FtJCRoawIQHNx1k1T/FnJn/jZYnFRpboHMsKiMm
         i9PQ==
X-Forwarded-Encrypted: i=1; AL+hErFWIRXwXrzZk4C8oNQMgTBmeURs2rQt+zAWltAP1FW9TZUt5J/cEhOVBsbAofr2FKWo+RWsC7kY/ZAhXGR4SnPH@lists.infradead.org
X-Gm-Message-State: APuU4Z+a8ul/2RuHzkKYcgOqNyPqUCwBtGM2FDcuXL1XZrjbPa1MoCgX
	2nB7VQKt8g2Map+hoEfoaVkv0ewgR2DEiQqoE0p+bTXF+l5tMNkPACtYVNyQG4HDd/viMjl3vQl
	wAw==
X-Received: from wrbgl6-n1.prod.google.com ([2002:a05:6000:2986:10b0:4c1:bba9:58d1])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6000:4a14:b0:49d:7e8c:e89c
 with SMTP id ffacd0b85a97d-4abb6a26cfbmr69296253f8f.42.1796136603458; Tue, 01
 Dec 2026 06:50:03 -0800 (PST)
Date: Tue, 01 Dec 2026 15:49:17 +0100
In-Reply-To: <20261201-mte-page-api-v1-0-5e38d19462ea@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-mte-page-api-v1-0-5e38d19462ea@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-api-v1-1-5e38d19462ea@google.com>
Subject: [PATCH 1/4] arm64: Introduce mte_tag_of()/mte_tagged() helpers
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_065006_582108_EFA4B682 
X-CRM114-Status: GOOD (  13.79  )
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

Introduce helpers to abstract away pointer tag insertion and extraction.

Avoid the get/set terminology, to make it clear that the helpers deal
with the pointer's "logical" tag, unlike mte_get_mem_tag() or
mte_set_mem_tag_range(), which access the "allocation" tags in memory.

Provide "__"-prefixed versions compatible with const arithmetic and
proper type-checked C functions.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-def.h   | 20 ++++++++++++++++++++
 arch/arm64/include/asm/mte-kasan.h |  4 ++--
 arch/arm64/mm/fault.c              |  2 +-
 3 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/mte-def.h b/arch/arm64/include/asm/mte-=
def.h
index 14ee86b019c2..660948a3fa9c 100644
--- a/arch/arm64/include/asm/mte-def.h
+++ b/arch/arm64/include/asm/mte-def.h
@@ -15,4 +15,24 @@
=20
 #define __MTE_PREAMBLE		ARM64_ASM_PREAMBLE ".arch_extension memtag\n"
=20
+#ifndef __ASSEMBLER__
+
+#include <linux/bitfield.h>
+#include <linux/types.h>
+
+#define __mte_tag_of(addr)	FIELD_GET(MTE_TAG_MASK, addr)
+#define __mte_tagged(addr, tag)	u64_replace_bits(addr, tag, MTE_TAG_MASK)
+
+static __always_inline u8 mte_tag_of(const void *ptr)
+{
+	return __mte_tag_of((u64)ptr);
+}
+
+static __always_inline void *mte_tagged(const void *ptr, u8 tag)
+{
+	return (void *)__mte_tagged((u64)ptr, tag);
+}
+
+#endif /* __ASSEMBLER__ */
+
 #endif /* __ASM_MTE_DEF_H  */
diff --git a/arch/arm64/include/asm/mte-kasan.h b/arch/arm64/include/asm/mt=
e-kasan.h
index de910f1c19e1..8b7434a89b5f 100644
--- a/arch/arm64/include/asm/mte-kasan.h
+++ b/arch/arm64/include/asm/mte-kasan.h
@@ -92,7 +92,7 @@ static inline void __mte_enable_tco_async(void)
 static inline u8 mte_get_ptr_tag(void *ptr)
 {
 	/* Note: The format of KASAN tags is 0xF<x> */
-	u8 tag =3D 0xF0 | (u8)(((u64)(ptr)) >> MTE_TAG_SHIFT);
+	u8 tag =3D 0xF0 | mte_tag_of(ptr);
=20
 	return tag;
 }
@@ -160,7 +160,7 @@ static inline void mte_set_mem_tag_range(void *addr, si=
ze_t size, u8 tag,
 	dczid_bs =3D 4ul << (dczid & 0xf);
 	dczid_dzp =3D (dczid >> 4) & 1;
=20
-	curr =3D (u64)__tag_set(addr, tag);
+	curr =3D (u64)mte_tagged(addr, tag & 0xF);
 	mask =3D dczid_bs - 1;
 	/* STG/STZG up to the end of the first block. */
 	end1 =3D curr | mask;
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..cf855aa1c30f 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -915,7 +915,7 @@ static int do_tag_check_fault(unsigned long far, unsign=
ed long esr,
 	 * Otherwise, bits 63:60 of FAR_EL1 are not UNKNOWN.
 	 */
 	if (!cpus_have_cap(ARM64_MTE_FAR))
-		far =3D (__untagged_addr(far) & ~MTE_TAG_MASK) | (far & MTE_TAG_MASK);
+		far =3D __mte_tagged(__untagged_addr(far), __mte_tag_of(far));
=20
 	do_bad_area(far, esr, regs);
 	return 0;

--=20
2.56.1.839.g22a8290db9-goog


