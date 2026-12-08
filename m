Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A78606A6AF
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CCY71nLz;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gXoB2UAT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qaNtHiXB7bWGNjaxXToqmnnfjCbnF9cwrTzth/n6NzM=; b=CCY71nLz0843EKycaqcZq4Zsfj
	F+U9jRHhevcxPlSPXT3hx2mDND1SSyQcY0evU5urdrG6uoPSf7p7t6LxjOxr2C48zwMm90myq4gcr
	yxkApAo9JFP9HhhgDt6zBOkq0TkwHamMGGDGou46LMM3SqYfh0cXoN575j+JkrAnAwTvmjOPm3Clj
	3CR8ldA0b9f6CB8nUSSOb5djYtCuMTj+RUQoY1SqJkk3ShMMovJSRg/bfwjWyFo4bVyIOmFU4V3Ki
	9g64otQE28X3AP8oXNybfFwRXqJN88hg8ETV2r44O3zGu4ayNVxwdihouBXwqdik7y9ldbuLwpa5/
	+TW+Roxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawe4-00000009JYE-30Co;
	Tue, 08 Dec 2026 14:58:20 +0000
Received: from mail-ej1-x645.google.com ([2a00:1450:4864:20::645])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawdb-00000009JHu-3atu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:58:02 +0000
Received: by mail-ej1-x645.google.com with SMTP id a640c23a62f3a-c554524041eso222179166b.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 06:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741868; x=1797346668; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qaNtHiXB7bWGNjaxXToqmnnfjCbnF9cwrTzth/n6NzM=;
        b=gXoB2UATrnoduFhpLOK1ZTIGLRXA2PEyIeuuqMG0rIF2MtUSuiC2pSClUGAPBQ+IVR
         h4b9I+ELnnnj2yZa1IYmyk8IIM4xNFJMXpOk+AL1ih3F5uhcqvR83Glc8KrD96B0FlHH
         C67sL5lHaGikPBuWWEgk3duisD0yVHVOoR70jUwZCDdBKXrSCXRhrUrhbNFQTsbd02Zr
         JrchHcSMoccq1chLaBfcvxqfroDrSdqFOtu125b6//85IADxiJjlYlgILcDfLLsrmju9
         Ffc5b4HPHDbPJUTGyd3PS4m/7bnfY8p9GlUdh5js6sxFQE/D9+8xZ/fHLaMR37BxHkP9
         Ihrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741868; x=1797346668;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaNtHiXB7bWGNjaxXToqmnnfjCbnF9cwrTzth/n6NzM=;
        b=nohdlx9kHaz+WPwRbW67pePHhAvqmD+X1/B51i1mlGTfR0YZwz3mTyz/57BgqbGlge
         antUcWwDewI+aC2Wanot5fBP64Pei3dScm1H899GsQn6GoJYO/NXzyzB/8tGR1TgoTWv
         vcOAvyyMQMJvlLsPKWLayTBxXsvlL9EvmEZasxipx8ssQqBr5SxFxd4wROa+EQ9oDaUb
         QnpKttir3Kr0RPJYh35EP764Bx6GwhClo/o8OvqcxGYdsBemNKXGEnqr1ATr3Ttd6ohl
         SUTeYoOOfBgKC+P/TUU6JPYZzPERqe9IqEMLk3M0jz/gJFdp6ntLkyutUQO7lreqwDdM
         457g==
X-Forwarded-Encrypted: i=1; AL+hErEAhs+F+8O4ROYvZi3fQ3ypQ/8aCLGgKuhE6Fvwmbc8Y1XM5xhEDz7HGjDB1hfDH4HDCYI5u6zS7QxOm2uX/vre@lists.infradead.org
X-Gm-Message-State: AB4q+uH4xBcunj+Wd0sJInVyteEzPLNxg2RfAfX4TGrL0tk/dYNSiOwf
	Q58uzUPopmvX0HHVO2XlpM6aIOY5luelMcG5t2nwpIAg7opJoQ5bVGv6dZj35maqBF8qYZdknj1
	UIg==
X-Received: from edbcc13.prod.google.com ([2002:a05:6402:156d:b0:6b8:5ab4:203b])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:42c6:b0:6bc:ab23:98e4
 with SMTP id 4fb4d7f45d1cf-6bd43816548mr3704772a12.6.1796741867442; Tue, 08
 Dec 2026 06:57:47 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:49 +0100
In-Reply-To: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261208-mte-better-tco-v1-3-58c53f87610a@google.com>
Subject: [PATCH 3/8] arm64: Skip redundant TCO clear post-kernel entry
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_065751_913354_971D91FA 
X-CRM114-Status: GOOD (  12.68  )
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

For performance reasons, kernel entry might skip clearing TCO. Still,
tasks expecting synchronous uaccess tag faults to be reported (and
therefore raised) require it to be clear; this is why thread switching
and MTE enabling functions were calling into mte_disable_tco_entry().
However, when the kernel itself uses MTE (for KASAN), it must already
have cleared TCO on kernel entry.

Use that invariant to skip redundantly clearing TCO and/or checking the
task's SCTLR. As kasan_hw_tags_enabled() uses a static branch, TCO
maintenance is completely optimized out the moment HW KASAN is enabled.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/kernel/mte.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kernel/mte.c b/arch/arm64/kernel/mte.c
index a089676e6280..aff4948f5907 100644
--- a/arch/arm64/kernel/mte.c
+++ b/arch/arm64/kernel/mte.c
@@ -5,6 +5,7 @@
=20
 #include <linux/bitops.h>
 #include <linux/cpu.h>
+#include <linux/kasan-enabled.h>
 #include <linux/kernel.h>
 #include <linux/mm.h>
 #include <linux/prctl.h>
@@ -295,7 +296,8 @@ void mte_thread_switch(struct task_struct *next)
 	mte_update_gcr_excl(next);
=20
 	/* TCO may not have been disabled on exception entry for the current task=
. */
-	mte_disable_tco_entry(next);
+	if (!kasan_hw_tags_enabled())
+		mte_disable_tco_entry(next);
=20
 	if (!system_uses_mte_async_or_asymm_mode())
 		return;
@@ -414,7 +416,8 @@ long set_mte_ctrl(struct task_struct *task, unsigned lo=
ng arg)
 		mte_update_sctlr_user(task);
 		mte_update_gcr_excl(task);
 		update_sctlr_el1(task->thread.sctlr_user);
-		mte_disable_tco_entry(task);
+		if (!kasan_hw_tags_enabled())
+			mte_disable_tco_entry(task);
 		preempt_enable();
 	}
=20

--=20
2.56.1.987.g2ec0ab4260-goog


