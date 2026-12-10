Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E728606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=trpeJLza;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tnHDz3Bs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FIW7vlQvJpfX2R3e+MC+5l655D0v0Z/FMYgVfVYyVdY=; b=trpeJLzajJuGPO
	WHRVmL5PJp/4RwiNKjCiWVFWm1jy5uwJDEXItXwwVTEYSc/4dg/sckxP2Z5ME9khgPG/awX894SP1
	bKI1Xk1qrjGu9fvrmO/fjJikv1eFDPvp1fINLXnOCH0MmMQ2usWRUR7b1fjCUMHyQ+q6SDUFIRYnn
	HapkT0+4XP96M4WFY/oDOueAUO4IFMIk3Kvg9Ahb5GDULUBdDB5d1Tcfh7ciCvWKYAGgXegtQWFuW
	5caTSFFmjyQMJrle2cGO8ambNSjwP81NB2wxNSWOZoxGQFxvT20jftVyMVxu1iCZAnvE5nNCFnoz1
	zxvwA+FG/9Jjvh9NULEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeAB-0000000FF8n-00qo;
	Thu, 10 Dec 2026 13:26:23 +0000
Received: from mail-pj2-x08.google.com ([2607:f8b0:4864:39::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeA7-0000000FF6b-41KU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:26:22 +0000
Received: by mail-pj2-x08.google.com with SMTP id d9443c01a7336-2f45440bab6so3665795ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796909179; x=1797513979; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FIW7vlQvJpfX2R3e+MC+5l655D0v0Z/FMYgVfVYyVdY=;
        b=tnHDz3Bszd9VNsKaBCDkcvVysUIe2Hr3Seb6i2el2MmvgsbvnIex61OAffGFSfELZZ
         Kbxdu9oKiUpOPo6lCiCzaSNlEWfOBFE9aWovoTOrIBF8dncOIt4CHqDAU3EKqNlDPwhI
         Q5GvXUcIF5cviXKmaGxB7F1DuChvT6JEawo9IRJliu9tiI0G17kNmyd2X0/6uBuyJenJ
         y6wUAC8h5vP221RfDHccI35XfTchykbw5u00LdCyDkxjL4I6kPzG9BgB1+AHnr1frCor
         rHilFZgHFIYEgbmjJ8xvAcUke/VI5Lj2Zxa9eylXBkkYEGBzMxY/ih5T7SDU0PZnKWeU
         H87A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909179; x=1797513979;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FIW7vlQvJpfX2R3e+MC+5l655D0v0Z/FMYgVfVYyVdY=;
        b=1DcgIsiMob7AWF4ql0OQPzL41ujl81M/c6MT4AaWsAuG/KSsVt/rdm5hkP4sEjV3HP
         cfMESYAFIUlELHXT53eTMOJZP+IiHbWuGcUCrI0MRKdvKx9Wt/10f8FA9m8wz1ZVXJ0p
         boVxsl3poXnwVdJ38zkUVMLJLGw+1cXSR2OBjPJvdwaA6x4lpk8XuSeUZxjC8ifSbLNy
         5KuAph0Bs/ap9nPZSsdK0cihuRGuh3m9rQmtHK8+aMgpaOh9NSeKotJVvtKswvc3wLun
         Tl3gx2l5gIKHuA5mievpA52KRfGbAPDg9AkJC4ei33h57bs4lP/0NJePQaTw4RfFZvLz
         K5xg==
X-Forwarded-Encrypted: i=1; AL+hErG9sHVd8p38Eyx+elfIfXkewbn8T/jruEPtqdStS7ZEm1RkBhPY/qsiMdxYI7ptJkuqK4X1agJqcFlDgRZPnJcu@lists.infradead.org
X-Gm-Message-State: AB4q+uGY6TR3XiHwyi0PFXuKJUON/xHUtn2z5fX3jrFvP53KUiyY+5M0
	+KS2oKmDs37pBphtQkUNyYZ/YMXra1apWBz77QJc5H0z43xzAGPZYYUFTA0Nqx1k9talODtVQOd
	ue2osdBZx33itlg==
X-Gm-Gg: AZFdTZcwIRFuDBJy7UPkKEau1foul83QRsyZcCqYuJeS2H+73AvPpIvfCDlFs4aeyN7
	8VSXSMmxN7MBtpXqWY/s/NfpgB1SHS8Ic+xQU1RlQIal3w4rA+Xk2xvjivLa0fdi2g/cv9ysE6n
	H5+eInFYiikpOcgeuVtg5sLqJ/5KP+8bSKm5NECqPCKEimPY6NAleDvvxUxqHGJdanvlA2jug/y
	TcFk4N/sA9s4lLW34jsrr9hcLaKet9qsUsTL17h6oK8CRRTZ+AiPfUd5gTnxC2fkkUsCFposzwv
	U6RASVxeejv467gy5XB7doGbPhedquaEknniYlG884zyUwBl8L1OxoTglVLN6GbgRE4joQFT0s1
	dyg2uY3Nblmu3hnsv6cdfsws7MG38QU76CVmgH///KHllr5vrhx5GnmNLHVq30vGwAVrewW6Sqo
	kfOChasx91QDhVBeTAinyUkAnmBOkExPIRwarLYVx1yS1yHNxpkAewubxXRUekv0+Y9lT7WjiTb
	vo/f0ep4SPx6i6UbKT4fxjHZkVHxcKD1uS189St0T2xV8kFOqS16DvZDNLxCrfAtCH+QRnRCSGK
	/nW7hobR+L8PrB9IGkJYSrlx/NtJvI2nTQSovRx3520dbteOfqbwkGppYu+c82umYQOw2nVcr9X
	a4Pw9xahPTXqV/kIUaQE=
X-Received: by 2002:a17:902:f64d:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f42c3f6a7fmr57326805ad.20.1796909178764;
        Thu, 10 Dec 2026 05:26:18 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm40535125ad.73.2026.12.10.05.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:26:18 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	zxyan0222@gmail.com,
	rohan.g.thomas@altera.com,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next] net: stmmac: dwmac-socfpga: complete cross-timestamp on ATSNS
Date: Thu, 10 Dec 2026 20:26:11 +0700
Message-ID: <20261210132611.879197-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179690806643.3148.11454774743688410622@kernel.org>
References: <20261209121054.695949-1-jjc@jclark.com> <179690806643.3148.11454774743688410622@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_052620_432457_6E62AE25 
X-CRM114-Status: GOOD (  11.63  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Severity: Medium]
> The commit message names the commit that introduced the problem, but
> there is no Fixes: tag and the patch is sent to net-next. Should it
> carry Fixes: fd8c4f645496

Yes, it probably should have.

> and go to net instead?

No, because this only becomes a real problem once external timestamps
work on XGMAC, which needs the series sent to net-next:

https://lore.kernel.org/netdev/cover.1796744156.git.jjc@jclark.com/

Until then nobody has a reason to enable a channel, since no events are
delivered. With ptp4l sending 16 Sync messages a second with hardware TX
timestamps, no PTP_SYS_OFFSET_PRECISE call timed out or returned a
wrong device time. A flood of 5000 TX-timestamped packets a second gave
9 timeouts in 119441 calls, and no wrong device times.

> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch.
> intel_crosststamp() in dwmac-intel.c has the same structure that is
> being fixed here, [...] Does it need the same fix?

Yes, intel_crosststamp() looks to have the same problems, but I don't
have the hardware to test a fix.

James

