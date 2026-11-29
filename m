Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E25606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 23:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OoiiqYSL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJZTp6LU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=; b=OoiiqYSLHE2kRD
	zgiML6fo5d8d0CoAb644I+rwUq7Tc8SWaoQx6rzWA1TvnU6hVFATG3FIK4hLbOAbXeE5stPcuH9Mc
	e7qqB/qIltaF3sRTZst6YNJV1rfJVxvG9zBCytT6XXTtgcRFtpuEGFr3iVjbYy1tokgssUz+iZ995
	4K51ZpTHyXfuh+/ApvIRXp/cnsKsJnp8Oq9nsZqtneQzHKqcZqwvzT/pVVMrVasgG+K/+QmayvFW4
	9rp9DNn4GsxuY9ug+IzsE1dGf4DK0Yp2LBx0jTNTO3VDhSv5CfBp7qzSkkY9YtW2DWSElh72n/pu/
	zs6E/yb4RFPzu6FUKlyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoJQ-00000002cOt-25Sz;
	Sun, 29 Nov 2026 23:28:04 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoJM-00000002cO2-3AZh
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 23:28:03 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8b2382bf051so5005448b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 15:27:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795994863; cv=none;
        d=google.com; s=arc-20260327;
        b=YrNfDEI0qTQ24i9NRMOs5GbgkrCiaLRrsVj03ByK/eKftFDjqNLRJiDOOObRYQXAwf
         XwIRczU/hHQYquzVMdFWcE4lneZT0UkremtvJ8jwRHO6GyAqv8Qxrza4qIa8ut0WH+k0
         HVuWxFYkiap1wRztY4uYY41hBwlKNHDa3Ft+PBRCBveNPyHsrw70ehDA4yHN4HwT0Z8X
         QDtpzPC1g5rz6F9p7aXCmgd+fLFgwTKRq68uA6yS4gRAW586BWEP75je49YeEbUyRt6V
         6BD2X3MkAUNHxl+NsbfI5/hPki/rGy8ewWmjmfCBNOvIDjjFjR5dJMCZyvCWsx1Y8EbO
         EFIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
        fh=f6xbzlvO84F3bNkNGQKODnVLmDjoYuDZZi0X/HleU4c=;
        b=WjQ7YD523iJrr1SVYV7iN3Uog/ssU0nGvcF/59jVxBlOK357rri/GD1bDFAkV4c4fx
         sVkdQMnLmaDokM02o5aUqx74XotzRty+zeG1k4a0+sy/BLqByIuIvOzVHRTBvhwambWI
         MeT20IQ4KYZISgJ6huuhbiY+mHGitLlgM/P9PIf/zcinP4slxR+JgXA1BDN4ZMajKNMp
         moh2leIgpQtf22FnAu3H8HCT4TcqLq65g6mYOoqkEmeqFUBAwy0LzNFw7PbYPJl9ajPb
         ZSG8zad4uGkSN6uLg2DzhprVVSFtC3HLjM3fwvpPzE6Vk0rfIG6Y5rF6sKbQvK/gy8pH
         veGg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994863; x=1796599663; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
        b=GJZTp6LUCUhsxgTo1G/p2NA24SmohxKOuS7GRKlNk82Ym7hujrakywghRNzcNrjyU2
         YET2nkaaO4e7QT+7ctBYbmFNrGYqtoWPvITp0VfgzF+1/Kefw9kMDrbmRUEnSBUVFbjd
         bJo/43lgedsblk5k/ElMBia1FZ1jCncTaUngsD05FIgGhPDe6gQVCpYOOZbvBROKy6xG
         l8vtKEU1LVnXWNZvGYevJipSkJP7eNtPCLgW+39yecZ6kHdWaQSts4mmiAg/YRfOckzN
         KYjWsbzNsYXFCT0tZYaSy7NUnljn82l/1IwZI7hUp3qwNkgvvF5vpOp8Qla+HuSUvYbb
         qRSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994863; x=1796599663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
        b=gJVrCPRB/kUfbP+9S0nQnXbizm8QT+xAFgusG7dnb+rTP0f6MWqKC/9dmC5s4InWLs
         CZLdudLIXnDSlvjR7CNZ7XRWa2J0Pj52xySrMs91MobYLBTEnXI+9Ie/98uw4qpzP0ZZ
         hqsP+6gecTuMB77DUGq3LsZO4ddJ9XWWDkV9nWi3cnIfL+CEyYa2duJu80UHXwufOCXX
         c4tfW1VlgO5bF7HC1Udes0tmReSFCv2FUEymLd6KO3NITz66eV1Zdj28lzBHZjEXgWDn
         wkcMMWbcS+HNmzhsLvzK8hjtKc55NCxy64tzkxn5Vfxa5yOaiwIt1kHo4G9YAr4MVw9Y
         yIJA==
X-Forwarded-Encrypted: i=1; AL+hErEMKF/T3QIU6SJOwUPavEESPs23ctLtb0msxUmSiFajGfyCQKQSUZwuliijJKdFsffm5jn+cayg6N7lBSUPCea1@lists.infradead.org
X-Gm-Message-State: APuU4Z8Pm1r5ev0ULgj06AZ2j9nmkfu9ZaHI1sR5Vm1d6ZHGZ7iz1JRV
	AQhCPOIJFwu451qVrqB2KCdZfT3mkrxMbx9j1MjtlmqVVDwmkoM2qW1sot5vACaoZrSsHnmHthE
	HETF0qK1n7fu18rzrkQay8YS0C/S7UTI=
