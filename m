Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E156606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 12:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0zbyHDeu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jz99eP2D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=; b=0zbyHDeuVkaN2N
	qoSdKgLBi0fKuMEXzy73lexJX9E14GhReLPgxzJLGVPUD1Dpj7T0H8HQUPcUvZMh8DoyhaAagIAci
	WCUmtP6taxlCK2xWvEAm/igIUOC+eQYhSTAT0myvNaoibu6+E8shFjey18Y1D9IOUaVbAFevKzswc
	mEkEbRnLzbV6Q2CRduaa9aSgti4DsSIWLLMyCEHZ9ikLVl3xun1fnCjWXxL18zWAzJ+iUfx1Xt2Ck
	mgy4gE0TPdqz5pzavSi4vhmV3Fk+FLQb/BvcTL4Tbo+fR2g66hhtCwt3T/gYEqMEhWqOlHPTbz3HR
	lLr+ENNFLbDCrPxJ05CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcj4Q-00000004q0T-1Hfx;
	Sun, 13 Dec 2026 12:52:54 +0000
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcj4M-00000004pzr-2WFv
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 12:52:52 +0000
Received: by mail-yw1-x1135.google.com with SMTP id 00721157ae682-8b0d126f631so20449867b3.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 04:52:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797166369; cv=none;
        d=google.com; s=arc-20260327;
        b=QxMGx1+E3BKhcGBsdr4Z2X8AuprlsGA9h6+13+oWkrtqztgN9ONwF4FOla7z/xV3u8
         tQczoHhRTv8nUevmsJu4f8r4Gn1peiF4OQdo0vwb+Q9QLBQWb7ATt4Qg6CrpH6JdvYkt
         FdMv+DLdfnvIWGo58cFSIA1wu4Mzngs0PE6q4pnoOR20UHUp/A9+tOPDhhP/MLIvRm3a
         kT0qBrKQKhs18K8UN5oFgpA6meo38SPXHxpsW/jbZUD6hn3ewqfojEEOaWvrHtwjS28C
         j3o6II8HI8siLKsYWoupg4nOP6giRnwM2SoH0atntGguGYtBlMNAvcehrZDd1yZz1VF9
         oFZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        fh=B0X7jgfbTuTy8rfRAkAfEQo6p5aDNW4eFMugrWEmDLQ=;
        b=EzMbflBzYdV2yLKaXCN9tnfe++AzaoLO+7x3ZaaKkoFlJLRVD1JV9XQ36e7QZwAwB6
         UcDKQKkE33Ep9TPegFY/ch+yUl3M/ORl6HsYSkp0psN9z+SdFhT7PLdgeGy40Wqkg2Cm
         JsmB+B+nIh06I1xvefy8jNlNX6FBBlTAj2hd4bgAJ+RPJWBklLSPFv21fDQaNYfk5/mo
         eQZ6AuTZV7VD5H69N0d2TdNtabfVNbLy1v95oqOpL3yNXXMmcTL02S/VEyzgHhJgG1bj
         c5l3NS0SgLf03GJDB4ZFgzELfyUaSQFHGEn4R7tvoalDVRzug9zA7fZJMX8bF7pMPljK
         bs7A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166369; x=1797771169; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        b=Jz99eP2DLIDoxuYsZsfIfwtT52DGzGNFWbmkzWainwaA6uvNL27J/UMYg8MSX3sQ89
         luFnWaQMOWPQD3C467UyZxEnJ4R2jy4KTQwTsAwP6e3j/F2hkCSBXZlftRr4TvWiqKOr
         6LwsOHZjo+1zrIWJoG4OCuCNQyMYXNrfRUUiGPhBWdip4Q+X7+/+IhQynmQlrl1FztSr
         Cu+EjwZdC9AD5jMkbwj+Ye7Fq9pqecj2tN74oZldr8cTDDTxTqYBJs0EXK9PR9Wv8FWP
         /A50d35tno/sf3dJ5xjMfyew+cQXgcS4/I1HbxPWRehaDqO/j/oR5qcpzQlxDCtBFvcE
         3WzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166369; x=1797771169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        b=g9jOe9Xt3fFbaydFAL7t6vYbobEqFLYLt8hKkuYRTa9TREoD8oSIRXcPnmZbM0X/ff
         /tGYVfMACul6+GeQQxQ866azU5nMVVjvaUONaS7YXRF1PeeB5SfK3nQNu9vclZvRsUgf
         ImdCOdmxNsKBifImkCiZyMPacbxPgwaPeugsfTmlQAUSgzAfMzzbmBX5ctaNWTgbuue0
         Xbty37fUdVZtWkUgU8sZt2X7zqMkse8TyEuSOD1XrtIbhcqMXH7jTYah8LsTGUsGeG5L
         jfuXpb6SwLn5FH8rYTYY0riv0t1LjJf1Gbk3jJvnQemNr74LsQjTg6gwNVFTa8VWikJQ
         Sqrw==
