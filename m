Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989AB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 21:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dn4SXa6a;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMtD2jG2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:
	Message-ID:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=; b=dn4SXa6aK3deC9bouD/oC5nJYx
	wFsX5FjSm4FStu2gh0Wl+meN8YFHS6eKXW4ICHxhYfNUu5dvgeTdal2U944E9+OJjwgGeQ/Au8oLK
	KhxQ76bruRiNB9C0bw+SIYC9vvW+x5Jt4SkOG6V9dkIzBBkrPkbVCR/HlRz13BvtSpoydVWfcWA+P
	s9m/9h55zP+EKC4799Ko7vOexReaBzOebgGZPgXNfWQWm1cAedEbFmSWsjUvsM6XrpnWClfpaDXzJ
	LUF/CVBjTHMMZLfZc9MIHypqWZaYGGoqlAtzpy9f0sl4ZhEWneSJkC1CghsHv+LSQpk+4rco0XN1B
	WvbKdgPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhZOb-00000000Eg9-3n2z;
	Sat, 26 Dec 2026 21:33:45 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhZOY-00000000EfO-1NNH
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 21:33:43 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1b546061d58so4127543c88.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 13:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798320821; x=1798925621; darn=lists.infradead.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
        b=eMtD2jG2PX40af59MtNRo8lep5I2itn0LDrenYGqDCpSRYz16Lfu1yw89XkaNK+BKZ
         Jcc9vTVDlXwGmIoyT4HEw6pA5qZgObsClpIL/4NKPLb45jGu2HiH2ENPlhqUDL1dpvdh
         4yUvx/WXZkeBzcTIgvfNpnTIYPhIriSA7Q+j3IRFqnMr+NHHCNDPZ7pNqYM5t3NlRHga
         g9pWqe6ayD1r/+4iIw5ptMrIdo3Fr5v9CNtpOSbTqT5X34A/5luwTSwwHWU3l3ltv5w4
         cwruqPRBtPtIOQGwtkYYmRjNTY1D+0oGVXSQ3OlG4KI6+b4oZslUg9ngnclaOcRSsGpM
         anSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798320821; x=1798925621;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
        b=NicqglFML47/E2z5k889Na9+3AO2fts55WsuQz0f4uD5soH9m1pMhQrbPLZetpK+eJ
         WDYvhHPOaF6OUAWRifaKEiSSiFMOh0qmgjP6DN25px+/ZOkUEBAmdC+3+YArYqzJz59L
         1mgBx9HxH4BKbpFwOR6zyZZJA3ulTi2L1RCy2msjUBmuXf5ek8e0I0oAvRnj9bOIXJFH
         NqWs5G26xy+ROhaTvKYC/2dkXbM6/15wHXfv3BOkObvP5Ah+D3t1iU/nVv4sY8pDVkIS
         JWKmwMRuSkW7pn0BqCcpibFqdOxmNGMlRs9KATteq3BU8ygaz4HxqSfIA4rUTd8U2pUe
         aIPg==
X-Forwarded-Encrypted: i=1; AL+hErEy2G3XH409JkeIPBkRVSUj742tvoZQO7c32xaIIVsiokcLCkdQZJ2Vu9PvbBq2jgAygyxAg3oCJ0xu2bGtUxct@lists.infradead.org
X-Gm-Message-State: AB4q+uGJHXIt4AFen7GiIZTFgfdeV6yuu0oZ7n5HZqSfwRvqtl2H7mFW
	JEuWOKvSb8Qdh5/cgDmzEhTOVEXjyOuHGqxoR4iZo9rZpiSd/XyY9Tp+
