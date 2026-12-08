Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28218606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sciZ9vGp;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MbEUbAj1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ms1kVVX5q7PHSVGw0leDLu0/pOE9f96nQGuFwkBe6uI=; b=sciZ9vGpk60T2kC82EhdqGwEDD
	S4tEbVL1Bq4hmVqYCFXXqm79vCy2eXKxGhX+hu60lgeMzigo3ULcvo0r14nZ78+9eywI27aj+7edV
	7mklmcjQRqQW/ubND/4oOKkm37PjTZPC6bJxmaB1lFVAzBg2kmwRFxLiOI2AcnMWE0YgKa5e20z8E
	069Wl8CEExSPfn7Xv8jkdNZ9XV1FWv7Fq9VoNGj2E/oKMC0wRH9UcDPhAFPgnGD/ReqL09oFwb2yU
	zCQ5qN99bETmNXLIle97AL6DoKv/Qqm1paOcRkg3uHX7wSErklNm/Q4AY/s4D7QXaeRs/3YZr+yWt
	eUIscKyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawe4-00000009JYS-3i7y;
	Tue, 08 Dec 2026 14:58:20 +0000
Received: from mail-ej1-x645.google.com ([2a00:1450:4864:20::645])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawdc-00000009JJK-1UX0
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:58:03 +0000
Received: by mail-ej1-x645.google.com with SMTP id a640c23a62f3a-c52763ecaa5so44062866b.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 06:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741870; x=1797346670; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ms1kVVX5q7PHSVGw0leDLu0/pOE9f96nQGuFwkBe6uI=;
        b=MbEUbAj140iLm/Tm3aaBheENPom/4f92Bg055XDV5UPx+NDvpgt6JJyC9MuwNLxR1N
         8uldoMtRCJkTVOA0bQsnTnWKmEfrwp7Gbm94sc9p3/LNCd6lSWqBprwlGcBVzSsDJlss
         ujBi7usjF8hIZ45goT20Rfn3EUnWyH0cFC35svJeLhvVeJdcCSle/DEkJM5e4MetDoYM
         nLF8ifXFkakJVKRp/k7PdsKFf5jGWwVxXsY9NTLn04O1OlBYzNV5EVwm1P+UEFQjme5b
         nYbclNaTM2kJnz/JC/pca/WfovDw4ojnJgb19QUvJZTNWx6ajUmM+7sTTPqLRVpU9wTb
         2xvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741870; x=1797346670;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ms1kVVX5q7PHSVGw0leDLu0/pOE9f96nQGuFwkBe6uI=;
        b=1elZlpUt9nEv5VOf1Z31w6wbWT6+fku2s47xk1u7veO0WnE2zPnRRqJEAkkR19hD5u
         TAG2VXgqP25KxIodjDqchalxRR5P9fUdsbjVrDVrrmY97Rzrh05GdFa3mvhFJ5BT2zTF
         SxCSA7eBmcz5u/YMEdIPdI9mmgRtDUYNSOBOFsJ7s2iiL0UtPhxX9J1r8PfFZ6Y/dXRp
         0K+RJU6FZ348fkd01iuTV1rESEpae3ybpN63CxM1/e5lZCF7HZWoOsExkS+r9/0Z5X/Z
         zkCwknMQnPSEwZ7BlK0PrB53mc1wMp62Z32CitiRe+r/OTnROvGYkrICOuNNE/Ljdmsl
         k6+A==
X-Forwarded-Encrypted: i=1; AL+hErHFqUIT1/X3izhrVAfD4qVwUaKvQVbx6taxYOfanb/xqBIH0nC1SHd5jtg2KdnWp8GU9x3v68/M5yk479qG32RA@lists.infradead.org
X-Gm-Message-State: AB4q+uHr0na37qX8ljp7rkLxJAnzUidphQQR1hKwu8BgMaS2iZOKAnev
	4kL5yr25/fRAuxWyTCUgwjMJEdZiKYebUm9JejG276uzWI6Hn0d/x9JphcJo7SkfVJVozYfwobd
	4sw==
X-Received: from ejcup33.prod.google.com ([2002:a17:907:cca1:b0:c55:71bf:94d2])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:9603:b0:c51:f967:649c
 with SMTP id a640c23a62f3a-c52624e2ae8mr1012831866b.8.1796741870077; Tue, 08
 Dec 2026 06:57:50 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:51 +0100
In-Reply-To: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261208-mte-better-tco-v1-5-58c53f87610a@google.com>
Subject: [PATCH 5/8] arm64: Limit nofault TCO section to single access
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_065752_439099_FBEE5455 
X-CRM114-Status: GOOD (  11.17  )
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
X-Spam-Status: No, score=-27.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit e60beb95c08b ("arm64: mte: Enable TCO in functions that can read
beyond buffer limits") guarded the __raw_{get,put}_mem() calls in
__{get,put}_kernel_nofault() using PSTATE.TCO to prevent asynchronous
tag check faults on the untrusted address.

Then, commit 94902d849e85 ("arm64: uaccess: avoid blocking within
critical sections") hoisted the evaluation of the pointer expressions
((dst) and (src)) out of the TCO-guarded section but left the derefs
(*(dst) and *(src)) inside it.

As a result, those execute with PSTATE.TCO set (under async/asymm MTE),
suppressing KASAN tag checks on the caller's regular kernel buffer.
Instead, read (resp. write) the kernel value before (resp. after) the
__mte_enable_tco_async() (resp. __mte_disable_tco_async()) call.

The generated code goes from

     50: nop                // static_branch(b 0x78)
     54: ldr     x9, [x20]  // untrusted load (*src)
     58: str     x9, [x19]  // regular store (*dst)
     5c: nop                // static_branch(b 0x80)
     ...
     78: nop  // ALTERNATIVE(msr tco, #1)
     7c: b       0x54
     80: nop  // ALTERNATIVE(msr tco, #0)
     84: b       0x60

to the single-instruction section (excluding the branches):

     50: nop                // static_branch
     54: ldr     x9, [x20]
     58: nop                // static_branch

The next commit removes the superfluous branching and alternatives.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/uaccess.h | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uacc=
ess.h
index 63749429356a..ab76e3f89be1 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -296,10 +296,12 @@ do {									\
 	__label__ __gkn_label;						\
 	__typeof__(dst) __gkn_dst =3D (dst);				\
 	__typeof__(src) __gkn_src =3D (src);				\
+	type __gkn_val;							\
 	__mte_enable_tco_async();					\
-	__raw_get_mem("ldr", *((type *)(__gkn_dst)),			\
+	__raw_get_mem("ldr", __gkn_val,					\
 		      (__force type *)(__gkn_src), __gkn_label, K);	\
 	__mte_disable_tco_async();					\
+	*((type *)(__gkn_dst)) =3D __gkn_val;				\
 	break;								\
 __gkn_label:								\
 	__mte_disable_tco_async();					\
@@ -390,8 +392,9 @@ do {									\
 	__label__ __pkn_err;						\
 	__typeof__(dst) __pkn_dst =3D (dst);				\
 	__typeof__(src) __pkn_src =3D (src);				\
+	type __pkn_val =3D *((type *)(__pkn_src));			\
 	__mte_enable_tco_async();					\
-	__raw_put_mem("str", *((type *)(__pkn_src)),			\
+	__raw_put_mem("str",  __pkn_val,				\
 		      (__force type *)(__pkn_dst), __pkn_err, K);	\
 	__mte_disable_tco_async();					\
 	break;								\

--=20
2.56.1.987.g2ec0ab4260-goog


