Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165F6606A6A1
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Oepc7g6n;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jr/nNlhS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=; b=Oepc7g6nf0SFOT
	xFQE+l55sak4IKcxZ/X+hCrymi8KMM1NcvIpTg4alYgCbAgIygq5EfOTh9G1KJaklMsKlQn7CO8AE
	RS/TSxdtAPq2ZXqTYn/zzBeToIlPcx/4YtV49m38wWjI9Vy3A0VN4nGOQV0UdhPBuLdLJ1qvs2GcV
	mFXdXvEioQsKD4nvPIwS68qy/cfvoV99i9IPN1k7Tyf44Bo08L92q+sJe+f6One1UQfC9koBRkkKJ
	k1sz522Mm4RjcbScyQ8ZYbyHXCzMNXpn9p4JZ+T6KR5xOZ+kvbqAZ9S1c/BmMMX5CknhneENGANWO
	3K+BUcuEVT6bLYVM6ZVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXx-0000000HYDg-1sK5;
	Fri, 04 Dec 2026 10:29:45 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXX-0000000HXq7-1NFm
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:29:26 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-86298f9267fso468437a34.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380158; x=1796984958; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=jr/nNlhS3u6k0l3vO777aOM5FU5fudOhstjyIFmWD75C41EEOFaSV7oa1kdbEDegr9
         b11ztua0nj2GCQL+CbeLGLDJ2Ksoz8UTOyETRbPgzbj2dPQ4V5qpMh0gc/Ns/8aNjv7W
         2XPuwFy2GXGBkPT7zP9Yxgcd3TfQG4Ec7TCDqLRzuSYfAYvDnfX07g+IcoFN1OcK+31h
         EwZSknA5LWkfWUgT4NLXKzTefV7DoMYFTC6OVfqaVOQhcmEbZokw+0KWkVyt5vHj/gpu
         t0WmTA6rCJdPNjIOMcAhtRTI4fLeFLGsgeiPkUVgXRPHU09eNOQxP4F9VQ2Opnlsw8e1
         s/iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380158; x=1796984958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=BRlqkmdg9siYdRAn7fjwOQi/dTxa92IVieI0BjRZQoIy47Vb2wcsdWfe6biASfvUSx
         b8i4QkHx8PUDn0xzzA30EJGfTUUbfJ3tKm4FmyJpQtS63VF8TUc5fvYUZFCbo9M1ozjq
         DzKgZdnyGvgS5QYUPU+hvrxZWbSXsYKmV8L+Sgoi3/xBoEngdLO+aeQoVt/wMbSB5wrj
         mpGJXvfGECkPN7XGK6q1nofvtGBuF1/oeuCmDiIT1xIVnebcAU2LAZ/APSRQeyATlHqb
         X3g5rKK1TI6ZKaphI/NAQ5665nbUaAlnHk+U9N9ofED9KDcxw/rDOn33t2l53cXVL89R
         bWCw==
X-Forwarded-Encrypted: i=1; AL+hErG4ypTqApZhtwDXPfinwOP2rpxrzielA/ovTlYupkhI6SkE15urmYnVVP8av27wT19c1gZ9/ONOSVsqK+lxETTM@lists.infradead.org
X-Gm-Message-State: APuU4Z9rRWPgCjctjRKfbsA6Y3Pk+qarbVDnqJVGh+ZM9Rn/VJCH5KAT
	sRIwUNXvjE49XnUKCX4z15PudQbDgpEY9TnouEq50QGmTQp+/tx8OSvEH+hl2kxqrA8=
X-Gm-Gg: AZFdTZfcIKnm7RvVBuzir2rgpnrZfpKScJItOn1jiOvpW7hQVeJETiJ6E2eGPdriLtZ
	P+GSHx++3f/rNDONk6LfqdojRfPhMJ77UdZTiHCi5dcNJ6ozzpFWOzy8F2gTOa0mV0DdVWCHtJ/
	cAjGyOKW+FVwHMHk3YmVYbipH/swuFj4P1DhM61kG9Ga0XQ85AWgYgfk5c0DN3eiYW1oQ2pZINZ
	6rT2JF2Katemjhgl+y8URYixnlYsRd1+y/ANGUEbV7/8sYQ6IYWaKABKV1HlLCLHzcjWdoihOTQ
	Ijqk+fQg31N8DF6ScJOgiYBmoUEuAYFKkxB2u1sb3egt8YcFqPLtkI881keKMFFAhOzDZoZJC7S
	fIjVjJe0QbZmINAnsiVxtU5m/lK29xzQzSHniKS/UBfht/hqPsXr7RPDMbUZtNLxtgleGbFhlgl
	WeedS70faRjTd6qDZb9MikDb0O/MpjrcS11B4lKdJumg64bUof9bHPxFK0ia9ksOo9XDZXNOyPV
	QEOoovzik8iPim8pJX2Y6ksh4qzxarcO+NPJHDK3zcgX3d7sjZ5SfjgUQrfncyVK11gC51N/zKe
	V/ckm8T0fqdxCniiHPrIgN7expuTQQD9IdgYM+Fe7FddkcC2IHz4AOBnbt2hGskYz/9nbLzcwtF
	XIVgeRSFoxPBpowoC1JLyfgWc+lcLCSEwda+bRFnfT2UgfdbqqZrfZW7IJSAragMOu4vYuYme00
	rRzCAbIelbHJf7pgk77dV6Zok6LXbgKxUihChYFY1hKF1n6Q3Q0UsCAQ==
X-Received: by 2002:a05:6820:418d:b0:71a:f390:ae61 with SMTP id 006d021491bc7-71bf22d7e3cmr876868eaf.86.1796380158581;
        Fri, 04 Dec 2026 02:29:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:54 -0700
Subject: [PATCH v10 09/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-9-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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
X-CRM114-CacheID: sfid-20261204_022919_427109_0EA25100 
X-CRM114-Status: UNSURE (   9.57  )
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

The A523 UART integration has different FIFO depths across its controllers
and reports each controller's depth in the FIFO Clock Control register.
The receive thresholds follow the standard DesignWare FIFO-relative
mapping, while the optional-register layout differs from the generic
DesignWare integration.

Add a compatible for this integration, also used by A527 and T527, with
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index fc1289073241..ea6ce99178e3 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -61,6 +61,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0


