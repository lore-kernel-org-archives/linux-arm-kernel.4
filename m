Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3885C606A696
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fe07FlTH;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i1PAuDoX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wS/94/R88IzFp9oZuzP6VExAIbewQ1jqGgzPprXUSoQ=; b=fe07FlTHFwYlV7N3zooTU3RXUt
	UD3BshHR4FnE4jBN+0oj2hVQqDuJQFml3uMM5SGwVgDS2pOuGIqYbkaBPocBcTK02nmL0tninQH4b
	hzESQ5L/c3c4mNGIx31Mou1L25EKSgmPyLxKjvDCt0JbvrjDsA5KZW3qxxlPCLFPciveTsJgXD0YL
	A7BBDJa7+Au1Zik9FmCFPOx9UD4fJjyi8NIQXlOrY33om8YNt0FwLRBMvQkJWkA2VIFSXoDYpVH7K
	IDQ2GdOTwqqFQlJYqkGDuJ3y6OQH2F5MN1DiqRYD2+O35mBfJT8XdHa0IAo0V+lmVPMl4xVsxaY3j
	mc3GhTmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawe5-00000009JYk-0bn7;
	Tue, 08 Dec 2026 14:58:21 +0000
Received: from mail-ed1-x546.google.com ([2a00:1450:4864:20::546])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawdd-00000009JIr-0Bc9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:58:03 +0000
Received: by mail-ed1-x546.google.com with SMTP id 4fb4d7f45d1cf-6bab3771146so1064348a12.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 06:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741869; x=1797346669; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wS/94/R88IzFp9oZuzP6VExAIbewQ1jqGgzPprXUSoQ=;
        b=i1PAuDoXwPbpSelE58HRhxP+Sm3UxJ7i1kBk0PByupUVAwg1lvt5kvYUBUa0BsPpvv
         s2ehhX9THE+b6nM+3Qn59tdZTw6i5lfAkfXIjU/UWNVgxtfioIwej1p85g3tNQxnvis4
         ObACaC9Pt7wauc0Y2l/eehLpNFG0e9lixlJCR2kaVy9L6LDgikhDzyUt9+VQ1CsgjHEW
         qZohxD0D/UIc8y19H1Yg9QW4troa0tF5FhwSaz9W0yt1xBiuLI1ABZlekI7+yQwcrZyl
         dEpiENv4jY1XbLD8fxHVrz9Cn7KOJjo6kuYGYfPcUUHM81vB9gs/rS9HCEJlJgJCr0eC
         1yhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741869; x=1797346669;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wS/94/R88IzFp9oZuzP6VExAIbewQ1jqGgzPprXUSoQ=;
        b=NoGmG0dTplOIoG36Co0dciMscy8OIGibgQn3YuGk09GCKTaVBq4LksWKfrEuDeMXPs
         x1YYb8XRONXDxviWesNW2+aXq010fDczXd3z3mCKRRMGJldgZHxBm+efsEIsOozM/V3a
         pLSr8a77b7ZPMvsS0RJvK1ynNT1fM1Jg6ZcK9J2BKUJrLzY4KbJoAgF/2vD6jg9RDZ1n
         QbEKdVquR86Mo2eLZu0H2506gA9EfbLqLXU2KhnM9eAptGxnqFU9tsifUcdRyWtfN+84
         sbXpGH9HbE4l5alz76bwWWE+gWZFVMradnwZgNKzEO1mqSIUJ1CvAHVd0nk0K4ZkTJJF
         YGFw==
X-Forwarded-Encrypted: i=1; AL+hErHBqBUuO4fIP3hFgeOXPNxKbn+asIK+UKRTdDulPdaJdyzTrnzGlCkF/+keOmnsXwDOPq8lFJ+wrjA8LOONf2ja@lists.infradead.org
X-Gm-Message-State: AB4q+uH18KKi1+G9d+kU0AW87V48IZAHkhacm7c0uXyvYhg/NvJ2Rmyx
	mvfiBL5faVyJpTNzKZWfS/zU+WGxeaDIZSUZALgUNKLq9kO88eUHbv/fCMEaj+3zbczEUEGWZLN
	fiQ==
