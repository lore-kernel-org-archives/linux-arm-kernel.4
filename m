Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08BA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aBbLlzuY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mri0KJYW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:
	Subject:Date:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l6uz/IjuB84a5p2cPsc8t01uXIgAEJaswkAj6OXtQHI=; b=aBbLlzuYVGPCGFdIah/7GSfOl8
	ZuolqizHJXC0JMNO/z4C3mYse2NOQynmyOikup20sY9w2t3+cTgJqwIDBA+cB/fmgyrBfP94SQFR8
	Se+8i2z3QkJ+tN/7Kh60w2enpHheNFPgKld0FDErwX+oeH4dxwxUglRpTplp0cBUS6XVonG98Up4M
	S/8TH6hysrklZRIt82bU/ASJaOrb4DczMt5krtMNTO7dhYm55PFEPXuobKqSneRGcBGYjBCpyB2sM
	W5JWw8HHHHBUlNgzS445jLNxJQyR2JkzCKrxSEmYwakaNTeG1fTt5jfob2LHM+WG1j+jGEoJNamya
	f3nqz/Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNCE-0000000D4L0-2mYo;
	Wed, 09 Dec 2026 19:19:22 +0000
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBx-0000000D3vs-13Pq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:19:07 +0000
Received: by mail-lj1-x235.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so13319281fa.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843943; x=1797448743; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l6uz/IjuB84a5p2cPsc8t01uXIgAEJaswkAj6OXtQHI=;
        b=mri0KJYWrfcHkjM2Q1srytCmqncpIQOZ/qmFE6FM8LNWstSRU7VPeA0CA56df18rzy
         Y+DXqD9/xiRHsVqJ031/e4XDTpxkgY/T13dDyZD/tKy5mc7oqlRcA2rKxGW/QhsTCBso
         9wg9P7Xc7VWa3oSHor368qPjPUbVqYXvg0v+2sFo66YklsX8FSDpFjycNBt5aAmj47tw
         eXE1w0WGDU7SzeXgjSO7UzRoAW1SBgFv9t4LLUDo2lMGzelE1qJGatFHSHG1xAIGXhsy
         zmMw6vKI30h7w9pWywGUw7o1bemsNREKmCOUnzysCAC9bLBzr1Ekej/5/Z0rCiXIiawC
         hSZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843943; x=1797448743;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l6uz/IjuB84a5p2cPsc8t01uXIgAEJaswkAj6OXtQHI=;
        b=f88WGjeFT8G/RJ9hDfjN2KghGHIXNsnJlEx4HGG8NP8TUq1SgJvCorUFtDlSh1mV11
         NUYM/kXXhcoJi4Q+girirc7M1LcGItBC13/ZHrJ3FSCNTKT5CRxqWiZMqZ9tFGry5ZIN
         7aOYdf6X8ARgYH/0noovofwVXnTh+qYaA0xSr3fbdXi4qHlkvl4NR2CWFPBsiF9mHlFA
         38UK08H8QlB0bFBVXZkCe9cggE1WyBzSaKW0ilk/3TvvNah18Y6Dnvjz8mrKUYqETkB+
         tTCQ5QFeIHPq5L0I1VArt3EqEHdT6SMY/6ofr1JZPC+8qvz2mXmWdDmNhwi3IUHqm7ki
         2pCQ==
X-Forwarded-Encrypted: i=1; AL+hErEzUAWrwdKZ7g99H7h8PoJhfIzMyP4bPvTu5pyvuQ5XxPQMiigb3/T/JTMtABd5ErdK4xFDF9Zr+ewqNAcJ7L5c@lists.infradead.org
X-Gm-Message-State: AB4q+uH7CiXtvWPxsVQ3vWUKAfYOIYE7Hf/G+T0JPVNZuHU+Gv3b1uwG
	a/89VA/zbA+tMqbzAfTtIh6J59wXiJHGNf+vc8rvvRDlOkYPEVqhI54k
X-Gm-Gg: AZFdTZeo/OS2Rtz7yH95ssacYQu6Zs6q5UEObzxhUfXm3z1fxADwfEG8E0if6GoNMAl
	qPSevR3oxzVi6N0mOQzSg6YMoZVb/ij2MkAJO5hLb8TxgU5oWOtFEzwDXIwdM6ecx0a7rFNfwNG
	yH6bz3yBE0me0eCridATCDq+bDMSUNvwoEmDKM0/99Pj+ofR+19zNj4SWr97Cm4YpF4HkdqQFco
	2IaXTDdMG0nthiTOuSpbzVtQKC6GcarA+5astR2BJT4W45x9OzCXaE9X4dzEa10vtxGLPDJ6c20
	LVDhRpnSPzm/CG8e5mpR2qI7PIhAwSfZKbsUmkAyxuM99ZMSQ0tM1eLrcAiIUhdI9CEiL/SpKke
	zD+qvy3ROHMuPk6TBKA6pSRGJh4C0J/EWX7KW+B2itnywoyuST2onBGCLM86BwypFP+dCKEABOy
	ghFUdryVHfPpA08XCuLnpCTSAUdDNvfdJXCwx78WhZ+voBGT7jaatEAQlToh+9IH3iuO2VkI2TO
	DyVzK3M+fjQ1SoWZ0Xrvz2UTDZ87IboUF14Az1zg2dc8UGSe8yBewGsM8pbwGKkHcQO7ZvMlEK4
	6g+sRVUY5+oy0Rf6skO/0fNba0CYRauC1LKebuBPrthWBBrL7WOrKJg=
X-Received: by 2002:a05:6512:3407:b0:5c3:9e64:6e51 with SMTP id 2adb3069b0e04-5c3b49f4f35mr930658e87.2.1796843943102;
        Wed, 09 Dec 2026 11:19:03 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4468e43sm739267e87.9.2026.12.09.11.19.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:19:02 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v3 3/3] MAINTAINERS: Add Cortina Systems CS7542 TRNG support
Message-ID: <20261209-cs75xx-trng-v3-3-e53888ee6ed0@gmail.com>
In-Reply-To: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
References: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_111905_394844_476FC844 
X-CRM114-Status: UNSURE (   9.99  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Route changes to the CS7542 random number generator driver and binding
to their subsystem mailing list and the platform maintainer.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2b8..46d0a5778a38 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,13 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS7542 RANDOM NUMBER GENERATOR
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-crypto@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml
+F:	drivers/char/hw_random/cs75xx-trng.c
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>