X-Forwarded-Encrypted: i=1; AL+hErEHwpkzLv7FqIEnszM2kDhvzOKM5BzjuewUTIEL96aB7Mx+tiJbIKWDA3lxJclj7U2f60cW9L1pWH90Ijh9Am4W@lists.infradead.org
X-Gm-Message-State: AB4q+uHbgfVsdZhHACJqM2KO1FM2ONJq8rhZFeiN41JnYgGlfUqeO8qP
	T8lTOy32pZYIxvOXh0k7rUj/deon8mFYk0Nus8q1Vr32d+ShB3m+2Ugo9m5pCIhumm78+a8BOxt
	vWHABu7Kh8R3vqSp2MXoKdObA2aw02tg=
X-Gm-Gg: AZFdTZf5YK87h75uQ13l+kUwn8sYcGdEBxMl3DdWbXeZzRr8URaMHWax3WFZ2Fibiru
	W9BJ+/GiVjzjmeipV6c07zQbs25+gl5c5o7oy2raPTTnbrYDb4BLrO/7fDUFDa0m1LZgk8tnXNZ
	w/fn76SLDViwx2jjL9qm4MX+f3ILTYFbPlyc1T8wUxxTCEjF7B0701k87aESMfcRPrb8/z9vHFp
	g5oMdTj/f3HcWwpR84+MI9OWmakbaGUFw3Uoc1udJBFNQpMbNO2tpasasnrY9fc5D68IUY1BiEB
	sc49sjOqadPeZvplXpsDjMu28SyHx3aG3N0AAb8mpw5pmKOUAcL4V1/Z23HfpWBzOpDTvnpxZiJ
	TjS/vZVbb+sx3hqzqDHrG0oIDC+8Q74gvTgBCyQo=
X-Received: by 2002:a05:690c:6e83:b0:8b1:7346:f1a2 with SMTP id
 00721157ae682-8b7777fdce3mr13846567b3.28.1797166369171; Sun, 13 Dec 2026
 04:52:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com> <20261207-tweed-excretion-df315bcd8634@spud>
In-Reply-To: <20261207-tweed-excretion-df315bcd8634@spud>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Sun, 13 Dec 2026 18:22:37 +0530
X-Gm-Features: Aa3M54qsDsivLKZ0R-xL-YVMVH7-0PZvOcxsbCxCLVIlRlIdGLMngsm90yZaQ6c
Message-ID: <CAMFFDGi3TQcu_hVQ14oGzUjPEU4JUwvaz25jfQLXvvHeT=_2zw@mail.gmail.com>
Subject: Re: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
To: Conor Dooley <conor@kernel.org>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Shuah Khan <shuah@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_045250_649132_4CDF8AAE 
X-CRM114-Status: GOOD (  18.72  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

You're right. The RFC driver doesn't use aspeed,scu to control the
SSP. I included it for the planned reset and DDR-window setup, which
is still gated on confirming when outstanding SSP DDR transactions
have completed or been canceled. I'll defer the required property
until the driver uses it for that sequence.

On Tue, Dec 8, 2026 at 12:27=E2=80=AFAM Conor Dooley <conor@kernel.org> wro=
te:
>
> On Sun, Dec 06, 2026 at 11:53:01PM +0530, Prasanth Kumar Padarthi wrote:
> > Describe the SCU and reserved DDR resources required by the AST2600
> > Secondary Service Processor. Keep the lab firmware layout and window
> > size policy out of the binding.
> >
> > Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > ---
> >  .../remoteproc/aspeed,ast2600-ssp.yaml        | 35 +++++++++++++++++++
> >  1 file changed, 35 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed=
,ast2600-ssp.yaml
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast260=
0-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ss=
p.yaml
> > new file mode 100644
> > index 000000000000..abc9496f022e
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.y=
aml
> > @@ -0,0 +1,35 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: ASPEED AST2600 Secondary Service Processor
> > +
> > +maintainers:
> > +  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > +
> > +description:
> > +  The AST2600 Secondary Service Processor is a Cortex-M3 core. The
> > +  system control unit controls the core and configures its DDR window.
> > +
> > +properties:
> > +  compatible:
> > +    const: aspeed,ast2600-ssp
> > +
> > +  aspeed,scu:
> > +    $ref: /schemas/types.yaml#/definitions/phandle
> > +    description: Phandle to the AST2600 system control unit.
>
> This is listed as required, but has no user? Something is off there.
>
> > +
> > +  memory-region:
> > +    maxItems: 1
> > +    description:
> > +      Dedicated no-map DDR reservation for firmware and data. The DDR
> > +      base must be aligned to 1 MiB.
> > +
> > +required:
> > +  - compatible
> > +  - aspeed,scu
> > +  - memory-region
> > +
> > +additionalProperties: false
> > --
> > 2.47.3
> >

