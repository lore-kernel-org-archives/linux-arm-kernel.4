Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F0F606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VMXsrjW+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EU1eTXzy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=; b=VMXsrjW+E8hLTe
	tbTJg7aW0WrOrA248CnsFdBp3u2K1n/gLxFQ2a05KuihqTl+o2byUMNQaAMAOWbK8nnm+exsgD7A9
	04qFZ+QZWndzw6QcVx3r22rANNADwtBuoipkx87VjAcA/EVhLZ5rdMaZAmrD+oT/ZXX8FFK93RvBR
	LL3h5iMhEs4qUvmKNpRzrhBpP3DsQrh2P/ggC4MG7Mn9fSUai0x1tMlZGmtmspJ56ABpHqWQAFt03
	MQmxNnj800vnOKiqP2ij9HgwH3NBGxvp2MQP9z+xahBUxkovVE0gwm3+K/bo8a+hU2CR7y5kXnWPw
	4YJPeO8LAtmg+wopVPrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbH1O-0000000C1uj-32iT;
	Wed, 09 Dec 2026 12:43:46 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbH1M-0000000C1u7-0MME
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:43:45 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8b4efdc8c20so6059737b3.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:43:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820222; cv=none;
        d=google.com; s=arc-20260327;
        b=jcdi84Bkd9077j+/ai9z2RxxAPADNDVW2y1dUJn+4D4KjzYWEAXfK856SrWqUc1rkv
         qsDfjKDbiAZtZIfsKTRUeqaA7Dyo54kzgEYuW5+f4VdANurPIYr4jSgHrrrrjvlELdcN
         /3XRjpY1OK5kzlyMHW8ri8R5AABpdEq165BI/po01l2AvxTtEVzR+Z5b7yhvnYrggc50
         VHb4l1r8x4So3MSD+E1XkgDvfYqyLIIUTm2uPl89hsQhu7huTKsmeQA7iJLNNyQ9eCLv
         xWTZMaliPX8EX/gA8eVgt0c8y+VTiRiB77W4Ld528N/qLJE9Rz153EVBOl6Ee+FqkOcK
         2Jnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
        fh=F0GDpqSZ9PBBN26AQvnjzjO7dT71z8PdLfdLX8xnqX0=;
        b=mH/X/1nmgl11wer+Lhikh6yO/UNhGJVuIDL5U2Cv59roOMOVsrnDOH7gTzngd9gonG
         OcLBLtADMQ14INVJ/lsBuGw95aAUKELINxiPhYAGkKlIwZCm5wQNAedQABLdIzsDUQGZ
         jb2R5BU4kggGHLzMDKXfXZa3XXKstKXsVcy6SSs9lONN3l2IkcjZNLh/Ral9ZDYRJtM4
         F3qAJamk/pMGke4iPvTLyYyXfAI6bKNwfVTqLSuHmYyUaYok7XUMOHCROo7Y9waPiQmU
         MRJ1RgcMkdrH6Jf2Y+XPiaM4D8ue0Vm27NO9kFxVgNZfE+eg/+59AgK+r0AX5T0pOiRZ
         i/mQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820222; x=1797425022; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
        b=EU1eTXzyb0zEKFppAARHKSjzWWaSUL53/JEK/V5Thmia75Y7KbEMR4hMsfdDfk70S5
         zbersI3KNUGBEHDQSada3kAxd/ZngTErCN5UNKoNxmdT5D9b47undW3dtACcKFpGEW+O
         u7Vqdk5eHVBoYUTvUF5O54RGsz+IodjEy6GK5MRjoFiHC6Dbe+aYMSws85HLTLqAE/+A
         UrPmgsqrCVR0UKnk3sd2Z+KM30f5s4hGZB6rQaf7FNszHwU8rC+sX9BnCd2vb+pSQG/N
         jgBd9IPzjB9ZJu2YCkNHTFacJDZzcGePqAt/PLwU6Kd+dbajXVNTWReOAOhYFjmAiSjf
         B5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820222; x=1797425022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
        b=uuDxKaQDHB5oFpTO00vzLhfCbIWJ/3yloODgpxysQv1PhBaN6h47mZPBEMbWeAN6K4
         EtFSVAeC/I50ruQvjcVdRYeymTLZiB+1Ri7tyAp5aHXzvF8JsrIP1ahpBZPvzBFfKhv/
         dKn4xXgBaOzcF1DHsxIAJpuXn12BwbrPQcpGOjq76om/9cEfN59XyLSCcjzHKO4pmRoA
         GYWIuguN5x596JiOKNBX8jvleLLiy6sKsxEEwMc9rxuj46WjGq5Y8CoKFYvhQBO9jBs3
         49GCKSpa56sCkZug8J8wmTjRVowyiGJGHaSNTi/zSziw23PqCscY2CwdDYGoCwCJE5b7
         jTtg==
