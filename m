Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E261A606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 01:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q226idhw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lelAZXsy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=; b=Q226idhwDnByBW
	Y1KWorVnMLqfbkIyTwnRjJOkFkPND1EkWpX3rSSSebbnWKYfkGjIwN3nZRpyG0XU7THUK0WOVIcdr
	E36A2cp9RKbaL8gNH/6cEhh/J3pdwovnl2iLq8Y+aGMVdQ2iz9+WkD+pxmQKwYhm1ynpgEl/sPp0o
	rqtvpdF2h/ujI0D2JH7BmEf8qvV5mcTzNpOUyn+29bgJEhtGz5/et/+e4xKU8zj8NmOG6N1fOsDdC
	ZrlsuNxsLpv3tJTAXJT08p69krwbJXF8IbAf3Bd4Q1Omf7Y2JIJwoVNDZS3yE2tAQeiSf8JHbq2Ro
	0gYTw4nngNYSzXbYmjrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZeEF-00000001qd1-3ZA0;
	Sat, 05 Dec 2026 01:06:19 +0000
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZeEA-00000001qcg-1XtB
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 01:06:18 +0000
Received: by mail-yw1-x1135.google.com with SMTP id 00721157ae682-8b4d26094beso13224937b3.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 17:06:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796432773; cv=none;
        d=google.com; s=arc-20260327;
        b=JP9j67bjHl3sdYbwvP7Ijg0PqjKpWGgFofBc4g4/EDjIQK9rV/xdAwZxvs4qlJKatp
         cb/MPQ/JQ4yXiu/jYuTNy6DeHWkVo7fx029HcAnB34QNAIaFlEEopKzqBSUBI8Sh91TD
         z3Ldxx4IJT/MujTU0EJ24AtQxarEtmkzb2jzcWzmvbJ+Fsae6RHxIBmA3SxPGkdPJudh
         WE7ZjoSaRMO64VmCWyC7Sql/PsICnr6NLXwugePhUJFoAlSy2MQpSwglEq2+pk4t8iDX
         6NXknaHUZ5F77pRwuP5Lrz+oWJiYMM8oh/+wbLyysQAIOklSCclTyd90XoxYP3HyKRXS
         TyyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=;
        fh=R3ViicYtlsJfOONBR6namyRvWtkMw1qo82oZCAep8JY=;
        b=kD23gtVyjGRnl7xugRh7jEZlx10iZE3/xBMXfsywoFI+X19fhnjjxtIsAbne2qexiG
         x9PKMOs+j8/MbQrGeDsONV+6G+t0IP5Y5gBh+aOThPj84P9pA3UPHf+ud47UMnREzsGE
         +DCBKoujPYomg6jrc0RA/6dcZvIzTo41DIPeT4NGEIugUeewUqYfbUbzkcfFsTz1WrgR
         uO9EBIs+N7vU5+B6t0eEE9gufMFVut0/WxOJlPrfqWuiC16mK+t52RVp+aL2f+sGQl4r
         IiDQsPGx+YWFO69Bk0D0GhkygjSVTJoYytb71Yyhi8NaIQr0s9j99ln5FsjCWFTkfxR8
         iGMg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796432773; x=1797037573; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=;
        b=lelAZXsyCSInpzpu9bRfHDY0aGG5/hZA9viiNYUzOu36zKkxIgtHjca+qsdeEeMLEg
         zMb8Bfc/1BtPw0ciB6HCyGLyQXCPjB0ZcJVkYcVS5Dm3C0OH6CTmzI47ofApVraV6q5n
         s8txmqUS9GjgZ4M9Ime+ckaAZnB4Xm2TR2o6p1ef/YFTjBmivp3EGCKQZof34xeR8/hQ
         PjiZdZGfiCQa5G7SjtzJ6wx6TqS3eMPWoKzgUFe1TyheMmie61RNhwCdyjA5U+KpFDDg
         0U7lf+/SYhGmBmHZBWiksRdtXyUGQRiAU8weP+9uivUiquagu7epNFUDFc8P2q57kavP
         o1lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432773; x=1797037573;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=;
        b=gaxcRe+60h6TuYKecd3cqKeJnEGJvWZ3YrmReGP2D3qy3g1Q8/a1cGL7i0UId9omaX
         JT9cJgsu9QcluFsztvrkBRmdDDKyvyMH6UFC2+SDHSNORwWD2zGr0LY0iK4THp5A9Lwd
         2eCr6OnSOcldyN3Fjl33N+tAJ3Db1qsEEoezrEKi5keFXJEKXsxjZeYfr1dAwawA5IrU
         voO593OUNYm+7TPcPzIE4y7JSxRpHtWDlrsT9G+KmCkj+IUastXAEj7/5+IdTz1wA6Dz
         WKGVbXgGIWeyezwzVt5k4K0MIbo0BdJTNsg9/eO8DuQw7Qvwge1NwnJ9fGdnWgdVy+l1
         DbOg==
X-Forwarded-Encrypted: i=1; AL+hErE2wlUhPXNFtJ9qFX4pnsn2RXH+UYir3BCDrR/wSdbdeK7vs38urC9e7xFJxYWamV+vp9639lz6OzgMdwHpzhCA@lists.infradead.org
X-Gm-Message-State: AB4q+uEg/Fv3EVweUvKP5lCet5rI/xmmUX0RnNcXpiGtMESyoPDXATr8
	h21IMmxSmkJI+QAOyCo96P3RZdH3LMkZqLjNFvUZSokUH9FMdaChQ2w2Vv8nQONg80ZHuJUefrG
	iB5ZjGDP1FoyRmbh8B6bbDlu0i/fOFMQ=
