Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80970606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Oo9FDUxC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xr1rgXnu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AoagqWg2V4YQMTmf8tCQf42qkvceNPEA7D1LtyzRd58=; b=Oo9FDUxCnu4o8W
	IItSWetWcDL+54bM4nKpqesbqqa0c/o13+ztLD0xtS8E150OdVCX6MK2fRfg+p+gHOdqYeRgFYGcK
	UxiZOALNf5cYDKhvhZSxD+Hj5aa1/TcW11IM0oM6roxzoT5svX6qnTDkpm6GBF7S+L4y6iicJ5b0l
	mflDVMhmzWNsNk+c78121iph1592bsHtZ+NCf2uCMd0KUCNSB1cvngP1ayXoiZR640ewj9hIt6viM
	ayOq4Cv1oM9O9KZ879lcKc8tQFhq/VTxdoXWn6V2pfbkBZZTICJpG5/RuzSlAEWf1yv2FY6kCXDJ9
	EhjgO1GVvXXzxYsdD2WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbir1-0000000GIR0-1rZA;
	Thu, 10 Dec 2026 18:26:55 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiqz-0000000GIPm-2aA5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:26:54 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso915371f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927212; x=1797532012; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AoagqWg2V4YQMTmf8tCQf42qkvceNPEA7D1LtyzRd58=;
        b=xr1rgXnuI0CvDtoDG4WWhy+5jzuK4wKsxNA+T8pNjuiGMt/boi7/3eN/GI2ogOXQkF
         e20lg4DhOjonKRZQNsmJRUxU2C613bx1VSNoo1uEtGBKF/Z14gpClF0gzlKbAJeYfo5u
         2kn7gEP2RhvQ9DfWuDS+dZGfUSzyOixJ6rwUVzj6RKL/SBrFbXANsTKVjyrogub4Img/
         AnJLTLmR0kOr6TKvpDe6mkBUeS1En2qBfO5aZ7H50Ey78w2qELlmUI4nO5tSqZwghOl5
         DpPzm16tZeWkKPuMWXcHd3YmhPELTssP0BbIYCmvnTgAJK9hCj9raw+md25NvqedsB6I
         MyLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927212; x=1797532012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AoagqWg2V4YQMTmf8tCQf42qkvceNPEA7D1LtyzRd58=;
        b=sICKFNsFxjsFFVwGX6J/0xuw4yR6+RhDVLZLjehVriVRzcAU/Wzh/sVykhc6pBXI9/
         JmNt89b+I5ZAYtH+Qjvkr5XMCeR6tjjJPrU6v0mAfdIU2ftI0cNhOardx10OdO8QAoq3
         S13r3+sQsijq6vkMkBdF29qHKkNwdKLkd8SznHUkRzxbMoyOAf6YogctmTtsNLWezgvd
         gT5B5DlH8P7rsDlBTGeE/BYLpKS+wEdt3iUHLioGtmgkefa4KqMgjEcwlerelhwGxp2G
         R9XSxcBeGOwyPS8X6C7N3EfwDs7J8R+qzZFIeqw1yM0lpCB+JO0JlQIocq+4oElwwVWE
         EJEg==
X-Forwarded-Encrypted: i=1; AL+hErFaWD+IGDurSSZAyHI6RXb50qYuS+++kdtjSQNDMhxQbVdZPgDILDXbUl19L6RpvcjqIHKp+mVBonuGpVcWBp8f@lists.infradead.org
X-Gm-Message-State: AB4q+uEWX1zqX1zQUFXTDMCYpr4WYIobLQ9G/X9gS7goqdWEReagNHoc
	APNPdSzBMF+mHndyJBWk5MXS/tUCM+AitGEn3bCeho0ON9tKhkcZkI7T
X-Gm-Gg: AZFdTZc7W7EWz4FVxP7AmYM/13669EVgVhfSNsJlH92zNpaRZoZVCq0JzvK+jpCx+xy
	3x58J1rifYx+4ai0Nq2anyiEhKRKEoSx2IEMPV+J2UXg1t/BZmlaPWvvfLbIASUmuph8M7geMNv
	tgB5kej3eYdbQiTL1aIow1+W4tRrCxi/261OoKzsGKjHneCreEsZ2BBVBNneCWjz/mNaVQkwGdm
	gPpZEVhda90dG3zOBf+a9BNaOWVRdqDug+P2gEgbCz6D/iEXZVwKstXqtDrpcYAKmdoizkrLbTm
	baWsMhJYt30zBLPLJOlyOv/Rjp60ecC+zLns9x8RNwn7O6diYsGLgUtNW50KW9pPY8o79hvhD41
	50FefP+nY1sQ6EdD4Pw3w3LadjIV5f7zEhXiY97py3a6uCl8XAGBB1CrBciQ/u4RpoxPGaNLhbA
	C+aVpp7I1vUSU5o/fWq/uDvhRcHDcx11ikRXBmdYeuaw5TcKgbKHwk+kBRBOi8ZPevvzA3kzMe3
	XvjtPr8Lzh82xwS3Ghk0KlgZSiX3HL3Q3RkQ6qzj5LJGk1EpJzGvHKKe50FwlEBg3HYzaLLABkE
	Kx/DXztkKQ+Z6k6UcA32NSBI5LtOmqNI9y6qbxmUvD6c5rZn5fwA2/s=
X-Received: by 2002:a05:6000:440c:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4e1b7328de2mr5262090f8f.1.1796927210310;
        Thu, 10 Dec 2026 10:26:50 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:48 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH RESEND v5 2/3] dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
Date: Thu, 10 Dec 2026 18:26:18 +0000
Message-ID: <20261210182619.377618-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_102653_673758_AEA354D9 
X-CRM114-Status: GOOD (  10.71  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The A523 and A733 have no PA pins, the A523's PA IRQ bank is not
implemented, and the driver no longer counts it. Go back to one
interrupt, and one debounce period, per implemented bank: 10 for both.

Fixes: 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523: increase IRQ banks number")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
index d7d0ba32ced4..c04b04acf6e4 100644
--- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
@@ -36,7 +36,7 @@ properties:
 
   interrupts:
     minItems: 2
-    maxItems: 11
+    maxItems: 10
     description:
       One interrupt per external interrupt bank supported on the
       controller, sorted by bank number ascending order.
@@ -63,7 +63,7 @@ properties:
       bank found in the controller
     $ref: /schemas/types.yaml#/definitions/uint32-array
     minItems: 2
-    maxItems: 11
+    maxItems: 10
 
 patternProperties:
   # It's pretty scary, but the basic idea is that:
@@ -133,8 +133,8 @@ allOf:
     then:
       properties:
         interrupts:
-          minItems: 11
-          maxItems: 11
+          minItems: 10
+          maxItems: 10
 
   - if:
       properties:
-- 
2.53.1