X-Gm-Gg: AZFdTZdJyNqZ2/grudsT8T2UTvcRRWWCSKDpijS5fOkpHofj7rLatBe3L8X0kTdWFqX
	9X9Rs6SD5zIyORxksQ+fmbCDqoGEAFIiFjg1qBkmOAARbvQEwIjMqksiIy7DZw+9HhduxtPS3pu
	uLQHc8s7t76biJPBg9zTsu7kiiY5wqnSd97W9ko7ZIffsm4Ccs0c2I321XRFsLF8Ga88sbBjxLd
	dkPiLwRpCOsbiv5geeeiFoOly8aJdJYsl7dyH2cAs9Oty12zQojSqm/B0pKsE2KG2ACS7eiL3hH
	uUFgD2lKTPQBp3P3H3OCUpUmHt6YVDdqrS+3wo8bNW9Z+K9XrsmMgJvevYhdJo/SKc10Au7finT
	nSd3dotMDcaS4kZbc7srKzDL1Zk1e5zMrLJ5pacpwMgiX99RPHIVQ8vLQ4gx/6+DgK0rPxOLx0k
	CI5CxpXxFStdlbG3/ycFdFnvxQUeHPzlu/WHg1mSnRJKSYQdN6+kVkoXmVFXJWpccxStJFxrCTJ
	LUrIqfsPV2OydzsPeTE8/Xn+U+agwS6ORpRRHydpPJpKGdYUZhtV8iok1agbMSfi7toWMth9SDn
	Q2HAlG4LOSPPn6iPHHcJwgx+kq9pUuDYkAtWcDU8Lg8i05dkb1jmS4tq6wa5AeIEYckCxKyumAP
	8KRc+g1n3Z45+E9A=
X-Received: by 2002:a05:7023:c9c6:10b0:1c3:bf29:9e2f with SMTP id a92af1059eb24-1c9b373834dmr16269546c88.3.1798320820868;
        Sat, 26 Dec 2026 13:33:40 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm59249201c88.2.2026.12.26.13.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:33:40 -0800 (PST)
Date: Sat, 26 Dec 2026 13:33:39 -0800
Message-ID: <6fcdd8397a4c5eec22b7ff32a02c39c8@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chen Zhong <chen.zhong@mediatek.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: input: mediatek,pmic-keys: Add MT6363
In-Reply-To: <20261213-aries-keys-v1-1-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com> <20261213-aries-keys-v1-1-1ba26a95e838@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_133342_366873_D1C15396 
X-CRM114-Status: GOOD (  17.18  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Venkat,

On Sun, Dec 13, 2026 at 02:04:19PM +0530, Venkat Yadlapati wrote:
> Add the keys of the MT6363 SPMI PMIC. Their press and release interrupts
> come from the interrupt controller of the PMIC and, unlike on the MT6397
> family, are described in the keys node.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> diff --git a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> index 140a862ecfbe..920f6510fb2a 100644
> --- a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> +++ b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> @@ -11,6 +11,21 @@ maintainers:
>  
>  allOf:
>    - $ref: input.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt6363-keys
> +    then:
> +      description:
> +        The interrupts of the MT6363 keys come from the interrupt controller
> +        of the SPMI PMIC, and are given in the keys node.
> +      required:
> +        - interrupts
> +        - interrupt-names
> +    else:
> +      properties:
> +        interrupts: false
> +        interrupt-names: false

Why put interrupts on the parent keys node instead of reusing
"interrupts" and "interrupt-names" that patternProperties already
defines on each child key node? Right now MT6363 allows interrupts in
both places even though the driver only checks the parent. Looking them
up on the child node first with of_irq_get_byname() and falling back to
platform_get_irq_byname() would match the existing schema and avoid the
unpaired 3-interrupt gap below.

> @@ -31,12 +46,25 @@ properties:
>            - mediatek,mt6357-keys
>            - mediatek,mt6358-keys
>            - mediatek,mt6359-keys
> +          - mediatek,mt6363-keys
>            - mediatek,mt6397-keys
>        - items:
>            - enum:
>                - mediatek,mt6365-keys
>            - const: mediatek,mt6359-keys
>  
> +  interrupts:
> +    minItems: 2
> +    maxItems: 4
> +
> +  interrupt-names:
> +    minItems: 2
> +    items:
> +      - const: powerkey
> +      - const: powerkey_r
> +      - const: homekey
> +      - const: homekey_r

If DT maintainers prefer keeping these on the parent node for MT6363,
then child-node interrupts should be forbidden for MT6363 and this needs
to reject a 3-interrupt configuration.

We will also need to coordinate with Angelo's SPMI MFD series once v13
is posted so the keys child node is described in mediatek,mt6363.yaml.

Thanks.

-- 
Dmitry

