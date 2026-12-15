Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5D8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZX5kucNu;
	dkim=pass (2048-bit key) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=rL6XccIf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lEs6QsV15xh1zLuyWbyjN4pZIbjjqf6/iG+7syi8FMw=; b=ZX5kucNuD/Qwe8mba1EK3UDYDk
	ZDXFCQRz2rt+REkoZnhnYEr9N/GXED7y8m0unv8/yW3/EebF62YGv5uPkZa7U8icleomgVpA2nQxJ
	JpTypRbJ3Sm7OHHT5ETnAzlbztCh0UL44C3q6feRrJG5aNsgM4qvY84ticIomakI0pNyWiS+RdUrD
	Ah+qwzNm1kxJIp3GmFik222tbctnGuWonIkUfBuVAy5KeBfMJ6B3TgLvPBicCAt53epBZooaDNrpK
	DShfVtYvh15r2sEW/wzywq4d/2pxLLDp9ac/aZPw7YjJO3lKvj/mwjQnLsx5moCS5tIigE7vSBEfZ
	8eGx+ykA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWHS-0000000BGU0-1LGs;
	Tue, 15 Dec 2026 17:25:38 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWHO-0000000BGSr-1oeb
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:25:35 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c553eed3da8so145325866b.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 09:25:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797355531; cv=none;
        d=google.com; s=arc-20260327;
        b=TOY8VnW4SzWxXqUUoOpiIyXti1g75hjXaOTgTyZ3QOHcV8+RYwLqcTyGqjIk33P7Dw
         ZK7Fo0qgeJ5N5tj8LbgH15wqyUdrOtiM+MIuK5DCTLRhEiOhxhYrzFHNrGVr6z1RVPEo
         2qWe9Zit0q+7St1BUtaPY0+WXzl5ZpxF6y4WVMNV2rAZsg79tPGFFrwTd4o+c8JsRhEh
         e8PpKgzxq1nlG+rFxGRvfHeODsXiAFx6c6W1AbfHbu5ALl60+6GZZbtaDh92teB9Pgyr
         1NwNkD2EjRzK4wanlbRhaOvm8hehKqmbVsT4ucafTfc6D3X5Ls7MxXBe9vCaFrpZyTdJ
         vGHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lEs6QsV15xh1zLuyWbyjN4pZIbjjqf6/iG+7syi8FMw=;
        fh=oyAmo8c0dMf0cV+Ld7ChWpXOUsGFSJkaRDzSwIRNblA=;
        b=c0vdm8zr10iNojg/R5T0YsBbs1ZN4W18mRnirV2cPSZz54OzvnRJ8k11gm2L0LnNyL
         tiCFUWozo0Pfz68qCFd8dVRjtOHeWOKSXykrkXVSnWsDoVt5C5M6IcDv/c6X7BkSNg+k
         gc5QMybQp9AdC+ZOa5nmyvFrHp6a/2zlW2AufT5UDr21S0bxziAv8J0MoQP0uVoHirVd
         HEz8neSPJGum2/t5GkC1swvRGqhIFnKdhWY2ylqxoRMxDOLj/L6QYggRlbBIp55IRJ9K
         jqK6XX6TeGhbqNAgnZbtMkYJ2AEtffceZIEM2BqtkWLcMvgCZuczp9BdCfnD/jOb7Glv
         0Wrg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1797355531; x=1797960331; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lEs6QsV15xh1zLuyWbyjN4pZIbjjqf6/iG+7syi8FMw=;
        b=rL6XccIfXHlyUMCpO+fRHhGntoDcm4YC8cXRHJOtPwJL4VqOVFCVznFpk+OijhFoUN
         mrMDW4tI/xwont6vEGZwGHpiEGTBgHEE8ywf8duUeCHtGDp8RUNU8KkH+xr9rgxuOXq2
         zPaEBQd7sUHZ98Ki9gjvzwm8c3Xh0fpOfJy9kD0IRX+ytpOnZLmcT74InjSBbFP55vqp
         VGOf9R/qv6MV5grHMEkbnJ6tzDs7Gnsip6QBr9+SppATq6BMsm8wIkiHgqgBVbUKZLep
         f5MNeeyN8y7tKWHreDyee+Ycb7IBNitztSaGPCmfO8jlG8SphS8XTyMtc7L3Sy2xkpvJ
         30ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355531; x=1797960331;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lEs6QsV15xh1zLuyWbyjN4pZIbjjqf6/iG+7syi8FMw=;
        b=CovfPOavVAP7hDTHQZHb/3THuN+sO9qpaZORDQ++Vn/9CyPQIIACPRwAIGDsZzNrW7
         y8dbo+Qc7vdbr3pNo495JapFkfzupoHr/4HnoXGymYChQ0P7qogw1/Gvw+ARIs2TDha2
         lH5kzkyxqiKbg83xNMhxjHfdYzsvZzV4mYF+TLu9x/3i1sNNGmAHNv0tUe7Bz50bQD44
         GcEB0K6/nTNbZ8iZLV0YoYRUudHQtWmn8R69PC3wwx9w1O0eRp/P012iGGju96ukYGZc
         JEE+STuGdFuyCqJZJ0RwEAQX05z9ePA29lHL+yyat850e2poRC349GCcuMYyDvvPEJIl
         OLVA==
