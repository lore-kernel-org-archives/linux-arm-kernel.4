Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52880606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 23:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zBWyEycA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMzQijRC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AjMfjWLx/nhypBsfa3TBtWfPvmOs7bWJdJfSFcAcWDY=; b=zBWyEycAW5AeIv
	rrnk4Kkpufl0cVb13L86+EhY+w7Qvm86yq+LBgUGLge5gLB27u5svgEwMM1p9VZWmI4lEmx7MvThW
	SEiTXoCtrS2Q1HmKtMY8KXnYk6io0huwYm/QLGWH0V8GC9iX2LgmgRuDajf/23PRiBdqYnbmozMVA
	VGoKlgzQd1ren9ibM1Nes3OlUpLjRW+soG0R5WjaLP+J6q7Xokv1/ChmJm8UQB8H5oFteE4mSMNI5
	HIDF4PtRr9+DDzYM18Cw7oe8QXpg6z//61AVsiiEZTevEhOsp8O6HMLQMW5siwFtXVkl99k0RmbvF
	E035TbRZVXeyc6GM+jeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZzUy-000000031A2-1ENK;
	Sat, 05 Dec 2026 23:49:00 +0000
Received: from mail-dy2-x09.google.com ([2607:f8b0:4864:36::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZzUv-0000000319g-2628
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 23:48:58 +0000
Received: by mail-dy2-x09.google.com with SMTP id 5a478bee46e88-387506f230eso66781eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 15:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796514536; x=1797119336; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AjMfjWLx/nhypBsfa3TBtWfPvmOs7bWJdJfSFcAcWDY=;
        b=nMzQijRCJumgZzE9xRbGgb1/Kkl1zScKjfnjMt73c9VxDai9KEpWldyY4jnb7qk/8W
         kYprZOIFjMBI8b2v3P41vQSwSKcMK3DQ8HYZfve+XedpwuODH+MgfCFK9zETqLmu926Q
         CCrr5w+F06zv04trLB4UeR+wvlXrRxm57n5PBJ6vY6rQZyI/4qNaFei41uZuua96IAUu
         TTUkNkNgbLmIFJaflPTsyRsqIaW971zenPG85Iyhwica408cZuHwGBuuEcHpyfWyjV+L
         p3HnvMqHYffzI+d95jUNkqzJX/TJLs+aJAnrpwD7MOxH70tpd0+nyHyOdksQKxi6MhRo
         6aLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796514536; x=1797119336;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AjMfjWLx/nhypBsfa3TBtWfPvmOs7bWJdJfSFcAcWDY=;
        b=qjRajZhDA/mEnFR96PiVAZEwPPRl+RomxBhH9M6Zzks8uDZTOEJpxF7AK0JrQsx3Xk
         1TogtWaK/h2/5RaK4tJ6hNRT033TzKdCZeQyULmTI14uy6m8se8w5Iv1ZugVGuQOCx/N
         xGO6sKQaOEmXlM3C4nTI6icwgqF/M4SCThaEnJbEHn9LXbr284afM8+D7mXPh02y0Gws
         pp57ukPHAFAbOG6QRTfQfdkkMmBze2wp7QwFdnqfIcK71UwdDHGxQcSJsAwiA/s3STr6
         rrHxZCcCVAvwXn4LO0/rdX5E49qgccX/ZKK8o7sfbkl/lmul4M7TsmX1BbS4zAAbkuQn
         AW5w==
X-Forwarded-Encrypted: i=1; AL+hErFE84lh1lofPyJlB/V4rrGlMJalMiTQZNyJqan2mVNM+Adspd4M4sqqIPSwi4IxzCrblxXkFCcO8x8Af2sH5GKn@lists.infradead.org
X-Gm-Message-State: AB4q+uF8Ec9R744DdCO+yUgcLU2LqdzEQgNACSxP8FSjbEIpWWCD9Ha2
	dk+8w1+kYRcMT0bmS8eIjotg/5k4AMko2j1zUpbtCkeBYoPbKLJCfQxTxEnj91jq
X-Gm-Gg: AZFdTZfP8GQUlzGqB8GFej28YOUkIltVqCtEBrcg0JHwNXwphKAMFAWIYkPfiQ/q0MS
	FJvq7EeeeCGuK4uhd8gcbFiCMlYpY2TQgBUkh8H2HQshPUZaAjtKdqr0wbBYfU+TIs8Tkkgspsa
	aQeMqko0Uvg9wdcW8nMi4cirWFtcdO84fgL/2xKexu6LqwtuF0D2VXweH1mPyrQz0jOK0CbI2/Q
	wQORVawN6hWtZXEH83ot0HbBcca2aGjw9TOcaXLR60UttXW1IlMk5oRsTW+i2Es8MZudLSuQlcd
	uOaKt0tDn8M1gsYZwULuSTvGYFz/GtdtBo293cCSM/YgiEPdqSaikJ6UkeXF/bJeYS+umn45cap
	ZaKIeIbOmQuCHNq6OuQAv8NtXMyZVz8syoyxcmWEE+cYvTkfDf6+TZw62aZ8PMrG2ikCFKg5oX2
	A5sFhBU/Eiic8yGyLC4GB0irCyz2EqnR3xi2JME6NO4Og2CLD2U4+Qcqhx/vtlaRZ1yNQozTU7C
	+hIqfMYb+8SE3oBVJOqOGoYl6r+nz7DvVRKkoFB+DyJq5hyrFalDaA8quwmEWPLzUR/i2ux3Bpi
	di3pkppjP5u5DlfaRs0ublr2+3TBCptgPli8AhoCrJ+I59zUNzMXkmA4X5Nt7alxslOmwGpwXay
	xC9n9DXrQ1wrtLLokezr1oen9NtYFde7DKAfCDG3wFBlVcgPniAwI57ZT1u/6GSzmkP5m0DRZoQ
	ecg0eT0XZt4sc+PB3sqejm91nUmPWoZaI=
X-Received: by 2002:a05:693c:811a:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38751fc26femr6339556eec.1.1796514536301;
        Sat, 05 Dec 2026 15:48:56 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm23776402eec.27.2026.12.05.15.48.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 15:48:56 -0800 (PST)
Message-ID: <6e65b544-ac64-42b4-a204-8bb2ea0008a7@gmail.com>
Date: Sat, 5 Dec 2026 15:48:54 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] soc: deprecated platform removal for 7.5
To: Arnd Bergmann <arnd@arndb.de>, soc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Russell King <rmk+kernel@armlinux.org.uk>, Vladimir Zapolskiy
 <vz@mleia.com>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
 Andrew Lunn <andrew@lunn.ch>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Frank Li
 <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Daniel Mack <daniel@zonque.org>, Haojian Zhuang <haojian.zhuang@gmail.com>,
 Robert Jarzmik <robert.jarzmik@free.fr>
References: <7d052ff3-6d0a-47ff-a1cb-b7864ad2c248@app.fastmail.com>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <7d052ff3-6d0a-47ff-a1cb-b7864ad2c248@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_154857_550873_E2274652 
X-CRM114-Status: GOOD (  21.64  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Arnd,

On 11/12/26 07:47, Arnd Bergmann wrote:
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:
> 
>    Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
> 
> are available in the Git repository at:
> 
>    https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/board-remove-for-7.5
> 
> for you to fetch changes up to 273a6e23f66433952300d1810b5274786e7e4a25:
> 
>    ARM: at91: remove samv7 support (2026-11-10 22:18:44 +0100)
> 
> ----------------------------------------------------------------
> soc: deprecated platform removal for 7.5
> 
> In the 7.3 kernel, I marked a number of platforms and features as
> deprecated, with the plan to keep these around for the LTS kernel.
> I originally submitted this for 7.4, but then retracted this because
> it was unclear whether that would be the LTS kernel.
> 
> Cleaning out the deprecated platform code has turned into a larger effort
> than I expected, currently standing at 300 patches, with a lot of them
> still in need of being split up into smaller ones, see [2] for a current
> snapshot.
> 
> The first series here removes just the bits in arch/arm/mach-*/, plus
> the portions that directly depend on the removed Kconfig symbols where
> these are trivial to remove.
> 
> The parts that are not included are those that remove architectural
> features and device drivers that become unused after this series.
> The RiscPC platform that was marked as deprecated is left in place
> for the moment, as there was still some discussion about reviving
> compiler support for it.
> 
> The LSI/Intel Axxia platform still has users trying to get it back
> into work order and will not be removed as originally planned.
> 
> Link: [1] https://lore.kernel.org/all/20260701212353.2196041-1-arnd@kernel.org/
> Link: [2] https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git/log/?h=board-remove-7.4

This doesn't exist. Are you planning to push the final patch set there, 
or did you mean to point to 
https://git.kernel.org/pub/scm/linux/kernel/git/arnd/playground.git/log/?h=board-remove-7.4 
?

Ethan

