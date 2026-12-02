Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFA0606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SiNe3xjW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cj8u4bL+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XZeii/VW214rh0vsKwtrU2Ok4yszGoZRil5bEJfNkjY=; b=SiNe3xjWJ/7Pva
	y4brBbU9lqqDmzM9R+kefL8Jhee1vVhHvgEJuSOi4szEJdqOGXdPxoLdCczRpYCd5LGpC8/5dDQ9K
	zkVucTjCRJNYuxVy+EnYxAcFaukXstNP9115Jm2UPND3r+ATY17CNMGhIaWyvHFs+UggEGlMXxQ7x
	aSvM2npZyCNFzFEGYEy9mfUh7817i3ysb99R+5SUMw+YuLv5qIgrjrAhYMAfC8UvQFq+15TL9l9sG
	YOuydj3QlHZWITZ1eYqy19w5wpOP9G0r/X8Y5XNY6e+xth88kC9ABwsXz1KwHjw4AItBU1QuHxm2G
	bHftqGdZu5H6mDmyzxaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIm-0000000B4oR-12sM;
	Wed, 02 Dec 2026 10:11:04 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIh-0000000B4ba-0iIY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:00 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so18741225e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206257; x=1796811057; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZeii/VW214rh0vsKwtrU2Ok4yszGoZRil5bEJfNkjY=;
        b=Cj8u4bL+bK6AoWgb71EPfcDVtOj8K++p4hI7yuk+dHFs5liTyBYFuBiIEzJKABDVzL
         oYLkprsCCPcEhrTnuXdwJKUoUzj5ZLg/7qAPsc1Mjv0Xcm9aRwROm9ARIgtte5ZS2pl6
         j1ZiO/8iEGHxPzeDYaq7Dllnq44uPMPxwSZtTRBA2XL9yn82xykJ7DivtheyqByzMex+
         LqJuJ3yo1MglQScv97XxHrkBNoFFd/3pqipHTfad92CqlRiwzWORDbzDsJEFzN4DofDG
         wCNNxJAHlBwBWovJtdh7kXRvulWfjKqQuEaog2phJWbrsH4e8Ujg/IyngwboHM6BAI57
         2DXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206257; x=1796811057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZeii/VW214rh0vsKwtrU2Ok4yszGoZRil5bEJfNkjY=;
        b=HIHxGeAERJ+sxFrz2LRIVAUhvOxHH1tiXjxWXkv1hWYCSyAeZLVTtflSoPDaPzUyVm
         J0tg4t50ytm2MDvMDSa59iq6TtgWolE+TITMyMHvI5xG2mkLOsf75kGX/Wxc+ZjsrEuu
         uJXLOritcmYPb9G574CZjqqujp6CqGsGofc4F+r6b7bTAQUFRj3Kgo6W5nvni8/unxIR
         S+Ei1MOX1xhD3LyrdWLrOeNrfbXyfy1Oyh4Y/4mVWO1toeG2HDRnEAtal4unNuJ2F+uX
         Q898Nd/FPNYX+7zSOpqKuInDZ+X53YHKgdYtxCt8sGlyNdT+Hz8URjdRg+811LgNspci
         x3LA==
X-Forwarded-Encrypted: i=1; AL+hErGVNiwjGRxp++VXFGDXVw4NKytbFNgTi5DDcSweioLeHb6UPLw1xSqPoGGnHiKl4xcW76he7m8bnuEepBWeCa0F@lists.infradead.org
X-Gm-Message-State: APuU4Z+Jbw/fxgQXSkUSN3/XWhtkFr7MbEdzxgvjTobYtOHsdGoNdns7
	3jK/J4ENm0/yGjCzyxoXYML/95rBdd2SVv1OoqqANgskXWTmSlJ6Snvm
X-Gm-Gg: AZFdTZcuFJub793KlqHJNpNNtE+pkR08qHAuea+MDvSSdM1XHiEKVEMlWNErSwWKlWB
	eews1Qiqw1Z+b+kZGRrW1L2GEIAwxdlnfYiQa35ToRQ5PjECDglLmvlv6as2DS3zC8gjwH2fs7u
	EB9Q++xSg5HBuFAj5n0GxQog5X6gza/xNbdc01M2q/A/Eau5W9F59FetTjXtiblMj7LQ+wsmguk
	v1ermCVMtr4TDHOgNz60FK2RAFPrtuNOm09peVXkjxkjY5AsCZgO4ElZPvW/fc9rdixRDoLIzYI
	m4Ek9jaosVA5kIrLT0k0Ja1Fh8IfPRK3Oz+mGvi+WfsV8FzgXHcZEEY9eGUT9upXot2Fk8Clmr6
	isKDycDvdI1sUGaODg3fbQmLHASYOyF4MDftgwXgBvPpGDOxLNDq98ikqkOnPFI6NL24/Z+Lbaj
	a/APUJD3cMJ8MigeIAhULgxGLaOWowVTfFGmAs5GbjQ6kCQbj1M+nSrqIintC303gXkY4ljjCQv
	784CpgnKn7I8FoLEazKqAMxYYOoDOUWQYoBa3YvCGps22qnbApWRrU7tPQwjEhM0pnGJi6JXrbk
	400VhU8r+NE4iqERaHd6YL0sK8I5zkLfEXvs0rv9bkOoJg==
X-Received: by 2002:a05:600c:e553:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bb94573c9amr560453265e9.2.1796206257201;
        Wed, 02 Dec 2026 02:10:57 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:55 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 28/35] crypto: amlogic: drop redundant A1 platform data
Date: Wed,  2 Dec 2026 11:10:29 +0100
Message-ID: <20261202101036.116145-8-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021059_272836_DA0BA6E0 
X-CRM114-Status: GOOD (  11.43  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

meson_a1_pdata is identical to meson_g12a_pdata; drop the duplicate and
reuse
meson_g12a_pdata for the A1 and S4 match entries.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index c11d7d8250ea..d11319425d5f 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -305,14 +305,6 @@ static const struct meson_pdata meson_axg_pdata = {
 	.support_192bit_key = true,
 };
 
-static const struct meson_pdata meson_a1_pdata = {
-	.descs_reg = 0x0,
-	.status_reg = 0x8,
-	.setup_desc_cnt = 1,
-	.hasher_supported = true,
-	.support_192bit_key = false,
-};
-
 static const struct of_device_id meson_crypto_of_match_table[] = {
 	{
 		.compatible = "amlogic,gxl-crypto",
@@ -328,11 +320,11 @@ static const struct of_device_id meson_crypto_of_match_table[] = {
 	},
 	{
 		.compatible = "amlogic,a1-crypto",
-		.data = &meson_a1_pdata,
+		.data = &meson_g12a_pdata,
 	},
 	{
 		.compatible = "amlogic,s4-crypto",
-		.data = &meson_a1_pdata,
+		.data = &meson_g12a_pdata,
 	},
 	{},
 };
-- 
2.47.3


