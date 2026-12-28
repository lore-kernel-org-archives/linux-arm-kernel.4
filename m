Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58FE606A683
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 19:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=klA+4HW7;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XmNxEgjN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=; b=klA+4HW7V9VE+25e+qdyzc+R+S
	g9q0K++flPlwgpkdxIERNgXf23jvTnYTbwjJnHolu2dkVut2SfuFr9oPHtGGilvPj9wotaoaaLLGR
	92ujbhQgJTPyfCXH9yEPUEgg8H8boXAHqIYmQNr2frN6+oXUEFPSJAPuu004Uey/nQCBNjisozFxD
	vDzWrXUf1/dcBcHbyj1SD5x1pYrA2AuPgoQL6fse4n34B8dcaOQdwOMjABB44ArNr0sxSrTFcxCMo
	uKCUsDXgXJLM1p+eiWtPIPNt0CCKe4lEYdYt9w9wXbhXeCTs8F3M/+mrv9v7euYYausn8ddwTz/hR
	YyuUfdFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGRJ-00000002mBS-2MOl;
	Mon, 28 Dec 2026 19:31:25 +0000
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGRG-00000002m9k-2yW5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 19:31:24 +0000
Received: by mail-yw1-x1136.google.com with SMTP id 00721157ae682-8b7d5547177so45985967b3.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 11:31:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798486281; cv=none;
        d=google.com; s=arc-20260327;
        b=GYxUY/a1JIUFHn0IgY4Kh6L9C3mYuaTTTafkr7hTr+cZVPNQWed4NCcMAwdvRDdoHr
         bqsBpKgfEo/FQQG+8Yj4TScF4Hx8OjuHprM2Oei5qO09oU7zK1vxXBTcesE9c2i1EVgq
         g61cQIYXMZhysV4zYHN2cnOSWkzIPDQu71jriqtrlfUng+sSQ7PUCMAAyLt7LnrpQU72
         CyMZAK52ngta9Z2cy0ZLyf6NEmCXTnnulRGRRuTSJujTWUDIHpfv6JWtaUcO05iIqv3o
         C9DHJQIwgpNVZMUaq6fw2fcWu4h9cdzeFAsixkGCT2H875uAQu2fUEirY5ToT25r57pj
         QsBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
        fh=CXyZ/WHNqkKrq8NKqJsqgW7mckHQmfneebX0hiKk/WM=;
        b=NV7ioeGtd8XRQG6rJ3G+zxyR4BTo+hpuCnHMVsP1fVqrYWaygLMj3N8XNziLguWIw6
         j3K5PFy2hP0b2Mgf4e+i2f/JxMauNSdgjA9EhNhNUPAOCnp/33PyNtka9V8vDhcCr3+p
         H/sUzfAFMFuX6Gai0Dx5IwBEcoqJ4pUu3YRbBoyHZo9o8/LMoym2GRG/DI/TJjm9nx5z
         IvptwNseGQcCGATCG3kjtqCK6nA2QKrXqac9IbL5nBkOaPVkyWbyHzT3zIhmteZptBLC
         iz/XHXLSmWOa4YK1aTF/oyB4FpTTl65TYKMFfzePAbpMETYcZoleIEkB2Lt/KRcfCwSf
         ocog==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798486281; x=1799091081; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
        b=XmNxEgjNRpoBX0ckeWS6FmI0g9uAOousP2zA8ot4EycEnAQkDwcNOOaV6st2e59hFH
         s+LV/KO0seIQ5OFmk/1kPgjgo6ecNmWX6SlGTqi83J5TZkNCLfjM4V2h4w/LhM3qD0vz
         C3vHoFnmySahEX7XgVkQQHVERIl3CxvNnE61Op0h8iFtSoGAvymBFL4cYewzjTeUBshc
         L5bxAFv+uptJNU59hOrCjkOG5sAX2qrGtTPH+1wwpYuGaXE92syGMDBknCIfcvusfPcM
         /H+cQaHwlfJN12YcfTSBdnzmyYFLbswTdF2vHvIjptaPKwtgcWp3G74bmyGZIKLlWRiC
         TA1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486281; x=1799091081;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
        b=FcMCocUNJxCKS7PeAzw3nBHzVHGtT/l0lnC46yr3qyJ3VFHRDbW6Xt5JL3HqJgA+ky
         czTyZxu997QVfHukoQ16bRL8uKlv8ohAsRkPoQ1np2hxiyO3+znPGt0bqSQH0iZFrlSe
         Ge+a1JLr3wZMoMvYJp+UWKGocoeY2KRqWnjQe3sUVwbY2CC9jYoj0TIRQGBv3B/fZwCx
         K+Z5EbdbtMuxKwAehUu/EBa9QXpVEMvIiTZDgMM+B4LXlfTbr48u9kT23ddbjA3iUQGr
         QbKxY6KV2gTRro9qpqnTFvBxzdGe0iPj6inQ/X8owLAyvNDrWyyurQtqNgsZoD0+5PKf
         pBOQ==