X-Gm-Gg: AZFdTZfRicB63oFFuI8uh8TEbx+KpcYnWdZuOY9ow8G1ogjJLClmN/q1OFm9ilvx9PN
	n6Llj/2CBm7ngpHBshCiqmTpy9gde112AuJWRYpwbEhdvgx2WdnDgz9SNNUhmVJAYeA5fbTgDJo
	5uk/z4Croue3NtO4IJZp3zXY34QbOvnFKDgmM9ctTHB/t8LIe6fXt52YLeynyIgFAjDGM584DMk
	mz6R9+UB4eZo47YUimExO4bdQ2Uy6rhpa/7AMM8RfFjaA5RGfsj8mp1zU08XQm8VQ/M3AHbjOI5
	WftxY7LHn6rSw54waKe/J6nO0tU3r1msSN9gwimfBY2MR4WD9DG+YaDo8DUE/TdqBdsv5H+puoK
	ghyB/bQltHcR+VYdzaKIy7NSgWaWgAfrJ87JdXcY=
X-Received: by 2002:a05:690c:f8b:b0:8b0:a352:f994 with SMTP id
 00721157ae682-8b66065858dmr22444437b3.10.1796432772835; Fri, 04 Dec 2026
 17:06:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127025817.20090-1-prasanth.padarthi10@gmail.com>
 <20261127025817.20090-3-prasanth.padarthi10@gmail.com> <9c7e2c877422850b71221efc3c1316157e563a90.camel@codeconstruct.com.au>
 <CAMFFDGgU2rVreDZp53e8Kviy247omqNJCLTRZrVv03nfCm7-SA@mail.gmail.com> <e92989540519f4c136dae00d8d1d7cdaf1530b5d.camel@codeconstruct.com.au>
In-Reply-To: <e92989540519f4c136dae00d8d1d7cdaf1530b5d.camel@codeconstruct.com.au>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Sat, 5 Dec 2026 06:36:01 +0530
X-Gm-Features: Aa3M54oollGDLR520BAnxs8nzSejBUTNftm3ymYh2jqscmuCdm92VikIFngqMWM
Message-ID: <CAMFFDGjAazObZQp2G1N+RZNNbnRwm3PMxW6_txhh_Mc=8UwMDA@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] nvmem: aspeed: Add read-only AST2600 OTP support
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Neal Liu <neal_liu@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_170616_594562_D87C4AD5 
X-CRM114-Status: GOOD (  27.79  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

You=E2=80=99re right that this driver never writes SEC54. I retained the
per-read check because Neal clarified that the register is monotonic
and may be increased by firmware or another privileged agent until ARM
reset.

Our board had SEC54 =3D 0, and we did not induce a protected-read case,
so we do not currently have hardware evidence describing the
controller=E2=80=99s response to such a read.

Neal, can you confirm whether Linux is expected to coexist with
another agent that may increase SEC54 after probe? If not, I can
simplify the driver to rely on the fixed NVMEM keepout and remove the
live check. If such changes are supported, I propose retaining the
conservative per-read check and returning -EACCES before issuing a
command for a sampled protected range.

Regards,
Prasanth

On Fri, Dec 4, 2026 at 11:14=E2=80=AFAM Andrew Jeffery
<andrew@codeconstruct.com.au> wrote:
>
> Hi Prasanth,
>
> On Fri, 2026-12-04 at 07:21 +0530, Prasanth wrote:
> > Hi Andrew,
> >
> > Thanks for the detailed review. I=E2=80=99ll address these points in th=
e next revision.
> > - fix the continuation indentation and unwrap the short bounds check.
> > - use readl_poll_timeout() for idle polling. The 1 =C2=B5s delay will
> > remain only after issuing an OTP command, as required by ASPEED=E2=80=
=99s
> > clarification.
> > - reject odd addresses in the internal pair-read helper. Public reads
> > may still begin at an odd word by selecting the containing even pair.
> > - move offset and length validation into the helper that performs the
> > arithmetic and copying, while preserving zero-length success and
> > overflow-safe bounds checks.
> > - ensure the failure latch is checked before any further controller
> > operation. Probe already stops after the first initialization failure
> > and only performs relock cleanup.
> > - consider the mutex annotations and context-analysis support for
> > state protected by the mutex.
> > - inline the single-use initialization helper if that makes the flow cl=
earer.
> > - use devm_kzalloc_obj() if there is no compatibility concern with the
> > supported kernel baseline.
> >
> > The probe-time NVMEM keepout covers the fixed CONF0 range. Neal
> > confirmed that SEC54 can increase until an ARM reset, including while
> > Linux is running,
> >
>
> Sure, but what actually increases it? Nothing I saw in the driver does
> so.
>
> >  and recommended checking it on each read.
> > https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0FF9AD5=
E80792@KL1PR0601MB3986.apcprd06.prod.outlook.com/
>
> I don't think we should be accounting for it changing outside of the
> driver's control.
>
> > If SEC54 grows after probe and a request falls within the newly
> > protected range, would you prefer the driver to return -EACCES before
> > issuing the read, or rely on the controller=E2=80=99s response?
>
> If we can't rely on the controller's response here I wonder how we rely
> on the controller at all? Can you describe its behaviour when you try
> accessing the secure region?
>
> Andrew

