Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9405606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kcz+dO0p;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iX4H3gOZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M4G37f89QA8/+cCn+OpN7gHCQWtvsIkPUorapJsmymY=; b=kcz+dO0pupj0+I
	qbEprVazOdUNO5kCj/3qHf6wNfPN8I9XE/XICrvu3JpZBzbf7aTlLsKdZnc5Mc1X0i36WHb25ifdH
	CEo0ult5l23G06B6ztd6IcDyksZ8qCLF6vdrARgk6Pn9EcyWaPfbOhkpFl7VDUNW01XpUvraBdbzF
	JdCV2r1fUTLvvOe+I3xjze7csjZYdOo324np+6JsxXwe7PbebO9baPcDUA9RUpN4MyPeyaCGLRe3t
	OKTuXGw1/qC0DoNpnn6VkF7tzCPCVW+Wf8R6HSAu9icsSoUBRa9ZbwvKzc5czF1Bp1RM/fVwi0SBd
	roUa8NLilLgUEmBRNceg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf6C9-00000005b51-34WG;
	Sun, 20 Dec 2026 01:58:41 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf6Bx-00000005b18-2aBH
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:58:30 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so1930362a91.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797731909; x=1798336709; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M4G37f89QA8/+cCn+OpN7gHCQWtvsIkPUorapJsmymY=;
        b=iX4H3gOZLcdQA7ORJxg579c5gGv3Xk/Y+Q8Ke1mGuShIFBU5kHBzwJ2bWCQxwJJBVy
         7d2YYn7g2ILnkIvtVEuux7DZx5wjU3xqlBIladyfwieMloOI0Sr6PTVA7JvEQmfjV187
         WYzMOGrUNBwtcMrdSGvlaylrkLHBTc+WRW28GRd/xrFOF1cexmNKSQsS+DcZbjBGNmy8
         piKz2H7jFDRvzc9XIQpoXiylouTxeyOU4Ju96zO6REd3a6XyDMT3kY9Th7+YIWam/CdY
         xo6KuKPqvMSVIV1PEad7LJfZ60s/RkZUNX+5E6cTY1uTpsd6KuIIAVux3ayTEh8tamNV
         wgbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797731909; x=1798336709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M4G37f89QA8/+cCn+OpN7gHCQWtvsIkPUorapJsmymY=;
        b=HNTO13vtJGghoCqrY/WcD44yk9G2rVJNqYPbL3BL/IGtXT4u5fbKDHzdMCw/44D/NV
         AsrN01ndN/n7IpkMUAgLp4rH6gS5EPF2L/vS9EeXg9gbHhV8iHRlCSAW1LwwSDUUqjq3
         XMXFuKw9TTZ/GSVneTb9BNqylui4E8q5+N2CRB4EMs4XN50FXtUvH4o3QtapPhUK2oAh
         OUUiDZCtNIT7kijd6C7Q3fGLoEtukkja27eUT4UoBRs8TqlebFkX5VnFoMpmPCtZFQwQ
         Nk0AvZ2w9ezKHIA42jvdMr3wVg2rLKa9/j1I1oDmIWvo9/JMrT9u6AvcJ2iKX+WngSFL
         i3HQ==
X-Forwarded-Encrypted: i=1; AL+hErGMus3lesqZeyNlEvkyPYext6pkXho9Uk81Fr6VnEe+imSApVG631Q5X54xk5VeF8gKQqfFFCgylUMOi4DZXHXS@lists.infradead.org
X-Gm-Message-State: AB4q+uFlliaRfggRneQNznA9W4stT6yaw9T8alAE0/fQ7/b43EgLVQ4L
	N0gGjGD1H5WB0vOnJjS26liXF8ISfJGI2WK5/QwaVSTZCa5+02ePyyI628vJ+4h1GA==
X-Gm-Gg: AZFdTZeXL2hXsyx0pIHZPneJFgvqyoPnXzN84bIzubWsALxkenGC7OxAe5vGcw9GU9N
	xWQO8Q30VRd+WpfA7+Uc7nUjnZY8nAaVi5CuCGEMTSbMgIT59vAR1Z8cn5mgjszARKTFwMyVU73
	tgpdr3mbt0Os/6L9p+aZqMAJCVnrYjQIo0AcmVIUHiOalhCPTUfptugszFM/ZGqHey1zzyFAlnR
	PISLFmlUUT+Y6G8bbgOPZB5RSp7ZbTOFcCdH6zJfMSL4aI27xVtWTK8+VDatK9AiOBHOOj4X6Dj
	zDnKeyY3NVLOxg0J90MQYRK/oxFC9aq4Kt9d27ckwE4IUoNHfhTiBtUy5SFwUdtAAWlJihnq/AK
	+R7FqWkRQfuWwF8W1gmz3YF54x/Y1onkjbLVt87cd4v71haEnhBpc8dVdwaK5GnBn//nfBwkaBf
	fX0lw/35L5Gq2cgCoBKJW/IrEow/fEM46V22xDTjfggItCpnuF2Iphjvl6dNUlyWOnlausyMwXd
	g5O7XkDuRYgL8X/oaMcvqf1EipdOBM3b3YDS1UWHTkjta9G5RLzazSiAxASqXMzM2gp1Vmc+50R
	hLYiYGxm7USbtVP2fusIjjjZkuwXNTIm0b7r1GXHujEO9/ROSRu8UPL5Y10ibWYU5TkNoz+SYRy
	iZl1/dlaNnsHW7lUc7SNqaMWAstYj5wU1BCXpZA==
X-Received: by 2002:a17:90b:53cb:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b9b68f789fmr2312613a91.24.1797731908710;
        Sat, 19 Dec 2026 17:58:28 -0800 (PST)
Received: from cantal.lan ([58.136.75.69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ba73c1fcsm2220260a91.3.2026.12.19.17.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:58:28 -0800 (PST)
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
	richardcochran@gmail.com,
	zxyan0222@gmail.com,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	rohan.g.thomas@altera.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v2 3/3] net: stmmac: xgmac: enable the timestamp interrupt for external timestamps
Date: Sun, 20 Dec 2026 08:58:22 +0700
Message-ID: <20261220015822.1754064-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179772744651.3147.18070904436086263491@kernel.org>
References: <4a155a3ff6cbffc68709c086c96db8f2e6f5993f.1797505982.git.jjc@jclark.com> <179772744651.3147.18070904436086263491@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_175829_668512_FB963ACC 
X-CRM114-Status: GOOD (  10.74  )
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
> What clears XGMAC_TSIE if the interface is closed while an external
> timestamp channel is still enabled?
[...]
> Would it make sense to clear XGMAC_TSIE in stmmac_release_ptp() or
> stmmac_ptp_unregister(), or before stmmac_free_irq()? Ideally the ACR
> channel and STMMAC_FLAG_EXT_SNAPSHOT_EN would be cleared at the same point.

Nothing clears XGMAC_TSIE, the PTP_ACR channel or
STMMAC_FLAG_EXT_SNAPSHOT_EN on close. GMAC4 has the same problem.
GMAC_INT_DEFAULT_ENABLE includes GMAC_INT_TSIE, so the timestamp
interrupt is always enabled on GMAC4. __stmmac_release() frees the IRQ
without clearing TSIE, and nothing disables the channel in PTP_ACR when
the PTP clock is unregistered. After close, GMAC4 is left with TSIE set
and the channel still enabled, as XGMAC is with this patch. The same
holds on a shared interrupt line.

This is only new for XGMAC because this patch makes external timestamps
work on XGMAC. The close path is existing code shared by both cores, so
I think it is better fixed in a separate patch.

James

