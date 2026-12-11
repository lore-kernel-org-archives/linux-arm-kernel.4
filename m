Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1977606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fwNCldyW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NR+ojQ8R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d4WQ18BOIwPVxBWYFt56Zo1p+v6kYSApjOzJgFewhAc=; b=fwNCldyWDmWwgU
	LN4OV/6xYSp4u5Olo35pMwbH+pFeyXVCCHIEc3r94GUmvl/MG8g/MGW/ZeL9VhkC5LP/Snhrua15j
	zxqhkqKGaULUTtshempPIfe1KMurf1L2Uju7sYL1cx634H9tIdxhWNRf7fn8ZqneJ67xksYFtSR1Z
	GZgxELRmm3hfmJWUh5hoGtzq6fSVrjOR1oO9MwTTBRJEq1VphwcU+f8L6ot3Yybx0UBSEQnkXojYw
	qROV16xUKJMRVsxaXW81Fbw2mX7IG1RQG2LHsvM8gb1fcHWus/3YtTNBK30S8HJHffXcot0n7kFYn
	0y9DeWuTeOx0lStGdq/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0I4-00000000lJH-0IzN;
	Fri, 11 Dec 2026 13:04:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0I3-00000000lJ9-3GMJ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:03:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2EF2B44D94
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 13:03:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10F2B1F00A04
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 13:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994239;
	bh=d4WQ18BOIwPVxBWYFt56Zo1p+v6kYSApjOzJgFewhAc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NR+ojQ8R+pQQ2BXNcqQnNzaOFHYvxkmz0JRTzfSZ4UAanarvchR99QGdd/vQX+ury
	 5gbSb8dmru+8wqCwAGaT/N9dtJlg19q36dZX7pFkqlvb23MDZ99HNVunjCkPhXZPij
	 FkHAW5q8qB3HqWz+9fs1JaGRYcSuGofuH8dKFyqm+h2GCZeUDj3ACXB5P8GZKzGXQQ
	 LOMJS4BD5fb9za8hRYniF5easjr1I5gwZid73luDyk1KQh0voHBopBHLMP6g/UfIO7
	 1UGuKRzF9IGMu0ngtW0XBQiIh4Ks1NWSY6+zLjXIgFEVlDYF2AMJLmhz4JpisvAI8w
	 kaY34PBRC4Ccg==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so1030121e87.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:03:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEVcvnAS3ytiyHa9QEpuO143WycvIxU+LSGuL6QClo/t4/VuxBYV7T9WRnBSXWl/962Clq+sLiIjygFVsfT3VxH@lists.infradead.org
X-Gm-Message-State: AB4q+uGx8mwVFgiXbLf7Mqf6KhWXZzu4smzdF3XJCnD2kOpZi56Pw76C
	i1NS3oiFlEdksla/a9a4FcEbbf+57w/zhFSFZBKEytOCDOrvOMx4ci0bwsAwFZhOEssvVcdXSyv
	JQi/VBbMfgUuE6J098mftAx4LQWxdI84=
X-Received: by 2002:a05:6512:3d03:b0:5bf:d6a4:a133 with SMTP id
 2adb3069b0e04-5c505462defmr617476e87.3.1796994237807; Fri, 11 Dec 2026
 05:03:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com>
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:03:45 +0100
X-Gmail-Original-Message-ID: <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
X-Gm-Features: Aa3M54pGGhyBYiVdQyh7WpJdtr4tGi6wGTXKEKHLR7L8gIvBWxUmg7I6ZeM__S0
Message-ID: <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 7:26=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.com> =
wrote:

> The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
> PortA. The A523 got a DT interrupt for its unimplemented PA bank to work
> around that, the A733 would need the same, and on both PK is written
> past the end of irq_array.
>
> Number the IRQ banks from the first one that has IRQs, map them to the
> hardware with irq_bank_map on the A523 and A733, and drop the PA
> interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
> PD, PF and PG) then needs no made-up interrupt.
>
> v5 RESEND:
> - rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no longer
>   carry the V861 context
> - add Chen-Yu's ack on 3/3

This v5 version applied for fixes!

Yours,
Linus Walleij