X-Gm-Gg: AZFdTZeyhXBdWG/dnzfpVVpbSyw236ZCZMD0rR190Ui4X3JKuo9m5L7D/Cstr8bW732
	bOxwjuu83vm9mlV0eTtChuB/8+JdZHkEk4JmZqczxLKsdWoapwClLZAf2MFU4cef/tOl76MzpQw
	LfEcWGowXWE/xnWsA1MGyBvmARs102h1RW7jebaev9Qv1IT4ifzQM2OeUtEenMwPc3tdmc20pVm
	mzv2kp6RLWGOiYEwryvbIdwpMipEsfiJp+OpXYc+6Keilpco9MYPgqNeJ9OiZZfmSFGGXXBHUa5
	wFyjoEPhE436IFXLY2TaLkvmeoY0ea/29eXBvSEJgwBI6N4ieuOz5oH3F/9RcthUL8c5yDlUMi7
	03VLcTYxyDbDrKX7+ItzV93GIy4rioliClDWaFCI1qzb1eDFTgouJ
X-Received: by 2002:a05:6a20:6a05:b0:3fa:adeb:3986 with SMTP id
 adf61e73a8af0-401493a669amr37314891637.7.1795994863099; Sun, 29 Nov 2026
 15:27:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <20261124215048.42074-3-pmazzini@gmail.com>
 <49872d49-ddcb-4cd9-b4a5-ae6ab95e115f@arm.com>
In-Reply-To: <49872d49-ddcb-4cd9-b4a5-ae6ab95e115f@arm.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Sun, 29 Nov 2026 23:26:47 +0000
X-Gm-Features: Aa3M54qu5Xac36jYYrXFRy3v0DQ91EGXTvDrN4_dHr_Yt7Y3vfSpkLqbpvqcht4
Message-ID: <CAAxh=jvgZ78nFb7AQ7TsrXFus1BNuahnrQAK5f5KezDk17SpPg@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 2/3] dt-bindings: pinctrl: sun55i-a523: one
 interrupt per implemented bank
To: Andre Przywara <andre.przywara@arm.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_152800_806608_8D70A26C 
X-CRM114-Status: GOOD (  24.67  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 15:01, Andre Przywara wrote:
> I wonder if we should have a Fixes: tag here? Pointing to the revert?

Yes:

Fixes: 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523: increase IRQ
banks number")

Thanks,
Pablo

On Fri, Nov 27, 2026 at 3:01=E2=80=AFPM Andre Przywara <andre.przywara@arm.=
com> wrote:
>
> Hi,
>
> On 11/24/26 22:50, Pablo Mazzini wrote:
> > The A523 and A733 have no PA pins, the A523's PA IRQ bank is not
> > implemented, and the driver no longer counts it. Go back to one
>
>                     ^^^^^^^^^^
>
> Just for the records: some Linux driver implementation is not relevant
> for a binding. This (or rather the changed, but undocumented semantic on
> how to count the IRQs) is a breaking change, unfortunately (and it's me
> to blame), but I think it's the more sustainable solution than the
> existing one. And since this is a revert, it's somewhat confined, and we
> can backport the Linux changes to mitigate the problems. The A523 IRQs
> were broken from the beginning, and my original change just somewhat
> papered over the problem.
>
> > interrupt, and one debounce period, per implemented bank: 10 for both.
> >
> > This reverts commit 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523:
> > increase IRQ banks number").
> >
>
> I wonder if we should have a Fixes: tag here? Pointing to the revert?
> It's somewhat debatable if that makes sense for a binding patch, though.
>
>
> The actual change is fine:
>
> > Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> > Acked-by: Rob Herring (Arm) <robh@kernel.org>
>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>
> Cheers,
> Andre
>
> > ---
> >   .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++---=
-
> >   1 file changed, 4 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i=
-a523-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/allwinner,su=
n55i-a523-pinctrl.yaml
> > index d7d0ba32ced4..c04b04acf6e4 100644
> > --- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-p=
inctrl.yaml
> > +++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-p=
inctrl.yaml
> > @@ -36,7 +36,7 @@ properties:
> >
> >     interrupts:
> >       minItems: 2
> > -    maxItems: 11
> > +    maxItems: 10
> >       description:
> >         One interrupt per external interrupt bank supported on the
> >         controller, sorted by bank number ascending order.
> > @@ -63,7 +63,7 @@ properties:
> >         bank found in the controller
> >       $ref: /schemas/types.yaml#/definitions/uint32-array
> >       minItems: 2
> > -    maxItems: 11
> > +    maxItems: 10
> >
> >   patternProperties:
> >     # It's pretty scary, but the basic idea is that:
> > @@ -133,8 +133,8 @@ allOf:
> >       then:
> >         properties:
> >           interrupts:
> > -          minItems: 11
> > -          maxItems: 11
> > +          minItems: 10
> > +          maxItems: 10
> >
> >     - if:
> >         properties:
>

