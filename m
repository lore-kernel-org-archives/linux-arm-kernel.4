Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE76606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4xH3kN2l;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=gPAmLsN0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kJ8+UjIh3VsPDTLnD/h/S6sCdM2mn2f7xnc/HJHCnNs=; b=4xH3kN2lC7FPS6
	Hlc1aXUdmdDXIAAGIaca+2JIgmnAjbaE7rWQ0pqwGyrGEPWfUbU8xNJZF7x2+sKr7vYxAsIwIyKbm
	5Oa/dxwpciwoNylvvlzN5stU1mZkI9i/l2IKotxz8YTj6D4/AZGJxG0BNvfeOYrZtsaKt+t3q9AAD
	i4+fLB4MLAMmLHUqM+gG0P2aGfTPZx25namzLAuUt/X3VObzV0sxetnMYjSjO+altzRDlKxM63jJF
	ms0wTYGnEEADPm2Y+nB1vxWa01Gbc4MBCO6xToJql9n65KxCJiGEp+wKXoO5FQuZWhQBVBN2YZPas
	IfClSG+CXT9MOGOuqxQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIRp-0000000CE3j-15Pn;
	Wed, 09 Dec 2026 14:15:09 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIRm-0000000CE2o-2XJV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:15:07 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c554563b826so201383966b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 06:15:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796825703; cv=none;
        d=google.com; s=arc-20260327;
        b=jPElu9ZyzwljXxw79omOI/5ZHn38y35+rWB9lCtjfxMBUGLdrME1x6upJwIUTlZA+7
         dr0snN/Tsx33Rd5dmcgmbZP4mA2TdPhjdjLvstM6MIo377aKWdQtXoLiBIai04FWSh15
         3+n8tvA4VWly9I21dmfDc/JGK2B/vhIgBn5eQf3wJLQkpv+CroUlMGw79brlkC3YE/EG
         uhuqwMLoEoFEy+X5RjSNJnwBI/tQUbxc/rIXiJFvNpRpvlo53g4ln8MAtVvKO3oAeW/o
         /xfi3dBQRFo9JBVcHMrq66dHSc5fJwTYt8JWFDh7Lb21IC9LPz9wXjqerVFjhMWMILhN
         MjZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kJ8+UjIh3VsPDTLnD/h/S6sCdM2mn2f7xnc/HJHCnNs=;
        fh=Fxnb5q3f/GQPZTdOtnvFXTXhZ9KjkoUZBU5vhROPw0c=;
        b=r9t039zJQ3hHNxRckoNGwrLkzqGDl5nmf23ZXYZgQjbIFl9DKoEqAcErngYvCzHTao
         8aownbkwvafUBd5IJp1s8gHI4QUjPjNq0s9ptwiFrmhVmCG2gP5NpSFVkqEQlddKEnBr
         +oEPvcdCj8MoGephp8KUPPABwQPmPeKIK7kalB3JLH3u5P88yT+9zTTl5BuvdmlLFKwO
         Nm8SANLNMOeVT2wpDzWYipmgxbnY+MbDIBscC8Aozyrlv2pZbtXuzxaAYf5NCWKrUnKc
         C6ggiDdfTUn1F49l/mr1+5WcQ8ICARSzfoR4vTCVCRsrKEeFmkaAJbYIDAqosFGWzecL
         pjSA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796825703; x=1797430503; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kJ8+UjIh3VsPDTLnD/h/S6sCdM2mn2f7xnc/HJHCnNs=;
        b=gPAmLsN0/2szFI5Bju0IwWuhig6PJ5iLebSGuCYs9nCwYaWc6eIhou4z46U8xLXnjI
         b6tmxTFDHgyt6r5RFSS3Gbd0ZWzOsF71EYsYGz4S5XW3xOo31utsyvBTKzlhId6MIi5a
         Yag7s1JsFZB8AV0ERlJt/ppemM5vyuVPFIfdOkXb+3+6BbK+AIE4lHjytiyeXeZ9jt46
         dt5fx0P5YsQXiZVuBDIXSSOrNv5HbHPcPWszcfrgDtThnoLN9O4ALTOSv3n1ic+aB32P
         jjqCiwuQwOYBeR2xSPAjjS3Gpyldnc0+TVzKlBSagel0UnRBFW3BmBnDTMBxH+/N7Fht
         eaQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825703; x=1797430503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kJ8+UjIh3VsPDTLnD/h/S6sCdM2mn2f7xnc/HJHCnNs=;
        b=dxkP3abHcQF2+kXJjcrbzH/xfzG5/p4Jg4BgSZwPJEwFkvVMzV1M8+KR2ODq+y7zkl
         hXIK5y9pXDUAgKGb8sIAhJIOfJxB4yadEddcqC0f7WVpTz7dIt2Nn+VN7Z+NrRupZ3rE
         kU8aUpurezK000Bdj0NZJdlM2ykA922/Ak3Zt2UU4TbTn7xUbiJH6xpL4lJ00CNCVD+4
         0m1GZV35H+0WXs1B8DISy4gUBP59QNrJ9alX6vOqUJeXFcRKlfKKlHsP7Pb4m1sBTgTH
         sySYnnt+rd1gp8GGFwEHNqU0DEZyP+zxZKFPv3pYB1OSM3FeJZbG905oXhyv1ZalFRuw
         5Mqw==