X-Forwarded-Encrypted: i=1; AL+hErH++6zlgmzzMY0xLjWDgnXv58e9R01A0iflkMjoFFxnUAL8DIGU7ZV4Kvh04PuMwAE8XUMtZAXbPHr3XiXoxx4n@lists.infradead.org
X-Gm-Message-State: AB4q+uGQUlAt22SbimMu1TzvFRxNPZvxd3cy93QHkyaUTEEQ/ocqvbZX
	EdFrL077m5taBFF9whMXFZHvjNRb5aQWkw65yP2RCoqhYcFDsHVCGGUsdI2g4Uj5oMpxKodr/vy
	HtiCZtBPTdgXrm9xh96l8veuaNvE/DrGayGR6mBGyFQ==
X-Gm-Gg: AZFdTZfPCu8z0vVHNn11WXPqVtFhvMZvUlZUK0qh2NhSvkY3glHPFkbZ0A9qiBtIseI
	5MOEZM36ZC4abTqCLu7t+eDrcRTwo5u4GS2hqptm9u/YrMIQ3wshxof6Ul3NFOX0UR9ZwC5aGyt
	RH3aLci2KgoBsbVqLjpqyFWRgz65JBpWQkujx6MGpE3misJDqb30YYaPahXSrIZEKzofIzVCRXT
	31Gg6eMIjFFvtmnz4iCvuWtl73IWKPdDONE6/BPVQgZvjJNCa32/OWjaHTxT/xQYye2rsNOZac/
	Ysa16JBenDleV1oy5wHO0Jfezm8fhDphY/TVBaa9U1sZgw3U7d3yyL1yBwuBM+qrD+EPXvcTv4P
	FiY1CLDGN/cvxSRNwvEX1iK6OWNX7gB7PQILUY3VE7zZ6Ra+Vp5h575SYRW+cwYakf4VbP0L1Yn
	wEOLv4bszgIJVKLsc=
X-Received: by 2002:a05:690c:7108:b0:8b9:4c25:4ebd with SMTP id
 00721157ae682-8b94c255108mr22776627b3.20.1798486281266; Mon, 28 Dec 2026
 11:31:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com> <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:30:44 -0400
X-Gm-Features: Aa3M54oNv7HKafsVPKXrIbUIzG5mN3-xk4-Ny4D6d5E8O8yXUOxtsf8pVD3pjfU
Message-ID: <CAPGwodp8xgVNJ4CpCMYE2eVLLXzshSpb1Sww_3-qs3r77wEvXw@mail.gmail.com>
Subject: Re: [PATCH v19 7/7] arm64: dts: rockchip: enable the NPU on rk3576-rock-4d
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_113122_771871_4C8A074D 
X-CRM114-Status: UNSURE (   9.74  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 at 01:31, Jiaxing Hu <gahing@gahingwoo.com> wrote:
>
> Enable both NPU cores and their IOMMUs, and make vdd_npu_s0 the supply
> of the NPU power domain.
>
> npu-supply is set because the binding requires it; no driver uses it
> yet.

If you submit a v20 for other reasons: This would be clearer if you
were to state that its use is for future voltage scaling
functionality. Otherwise it raises the question of "is the binding
wrong then?".

In any case:

Reviewed-by: Daniel Drake <ddrake@baylibre.com>

