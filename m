Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07809606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 20:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ul/pQ6rC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JsJorrcN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=; b=ul/pQ6rCfsXhnh
	BX/0L0Sm3RXEzKP9u4etGOGJvr8WV/gjvySwzCZ4zSp5S/KSAe98RHTOiSz5L8impD4EJBBfDVo47
	/YG25d1fPbnCktxWwuWm+m+Niar15TVLRBii7vadLfODbTpxteUjStbEiFLjFFDyhlS7foDtfeM8E
	mkrJhg4+D0aVwJYX3v6oUkZJB+qrMwgDgUVCfkFFpL1/VVawyH2WTW4R10GCtXIunEbP8k2fjUKac
	EP4fWCRW83NTVs0fKv99Xa9DawFiZJUh0v3TC9W4KM8SHLyvhDXXv8vHPYDbZeLeF50BCaQdvLvb0
	Uas5dqsndER97lFLTyXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeIGx-00000000Nv7-2V79;
	Thu, 17 Dec 2026 20:40:19 +0000
Received: from mail-vk1-xa2a.google.com ([2607:f8b0:4864:20::a2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeIGu-00000000NuX-3AF6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 20:40:18 +0000
Received: by mail-vk1-xa2a.google.com with SMTP id 71dfb90a1353d-5f03ccb1e11so350128e0c.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 12:40:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540015; cv=none;
        d=google.com; s=arc-20260327;
        b=lXbDrdqWZbtf79CxZ6/XQWXeric5Ioky5jvwu1L8VMyN2OtQ7wnQ/A/fifdW9B0vpL
         b22BqBLQrq7OXyf2ygKic9sTsRkFD4t8qLmdFxB75Il5hqCsPYEKACxjHLcQhyd8yoWl
         Pti7isq6+G5VFzTd9I4qLUd0eRUaWSSFU751qYz5PP/xjMiQ5w2IORxhUk2FWQOrssx1
         BrYQJ9w8MyEcR/8nMPor4A5bLjiePd5W8O3otqoE5kmcSuGB6VpAykKpQOxCPvXX7N0h
         TsP/xm06tYyg/FQxCeQF7CWrlmFkh/EawtJViwbUFcemNDxeGfIlV8J+FrDIY6DDILr0
         8nMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
        fh=6b64yuUHzmizrmV/QUcSralrECTgqeric/L1OLdsqrQ=;
        b=NmwRZC1fFDmed4lVRu5pfvcYbpCXC2vvBla1EwKjh/g01i83nvikLc/C81ccSAnsNU
         SHjQkDSG6jG/RkFUgJYBznhJBfmInc4XN1RKmkEfSdZrNrCOTwH+L+xYw/r0mN9sBUw1
         Z0LsYrGiJgMC37XecotV4XbMgMpMqhj9Gog1Vj4kM7whUuKvZdFQNrsGGQOUuK2303pK
         DkfoQJ5lttAr2iUNSPu4HEsEzshTTppA6iei6bILq2GFzXNPNISFq4zZxet9SW7+TPYx
         AEQCA1PvpdCbPH3YuQPEpUjxNZEdMSZXhv6IIIlYS8x6R48P2v5MMDia7xR/R6BXXb6e
         PVcA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540015; x=1798144815; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
        b=JsJorrcNWTWqJ8Y4jaFpVZXAsAFd+EB6d6dOieBqsCAqYtBzoacJ6cfHHhT/Ceburs
         Dk+Yan7tBQ+agKy/ZVpv0Qn7YavPslz1IOGh6mBM77RAioSYLta+Pu0L+dsOvgcXsmOM
         Iv2OCORZ1tOkmDWm+4DIAiRk8x02iNwGB1fyc0uM9tEtadCx9i4Bfm4k+kQB4IV1Y53H
         iJBCgMgIoXaSgR/EU8aY8Ow+AKUpa6wORYYCLcryNZYpRt+YFRqr8DGtb+d/lGmVCFKM
         dPNJ+z6yGcAnM7r6Ji2vaZL9DFEm8kWiLTJQz3YCkAtOhEYixCDsLg/WAaBTOMMEI/yR
         Es6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540015; x=1798144815;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
        b=ECfLaIfNT+2sWs/mKZc51dyWEVNYhfjdngcGXS+Xyb6Ck/FXSpUdoTzHFGrkBO/U3x
         0QeShP6Sd2HfaySAOXYHliQTNgPDqZgyLADlF/fKVcRfT7eN3zJwjMz01+z6qVadJws2
         Ok+Vm81ZX4MlKu3JST5lAh/v+6MurW7q/UUmadf5s+KDgwZXY//vJlG62SSeMYfBv0fJ
         usDtXsSdcQtjES4DaWcO1Ft3FQ63+kkrVU2isvlN4iNbxODkg9Lsz56E6OSJwFGHJc8K
         k2r/CNMZ1nQPsupzeNW+Zw3npFlxWSF+iiuvq9jvB+YPnyZx1UHxdaxg2FVunhCvoCBf
         oM9g==
X-Forwarded-Encrypted: i=1; AL+hErH1OasD0W+07EzDKH7UvYXtI6ZvsR5dGDhE7iHbbq5qs9kaKsju07v4YuoQTg+lodLFjnvAieDhWMsO5zQbOOQI@lists.infradead.org
X-Gm-Message-State: AB4q+uFH0ifTRjrullP91TmT3/iNDWlLoKPm4P/z3IeKgHfDoM0UbnVc
	DHkDWNaO9CU89mXJEf5MzwLXQBdK7a6hngD2SI1JUGblVx+1vgxVB0YsMN1Ou1GcbkMrMtdFqSA
	IWVKqqf3ItqwTNOYArFfzGxs1RmwCupk=
X-Gm-Gg: AZFdTZdNB1e90+lZV801oYV5tOPLmxJuhS2jXIVudqSt0vWrjggrs1uKYiIZ6A0MEyT
	ssz5m9VwKMgLM9vlP6N11HZoWVcn6tGCPNzn9hxXRt3xQyK1moVML6CoK5/mpHkHMxFIx00kb48
	ivMkk8nKr6vDDNv/YHF0Y7KXXt+geh31mKtBcKW00wvPexbueav8AN/Zg07fx9llAntcCOGHOho
	xhn2NfK9PnopA1TKs9kPGHe4R6W5IkLdDjsIOiqVJbUDNBNrFqlw9Php1K/ymvPvW+AuQ9wvKz6
	P57KGoWmf64+Yp9ae5gzYwdAJmRW8I/CpfBhLhaar2xl1a6wmHVr/Zywq0ZvPy7C9iEZFl4WYLO
	C4Sg84W5FZkqNSglzapGGV0LmZU3Wu2U2iKxEukN6zeds0Soowno0wPynHISmM32jauMOpus4m2
	KvEOAERY0zVHloAZqmvTfjEmP/ItvwjqqoLhiR+X/DH2VgQcVMdXQkgALiFE2ney1/vYwk2tHaG
	J+oKiOmteuNj0VJzixjGE2IHy996/iJbETj6M3i/Ll2gX7WP8rF
X-Received: by 2002:a05:6122:ec6:b0:5f0:3a96:d156 with SMTP id
 71dfb90a1353d-5f1bfb65087mr1768925e0c.7.1797540015202; Thu, 17 Dec 2026
 12:40:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
 <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com> <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com>
In-Reply-To: <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 13:40:04 -0700
X-Gm-Features: Aa3M54phfNFWBdfQhZ4X7ymQM-5pPDc6gHV4E4AexVKvKHhanjjp4myNbJTHT_g
Message-ID: <CADvTj4qM=XGUOaAdNqZFAY1dpPbkZk9K=79MMLBE2Qa7E5uhSw@mail.gmail.com>
Subject: Re: [PATCH v15 06/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
To: wens@kernel.org
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, Christian Marangi <ansuelsmth@gmail.com>, 
	Angelo Compagnucci <angelo.compagnucci@gmail.com>, Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_124016_817482_C8E2FC5D 
X-CRM114-Status: GOOD (  26.65  )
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

On Thu, Dec 17, 2026 at 12:29=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wro=
te:
>
> Hi,
>
> On Fri, Dec 18, 2026 at 2:58=E2=80=AFAM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> >
> > The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWa=
re
> > component parameter register does not report the FIFO depth. Its option=
al
> > register layout also differs from the generic DesignWare integration.
>
> I had my coding agent go through all the datasheets I have and also did
> some testing on the boards I have. It seems that the H6's and H616's
> UARTs are the same. So this generation should start with H6:
>
>
>   "allwinner,sun50i-h6-uart", "snps,dw-apb-uart"
>
>   "allwinner,sun50i-h616-uart", "allwinner,sun50i-h6-uart", "snps,dw-apb-=
uart"
>
> I mostly mapped out the basics for all the SoCs for sunxi using the
> datasheets. I'd prefer if we have a bit more time to do all the SoCs
> together, and not have to have awkward ordering (in terms of the history
> of sunxi SoCs).

I was keeping most separate just to avoid too much churn when
working on this series, looks like it's merged now so I can try and
prepare a followup adding the rest of the SoCs.

Should the driver itself have SoC specific matches for all compatibles
or just ones that need different compatibles due to needing different
size FIFO's for SoC's without FCC based FIFO sizes?

>
> Here's what the diff would look like based on the current information I
> have:
>
> diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.ya=
ml
> b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> @@ -51,6 +51,30 @@ properties:
>    compatible:
>      oneOf:
>        - items:
> +          - const: allwinner,sun5i-a13-uart
> +          - const: allwinner,sun4i-a10-uart
> +          - const: snps,dw-apb-uart
> +      - items:
> +          - enum:
> +              - allwinner,sun7i-a20-uart
> +              - allwinner,sun8i-a23-uart
> +              - allwinner,sun8i-a83t-uart
> +              - allwinner,sun8i-h3-uart
> +              - allwinner,sun8i-r40-uart
> +              - allwinner,sun8i-v3s-uart
> +              - allwinner,sun9i-a80-uart
> +              - allwinner,sun50i-a64-uart
> +          - const: allwinner,sun6i-a31-uart
> +          - const: snps,dw-apb-uart
> +      - items:
> +          - const: allwinner,sun50i-h616-uart
> +          - const: allwinner,sun50i-h6-uart
> +          - const: snps,dw-apb-uart
> +      - items:
> +          - const: allwinner,sun60i-a733-uart
> +          - const: allwinner,sun55i-a523-uart
> +          - const: snps,dw-apb-uart
> +      - items:
>            - const: renesas,r9a06g032-uart
>            - const: renesas,rzn1-uart
>            - const: snps,dw-apb-uart
> @@ -59,6 +83,13 @@ properties:
>            - const: renesas,rzn1-uart
>        - items:
>            - enum:
> +              - allwinner,suniv-f1c100s-uart
> +              - allwinner,sun4i-a10-uart
> +              - allwinner,sun6i-a31-uart
> +              - allwinner,sun20i-d1-uart
> +              - allwinner,sun50i-a100-uart
> +              - allwinner,sun50i-h6-uart
> +              - allwinner,sun55i-a523-uart
>                - allwinner,sun60i-a733-uart
>                - ambarella,cv75-uart
>                - anlogic,dr1v90-uart
> <------- cut ------>
>
>
>
> > Add a specific compatible to identify this fixed configuration, retaini=
ng
> > snps,dw-apb-uart as a fallback.
> >
> > Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > ---
> >  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.=
yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > index f380cb0237a9..35555f3bd309 100644
> > --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > @@ -59,6 +59,7 @@ properties:
> >            - const: renesas,rzn1-uart
> >        - items:
> >            - enum:
> > +              - allwinner,sun50i-h616-uart
> >                - ambarella,cv75-uart
> >                - anlogic,dr1v90-uart
> >                - brcm,bcm11351-dw-apb-uart
> >
> > --
> > 2.53.0
> >
> >

