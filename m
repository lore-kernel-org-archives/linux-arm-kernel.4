Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4055D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 18:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W/rYG5Ar;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=og27Gh5p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Smubty8gqNKhiJyP45hcLc6geit3m5IOHA33DgXQQGY=; b=W/rYG5ArPvRODs
	dJR2jNO3omndOFvoM7gO3ECLlJT465UHOgyRwSYdhcyfTDfsxr6G+AvVTGaazJRSPQ+R4CUyoh3l2
	kSMabQNULK9+RYXgtx7Mu8ZQVHFPAS7Dp7ai90UWlhHR0Xj9KGRdRP9BMWrDlohkL6+1LCoaQO/j7
	cj+KvWe8fEcPpYs8so/JSi9Z2JwAfPqwDlGydQ6ZZxeabfMi7ErbVA7e43VyCdGLRIQ3VPf46ugAQ
	fiKIrGn+BCX+dh9bgChdVNe7OVNJ60PkTn4vgc6Zapss0XgQbiSZ5Rkz3DQ/ge+Y3aNYAb91N72ny
	KX6sOukGNd75OvUUKKPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgn7H-0000000FaFU-0Thq;
	Thu, 24 Dec 2026 18:00:39 +0000
Received: from mail-ej2-x05.google.com ([2a00:1450:4864:34::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgn7E-0000000FaEq-12uV
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 18:00:37 +0000
Received: by mail-ej2-x05.google.com with SMTP id a640c23a62f3a-c5991c018beso122241466b.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:00:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798135234; cv=none;
        d=google.com; s=arc-20260327;
        b=J2bzDpvuf05C21NO9BBTc+1WrtQ/fxbMm0G4gisixm/d/uFkinUBRB85JkoH1uspB+
         clC60S9GwG8wlzrXs9us+fdO9ZxKlbHZyp5oIGTxfXVlX7ddPQnbCa1w0NhDbjD7OsSe
         fJTG8Q2XeUdcuUBJL7Q0rWUt4+CVMfMAnvFjy6/SVfJZdzP3EXAbZu39isC/mD8eJiCH
         9fZyS1WHUc946+bwNQe6iKDgDj7w+jtrcj63h3GwldgMP0PMAmlHp2AZ6CC3sNNg2UTs
         NY4DHJZBHyivu5G+uABtfA1OJvS3ZF6/ESqO2TNHPGgvWIZsWb+PJTEDB0PrNyqj0FbX
         EK1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Smubty8gqNKhiJyP45hcLc6geit3m5IOHA33DgXQQGY=;
        fh=pI2ZUrExczNddWg/RpmVFHiOn8zst5ZIgpVqxmwswro=;
        b=boQpyu4aMC5eNQ9GeWueYxiGuUHI9rDONjuRr2YvL52dvONjg94OJIhy59LK2A/uuC
         t4NSHB/0n0MNvBc0LShyWWLkZD2KSYE0lLsLLJujUHlf3XOMDylOPu3h379nkEbba5Uw
         2jpuHpCUyntPAmTy59sZkwLmYAepFhk5WjtiY+X5Az/u23wy8HDw4qdBagQvOd/wDfMf
         1djLGSSm08lTVkTEoS8nri3jGbTkWP5mjv8Zp3sB1lNFnmpRvQdTjcwXJG0E6iGNL3Cc
         ALTY9aN7Y/CjyocEwFW3xgTXV/Y5Pq1cmcyG3J8mfM43ERIH2jpg/2KAXqBifJt7LqlU
         s8jQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798135234; x=1798740034; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Smubty8gqNKhiJyP45hcLc6geit3m5IOHA33DgXQQGY=;
        b=og27Gh5pOuCxb0zYnRkLAuMAXLmPiTzAVJ49BS48cO+TZxZAV4AHiGJ5HxVxgXVFcS
         tEXt7wdooTXPtAGz8vBxH1RMvmmyaoSSVObjuFYSU2702Mc560NLmrNhM3YTSfd2nO6B
         fGGI8OT8vwmLp31wwCZH6lHOY+5ltWt7FstsJUvD6kpSfLNueHSE2kz0L7d/QTyxPfvP
         IvNR5OXNLenSrlmzZfWwdiQSK6TkgGCpwf9FsiJmJEeCyKO9ZnZGnBM8dq28sQpsmI33
         2BLBxDktnzBaa9gSzHPCg5Izppp7WtBiPO1FvRbha04UEIjwB4NzPTNSotFMj2unt/UJ
         uVtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798135234; x=1798740034;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Smubty8gqNKhiJyP45hcLc6geit3m5IOHA33DgXQQGY=;
        b=ifcgWH+uWALiMhYS1LpGiyHY+05YUh2EgsSesad3g+kv7HZH6Jobt1xKA7ZJjAXxuG
         k8hKw1diT2I/HetnSJHRQz6silMTgdoEM0vFUrdqqqXHmwnYTZdY531y45uUJcfO2n2Q
         /ZoS7D+DpBEuT/YRUghByuqRknoLlnR/l4wPLwf0xKEcGlXP7VkSW33pObSDFNXFfXVK
         luNSFnOKzYRWMJ6EdWG0Fouot7HRYAGHvDyP7F4z3OQY8SzL5xjZBuY+zzk71XM5898L
         I8XVeUzz94XuX6q4rn6IKYRkNgmX4Ed2+L1Cbc3xrtcQV+pc8H7f6BBRSIgSMVnMojcR
         VGLA==
X-Forwarded-Encrypted: i=1; AL+hErGFWFpd920yDdsJ7q6Z2Eg5PAHxRSUpdHZ27C/9tuVaVz2FhSJdDKOH8GYCEAO5ujBSQv4vGVSxl7OfaQKT00uT@lists.infradead.org
X-Gm-Message-State: AB4q+uFFyN3g522fzddyr0p7iIHueTosTXl+4l/5JDEJagTluoAF2VFh
	GgkFGpS2hSIPIpKZEC2CW9ZgEU2LUDcv/CJxruq6h2xm/L84/TRxwbtM2/wPqPbJrwySJAqqXQe
	vYTxUUh+U080Nyci491wcAHrZZchQ+GU=
X-Gm-Gg: AZFdTZfovjNe9F6fkfydh6sAoipm4n39922Q3Ibp9dTdtx85O4KoPDYF0Z4KHIle5Gl
	A82HFQZ2Mjs/PrqX2wcb6x5ytd9LsmDjycEQaVq5DKETtIlhQ3pmKIzunJBh+befdxgHtarRqY2
	Tp9tLDh82xCJ9tFemKRUifmJcNYtKnH9H0VpotqW3/+ztt+zHeKkFF9zoyqnosgTQofA7MZBROZ
	vBdOijOD+y+/QodGz4XvPvaFvJzmCL0x7WiDwgAlxIPI9To/cWV9+HAU41DN2RK/Y+UcbZTjy2d
	b1F7tQAX37CmD5Poj2XFWj0OZIFifQR5XJ4vzw8VlB9yQO9v0lFo9T9jrCSNXj5Tl37LCa7hIB+
	f/rzi1igAWCOGC3M2dyW8gEm9lP3X2mhVtVN2P8rywj1Pgeyzh/CUM0xqNCreZpsGs6b1IkDoVB
	9mUXSf9m1M053fn3jJp0/cjxocW71KZfkDtAs4McJYwz6nsLgOUSJO+w==
X-Received: by 2002:a17:907:3d15:b0:c59:890d:92bb with SMTP id
 a640c23a62f3a-c59ea811a9cmr597112366b.27.1798135234012; Thu, 24 Dec 2026
 10:00:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
 <ay0l+bar8oBmrjYD@GRAPHRT> <CALj3r0gCXHh7z86+ujJrSdc=FuDmJgLgN7CYK05iCuvtiKH-gQ@mail.gmail.com>
 <ay1cwSvy4QuLQ1nA@GRAPHRT>
In-Reply-To: <ay1cwSvy4QuLQ1nA@GRAPHRT>
From: Coia Prant <coiaprant@gmail.com>
Date: Fri, 25 Dec 2026 02:00:23 +0800
X-Gm-Features: Aa3M54r_2uPAYhJ5LJ9BcU2NHP_hyZqWZVgF-PGgtg2hWdsbVfAg0lojJuxJn44
Message-ID: <CALj3r0jWCfPFyHQmS75OVH778a4ovDK4=u0mxjnpuKqPTRGAyw@mail.gmail.com>
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from PM_GENERIC_DOMAINS
To: Marius Dinu <marius@psihoexpert.ro>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, 
	Eric Dumazet <edumazet@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_100036_327439_360E0B22 
X-CRM114-Status: GOOD (  16.95  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Marius Dinu <marius@psihoexpert.ro> =E4=BA=8E2026=E5=B9=B412=E6=9C=8825=E6=
=97=A5=E5=91=A8=E4=BA=94 01:56=E5=86=99=E9=81=93=EF=BC=9A
>
> > Thanks for testing on RK3288.
> >
> > Agreed that RK3288 shouldn't build a driver it can never use. But for t=
his
> > regression fix I'd like to keep the change minimal: just drop the selec=
t,
> > so we don't pull PM_GENERIC_DOMAINS into RK3288 configs.
> >
> > The "don't build PCS_XPCS_ROCKCHIP on RK3288" part needs a conditional
> > select in DWMAC_ROCKCHIP plus a stub for xpcs_rk_create(), and that is =
a
> > separate net-next patch rather than something to fold into the fix.
> >
> > - Coia
>
> RK3288 (and armv7 in general) is practically abandoned. If you don't do i=
t
> now, it will remain like this forever. I hope you reconsider.
> Thank you.
>
> Marius

I hear you, and I don't want this to sit forever either. But net only takes
fixes, so this patch has to stay minimal: it just drops the select and
stops pulling PM_GENERIC_DOMAINS into RK3288 configs. The "don't build
PCS_XPCS_ROCKCHIP on 32-bit Rockchip" cleanup =E2=80=94 conditional select =
in
DWMAC_ROCKCHIP plus an xpcs_rk_create() stub =E2=80=94 is not a regression =
fix and
belongs in net-next.

I'm not pushing that to "someday", though. I'll send the net-next patch as
soon as this fix is picked up, with you Cc'd, doing exactly what you're
asking for: keep PCS_XPCS_ROCKCHIP off RK3288 (e.g. restrict it to
ARM64 || COMPILE_TEST, or gate the select in DWMAC_ROCKCHIP) and add the
stub so DWMAC still builds.

Also note Heiko's point that the real RK3288 breakage is ROCKCHIP_PM_DOMAIN=
S
depending on HAVE_ARM_SMCCC_DISCOVERY; if that becomes
"depends on HAVE_ARM_SMCCC_DISCOVERY if ARM64", RK3288 gets its genpd
provider back and the picture changes. Either way, the "don't build an
RK356x-only driver on RK3288" cleanup is worth doing and I'll do it as the
immediate net-next follow-up.

If you're willing to test that version on your Tinkerboard, that would help
a lot.

- Coia

