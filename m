Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942E9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ylt2zxhf;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=treemwEw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=il/ffDdfu14D8zkMrh+sKgaveYo80BGkJo4jaVCKX+Y=; b=Ylt2zxhfp3G/1EQITPCWQ8VKpn
	Rwh/l5KsPymlooNLm0r+LTHKG9S6vxZNKd6zc/EXO0I4hxWDbD/WQDT3jvqnd+OxWinob1d9o2WnV
	2Pc79yb3LgZMFlDTx3XtOzZoFlhbICpHwzk70E5PwxGtgndWYaGmVaCDfM2SFmRB6iTjvjx5gioX9
	HZMUlN61F4ap+dN7w9qLQ3iQErt4L5J5aGWI/vUTxHfUyNkC3lUZmv7aWIOscXUcCKCjullVHL/I2
	tE6+db6OJLnsC+6tIcXcz2ivqfD1WckIPKt4smkQeSDHtdrDGnF/QTxrXz2WbILcfG+Wt1+PXJBge
	Rc08Sl8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXc9-0000000429w-0hvP;
	Tue, 29 Dec 2026 13:51:45 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXc3-0000000427M-1PaR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:51:40 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so43487505e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798552297; x=1799157097; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=il/ffDdfu14D8zkMrh+sKgaveYo80BGkJo4jaVCKX+Y=;
        b=treemwEwtENa75XO5De8PZKpyiixuVYxMketUumFL0QUzL4ZQ2naykL0wfwB4Y5xqR
         AqpswQUhumVHXpG1/WEyHGMTxoPp7c470wlcvndU67I//vz17zUqsAsY9a+Pj7nWKnu/
         71l2j2+lpCc7/pO1BQmHB1+kfcpdlivi8VgVE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552297; x=1799157097;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=il/ffDdfu14D8zkMrh+sKgaveYo80BGkJo4jaVCKX+Y=;
        b=zZHwIqKcM/8AS0qvUopFyy9LsFx+yzx3aztte4WkyzCWr90gVRjAl8Kfczt4hlSwlX
         hENpeRjQJo8BldH6cIMbAZsSsQoEbYAL6mHTsr9EsacL8dhi0hRbEGjIg2BFT+UctfY/
         Oxu1vACVUDi6g97bC7aeMQWfdVcOvt3Iw6nVHkm+s+yDYYuZaKobErPxfcjq3ueqUKoA
         p3IGcUgDL2BRMjkKCH6mq4K5KQezevX2a2nWiJGIDQKl97i0R1WYyt3jRl9qKx9J+RxZ
         j6S3E69vxHeiMzBscOV7ehWmHlz/wuInXjT3thM8WZEAZIPPee8yGBlTWU88eYgcQlEd
         ofaA==
X-Forwarded-Encrypted: i=1; AL+hErGHl7JFCaRnX8YMwxPT456JXiazCRZishm6iIVWnDurbS62wDD/qbzn3VQDyPMjVGqE+d5jdEnPIpYUywLhMa6m@lists.infradead.org
X-Gm-Message-State: AB4q+uE+iW5pWxQiuL/HQHPtPVbmN8kW2uQBESW7lVCQ5XOweYgF+Big
	vDXzU3fmvb3JgOKqg3oDGya4AC/idtmjw8ncvGAD1b8ao72WxGJw2oI3dGHMEXYNyKE=
X-Gm-Gg: AZFdTZcjFnb0bVNN2RerGaKp7hkT6X40Gz9Xq6B0ZVrSPWrFG9rz24oCMW215ZehysX
	+f6+SPWdQqvU/cQfrk0A7Q+xwjyBxXZc9Vcji4IvtgVIF0n49mNsaGP1Gqp35DSRk4Z1Cx61zGt
	s2g98K7MrxG2UiDJDLf0VgoZempV9JDoTJ6DN22TUqVOAHahqNxp+JVtGNIEE8fAmYguRQfn5wG
	57I9/m8Wask6osJzb+taO4U2Lc+h9ANvHULwzfiYEPXnJdjnulBJuGuKEKCHU31TyGTqVKGWDhd
	/GXVIljicpykqMI6FQ6X2ujkjimraHz4gAKkKArza37e+Nus0MxuLVkLv/b5qpvH1ZR6BV2jyWR
	NKDxedr8pBStXHLl80jtFoLCeeistSt+BHIKONfCfTxzHi8Jwuc00UyDA16vTyE4lvH0AMYQPNc
	VO3dLA7mRjd4AqQGC4xWM/vjt+FsmFaLd05EQUbbl5CJ9lQi3Mz5Jg/67yq4Ckdbo9Yb7yltxA9
	y3s5Vvm91+SokUpPkW4houSOrzxioUUEmKB2bgdC3vbRDxHBvFC1eUEYE9+1o9HbUQ1LYEENsL7
	5+lHz3jm0bJu1eM0Y1EwzSGTkxmcBvTX0pHLpRpTKeU3UR5hCF0/JsIdaS7PQ3wTheNHNXg8uHB
	AFRMm9AV0e8j0ccNbQSkvRVvuHBKkWIb9koHZnZrqA/TVAGfY+g01Voa2Evev7HRKOKN6x1GQyS
	vDxNAJKMQzf+PKyfX1FyqwUrvkh9dAiE9zLeNEobw2C28fT/NY7F842dH4R5Lu1HxIiKRJbESku
	rpoHDCCaI0XIpzfZz8W/aGsOljE/UU=
X-Received: by 2002:a05:600c:620b:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bdcf8bfb23mr387484295e9.13.1798552296737;
        Tue, 29 Dec 2026 05:51:36 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm660361385e9.12.2026.12.29.05.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:36 -0800 (PST)
Date: Tue, 29 Dec 2026 13:51:29 +0000
From: Chris Down <chris@chrisdown.name>
To: Damian Dinoiu <ddinoiu@amazon.de>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, David Woodhouse <dwmw@amazon.co.uk>,
	Evangelos Petrongonas <epetron@amazon.de>,
	nh-open-source@amazon.com, liveupdate@lists.linux.dev,
	kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 00/13] liveupdate: cpu_preserve: Cooperative kexec
 for parked CPUs
Message-ID: <azO64S3OI-mnSjC0@chrisdown.name>
References: <ay7Bb6ZNOx8ZN1ji@chrisdown.name>
 <20261228153516.79775-1-ddinoiu@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228153516.79775-1-ddinoiu@amazon.de>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_055139_399836_1817FBD9 
X-CRM114-Status: GOOD (  10.33  )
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Damian,

Damian Dinoiu writes:
>pads. Could you please give it another try with either
>-mbranch-protection=bti or CONFIG_ARM64_BTI_KERNEL disabled?

Yes, that works. Please could you use that in the next version? We enable
ARM64_BTI_KERNEL by default if the linker supports it so you're gonna need
it.

>The next kernel does tell them apart by the capabilities in the mailbox:
>it releases only a CPU that waits in its park loop with CAP_COOP.

That's not really correct. Every CPU gets CAP_COOP when it enters the park
loop, so that only says that the CPU can be released, but there's no
information about whether userspace wants it to be.

>I would still prefer to keep cooperative kexec as a release mechanism.

I would say that CPUs stay need to parked unless userspace asks for them to
be released.

I also would suggest syncing up (maybe you did already) with Pasha on his
liveupdate_cpu_preserve_arg plans.

Thanks,

Chris

