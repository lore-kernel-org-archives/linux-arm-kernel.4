Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863B6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JVJeSVc0;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KtrvVQ3k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i9mrjKmsSmsv5oV4kzV+Uj2FNxoYo7CMrjA60VerB4s=; b=JVJeSVc0bn2kOqtLRbo7rKRAy+
	Wa8OjvabaSpA0VbQp+FkDv8IQOxU9rLyTFlrY7dg/mK+uC0gn2KqjSpEaOFmONAU+3orCm7jsRk6m
	Cvw0g+KbwRgx+voOvR50xc8MqCe20obcOuS8xof0iG/DoVC1ZiI7RJl23sEXwx9a9DLDaBqr//2uH
	v2xBeLjlv72+tf93Uj4L5tfFysJ2d8Ca7myLpC6+lz3VVak97M7FxBetm1dTpG7zKNi2UzzwchQHI
	eTEMss9B6OPhr4dFb4TAqot2mfNjFM+rGlJG+8gna+VU0N1b4/anmBR8GFCVkkUcJbbRjl0kT5zo6
	voRyazbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFbz-00000009BPV-2Jco;
	Mon, 14 Dec 2026 23:37:43 +0000
Received: from mail-dl1-x1246.google.com ([2607:f8b0:4864:20::1246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFbO-00000009AWx-1GmW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:37:15 +0000
Received: by mail-dl1-x1246.google.com with SMTP id a92af1059eb24-1b5d5f27b91so138643c88.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291425; x=1797896225; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i9mrjKmsSmsv5oV4kzV+Uj2FNxoYo7CMrjA60VerB4s=;
        b=KtrvVQ3kuyS/jfvXiHwJisXjGgaSb6NhhmoEHbq4tycOl/1NvXcFgSqgToqEFxyiZo
         TIErdQ6G5uc20KNdx58PKve0l+6huFwMDEnR4oqiP4KjsEkI7sRzYK+HrbRRJs7ajYyn
         ib6P1azYHF981i+7mseGe3mVkSER0JDBF3AQHRwj7fykc35uePDP4EXMHk/pAiAdZ5X+
         KoCSnIDSKTbEAJJonc2ylnbbnDJxIOEv3nGtqChrsmPj3jBt1aBjga0aduax+vIdEjhW
         EzGFvT/SCqgLfFC/v7S2ErP/nNpaE67/6TNLApBBGwEhTONx9/xo55ZIQcvzMl5nnHvM
         s7Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291425; x=1797896225;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i9mrjKmsSmsv5oV4kzV+Uj2FNxoYo7CMrjA60VerB4s=;
        b=YAVU/ebdADBAzxSjxy9o81xdh4IGPRTlug3SMFFtSnUcJ69QiPU2p9bcg65We4Q05p
         H1injqrW6p23P93iH206EwiBipayHPOcX1o1oEBeHvrGXPAYLB1B3mXSIg66IVHZ/H7w
         dYTtaCX6u5p+88oKzAOVLllq/AZJ+cs5UkEGIH3HajqMM27gls3Xr/uPDyID4y3rRsRx
         Q9d0Em8a+jslYiUvMsD4axqN7X1z5Lvzwh71OK6XzEoazUbPxe1MQAECddn9OuL4Bbrm
         jF0gbaKDeKgZGmto1po89XQeD8q2q2jTkrb/QM9uQY9fyad5pm8Jo1MebojMFwyW4AJf
         +aGA==
X-Forwarded-Encrypted: i=1; AL+hErEN8UrPED07yVM426myRr0uAdWWZ7yTdyW5SlErCk9mu/4uZEaes76tusWl3k6qwK/UlgJJaEpLae5e/P9ypO9k@lists.infradead.org
X-Gm-Message-State: APuU4Z+3gtqbAGlair1kWbzJ2Z5j36cHg4i7fn8tYS3c8KnsdfEz/ZT4
	4A5svuZ89kz2EbmQBALDOXEwQlKoZy8udDcODd9M+Pmy+yx+aX7Pa/Lcn9ER4fGXR7BpbPw4TYt
	wJ4f5NfBjHg==
X-Received: from dlbur21-n2.prod.google.com ([2002:a05:7022:ea55:20b0:1b5:9bda:4c97])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4185:20b0:1b5:43af:1bde
 with SMTP id a92af1059eb24-1b6252bb92cmr5819603c88.25.1797291424522; Mon, 14
 Dec 2026 15:37:04 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:22 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-10-irogers@google.com>
Subject: [RFC PATCH v4 09/15] s390/vdso: Keep function symbols in vDSO
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_153706_425968_440C863E 
X-CRM114-Status: GOOD (  10.71  )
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
X-Spam-Status: No, score=-27.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jens Remus <jremus@linux.ibm.com>

Keep all function symbols in the vDSO .symtab for stack trace purposes.
This enables a stack tracer, such as perf, to lookup these function
symbols in addition to those already exported in vDSO .dynsym.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/kernel/vdso/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makefile
index 54bcf2984ca1..c8a1760d662a 100644
--- a/arch/s390/kernel/vdso/Makefile
+++ b/arch/s390/kernel/vdso/Makefile
@@ -52,7 +52,7 @@ $(obj)/vdso.so.dbg: $(obj)/vdso.lds $(obj-vdso) $(obj-cvdso) FORCE
 	$(call if_changed,vdso_and_check)
 
 # strip rule for the .so file
-$(obj)/%.so: OBJCOPYFLAGS := -S
+$(obj)/%.so: OBJCOPYFLAGS := -g
 $(obj)/%.so: $(obj)/%.so.dbg FORCE
 	$(call if_changed,objcopy)
 
-- 
2.56.1.987.g2ec0ab4260-goog


