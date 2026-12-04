Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF87606A690
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 20:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nD961tJp;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ScidEEii
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f4qLu+XvRuDLYGaS2Uni9IA5eu2su2DidF9vxHeGrag=; b=nD961tJpxr0knUjpZa8NDZJ7oo
	hfeIXtyOg/B0xr2rjeiembyaR9q2KLqKKoxh6UhdIkLUf0t+5KfzfOyHg0ljODhrcapSr3CM1hewv
	aKB8tIUFeYubFjfui7swQJ0onOaZXcRoR3GYqHHh7++65rWxhuJfzmX/zol19CkxLgdVbtDKBzmur
	C1lrLb7QPiZbRGhmNNZEAMhtvvRFNag2PPwganBktatn84L9tZRLS3QEp0GrWWESioghK7kQEXz0v
	QUh4sXdB5ikMjLD92m2bluaiayIcQrUhKcnsf3QhJo4L8DacTD+Bmnskm0U2XCQW3gSkvZPqZAzRf
	tbWjWBjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaFx-00000001UNY-47T8;
	Fri, 04 Dec 2026 20:51:50 +0000
Received: from mail-ej1-x647.google.com ([2a00:1450:4864:20::647])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaFu-00000001UMU-26Xx
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 20:51:47 +0000
Received: by mail-ej1-x647.google.com with SMTP id a640c23a62f3a-c5274178075so56852666b.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 12:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796417504; x=1797022304; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f4qLu+XvRuDLYGaS2Uni9IA5eu2su2DidF9vxHeGrag=;
        b=ScidEEiivofOvmnskfXaUpTBREbfFeJIUOL0dLvrlQpZrHfRdgSP7OZiT3cPlRx/FE
         rK+DLoFIfT+2NVFyUI4LvzRnu8tEO2mwx/f+5YWgRPvemBNsJFwVbzyiQ1OnksFKMSp7
         sw/ELWHpYZywx7I/Ve2oX+FKawbqv9uajJYyOfRycR2M9A/v28VrKHHE+/ieR1oRy4+5
         YaXmQ2lj8uMDRynRSn7+zm6Jv8KBk2dQdbXK62dQTCFPUQlLDYugG5gY/toRbONSjcso
         b4+ZMGzPZoknfiHUEmGvwkF7LIDPDzNjaHzK45wJrxgLDoyCr0UsajhqWGCsupgZyEoa
         MC/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417504; x=1797022304;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f4qLu+XvRuDLYGaS2Uni9IA5eu2su2DidF9vxHeGrag=;
        b=CsJ7NgfZbcZac+AcPUHPZ9jpbDY4tty8pcR2b3PyrwI13fbHNr1VGrcE6y3ujlUaFI
         ON8e3mOFn1F7c0UBJtI6/oeqw0G0rFTNcQZk8jF0JV7OtV3FFtuXkqsHJr/b+18wZihW
         XHeliI+hfTAAh2WnxqTxr8TOREC1Dilku5HFBtwDTrVtoayDc8ZMnYdKITBwVYrVYXjr
         Ka+aup2aIWVnmRv96Ag3vyrOzMVpEsU3QfRgk9aqZXFsogUyjkPJWVSb7qfNZK1c4MrN
         P+jTmVFOY/6Z3rQcWx6tWbfWBnECCsW9jnKxzLsfaqDdls9jNKlX9T7k7gNX2iJr4PuP
         9a3g==
X-Gm-Message-State: APuU4Z+/iswMSGOAy/+q2W3cHzAJTDzMpnNDQOrpTqTw72miCtlPyyGM
	Py1iMmLIZbbqCZufZcArrTfd5LnQzDbIjiqYUaKBz0PhieHLsLZgrS2jtRgNMQsgD3zUQWoeeV3
	4ug==
X-Received: from ejbjx21.prod.google.com ([2002:a17:906:ca55:b0:c50:5760:7c80])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:4789:b0:c2d:bae5:27d9
 with SMTP id a640c23a62f3a-c5262520b82mr239053166b.46.1796417503975; Fri, 04
 Dec 2026 12:51:43 -0800 (PST)
Date: Fri, 04 Dec 2026 21:51:32 +0100
In-Reply-To: <20261204-is-ttbr1-untagged-v1-0-99ea9803d9a3@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261204-is-ttbr1-untagged-v1-0-99ea9803d9a3@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261204-is-ttbr1-untagged-v1-1-99ea9803d9a3@google.com>
Subject: [PATCH 1/2] arm64: Include mte-kasan.h from mte.h
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_125146_543890_DC42CD66 
X-CRM114-Status: UNSURE (   9.92  )
X-CRM114-Notice: Please train this message.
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

As mte.h calls system_uses_mte_async_or_asymm_mode(), it should include
mte-kasan.h which defines it. It didn't and worked until now because it
got it through linux/sched.h --> ... --> processor.h --> asm/kasan.h.

Note that asm/uaccess.h, asm/word-at-a-time.h, and mte.c also depend on
mte-kasan.h without directly including it. As they include mte.h, this
one-line change shorten their indirect include path.

Prefer this localized solution for now to avoid unnecessary churn, since
upcoming changes will rework the include paths around mte.h.

This enables processor.h to drop asm/kasan.h without further issues.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
index 83f3b05fc784..50106b89af35 100644
--- a/arch/arm64/include/asm/mte.h
+++ b/arch/arm64/include/asm/mte.h
@@ -16,6 +16,7 @@
 #include <linux/sched.h>
 #include <linux/types.h>
=20
+#include <asm/mte-kasan.h>
 #include <asm/pgtable-types.h>
=20
 void mte_clear_page_tags(void *addr);

--=20
2.56.1.915.g69d5ec7298-goog


