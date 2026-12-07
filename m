Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276FD606A681
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=by7+otTs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0/DJ3jS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IAppJ7u+LOoNpTq8+f99VQou2ghuPMbNcf+m2V2JEyU=; b=by7+otTsQTtGRTVjRBfqtpoues
	q7Xyc4jmEB94iBzWC7guEIyZBG3O6pHobFNXmCljvnpk7n0RJpuR0jBeVU+R37M0jHkBYgbCtTuUR
	wVlcF0op2dV75dL4n2mO0mujVVMfrkv3ZSwE/y7vxES8YlJ9zdvBRg6r06u/xOX0dJFd9Vft3ifC5
	NvL4HDyDM58+Q7BSu2kASlOOK7hSMmBYyeYil/Q2MgwpLPTLyGjp3GbaISNolk5ILFNgHui+hTvXA
	DRM0pYhxFVUg2/C8YULumchOh2tRXgj9JZUZR4yJ7DOOII7RcUlHmbGuPDf3LIg9Pl1ZXrMhDCEOq
	SVwCLR+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaacK-00000006A6q-0VVC;
	Mon, 07 Dec 2026 15:27:04 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaacI-00000006A6E-0leX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 15:27:03 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c525b413cceso559690866b.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 07:27:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657220; cv=none;
        d=google.com; s=arc-20260327;
        b=tBWdmL5ZfrwQegpSWgsA3oz9UrY3E9xsbzMWXxTRi1rq2M5N1Dxxr0s4JXYwW+YxId
         0I3Pzou7/LagUT7lUJnLinJSrA2+YCHSmS2MqvfKS/bWrNT4MEQf9vWCOvq+KRNautXD
         jK6d/kQKtiX6kdmFkMxFORYY22d/6hWlLWoL/xdTmemCX9FnKcRy4dJ+4/wBQFyRSjsj
         iLl/qONt+714g5nPMls7thaUoMtd2MiSnwKPopXXJmGUnB5lmAvXb8Thu01B+Hn8vvMa
         rV4hSdUeoWoMQ/rP94S9On5Rgk94EuDnl6hNG3oEFB6wPH9zSFQAnf+dCS4++GHLchf9
         3Ktw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IAppJ7u+LOoNpTq8+f99VQou2ghuPMbNcf+m2V2JEyU=;
        fh=osCoPW37oHNz2am77dtZzftqAdB7TCAZUxn9dnr5Z6Q=;
        b=In1CWcme/5eMWmvUWbkFpglaKAlk6hm/odUh5HFzQ+zG2xF7rKW3aTWcTjqMUUKNu1
         019MYNh34VXR6GvZb4vguBHEmX8UZDUaDnb7PHv5SnJFUD29E39vfXS6fC39MtfY6NzA
         VhA+C3WUiWE+SuKQDRjjAQOIEBljYfMCt+ir0O4C0/iYuVfBPiHO97iEueJxggPE8c9o
         pKjldPV7TdbLq2oix1iS53q3vq+1+v9vvbDLjg7PcsiU3oBhRch35fGYBM7o1BKba+Dc
         9msCrMvk8rNCnxLUr5WPKKpd/GfpC8GgJLL9A9rVB9jxVY+XrmL5Ngy1ZcJXxBma1FGq
         keeQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657220; x=1797262020; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAppJ7u+LOoNpTq8+f99VQou2ghuPMbNcf+m2V2JEyU=;
        b=d0/DJ3jSFGi2SNFgfF27K4GlT5xvZM318QaxRQmM37WcdjPLCRtHw6Ikq5a9s2Bgo/
         +lcdx02drcG6H9XYKfXrwEQljEFJ0fdVE8NibKiXDmdU4HAeSPAaeEQMpLPnIKQ6uOu/
         +Zx5mYNc77LqIkFAkMQLHMbtcskA+Kk8ET2GkBBgsb5w+vzoKkJRZUkhvZMMgosqcGNb
         yjr4qXHNd95kH4DbPFJZWCItLDGkk6Irch4kG6FaSwXDE0xYIozRJrzNrT2rMCK3f9RN
         EStBohQbeFS8j+W5ZroV/21mJoMVAkEXZXKZcSoyujD0DV6FyNxGSEpKB6gE9b3WwZKB
         N03w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657220; x=1797262020;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IAppJ7u+LOoNpTq8+f99VQou2ghuPMbNcf+m2V2JEyU=;
        b=A4Z6IKjOst6/JFUrs+rqCR5j316Kjt0wuOh0+nDdpxhjN/Pr/LaTzA0TacNlBrz/MR
         7Oy42WLu32K4uRhYKNaH+A1o4CrKSY1B7TKq6da5qQ5/LLKKzWl4ITHmQzGSIf4w7Omd
         qO13mHO1BPeIKdoOMWQGib2xUW+7M03BylFeqb2Dp8jMHelv/4ZBzRnVQ8d47YeyyRjN
         OoE4C9+zoBLR0anIETBnkzUnwnIdM/cW9S4wSPSxJTcGDdfEQ3pnQRz8JGRDsIpps/pY
         eiElfXmF2lrHHWEcHxhRRt2a74P9T8JdZkR5D17zC/XW7XPnlNTSi/3XjrB5qfiV2Kpl
         RJAQ==
