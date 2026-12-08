Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CEE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ixIo5O21;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHgZpdAV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=; b=ixIo5O21woYRxm9jn3iXoOulOA
	6dCrTpqm7dvFg14zOV4KKaulNXMIJ8uu96gTFFCkUuApIZdiZGdXbZX6qHa7TdnVv8JFOiLPfsQyx
	Mpi7aF05/tl27fEuARNeg/8yCUFjzl5ayR8Qeo7DUxKpBvphb1enaKojPfV/D/Pno9xt3NB5JjIAl
	D+9uTyvZoeirv32lJd7qf6c20WSPtnZbqbIW7gZP+8gsDMp4FQBQ9UnJSvrDenR7H4AHB8wC+i312
	ATuNwUKlvLjgKUV+f7S7eK1KQstx5m6ox62hhgVwXCeHY35Yw00zGU3HFhZHxY7IgjNKOIC28jcrl
	ZRBKcNxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb19R-0000000ABha-3D2T;
	Tue, 08 Dec 2026 19:47:01 +0000
Received: from mail-yw1-x1133.google.com ([2607:f8b0:4864:20::1133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb19P-0000000ABgf-2Xcv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:47:01 +0000
Received: by mail-yw1-x1133.google.com with SMTP id 00721157ae682-8b595601695so2587617b3.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 11:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759218; cv=none;
        d=google.com; s=arc-20260327;
        b=SVkon3YGWqThqIGtweECc+LONtJeOF0kTbfwk/RxK4uYUhSVqrIsjBOPwa3i0t99Ys
         fuj+mZYUR+yxjzvmwI6a0VxokKQbXRLtcGjXEzSYYp0PhNYRMGg+zXa8g6q5hvklbYR7
         L8GfIlDdy6PQzWtxzMrWc/kbFmV0H1MUg8i0YMKL+mV40W97dU8XSTANNCl/mk6rRsTp
         rOWXbPP6Qa98y0kzAO7UEBZ8ybMv/kwh685WUyFbnC6x6+N50E35E90jjJfHPiGlRlxU
         QgHHpRJFz1FmR8K22j1cr9fwCxiWsT33sZHcQpmmNXpTCkulj5UrY7s24l5nNqIpVqiu
         DSPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
        fh=TXX9YGwFE8aZep1Vjuh5txIMOrTAL+1foEXjWq7swik=;
        b=RCCTTiRm2Cv0G6Vo/es3gClJmMuI63B7YM7PUtjYB+Ts6ny1HY3sLgip11mCO2CDjL
         Xt8mLYM3bHlgC7jIoK4YBSEhWHNIYrZU28/MnG6UXDyYd+hz+q/dlWP+dXM2M5o+TucZ
         GjK3SaGh+VSA3V324ipc+17jL6cJ9sAumG1I+G7ssYOJslifYo+LXWMHbGuUgq3MTavf
         KYNsgfiv+dw3VcpIiHRbk4+7ftQ2N94PPVIdwr56v/S0rbqmJqF8QGuDJeoxn2kEnH0S
         pH9n+zwam3vetS2c4ZLXQRhfEAI47dgEHxSRj7Sz/Ppb+ulAVHueNCvUwfscFTVUUsPw
         Y3Kg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759218; x=1797364018; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
        b=yHgZpdAVWEKMu+mNJ64hnyeSNt05eZc2//2Dy48euKtJjJiEjKtNl2SO4tNWjlRhKR
         spQ2TXJncKhTjZZ07NL3Z/geY/cCyMNSlMW411+7xOFjbtPktIb5OKo00951V3kfuULt
         gPj+TMLqBK1H+uPv0lkMeR9jnviutNUry7pqlow8AT+ZPP4lPhrW6hYNOx8Gk6JA5mWf
         G8MgLh0ts3U2OCFNpZH/ctNdbheN5amu4UCYO0jCjPx6hAeZPg7P/xjDk42tjoskW6P8
         2RfXVsRCWMusJQg0JGo+K2YGCjjaLUW61fHgIn81fGttCxPCPwIZn1NE8hvuy5JweaSd
         ZhvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759218; x=1797364018;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
        b=AIs5+PAddCoyyNnK1rhTc9rGPj4pC6xnPXfXTzrUG4nTd2CLD0Znz0P/YJbR/p8gXi
         4RXDVsoDvII6ZzjTHsa5MpbVjRHGXulLYqy/sGK9vLXuu21U2FCNnWfslkcyQMeNexp4
         QGNBXAz4ZHcPAiQFvoYs8XIw8PJQtIqEDlvj/Q+iVVqmrcz6ODNVzXmPfQzgiuRdDz34
         s4KtfeBrwhU+P33Cvp/xiqgTMIT23oQCrRyus1gmCr5RnNOvMymjzCHDrUcBf9QthHks
         O22Ai7k4hABfNrsTb7evW4tSJW+SINH8vIRs0TsB3t9874RbNaxvBcsaozeK57pu/CVO
         AqWQ==
X-Forwarded-Encrypted: i=1; AL+hErF3bW9ek0NI4cLk0nvFTZCtUlFxgiTV2Ou+pmm0F+NhAf8p1CJfJj0yr1ErfhWw8nR5o85lhuLKe/fW7Bbi1wzG@lists.infradead.org
X-Gm-Message-State: AB4q+uFNOWI6naharSHS008ITHyPq/LMWteDy9aRk0rqPKmtt1Uk+W+i
	d7V1RuvhvbCQ+DUxfFOXK1UPPLVLpAtzR3+16nPAOFJrd7FjlRbX5YDm2hNofbVr+4fvoqmdWxD
	T+otdfTZYz18tm1PZ6dumFUJEH7hxmvs=
X-Gm-Gg: AZFdTZfip9qUP1B02QDq/avcDBkfRNQjNxLoJ3HILEaZH9uRaeN90glmsdmTKXV8RPK
	PbjhJS40I/WOa+nXE7Y1mjrawrtFSOzuugOigckK696pQ+7e3CGnT/w0Wt2wVbnWsRPhj7qi61/
	BWtqQuokA19e9qLoSXOYjQBSMUXaGzx2VWTJUnBVfkM7EVEpl/qwlyqhLCabby0zkWIr7djoI76
	luSvBmbVl7/G1vNsesVLPnOv7Zp7UdWqQBop/4Irqm571vqJ6GlnDfT4WfiKlCWXraXoyUOfDQB
	rfiu/iRhkVvlOcwIMRWmsLlOfYMbIGh5YfxUsj3Hmc1j3XEinIygsQXVUFxzwiAJxEIFUDGhfZb
	dTZsctMlzya0zF8nXxTTjTHD5cnQgEcKulzNANujsGPptt+1BnpJAzb0zp+hZFmpXYZNk2bqmjS
	eCCkzUpqSEJZVApTTavL4fkrlZsOjXxqtEkIPEsiRG/ZxQOihG0dHHKWECd3jTsx9cQtEBdeTTr
	xVvua6sMQ9Z5HcQOcYL7Jm0TA3pcGcBpdMIfQHyDw==
X-Received: by 2002:a05:690e:43c3:b0:67d:f3eb:9e80 with SMTP id
 956f58d0204a3-6802db2bdc3mr25212d50.61.1796759217631; Tue, 08 Dec 2026
 11:46:57 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 11:46:57 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261208-ankle-evacuate-9c03c9379d2b@spud>
References: <20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com>
 <20261208-mt7620-ethernet-rfc-20261208-v1-1-44b4251d6e6d@gmail.com> <20261208-ankle-evacuate-9c03c9379d2b@spud>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 8 Dec 2026 11:46:57 -0800
X-Gm-Features: Aa3M54rXTZ4x39eZdnc3I-n9RgwerwdRf9O3mGSb1mriM7CFplr8M8jvKeL5yXM
Message-ID: <CAKb52UTgQhgqJ1zNHT4=oib-rX_rxsT2-pBNfRS4WJ-WLxx5Uw@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/3] dt-bindings: net: mediatek,net: add the
 MT7620 frame engine
To: Conor Dooley <conor@kernel.org>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Russell King <linux@armlinux.org.uk>, 
	devicetree@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_114659_657207_EAA2997A 
X-CRM114-Status: GOOD (  19.19  )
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

Hi Conor,

Thanks for the review. I'll use maxItems: 1 for the MT7620 reset-names
constraint in v2. The common list already requires "fe" in that position.

Gleb


On Tue, 08 Dec 2026 19:00:13 +0000, Conor Dooley <conor@kernel.org> wrote:
> On Tue, Dec 08, 2026 at 03:46:07PM +0000, Gleb Pesin via B4 Relay wrote:
> > From: Gleb Pesin <dormancygrace@gmail.com>
> >
> > The MT7620A/N frame engine has a single internal MAC in front of the
> > integrated switch, one FE clock, one FE reset and one interrupt. It has
> > no ethsys syscon, and its MDIO bus belongs to the switch.
> >
> > Add the compatible and describe these resources. The single clock and
> > the single reset are allowed for MT7620 only. The constraints for the
> > other compatibles are unchanged, and they still require
> > mediatek,ethsys.
> >
> > Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> > ---
> >  .../devicetree/bindings/net/mediatek,net.yaml      | 49 ++++++++++++++++++++--
> >  1 file changed, 46 insertions(+), 3 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> > index 6bbd83c6aaf7..ef8e98f3e914 100644
> > --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> > +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> > @@ -19,6 +19,7 @@ properties:
> >      enum:
> >        - mediatek,mt2701-eth
> >        - mediatek,mt7623-eth
> > +      - mediatek,mt7620-eth
> >        - mediatek,mt7621-eth
> >        - mediatek,mt7622-eth
> >        - mediatek,mt7629-eth
> > @@ -31,11 +32,11 @@ properties:
> >      maxItems: 1
> >
> >    clocks:
> > -    minItems: 2
> > +    minItems: 1
> >      maxItems: 24
> >
> >    clock-names:
> > -    minItems: 2
> > +    minItems: 1
> >      maxItems: 24
> >
> >    interrupts:
> > @@ -58,9 +59,11 @@ properties:
> >      maxItems: 1
> >
> >    resets:
> > +    minItems: 1
> >      maxItems: 3
> >
> >    reset-names:
> > +    minItems: 1
> >      items:
> >        - const: fe
> >        - const: gmac
> > @@ -137,6 +140,47 @@ properties:
> >
> >  allOf:
> >    - $ref: ethernet-controller.yaml#
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          const: mediatek,mt7620-eth
> > +    then:
> > +      properties:
> > +        clocks:
> > +          maxItems: 1
> > +        clock-names:
> > +          items:
> > +            - const: fe
> > +        resets:
> > +          maxItems: 1
>
>
> > +        reset-names:
> > +          items:
> > +            - const: fe
>
> Instead just set maxItems: 1 here, since the first entry is "fe".
> Looks okay otherwise.
>
> pw-bot: changes-requested
>
> Thanks,
> Conor.
>
> > +        interrupts:
> > +          maxItems: 1
> > +        mediatek,ethsys: false
> > +        mediatek,wed: false
> > +        mediatek,wed-pcie: false
> > +        mdio-bus: false
> > +        sram: false
> > +        mac@1: false
> > +        mac@2: false
> > +      required:
> > +        - resets
> > +        - reset-names
> > +        - mac@0
> > +    else:
> > +      properties:
> > +        clocks:
> > +          minItems: 2
> > +        clock-names:
> > +          minItems: 2
> > +        resets:
> > +          minItems: 3
> > +        reset-names:
> > +          minItems: 3
> > +      required:
> > +        - mediatek,ethsys
> >    - if:
> >        properties:
> >          compatible:
> > @@ -473,7 +517,6 @@ required:
> >    - interrupts
> >    - clocks
> >    - clock-names
> > -  - mediatek,ethsys
> >
> >  unevaluatedProperties: false
> >
> >
> > --
> > 2.53.0
> >
> >