X-Forwarded-Encrypted: i=1; AL+hErGyljGE7fwbz0rUivOPxiK+av0uNagyJJrMauVW6+eCo2/ZMlm4sEz/A7V8KHo3Ja0ec+9IXOVYdozaFjvSQvoq@lists.infradead.org
X-Gm-Message-State: APuU4Z/JgrEtnx5FClV9hQRb1GmR9Lt9Q2KxAt5CIT7bY7Wp8dUdfed7
	gs9MHyIqN588hmD/KmjIT1p2Tbw7KqJ4GBeekf9y7XdBz4UVaYu9178zvQCf68X2Ud14bXgUJwM
	/GNh7RU0PxfAwEaU3BwqM8s1EtARKNRlho0l7
X-Gm-Gg: AZFdTZd6Z3ysulRi3P6iCPbxcwTHWczgpyC279R25txLhd3Bquagx85ypOc5AywGT3E
	p3n7wtaVr3HKHlkrn9BCkkirIEDVqvyRAvtLd5qtd1XXF7z7MbjtBNpDgpq31eYRay5AIx657tW
	8/Er2nSQq0HNJojZT3amePyt5CGuH5qvX66FPQSMM4Ivqix8v727l+mQFjJilJN1gA6cmpDPE2R
	vdYDO6o4dqTBQ5AEcZpY0xnIpGpp4KaHzj90IWh3M0bLrOtiR80AmsuErpf6lqJ2HLIsOGZrxj+
	WumXaTBL8mjaJ+gf2EkJMcqx7yUNKlmbXnTK0QEMha0FVBzl17AbeTxvyntCoXXC4Nlr57FcJ+W
	dbnfOP6l+1fIV6rXwZYhFPXWN1dFOHTzL3svzRQ64P8Yka3qrF04EXsqdnqvmvmynLMtuzLr7xx
	ptA7Tm+mI6Swhy0gRrDcLMhobUAgCYfijjHKGCM7jK0H0mfSEuhOQK5lhnmD8B2Ig0OEgo5Khxm
	KTLBQV+f+U2T9g=
X-Received: by 2002:a05:690c:f08:b0:8b5:9560:47f2 with SMTP id
 00721157ae682-8b735aa4d9fmr12928307b3.15.1796820222564; Wed, 09 Dec 2026
 04:43:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com>
 <20261207-haven-arrive-8f07b1223590@spud> <CANpmGNtJeWGsoBi6C581Dug7PDz5nbJDeSg9jn71ezsET+xrVg@mail.gmail.com>
 <20261208-snarl-unexposed-f932930fd875@spud>
In-Reply-To: <20261208-snarl-unexposed-f932930fd875@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Wed, 9 Dec 2026 23:43:31 +1100
X-Gm-Features: Aa3M54psQaWhXHtdhx6s1jGR3S2l-sGBmD755BIEhWp7lhi9L_wyUk9UJrc1v8E
Message-ID: <CANpmGNs3Og=0CRUotYxgHk4wqB8Dp4Cwa_jCk+syO3WBUb1Qjg@mail.gmail.com>
Subject: Re: [PATCH v6 2/8] dt-bindings: input: Add common HID properties schema
To: Conor Dooley <conor@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_044344_153134_A3673B99 
X-CRM114-Status: GOOD (  24.69  )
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

Hi Conor,

On Wed, Dec 9, 2026 at 7:26=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> On Tue, Dec 08, 2026 at 06:24:07PM +1100, Michael Reeves wrote:
> > 0 is the default value to mean that the HID device has no specific
> > localization ("Not Supported" in the spec [1]), i.e. that the specific
> > localization is either unknown or irrelevant.
> >
> > In the specific case of Apple hardware, it means that the bootloader
> > hasn't been able to determine the localization of the specified
> > device, or that the device is not localized.
>
> The thing with defaults is that it means that any device without the
> property has the default behaviour, which you're prescribing to be
> that there is no localisation or that the localisation cannot be
> determined.
> I think I would expect the default to be set on a per device basis
> rather than globally, presumably the default for some other device could
> well be something specific.

It more so means "unknown localisation" (and in Apple, that could be
unknown because it isn't localised OR localisation can't be found). If
a HID device doesn't specify this property, then its localisation
status is unknown. So then it seems suitable to be the default? If the
localisation is known, then it overrides it.

> > > I dunno enough about USB HID to know why this is needed, but it is od=
d
> > > to me that something like this has only become required now.
> >
> > This isn't for USB HID (which can report it at runtime). It is just
>
> Well ain't that confusing.. I think you need to reword your commit
> message explicitly to cover that the intended use for this is non-USB
> devices that cannot report it. As-is, it looks to someone like me that
> this is intended for USB HID!
>

Will do so in v7, thanks!

Thanks,
Michael

