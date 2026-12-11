Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89417606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3RNX02DY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WL3YRsCQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=; b=3RNX02DYM5HM45
	psgku0jHOGgbEYLaZlmH14ru9kMVatNdIrdkN+c1MeOjyUnCPMAu9QamKUNFyFBQvLf2L1+H5Rh8f
	XXeOzAjm1jnEXZhzqn/K3dZOOdRLFY5nP36VjAHPt6jjeiVkt9sljE9MUw+FRCJtxHBjzRKOOHTcQ
	dJdykbQYY73OgVqFUQlMbSj8D95SZl/XioyPB4Vg9NSyscR0yylU3KLjGWIqijqOqXNobMc0E8JP7
	fE55fuyZ9dIjZUEs8sh7EiuG9m3knaP0wkOt22h+BP1U/XocqEQkTy3pkzpuFEZCE6yHphwEfwOIw
	ub2OeWO1QQK7dqdPUNlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58T-00000001bBR-1HKa;
	Fri, 11 Dec 2026 18:14:25 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58D-00000001ayL-36EA
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:14:11 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-71ad5f20016so755787eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012848; x=1797617648; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=WL3YRsCQxXYq4jjFZLcZhhD2gD7vQxawQ/ouWovdjNlPTU+Cie+E0i7bovESJRXG+h
         F0AywGKGeTO1jRhWpAaIrW/1q1ugWZbnQYjs0QOO6eMY7OsSYYP3kajLhFIkpl7VElsx
         Xl599TSgUL7K4FrmtfetLT88CDlJceNvlYd/4u+YxHTYL4L+fdZSw2nzFi85wOfOa33T
         kPK7HVpf3FhriqyebR/NwTRjLjNooARwA6K0psa+vSyEJJeyTRS24EF0kbbURt/yd2HP
         ox4HwKbM55iv1qVlzO4o07zHi0lXcnrmCAPmxNYicASZpImGg6LvIEihVsrNhll05SN9
         LotA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012848; x=1797617648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=K42/yjqx8sK2BUVS79BbFKhFoM4+NQecOhn6W0MpRrijJQFRgtPE9GLm5ELL0Pi6Kn
         5pQbVxzIWxW9TXvCwjQNjWVH7nfrUGQeIRURanhiIlYmRGO+EaEFf26LnV9xXs6ME9cH
         66kaQIhlx06+dM5IbpfWsiJO1t/upECr2wmfLZpEEH5RqlwDi1JzxBpBCe49RRU0slNK
         5UXJIS19D4U9PHekmOt5k04Zy7nv3XejEHHQRBhW2t7oN4H8XvIx+aryLZxSnFzjFWKb
         aunh/rFTWLzHenF9xxjQsFBGS5R9zKWZ13C6Jn1sUAAcsD3Y7MeOjhpPq977+8SNQGBx
         u3mA==
X-Forwarded-Encrypted: i=1; AL+hErHgTqcJA9zM6i3eu+QKDprih8NNGCWsBXXIK/n/VprtNDDwCKX+yiSMih8gwr41f1nNPfswMKDERk8ic16sSc9J@lists.infradead.org
X-Gm-Message-State: APuU4Z/IPhRz7X3QQKiLOOuMDWE3XhmhIls1VZp16meeo/S/pCfAwdPg
	j8a2PyVQxdhZLJNWycdEmnQo1TsQTnGDMIdLG04WfeyGqz54G3S4D1bN
X-Gm-Gg: AZFdTZc00UrKi2ymGA3hv2heUgJGayVr9H1JXstGQmhmoUtzwNE0idlITCnl2saO3jQ
	LfOm/PEICSrSOpMndUjz0+o2SRtuSdZjtbjtniUqeXT5XxuuDc3hZcT7S7oNu1sdRTVDFYE7MER
	h6zfXQ6xD/z5wz3gNcRqZryiDuYlmznO7yMU62FXddR6YRZU4oCSs4wZ2yCNy6CCXI2HRsYqzeg
	jjFeR4lbX9tnLu0bx2CAw6Ubx+aq38LjFkz0Xx7L2juKlWC+lkRCwnZvgA702Si4NCSd/DqkwmE
	3pNvF/7wjK714o5xhwi4lYWi6xcJ3BYYKHGFMzSErw5D5d4IVsi8qRSVoUearCMiabk4kX5Gc9P
	a7rUKi7MZHq/qlQeYz8pK9jZHMMvbND5DuZG/8AR3u0ln7xwW1u3BRNDX8twdtlfiMHtNEfE1Tn
	4luqE5xbnbCihBpZ4NA6RUU9LDpC5vP8BPcenbqYGCbHnui5/i7KYEi6ImMYYHKvaVjUiEeFO3e
	B7zGBfEtgsVDdej4xhyNo+49BEIKq8BWSePB9ET6UcIQ9RUZkI9a7PlSLHiUtv1NsBj9gR8X3gE
	ZA75XGy8598oXru8iS1tjLHJUxbsgwYP4B6oJMUzsxIGw9B3loW9wtEnmdnORfa6WUV+N+VEtFI
	pkQppI5Zxt5PYqQ+Uw3aBU2G91Qedqg2rbGJJvWDmVYcTHvkGwfOPsYmYdDfXOvtF1KJecyAVPE
	SB0zCZaKewuxWkni4bwbOqqFYK+m4eDPeo+2od7rPwbrcS9ZRV+vM1vWVX6monpWC84mr6eUk1+
	es=
X-Received: by 2002:a05:6820:c7d1:b0:71a:ef28:c18a with SMTP id 006d021491bc7-71c58b81b44mr590726eaf.52.1797012848594;
        Fri, 11 Dec 2026 10:14:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:14:00 -0700
Subject: [PATCH v12 09/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-9-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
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
X-CRM114-CacheID: sfid-20261211_101409_794886_8AE3CBE8 
X-CRM114-Status: UNSURE (   9.17  )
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