X-Forwarded-Encrypted: i=1; AL+hErFxXidvsVeVuaTto1utnqHR4/yUKzbaDQTJqARnxMlKqFKQU1z8SxZMSjDlf3aq5V+IWQDPzKm5wMlG5Dgl6MN4@lists.infradead.org
X-Gm-Message-State: APuU4Z/sjE2SiVwLoc/Usn9Mm3t8Ww01qfdWUeIMWbL9KLxK5rTZQ/wv
	Vfz7caz/LM08RPAijWUJe2Sr2m6iRQMqZHDZRt84HhE4WwP2DIBoUfYvZyYba3ZT+I8KtoylmvQ
	S+A2venxZTzvudzNKtIPjihK3Fdwg9/w=
X-Gm-Gg: AZFdTZfi+oElgc0OCZ3v6v3L1mrb1vzlfzQdelYZLNcugC0emQVARUugGtLmkv6KGQ+
	bJcKXi7tyk56SUopbMcgyOGoNwP8BULWOpo75RH2QaxU/B2D/etZ0DzymElnxHNsTYlfLWvWmvE
	4zCYp98bg4DU/Aj3dUj6YPFmAN3uOO3OJBEtf0ayOCVA7YULk6d5fCvtWtFTvE8+cMlNQlOwq2A
	qMNDcl+2JGpnXt+hFyebuOdcL8/QR6p8a7O9l0WDBrQa62zj9nDzOgiH+7jFQga2EM8vG3mn1VB
	mMyiTvYKe8cUS6w7MZa16dwzZ28VaBS688tbnxkk25ByAnWJhcoV3dbGlCfjwOUQv44RzH6OM3y
	ovbzzr2fV7Iy56R/lYgx0T0jglpGv77vUOQiPs0imA5E+rDtlvtwGwcQIBgc=
X-Received: by 2002:a17:907:790b:b0:c41:960c:8c62 with SMTP id
 a640c23a62f3a-c52625b552amr683441366b.30.1796657219582; Mon, 07 Dec 2026
 07:26:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128095254.358131-1-william@wkennington.com>
 <CAP6Zq1hd+6c+Nvn6jO25G+oarp=b0PFApcJi+fT3iLzWUVTiUg@mail.gmail.com> <20261204231358.3790643-1-william@wkennington.com>
In-Reply-To: <20261204231358.3790643-1-william@wkennington.com>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Mon, 7 Dec 2026 17:26:47 +0200
X-Gm-Features: Aa3M54qWX0BvWmhNrmk7jw0UzWCRbmL8iofe0VNsLiJG7TnQ248MnLfobqooAyw
Message-ID: <CAP6Zq1hPUQcZGuwqWm9Sz9rMAU3==yN6J7a+66=OVBcemFzd8w@mail.gmail.com>
Subject: Re: [PATCH v3] ARM: npcm: Add CPU hotplug callbacks for kexec support
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>, 
	Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_072702_237983_4EC0D48A 
X-CRM114-Status: GOOD (  25.86  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi William,

Thanks for clarifying that kdump is the main use case and for testing
v3 on NPCM730.
Please include the kdump motivation and a short summary of those
results in the commit message.

Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

Best regards,
Tomer


On Sat, 5 Dec 2026 at 01:14, William A. Kennington III
<william@wkennington.com> wrote:
>
> On Thu, Dec 03, 2026 at 08:17:31PM +0200, Tomer Maimon wrote:
> > Hi William,
> >
> > Sorry for the late reply, and thanks for updating the patch.
> > What workflow are you looking to enable with kexec on NPCM7xx? It
> > would help to understand where a normal reboot isn't sufficient.
>
> The primary use case is kdump. Even for crash dumps, kexec -p goes
> through machine_kexec_prepare(), which fails with -EINVAL on SMP ARM
> platforms that do not implement CPU hotplug callbacks. A normal reboot
> loses the crashed kernel's memory state instead of letting a crash
> kernel boot and save a vmcore.
>
> We don't need regular kexec over a normal reboot in production; kdump is
> the real motivation. Rather than resending the old v2 WFI stub (which
> leaves CPU1 stuck in kernel text and breaks CPU hotplug and full kexec),
> it turned out to be straightforward to hand CPU1 back to the boot ROM
> and make full kexec and CPU hotplug work properly.
>
> > Have you tested repeated CPU1 offline/online cycles and a kexec into a
> > second kernel that successfully brings CPU1 online?
>
> Yes, I tested this v3 patch on an NPCM730 board running Linux 7.3.6:
>
> - CPU1 offline/online: 20 cycles before kexec and 50 cycles after kexec,
>   with 0 failures. On each offline, SCRPAD transitioned to the boot ROM
>   parking address (0xffff0218) and CPU1 came back online cleanly. (An
>   earlier revision of the ROM-parking path also passed 200 cycles under
>   load.)
> - SMP kexec: loaded the same 7.3.6 kernel with live /sys/firmware/fdt
>   and initrd via kexec -l and ran kexec -e. The second kernel booted
>   cleanly with both CPUs online ("smp: Brought up 1 node, 2 CPUs") and
>   then passed the 50 post-kexec CPU1 hotplug cycles.
> - kdump: loaded a crash kernel with kexec -p, triggered a panic via
>   sysrq, and captured a vmcore cleanly.
>
> Thanks,
> William

