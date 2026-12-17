Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7A9606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HM1Kfl7Y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tbq3ZYxt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6QsV8igKl1B70oMKkZBu1YrXEkKgS4K0z/JvEwMSOeo=; b=HM1Kfl7YOCUbzQ
	sRweTDZW+e0BzyPElJuZqHM0FWvvQLlgVGCgGiIkslxClXRn716jLHaLiB5ugME0Hbdz2Ks0S8P3U
	ysaDobVZqe6+U0KWymBrNKVEvP9knF5a0inWYMpZgvX9T/ny2PHeF1lxMKMYACYfYaT+pVZcsjcy6
	jcsuFRKDU7eh4M5G+LyQ9gZJiZgxcLzuKB6flFWjmofWUPqnIzG73EYV+fDL/BZUCAdkM6yGZLZJV
	cQn1kDr4zII/wKYQXyD4fxsx/yy+oXrrsu/nIWBWZv9kmw01Baw6WmRToV8Lwr+GBLWD/pMg9ZjPN
	cuV4okvU3yN6qR4lqQdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgx-00000000Bwz-32Qi;
	Thu, 17 Dec 2026 18:59:03 +0000
Received: from mail-ot1-x336.google.com ([2607:f8b0:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgm-00000000Bpc-1468
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:58:53 +0000
Received: by mail-ot1-x336.google.com with SMTP id 46e09a7af769-864aea1604bso438922a34.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533931; x=1798138731; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6QsV8igKl1B70oMKkZBu1YrXEkKgS4K0z/JvEwMSOeo=;
        b=Tbq3ZYxtUz8Ho6yJzOVHT7yb7ajcr6rtfTEP2vBWnOeu4UXfsQ0upphVXxPTKeUUUU
         z5R58l/prHTBKkGLbfvQhDMbWYX91Z26AmxCvSI1fCLk5qN23GCp4oEB8QS2xeiJrfNA
         hHvrMq9cQiJ0Ot+Q28dwFMIM65UB5gSLZTx2vkesquCbA9cHiCN6dgMHt2tFaBu/C0CM
         N5Yrr8TgixSU5hvV5Y8wTVvpxR7Sk+9DYQVhsCKprCBzyWQMIuDRQqazYAsnRZmXxmoX
         Zwxlvsh/sLp2q2RwDzlsTYDnseI5uF4VQ9ALeqtoQ1WndUSh864oRGJm/WTV0REC/Ty0
         TKWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533931; x=1798138731;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6QsV8igKl1B70oMKkZBu1YrXEkKgS4K0z/JvEwMSOeo=;
        b=Vhb3csISmWov1tM7cbbX4UrQOlrb7gZXTKQi0BybD2zheYzP3lFAFonUQnBj0Nq4kr
         Ij1KTNx3tBqkOY2KisM7mYFZmVokRExv1yvB6W+GvidlEZQGCj9gCdO8n+dJdp7TRTJh
         54nuUPN1ejU8d56guLs94dHnIR4yCkqRaP5aDTUjCg0utnseUYWFQ/x2PYfMy0OfwqR3
         OGlTMRJ/PxlVNU8X7qsa/I6Bhzlagl7GuEcph4Kx8ZT4SY5whe7J/f7M2uupRD+pwW9D
         DXrucI/sbio0J1xBiI/H9f6k+RLFQ2xOEyosN+j+7Jc7bmI96iVuGCFYgrHn71cbz9BV
         Q6fQ==
X-Forwarded-Encrypted: i=1; AL+hErGdUNDKmZh9PBl8oivun3bXlaA02utjkr3RBMs+g/Zh9sQkpBabwkf6XisNmEZRr4rDVcLxxeCFLwhLL8eq8Hhh@lists.infradead.org
X-Gm-Message-State: AB4q+uE3qs1biqwIVHMkA4ECq/jJmGrdRg06qnpHVDe6ooFMPw5ZDfSV
	/fSpUYeqWpwTa3+xIBEsiu9HIEqjQwj1xeeL30cccUW1daBt+bqSaklX
X-Gm-Gg: AZFdTZcDWzvrN4eYbu3aNhyeb2TdU2Zo5neiT5THUjv2xPG7jZmCQkX0t7VzAWCLcm2
	GxyqJXTp1ikd9ic0U1ccsdZxfZq7gG+kXE7vzKskv6Q6lOMLhWbN06D+6QsLHs79t7yTdFOfCVc
	aXWmEgOYc86XQCOo/JmQcsAjGGmLawTL5LdHySris6mnde9mQw9T7K9Jqc/u1i3XX5ztuZ+EK/Z
	DFEX41jqMQvH82do8kbKCOPz2Om3iubVUm9/wu/Hjt9NnNJaAberMYOFhZyMwADJFlA4/kR1Xx0
	UwJ0VCp4sN3i7/+hBGvld1PZIejztGvnSjKoBV4IvhicdsNJ/V82DJLtQofNAXfaOQfrmxvEARg
	0xm7OQvbS4jVJfXe1pmSDZlJLGGkLbKgWGL5SEO1i7LY7TVpng9o9pibj3LbsxnFWzOpJf3KKc/
	hsF2tY1ZEJamhi45aWEMZKsywS3VJR/gVaXhihJ7g4GszMRcod0lwSYWk5YZiQiffjNRq8nf9H9
	eK8h0yJTU6RVsWUZRgIzUlhRbSbcQlAPIApd1dSrUUTopXDqekgfgSB0gO6w4x1HavI3a0FUDxF
	fCdepJCoTGX0ixIMCYKnjZ0/UBOIx45SfLyTR//r3RTtPQYQXOpF8uM5YhHubd9LNT1stWaK4HH
	Gx8zGorJ3xwdteitZNVE7M5zYhYJ4itTlqsXP4MGhzNy2JoKNEy62tGfgy/jpLVe880VD5SiLsY
	G33g09ZE6Plfd3/JM5njQTe0kZ/tx/Z4WFOllR8wD0xkBx73IkNmOUaH+YYwv+GkK+7LbUQG0zG
	Es9zuFSwgUZ05KqPBMA1tok
X-Received: by 2002:a05:6830:411c:b0:862:c3f1:6353 with SMTP id 46e09a7af769-866303f6e67mr2264941a34.11.1797533931118;
        Thu, 17 Dec 2026 10:58:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:41 -0700
Subject: [PATCH v15 10/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner D1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-10-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_105852_305149_3C688A98 
X-CRM114-Status: UNSURE (   9.13  )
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

Allwinner D1 uses the same receive trigger encoding across its six UARTs,
but their FIFO capacities differ: UART0 has 64-byte transmit and receive
FIFOs, while UART1 through UART5 have 256-byte FIFOs.

Each UART reports its FIFO depth in the FIFO Clock Control register,
as on A523. The D1 and T113-S3 register maps omit the A523 RS485
control and address match registers at 0xc0 and 0xc4, so sharing the
FIFO depth field does not imply compatibility with A523.

Add a compatible for the D1 integration, also used by D1s, T113 and
R528, with snps,dw-apb-uart as a fallback.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 7ba89b02fcf5..1e41fb8d359e 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - allwinner,sun50i-h616-uart
               - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart

-- 
2.53.0


