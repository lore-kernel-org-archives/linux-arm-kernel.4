Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5646606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 07:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t1GoIL3O;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UdivjaXp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=; b=t1GoIL3OtI/rCOu1ZzOj8+EJxL
	cdyAq4gfXDS38P4HDqzmiKgrmdEibgUsEYm3F034z6fa0rHDXG/VwOm57MbM6ajS+0YAvvYAKxvj9
	a/Wnoxg9ITIyDzl4QBnUY75l/zc7mnzFElnOvGcU+KuCtcNtFullc6NpPsMpaidJnXdA1SD4nkSv/
	NnClBiWF1A8Rrx0cIp0Z0zcXm/aPVu9glJJWLm6oye2VPJs0aqOrx0LNF8fm5m0JzMP7rtP5gF94b
	k7p1DOkB83BBBfdwOTTC0W0OLSZ+9ioPXJjgUXvdtoIaYcDek4KOmnehYm0b3kykOiyrOk7thqBFa
	nA3F+9+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6af-00000003N4p-3p0G;
	Sun, 06 Dec 2026 07:23:21 +0000
Received: from mail-oa1-x33.google.com ([2001:4860:4864:20::33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6ac-00000003N4U-11Fa
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 07:23:20 +0000
Received: by mail-oa1-x33.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso820414fac.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 23:23:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796541797; cv=none;
        d=google.com; s=arc-20260327;
        b=KFicPE1nvmO9bAY/UKNFOR5TKLC2yuMFXG+fqskL+XeBI5FLA2nQ5wh0Mam40Vr2Ra
         sLvXCvEoyEkiFVcxSIfJlKn4U6wm0JnAF4P5aVWNWQMCGBpzz6uj02eQikTrj6E+Zv96
         8aN7RnG1YLspeKD6C+p/VpGoj41WI9hQmY22nnQpgQeX9pqGvulXV7tf2uO/NVvuTInI
         OwInnNqYqMC9A3/SpFW9L8p+aRlEYcTsaSzTJZkRzmZSrcohSxc5oMEGdY9GTwNyhTA3
         WyggKjBwKdh2EXRGkKxng1gbQiF0mNya8QLuL2GTOXliCP8ns/eDI8SGfniagCBAjfvY
         QOtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=;
        fh=ilQgoh26fRZPQdCAGEoeM8YX2zMG1xQLJ0VXfXrVINs=;
        b=FyYKZTC5mlC7XfCFLLazkL60ozo7+LVkKo3qCQXwyVgMIUXVlgHAVN817NIw0Z9YzA
         2Wpxw2Ky09+2XvD7E2KKGb1ixJ6h8qR9LXUEXz107x6j0+aCQUN1aLea4zKmojLV/tP6
         v+yiXLyfpTjnTkweGFJUDs7Pm0mB6DRrtbCn+tRpTHpAoZxcdjiy0v3u3zwyNSBMJLSB
         LrKM8RZ/kvApmcfDnRD7pFpQdF8r+CxG4OL1GPtQZiX4g+bF3g2WiL4zm1/NpC7heZMK
         V4pXQE87Wx7RQ3AGp3eXSdnMpZnJ8WI5eMShxIKPwSwD2gjDFUpt0RX9xh9vWC+RHIh8
         1U5g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541797; x=1797146597; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=;
        b=UdivjaXpNcKcPt/+iMWrnixu0mXDoM2prB16/NwRNk6p/FwHyTkNJxhFo5Y536yGau
         ArG4g2ZiYvJQydOBwdz1z/0RoTdpidcB1msJZTjOt/aExtAJ3QMOopNCc9pL3P5uJNRh
         TrDTbuFJIqRfow7bC3q2prtIZ+YMBp+VTFq0rGPufrJyrUsqhuaCuGydpXbSNLJdLdJa
         VbFSUlhXc3hFSgQXS1hW/nVmb6wHiutNTy/RO2GECE1r2JjQ16mDozvzgyR3eSSkgu1L
         IfHhKJaOR4wHg+H5UI3f5a9C4C4To9Snm1oMnQJs9RPYgKIi37+0lqI8F9CDe0nLV/C8
         fkEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541797; x=1797146597;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=;
        b=sJzvoFBULFk1V3sSeoFu4m42RJE8uzUHJSBMv/XORfSXY6++TbgXwUGs796Xvgk+cJ
         v99s5HuW6Z27KMAncLlaQJTvxlGgd0q+g+me1eRmhQMJjcYsIrWGhZoK3iW6bo4d+XUP
         pPZgILAG5UvKUsjZf3oejXMmFMNugbl7vL5CsL66SFowuHaLzx5Wn3+kPqyWDHwUuAaZ
         0lpPIS0GFLA7mVJQk1R8E46lLJzLr13gaNO9+McW0UpJ94gFHiYS8P3fPeLjLacC/qCE
         7gDlTqD/J3P2U3bLod/iFp5wO1969GOd6s4JJTMVhJV8wt4iYXkQnrR9SJ2h65tbEwZB
         dwMg==
X-Forwarded-Encrypted: i=1; AL+hErFgIaZkSGXtsJQrmnmPU2EROVQt76a8NMY3tCMccC0iAwZVivMVSESEMfm1cuLxVIdDC9grulopGN4eym302WeT@lists.infradead.org
X-Gm-Message-State: APuU4Z/sA1ZzhKfKf7Ea5BElhi5BCjHhzBaHypclmaYPiOljnBjc04QI
	RHex+jWndtolWgJF0tRzFZnYfAqVkCHAVI/lDBZAJ5GORGU+6KJefzWGhcQNgyIUaAmlostH07x
	eG6qcUbaZdyDipY8Vf7DSxSfakL1z2sM=
X-Gm-Gg: AZFdTZcbFWT2+3EafZ2wN3xhyfNlKvWEgRSkFubufIirJD8l3CEzjybJJWHScF5iGKi
	vE5KLRp+lyE12anEko+1i3DQueKjvR3TssvJfkasVhjFY6tzIcAPOIC4LcNv1wO3GkNmEJpPJ9E
	+C1hk8oOpZDAkwZuhc8PrI5gIYx/8caJy/nMqJN6bMjUJPKp3ETK7V/NvsgMofiiCzlxbW8LCAf
	hZO0RYHcHyT5DByKdIURsy5arZRPDCzO+AwBM1/RbK5I/JKGeG0nummF4voQJepOTz26flhagVC
	zB/76btK49fzRpyDSOzRi6fRBGHR+AYjg+8Z+/pWcBVV+alcJcjX9hUOF/2X73Mm3zzkTCQ1BWV
	dE6oHcbM2klto0iMztENirxwF43uG9BUMWlXuAVTftReodwowKStbPRgLbSgSiKx4XJ+MwHCKec
	W8k4s9lwGoXXwNw6so6LmPp0k+7gsZg68=
X-Received: by 2002:a05:6871:54d:b0:491:a2d5:ab31 with SMTP id
 586e51a60fabf-4e3d4e69112mr6233969fac.12.1796541797081; Sat, 05 Dec 2026
 23:23:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204143652.386911-1-wafgo01@gmail.com> <20261204143652.386911-2-wafgo01@gmail.com>
In-Reply-To: <20261204143652.386911-2-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 15:22:41 +0800
X-Gm-Features: Aa3M54qfB2PDcEfG9OMQd4l5KDhjsFohIkjy43ggTjK-EeoWGI7bhf1GtUDuPHk
Message-ID: <CABOQOSVZ+NbE62q_3SNxzp1yXk5CH=ODVBk9JmzWukv0WKp0qA@mail.gmail.com>
Subject: Re: [RFC PATCH net-next 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Russell King <linux@armlinux.org.uk>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_232318_289809_4F4B5036 
X-CRM114-Status: GOOD (  18.81  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 6 Dec 2026 at 15:17, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Add binding for the SYSTEMPORT Ethernet controller in BCM47622 family
> SoCs. It uses the same UniMAC as brcm,systemport but the DMA engine is
> different, so it is not compatible.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  .../net/brcm,bcm47622-systemport.yaml         | 57 +++++++++++++++++++
>  1 file changed, 57 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
>
> diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> new file mode 100644
> index 000000000..0fcb6d086
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> @@ -0,0 +1,57 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/brcm,bcm47622-systemport.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Broadcom BCMBCA SYSTEMPORT Ethernet controller
> +
> +maintainers:
> +  - Wadim Mueller <wafgo01@gmail.com>
> +
> +description:
> +  SYSTEMPORT Ethernet controller in BCM47622 family SoCs (e.g. BCM6755).
> +  Not compatible with brcm,systemport, the DMA engine is different.
> +
> +allOf:
> +  - $ref: ethernet-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: brcm,bcm47622-systemport
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    items:
> +      - description: RX
> +      - description: TX completion
The block does have more interrupts like the WoL interrupt. Based on
vendor sources:
SYSPORT0: INTRL2_0..4 on SPI 96-100, PHY/WoL line on SPI 101
SYSPORT1: SPI 102-107

Could be added later when more functionality is added
> +
> +  interrupt-names:
> +    items:
> +      - const: rx
> +      - const: tx
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-names
> +  - phy-mode
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    ethernet@80400000 {
> +        compatible = "brcm,bcm47622-systemport";
> +        reg = <0x80400000 0x10000>;
> +        interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names = "rx", "tx";
> +        phy-handle = <&phy8>;
> +        phy-mode = "internal";
> +    };
> --
> 2.56.1
>
>

