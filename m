Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEAD606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=llsVP7vP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwg9+eRt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=; b=llsVP7vP5riGeV
	hX0rZ86gAf5XR98bYFuYJEqv7BEWb5pNuVSp/qOqSBzMvSAE9aML4sAmd7HNM8muc92GjcfSiN/9h
	nbOMzFETiLHQnaLLBtU8pHYW3qRNqGR6DnNX2U1wPg/3Z7w6gT8/KLyHZCoNrYazj5l+TiPlZfgLu
	lbcLIK10560/5bxTjD3ak5WFSYHFsCRlYhGJ2pCKDRXLhp1X93EkiVWtL0thZ65fzjc7Rf3oDBIJK
	oStTSR1pfazhIrgGmaPGBIMoTy5hh5wjzTbZIkeok/wHgjDPnjooXyGiFLDMQV7cQIX/gj/PCACpK
	0akUs8QRpFFgVSmg6v1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNr-0000000EK9T-0ZSH;
	Thu, 10 Dec 2026 09:24:15 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNb-0000000EJrg-0Sff
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:24:00 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-85a5455bd3cso218016a34.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 01:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894638; x=1797499438; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=lwg9+eRtS582B4q5JU7Wqt5wqAZXcMyn8zMJ8P9kiZS56zGWY0+JzfHF9taJuFLB8U
         PYRU1/rvuKArjfZE+fDYYeXDodlSmZ6BYswvk/zqbVEo8MRmH6yLAX3dGNhk8zGzRzzw
         W/I0/RZmNDxG9/4ZqtfCi8YHGs5izOjguAbZpnuVZG7c9v7WxtZB7eQq4qAnzSUMVYMH
         HpWeVELdmRkF0W4/s0bEp9X2+wl2Ml4HBYPi0IbrC6v+RzO0rdx6ezAmLF8VuyInTisc
         DnX5Sw5T5xVXiMNCT0CWObz+BXqzVsbPFFYmiy13VhDhproaCF0nlU4eg1WFl2/ucfff
         EW3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894638; x=1797499438;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=K3WQ9xfLf8XYKEpvbSEQOK2Mbeeay4+wp4rgZKiTNVWwA+iOl1EZDVDgUISIrrEwOP
         OTC3VOAGsImjAOwdnT3z1NGJFGVeCFCj/ZsZVV6LX6PvmmJqJALumDGbhgUgD8Rk7gSc
         CIpjeZH0Ty5iScfa/hwRXh2YPKZV4XHED1ujey2C7P8WCWFGPR9aS1/2iwckvVTu6lWQ
         i2fj0QNFs1mehGoqDaR/6CJsJJRlWY8LKvNrG25dP9609IQSLZQoWOGv8oHtZmdidXsn
         MyEQ6Lwyj5UnAjLJrs7oNT0HQbt9VjVI3jS3navjkicQLOhSSX8iKw3tF+QVhmKU++Gl
         qhHQ==
X-Forwarded-Encrypted: i=1; AL+hErGdmpGV3YPqG8KSDzL3J+fccIgl2eVL4vOZHA3xEIm7WV8EzZIsTkCoUcw2CQQA/ccWDqH9RinqfYcrcuz+dTL2@lists.infradead.org
X-Gm-Message-State: APuU4Z8JOQaPVCsk0sP9hMIi4oGHFuhxQ/mcYA/5U5iI9t4o1jJ677Ok
	mjWtPj1bn9zrx9SLglHKTBqT404XXf8xG176msBxjEEiq/NiKL/7JgGV
X-Gm-Gg: AZFdTZcPiYcu1YLgtbPsX21RxgBMkrcGLCAP04Ch7pDKfOsPdbTALEb9V5n0Bh57Y6N
	selCk54nlSM2GFrRKzDhRoFfbQJUAVzSBqj/+PsH4bEODSyNUUN9AY3yDr2HFtKt0QOXJ4ybcbX
	GOI2ugB5Lx/oZnseFSdTjBrHPWEUm3uyBrsqy3sXKdrJ0bAwBRQKC1+VcBSG98DIy9vFOrmpsWT
	4iRXGrIF4ixYQFGR+C6RjfKdhFYKS5qbsb5tMScbyhUaROb1XhxmULOfCrWGb189d5skd/dN9L3
	E9JYk3yTiZpPR1aCFzlsGVphLdahhI0EI+yyqHHmQlA36jt+tTK/r95tCEiaE85dkuqB1dCOf/t
	b8s9zm/8R9PlGpohRXjC2c1EXLURFG2RumGQu2ynpOX2g0N0TxBSOxCgc8G4e+p8jeKw5wlbk09
	bfk4ZUHgMlJWIr3l3Xddjw91eUomcFzVOdT8Ox7RNc4S7wzhVcPC3w89bnMtJlXQ3unRNaOAgNh
	zU/0YkodBuO2jznm+EY9rYGr5rxsL+6F3dXdM4SLQmfsPvfbvZJam/1obK6DppO5c51i97BzGUx
	Xxo179UJlT2cG6h2Yg6khcNm/Wb8UlWkKUXgKhR8NFVgKETne9DLBMZmDnm0u0VB5OLQ44CybE8
	Vc9J4xNPpOo8yJjG6NVXdHovDHDz9etfyGo8ZT1BWTl3q/68B79Icay1p4rAUZ3mck7HZtAP6mH
	4jgdQSUtGwQJAKVmOANWx9HwCmuGUqVEHsesTmgwF2AlJG5/oGehDT9GMuz1KASGsctOArRMvl6
	6U=
X-Received: by 2002:a05:6830:a1d1:10b0:864:4153:c67a with SMTP id 46e09a7af769-8644153c8c3mr2526638a34.26.1796894638366;
        Thu, 10 Dec 2026 01:23:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:06 -0700
Subject: [PATCH v11 07/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-7-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_012359_272695_69CA5A76 
X-CRM114-Status: UNSURE (   9.27  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..fc1289073241 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0


