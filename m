Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05841606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k20FEfr7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYKP6BwW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M8gY1aEn9hnSmpspxsELAWWYUOBzqyI07IGKh+Z240A=; b=k20FEfr7H0TSOYq5q+YAf5VeaS
	yg+V4yGUL/j2XInIlADekkCuXeAfqrEfAUHYnL66qQbhUqi0g4sqcKH3fOSvFVNPp0jnPgRET1S24
	FA0Xb1d9hpHqJi76CqmnO3iOnwDsgMzY8KN3d/0VQRHekr31vqlvaPbevZ+OdHX2vC2owUbZfGuJq
	cON9l95ynSdEV4TZoKn9oyHTFgq1hUv4Azh8OoM5LcVpkEYu3QWTguj0rRKcoM/jjk61rHwsefUd4
	jq3J4BIm4qEvoajo+Dd5PWtoiGJLPciJfGqw98HO/2R7qQZfWvJhpngKKFn52cbfZYFETp3ZhAAFI
	0BGTBHZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHAO-00000000FZF-01k9;
	Thu, 17 Dec 2026 19:29:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHAJ-00000000FXD-00fh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 19:29:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6303645FFB
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 19:29:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45C491F00AE7
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 19:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535762;
	bh=M8gY1aEn9hnSmpspxsELAWWYUOBzqyI07IGKh+Z240A=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=PYKP6BwW4EXRI5b9e0noNpuKVdlRG9esJHbylPmKwtPH82bSaqgpuDl0H7JfdIejW
	 AFnOHlZb4GTNAaQh/p3mYZqaQsJ27BUFjGFdXrTfCEMUI5AWRxb0PB0wUTmDzxvFpW
	 OhbnaArfNBXzV20zKRggb6CmS0nc1Sq22+gSfVB2TEVDEhcizMTQWrwZXOCWDfJ5tY
	 xmmS4n6MW9bzxeTW2uK8M84CqTofbWbJ2+cTp6gLNRP94w5DWVkr7W1UyHszWB4RmV
	 GM47OFA/nywNyv1mUlxwl/fmrXcyaN/VqAoJQ08wZdSFKL/uuR1yF76Z0WTE5WzZk0
	 6nJVePtuJVeRA==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3aff917a861so9922561fa.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:29:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGmc4XFWYVQx8oCLb2o0wStf/YBwEDXtXPyqLWTj9byLOSR7aRBr6AK61Z/QnW/1vwx4O5mlyCxpTogX0oabvia@lists.infradead.org
X-Gm-Message-State: AB4q+uGGybI2PbgPuOWSnS+XtWkMNH4EfGZxSpbbWQQFPBCJwUOE8rpx
	Gtb1vA94PYCqOi38jKfUcQG0crW3bQ1xTZCSOMflwO2A1EIVadIT8v0yvn9H+6ZyyKcIYBnMbpc
	1fgAstCc1WGGreZorHsRDdsYRKgwF1aA=
X-Received: by 2002:a05:651c:4417:20b0:3ab:3bf3:1606 with SMTP id
 38308e7fff4ca-3bba63c83a3mr5773811fa.24.1797535760609; Thu, 17 Dec 2026
 11:29:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com> <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 18 Dec 2026 03:29:07 +0800
X-Gmail-Original-Message-ID: <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com>
X-Gm-Features: Aa3M54pt1U7rlnTNVf6SMZoeusmH44lxF2A-VsavmZjfwPsDredfx8ZEZYekQ00
Message-ID: <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com>
Subject: Re: [PATCH v15 06/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
To: James Hilliard <james.hilliard1@gmail.com>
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
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Fri, Dec 18, 2026 at 2:58=E2=80=AFAM James Hilliard
<james.hilliard1@gmail.com> wrote:
>
> The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
> component parameter register does not report the FIFO depth. Its optional
> register layout also differs from the generic DesignWare integration.

I had my coding agent go through all the datasheets I have and also did
some testing on the boards I have. It seems that the H6's and H616's
UARTs are the same. So this generation should start with H6:


  "allwinner,sun50i-h6-uart", "snps,dw-apb-uart"

  "allwinner,sun50i-h616-uart", "allwinner,sun50i-h6-uart", "snps,dw-apb-ua=
rt"

I mostly mapped out the basics for all the SoCs for sunxi using the
datasheets. I'd prefer if we have a bit more time to do all the SoCs
together, and not have to have awkward ordering (in terms of the history
of sunxi SoCs).

Here's what the diff would look like based on the current information I
have:

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -51,6 +51,30 @@ properties:
   compatible:
     oneOf:
       - items:
+          - const: allwinner,sun5i-a13-uart
+          - const: allwinner,sun4i-a10-uart
+          - const: snps,dw-apb-uart
+      - items:
+          - enum:
+              - allwinner,sun7i-a20-uart
+              - allwinner,sun8i-a23-uart
+              - allwinner,sun8i-a83t-uart
+              - allwinner,sun8i-h3-uart
+              - allwinner,sun8i-r40-uart
+              - allwinner,sun8i-v3s-uart
+              - allwinner,sun9i-a80-uart
+              - allwinner,sun50i-a64-uart
+          - const: allwinner,sun6i-a31-uart
+          - const: snps,dw-apb-uart
+      - items:
+          - const: allwinner,sun50i-h616-uart
+          - const: allwinner,sun50i-h6-uart
+          - const: snps,dw-apb-uart
+      - items:
+          - const: allwinner,sun60i-a733-uart
+          - const: allwinner,sun55i-a523-uart
+          - const: snps,dw-apb-uart
+      - items:
           - const: renesas,r9a06g032-uart
           - const: renesas,rzn1-uart
           - const: snps,dw-apb-uart
@@ -59,6 +83,13 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,suniv-f1c100s-uart
+              - allwinner,sun4i-a10-uart
+              - allwinner,sun6i-a31-uart
+              - allwinner,sun20i-d1-uart
+              - allwinner,sun50i-a100-uart
+              - allwinner,sun50i-h6-uart
+              - allwinner,sun55i-a523-uart
               - allwinner,sun60i-a733-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
<------- cut ------>



> Add a specific compatible to identify this fixed configuration, retaining
> snps,dw-apb-uart as a fallback.
>
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.ya=
ml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> index f380cb0237a9..35555f3bd309 100644
> --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> @@ -59,6 +59,7 @@ properties:
>            - const: renesas,rzn1-uart
>        - items:
>            - enum:
> +              - allwinner,sun50i-h616-uart
>                - ambarella,cv75-uart
>                - anlogic,dr1v90-uart
>                - brcm,bcm11351-dw-apb-uart
>
> --
> 2.53.0
>
>

