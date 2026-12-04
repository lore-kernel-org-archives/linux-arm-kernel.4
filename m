Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52FE1606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=adU4mfy9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9xVOxy0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4ITQHqdPRxjb9HJqRcF4INtoLVy9qxakFWUC0jqj7Vk=; b=adU4mfy9lZy4Ia
	DRu3dMEpCoM1LFb8eUlCaLWvc4EsWIefXP0AsfYc8Aj6TQ/hnaivqjjlK/SL+xpaNjs2ElQws//v7
	XF0vBC2sxOnDNa4PuKpmEQdbhkvFbHZSJQy1z7Qu+Orc7ah/tIpvvAx/b7cViNZ9ms2hkNsFNGetd
	MKKJsLVlJoc7mhqDSOMAGDLNDgQCD/VPgPqcNea/kFGXusVZFk6f1z7WYSQMIQAgm3q1nRuKF/tVO
	r6TztP1WTOOE8E9/8Esl11kLnG16BiUoRRetJ0hYWMq/LU7dh0Hs2oKaW7MkcnELYkvwTt1zxbvlj
	QtRRM0b6F/KWhL8NEPEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQbZ-0000000HZjn-3SyL;
	Fri, 04 Dec 2026 10:33:30 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQbY-0000000HZjG-2GBt;
	Fri, 04 Dec 2026 10:33:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 948B062D11;
	Fri,  4 Dec 2026 10:33:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA8E1F000C2;
	Fri,  4 Dec 2026 10:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796380407;
	bh=4ITQHqdPRxjb9HJqRcF4INtoLVy9qxakFWUC0jqj7Vk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=I9xVOxy0MOoa8jY8eyYN/A7P8zjyZT6RPkvrW19Fhq38odaLFmjDxObfzpvtZJyga
	 WFXAThKskJGfHRQPc7o+Rny2uC0TMYvAPMm2AtXsWtEwiArSsNM4dXP8UKLKuryENA
	 8j4Zip0Ce6vgkH5SeoeeYsa2Z/4p8VrBmKyS/P104DOanQyjXfVDrrGebLMIyNesJC
	 m6cWnj9x9vhQKwVxbRQsyE3EKvsfl+apMdjbeYPT68pVZd0ZB43q6PhwNtFLovOk3p
	 1uj7d6CTP4vnUHRqCIVpXuBZImlNGwRMnkRBMS1MCoKFKFz7CfVrnVLcW8K1R2LvAN
	 VwTt1ajJlq6gg==
Message-ID: <dd16168b-d95f-4cca-bd53-65267210db04@kernel.org>
Date: Fri, 4 Dec 2026 11:33:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] clocksource: Drop the inclusion of asm/clocksource.h
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
 Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>,
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org,
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 sparclinux@vger.kernel.org
References: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 04/12/2026 à 08:26, Thomas Weißschuh a écrit :
> Only x86 requires asm/clocksource.h. As the generic vDSO infrastructure
> includes this header all other architectures are force to provide it.
> But on x86 all users of the header already include it explicitly,
> making the inclusion from linux/clocksource.h unnecessary.
> 
> Drop the inclusion of asm/clocksource.h from linux/clocksource.h.
> 
> Also remove all the now unused architecture-specific files.
> 
> Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>

Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

> ---
> Thomas Weißschuh (3):
>        MIPS: vdso: Drop the include of asm/clocksource.h
>        x86/vdso: Drop the include of asm/vdso/clocksource.h
>        clocksource: Drop the inclusion of asm/clocksource.h
> 
>   arch/arm/include/asm/clocksource.h        |  7 -------
>   arch/arm64/include/asm/clocksource.h      |  7 -------
>   arch/csky/include/asm/clocksource.h       |  8 --------
>   arch/loongarch/include/asm/clocksource.h  | 12 ------------
>   arch/mips/include/asm/clocksource.h       | 11 -----------
>   arch/mips/include/asm/vdso/gettimeofday.h |  1 -
>   arch/powerpc/include/asm/clocksource.h    |  7 -------
>   arch/riscv/include/asm/clocksource.h      |  7 -------
>   arch/s390/include/asm/clocksource.h       |  7 -------
>   arch/sparc/include/asm/clocksource.h      |  8 --------
>   arch/x86/include/asm/clocksource.h        |  2 --
>   include/linux/clocksource.h               |  4 ----
>   12 files changed, 81 deletions(-)
> ---
> base-commit: 13ce64b722d15fc70ba54dd5d4bafc99f2a1bc11
> change-id: 20261203-vdso-asm-clocksource-066f9c12d20d
> 
> Best regards,
> --
> Thomas Weißschuh <thomas.weissschuh@linutronix.de>
> 
> 