X-Forwarded-Encrypted: i=1; AL+hErEItX/3az4tFlEZwgHEseRKKZqUCtg5EUbl0UpeinB96AjYTXPokIl8AVEgANltFW8wkS0efmnLLkSIxFe6EYpO@lists.infradead.org
X-Gm-Message-State: APuU4Z8Gb6Ytej0xuB0jeWJhgawsKx18kwoNml+vEiqx4hyp2NNgFv5B
	lG8uENbOOkCS1R7ne6ITIaU4t0KArsb8oCDPKpJFxGX5DMFDV86tR7pyWV3AtLVZGtdyJuy1EB8
	pNGo+koJgmfR1PsFnBZPbWB7MqyoEbpIsviX18DYidou14kZO6NW3Guc=
X-Gm-Gg: AZFdTZdeIjsWiDmBptC9Kwdg6jK3yEsJxRKVoZOtgd3L2jMw6lG24dyQGv2pWyjiwAk
	+N7qsWfkbDQCDMa96YJfKxP1PnLv37P8h8h3sIv002HUqApPOsgtyaOWnF751tIkt6TVm9ZkJJP
	LvDzC5PeG+0kq/f665puzCGCQGVmev5Bjtwi4LfXIggtXQsMNmO25reo2ZB7eOiVZe9rXOUdUSB
	ErreNqAbRxUfrLmxbXww6r75RWxJf+EewaFweVNhRJOXm1Wy2xhU4HgmiOu2RIsQiDGhytceQc4
	tLDCyWG7Wx5buB6asmyL54rrNGvZmimBdt0sXfiIdGK4mkBV2AupcFKstwEgHrdBKS/eCrxWLFy
	T+weswrW6L9kpM15l4plcm2L1Z+5v6Q0AL05puoMzBlGEAqiWcwPnnAjmuRxUPz2mf0PGMw==
X-Received: by 2002:a17:906:261a:b0:c4c:9abd:7373 with SMTP id
 a640c23a62f3a-c55770c5d8bmr300556166b.33.1796825702988; Wed, 09 Dec 2026
 06:15:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net> <75099c13-4118-49e6-9c60-c6142e0148fa@bootlin.com>
In-Reply-To: <75099c13-4118-49e6-9c60-c6142e0148fa@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 9 Dec 2026 18:14:51 +0400
X-Gm-Features: Aa3M54of9sFUxbX1vFMv5s3G_yQtKJwhxCryslZI2wdLY9RW5jTFjwEwmXApaSs
Message-ID: <CAKTNdwF7QKfU34QmBvm9Yendab9U0eoetqfO2KbhX9Uh7op3hA@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: dwmac-rk: Stop the DMA on shutdown
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_061506_686358_4B75C07E 
X-CRM114-Status: GOOD (  19.79  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

On Wed, Dec 9, 2026 at 5:52=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi Alexey,
>
> On 12/9/26 12:07, Alexey Charkov wrote:
> > Close a running interface on shutdown, so that the GMAC stops its
> > receive DMA before kexec hands its memory to the next kernel. Do it in
> > the glue driver, as it lacks a .shutdown callback and nothing else on
> > the platform bus stops the controller: received frames otherwise keep
> > landing in buffers the old kernel had posted, until the next kernel
> > probes the GMAC and resets it.
> >
> > Don't rely on userspace taking the interface down first, as kexec-tools
> > does by default but not with --no-ifdown, nor an initramfs loader that
> > issues the kexec syscalls itself: on an RK3576 board with the link up
> > and LAN traffic flowing, the next kernel then fails to unpack its
> > initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> > frames sent after the handover found in its memory.
>
> I'm wondering if we should generalize that for other platform glues
> in stmmac, this is generic enough to consider putting that into
> stmmac_platform.c. Let's leave the other bus types alone, dwmac-motorcomm
> does its own thing for example, but it's on PCI.
>
> sun8i has a shutdown, it would call the new helper + do its own shutdown
> thing.
>
> Can you implement it that way ?

Sure, let me give it a shot. I can only test the Rockchip part though :)

Best regards,
Alexey