X-Forwarded-Encrypted: i=1; AL+hErHZtraQZPODsrQK2DPqhRx+Msujg42kcW0JfqHvtT1ZVfDMkyuIgeweh+uidyI/3iuK3xioQOyWw7mjLdhxI4MA@lists.infradead.org
X-Gm-Message-State: AB4q+uHI0GSN3l0HLHxmhTuCVhYqA77zdLGfPjWQSztbuFKk5mFVQzTl
	+NSbaJ8XVvBcZpwJC+E15d5vbX3Lhj+CbbtRtOw5BmrK1M1yWbpahGdR1liGQv93zxnhYtXLYFX
	KzetBP1c6B1MNaZX1/+36y1gnGxU7qEA9qVlWWsbhOQ==
X-Gm-Gg: AZFdTZeGy4ruxq+xgm9FUO2MXGm0boQCAHH0vFzbtgb+81S0mrk64sujx+E0p4WMh1d
	3NSeee7YkZFmIPla5YAapYQCQ80tQgru+jf/cgTaCBmMk4ttvzC9/K+u1yHECl/UQ7yzyxZtCMt
	L5cN5MKxmJfScxG/z6RsJ3+JJqElI67s+7O6uYgvAGXjSieLHeir2SfPmPsQwSntNQQEImk3ODh
	t4R9gnaWi7fQbqOewz2DqY83hCoSRlAXD1tIoDyZbXgmVcTWakSuVWFy7Uk8F4XEqmyM8rDgTLu
	pmff0jmsZiyG5ide2ukzb+AnWvqpUc9KezO4oyJ4yYF/VAmzo6UlsBdDoGznlFY+OB0pVGRPfrq
	lyulJXkGR/fOBRPXcBzImiOLmm+QLNp1jyZEUvcNBRc5tirKtn6NH1a9+EnRA451mbLJS
X-Received: by 2002:a17:907:3d55:b0:c55:8c17:3784 with SMTP id
 a640c23a62f3a-c566e2614c1mr32141266b.4.1797355530935; Tue, 15 Dec 2026
 09:25:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209153639.727669-1-pbrobinson@gmail.com> <20261214102017.132957-1-artemmartus2012@gmail.com>
 <20261214104358.138226-1-artemmartus2012@gmail.com>
In-Reply-To: <20261214104358.138226-1-artemmartus2012@gmail.com>
From: Phil Elwell <phil@raspberrypi.com>
Date: Tue, 15 Dec 2026 17:24:54 +0000
X-Gm-Features: Aa3M54qDPqY9vfW6jRJKazW-_IEOg61brldrlhOhLZaWZF6lcOjNmF8SPlCFbQ8
Message-ID: <CAMEGJJ1Eo5GRFG-y6U8_Q_eyOMJQN0fLd-Ux7ME_PY5x=aMYKA@mail.gmail.com>
Subject: Re: [PATCH 0/7] arm64: dts: broadcom: reorganise the bcm2712 dts
To: Artem Martus <artemmartus2012@gmail.com>
Cc: Peter Robinson <pbrobinson@gmail.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Andrea della Porta <andrea.porta@suse.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Gregor Herburger <gregor.herburger@linutronix.de>, =?UTF-8?B?TWHDrXJhIENhbmFs?= <mcanal@igalia.com>, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_092534_736049_FA63C2C9 
X-CRM114-Status: GOOD (  20.26  )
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Artem,

On Mon, 14 Dec 2026 at 10:44, Artem Martus <artemmartus2012@gmail.com> wrote:
>
> Hi Peter,
>
> On Mon, 14 Dec 2026 12:20:17 +0200, I wrote:
> > - The stock firmware (bootloader 2025/11/27) didn't start the kernel
> >   with my CM5 dtb until I set os_check=0 in config.txt. I haven't
> >   checked whether the 5B and 500 dtbs are affected too.
>
> It looks like the check wants "brcm,bcm2712" in the root compatible.
> With os_check enabled, my CM5 dtb boots once "brcm,bcm2712" is added
> after "brcm,bcm2712-d0", and nothing else in the dtb changed. Without
> it the board doesn't come up and needs a power cycle. The vendor DT on
> this CM5 (D0) has "brcm,bcm2712" as its only SoC compatible.
>
> The D0 5B and 500 dtbs in this series also end in "brcm,bcm2712-d0"
> alone, so I expect the stock firmware to refuse them in the same way,
> but I don't have those boards to check.
>
> The binding doesn't allow "brcm,bcm2712" after "brcm,bcm2712-d0" at
> the moment. In next-20261211 the only kernel code that matches
> "brcm,bcm2712" but not "brcm,bcm2712-d0" is the broken EL2 virtual
> timer workaround in arm_arch_timer.c. My CM5 doesn't reach it with or
> without the extra string, because bcm2712.dtsi doesn't describe the
> EL2 virtual timer interrupt.
>
> Dave, Phil: is the firmware meant to require "brcm,bcm2712" on D0
> boards? If so, should the mainline D0 dts files list it as a fallback,
> or is os_check=0 the intended setting for them?

Yes, "brcm,bcm2712" is the compatible string it looks for. It makes
sense from both an semantic point of view - C0, C1 and D0 are all
flavours of BCM2712 - and from a backwards compatibility stance.
Otherwise, "os_check=0" is your friend.

Phil

