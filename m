Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47585606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 08:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dEcNMsuA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BG97oMav
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nXOGZkEuHxPNapBj0bGTJynhX614S5xcncoMZbDi0Ng=; b=dEcNMsuAB6DbXI
	GPYqeoOUjJfYO710XSY2hm0oqDbI8DCQctndRhIz50hpfOXjV8AX/c0VLPWntnBUIBCbN0ElhiCrZ
	iM37U1PS8X7eedIg6UcfHTojoSnovpGO4aZ5F+7dDaRdnklrDkqmxZ8ao7/cZDmZf8AumL1ewpKCI
	6JJO0INOjSexxkNDF+Cj+Q0hesWdMQnHvn0FUo8WFX7XLi+uAswluWjmVAbyh/aWJTWQZOoEXjJWf
	eLcLBXI9AhNcjrKtHYmUjm99oVi7WWKnD/Rn8Wn3Ma+MhLDf8BIB8AJKNl4xGHumJBTauPFQOZteB
	gPfoZjWNjqf4dH+NSt3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Fj-0000000Ds0w-0WMy;
	Thu, 03 Dec 2026 08:33:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Fh-0000000Ds0o-37u3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 08:33:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 11D7F45138
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 08:33:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D07621F00930
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 08:33:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286796;
	bh=nXOGZkEuHxPNapBj0bGTJynhX614S5xcncoMZbDi0Ng=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BG97oMav1Z+bPca02aZqWRTTuzy5XOwmt2PWdmvBWsludgLLkRTyCYLG3qFYLS+m8
	 0ZsoBH9Bn+YdqQC8MGN+w6t4SfH6krblIiBO8q+jvZlkiDXNZuuuCvoUgJTxIUtS9d
	 6rH1Ww3oMNX1MH1NAsMUNoxjjEMvA95r2Y6gJ6A6CtzGkTzIdmiVQ3wyGugsDOgBwE
	 qrR0fBZVZHQ64TUPOVy9jagKWVYwE6jilChRMk5XQ9dRbm2LOGwiuQXBB/GZgHGnuh
	 9XffEl2U8o6ylMSMpRsSBwDkMs7FfUF9ERO/fhZA2RhGzm4Uk2CuJV4077HmO6fJ1m
	 9DU81lqIifiUg==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so135865591fa.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 00:33:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEiL0i5Fr3IvAzYCjKpXB58oOM3hG76OHYL6veooY9RCGIF8W8oHfWDLyMVcklfxSi8066CDJvu+5rT63E9opBt@lists.infradead.org
X-Gm-Message-State: APuU4Z9VMxUrJlYWThgANds0Q6RAMm+T/p5XMe0NJIpmSCwaxGlXjY1b
	wobhINc9wOVUvpSwh2rbnuwzS7FGPhZ9C96WGX/nCseEN8cVg31fOOJ+dHlUHTTJxt5+m5DHKWI
	Lfkhu8FyCwryv+ezTTrDCMozy5j5MtFw=
X-Received: by 2002:a05:6512:1193:b0:5c1:57d3:efd0 with SMTP id
 2adb3069b0e04-5c1bc80fd63mr12170083e87.35.1796286795561; Thu, 03 Dec 2026
 00:33:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-almondplus-offload-rfc-v1-0-703175c6340c@gmail.com> <20261125-almondplus-offload-rfc-v1-1-703175c6340c@gmail.com>
In-Reply-To: <20261125-almondplus-offload-rfc-v1-1-703175c6340c@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 09:33:03 +0100
X-Gmail-Original-Message-ID: <CAD++jLkMSKSUe75hnaUfm7OcWiHJxcDJ9M2H-TW15gh5di2yKQ@mail.gmail.com>
X-Gm-Features: Aa3M54qs6TD_yIsrxitpTYGFNFfn_sPVRNWewOA9bc71rnkFKR-CFuP3Hoe31QE
Message-ID: <CAD++jLkMSKSUe75hnaUfm7OcWiHJxcDJ9M2H-TW15gh5di2yKQ@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/7] dt-bindings: net: dsa: allow the QCA
 four-byte tag protocol
To: filipp.dunsky@gmail.com
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, Simon Horman <horms@kernel.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Russell King <linux@armlinux.org.uk>, Christian Marangi <ansuelsmth@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org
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
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fil,

On Wed, Nov 25, 2026 at 9:50=E2=80=AFPM Fil Dunsky via B4 Relay
<devnull+filipp.dunsky.gmail.com@kernel.org> wrote:

>      enum:
>        - dsa
>        - edsa
> +      - qca4

Why should this be selectable in the device tree?

dsa-tag-protocol is documented as:

"Useful when a device supports multiple protocols and
 the default is incompatible with the Ethernet device."

So when does this situation occur? Does this device
*really* support multiple protocols??

Yours,
Linus Walleij