X-Received: from edcms28.prod.google.com ([2002:a05:6402:cc9c:b0:6bd:6fd0:8fbf])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:1941:b0:6bd:2fdd:4d0d
 with SMTP id 4fb4d7f45d1cf-6bd2fdd4e91mr3825385a12.45.1796741868729; Tue, 08
 Dec 2026 06:57:48 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:50 +0100
In-Reply-To: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261208-mte-better-tco-v1-4-58c53f87610a@google.com>
Subject: [PATCH 4/8] arm64: Flatten __{get,put}_kernel_nofault()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_065755_460844_313B536F 
X-CRM114-Status: GOOD (  11.47  )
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

Commit 94902d849e85 ("arm64: uaccess: avoid blocking within critical
sections") declared local variables in __{get,put}_kernel_nofault() then
commit 7fd298d4b39d ("arm64: start using 'asm goto' for put_user()") and
commit 86a6a68febfc ("arm64: start using 'asm goto' for get_user() when
available") needed local labels, which can only be declared at the top
of the macros (where the variables already were).

To remedy this, a nested do-while loop was added so that the newly
introduced labels would be declared first (within their block) while
leaving the variables declared first in their own. This is superfluous.

Instead, declare the local labels at the top of the outer blocks and
drop the nested do-whiles. Code gen is unaltered on Clang 21.1. This
prepares the macros for behavior changes in the next patches.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/uaccess.h | 40 +++++++++++++++++-------------------=
----
 1 file changed, 17 insertions(+), 23 deletions(-)

diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uacc=
ess.h
index fbd848955fb3..63749429356a 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -293,20 +293,17 @@ do {									\
  */
 #define __get_kernel_nofault(dst, src, type, err_label)			\
 do {									\
+	__label__ __gkn_label;						\
 	__typeof__(dst) __gkn_dst =3D (dst);				\
 	__typeof__(src) __gkn_src =3D (src);				\
-	do { 								\
-		__label__ __gkn_label;					\
-									\
-		__mte_enable_tco_async();				\
-		__raw_get_mem("ldr", *((type *)(__gkn_dst)),		\
+	__mte_enable_tco_async();					\
+	__raw_get_mem("ldr", *((type *)(__gkn_dst)),			\
 		      (__force type *)(__gkn_src), __gkn_label, K);	\
-		__mte_disable_tco_async();				\
-		break;							\
-	__gkn_label:							\
-		__mte_disable_tco_async();				\
-		goto err_label;						\
-	} while (0);							\
+	__mte_disable_tco_async();					\
+	break;								\
+__gkn_label:								\
+	__mte_disable_tco_async();					\
+	goto err_label;							\
 } while (0)
=20
 #define __put_mem_asm(store, reg, x, addr, label, type)			\
@@ -390,20 +387,17 @@ do {									\
  */
 #define __put_kernel_nofault(dst, src, type, err_label)			\
 do {									\
+	__label__ __pkn_err;						\
 	__typeof__(dst) __pkn_dst =3D (dst);				\
 	__typeof__(src) __pkn_src =3D (src);				\
-									\
-	do {								\
-		__label__ __pkn_err;					\
-		__mte_enable_tco_async();				\
-		__raw_put_mem("str", *((type *)(__pkn_src)),		\
-			      (__force type *)(__pkn_dst), __pkn_err, K);	\
-		__mte_disable_tco_async();				\
-		break;							\
-	__pkn_err:							\
-		__mte_disable_tco_async();				\
-		goto err_label;						\
-	} while (0);							\
+	__mte_enable_tco_async();					\
+	__raw_put_mem("str", *((type *)(__pkn_src)),			\
+		      (__force type *)(__pkn_dst), __pkn_err, K);	\
+	__mte_disable_tco_async();					\
+	break;								\
+__pkn_err:								\
+	__mte_disable_tco_async();					\
+	goto err_label;							\
 } while(0)
=20
 extern unsigned long __must_check __arch_copy_from_user(void *to, const vo=
id __user *from, unsigned long n);

--=20
2.56.1.987.g2ec0ab4260-goog


