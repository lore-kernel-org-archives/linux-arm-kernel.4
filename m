Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A83606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 05:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OkgnHXKI;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p6n7/eqg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OvEAxfnHiEubg94473/ZTyizrS/G5vN+HeJqmW2SREU=; b=OkgnHXKIVJPuv8
	4xyw+2E9/bK4tYz1DgP0lgsKISL93Bqe1ohBVRtR/nNMnaAu9Xaz/SgV2teDM0BM/JCKp0GTR7s+z
	hbpgYW3yaH9TESdLlBB+vslTskk89tx/FpCa7wHquVGPktlmtESyaK3sKVTGCAL059mnxpJb/K80s
	VZsnQ90Kj7Uy/P1MFftHk+zf7QoD3Qbf2zpyMX7KCZp27AtKwAafiBIEMpmBZVx623f6C8BymXOHH
	dpsDC9t7VG2nB6phio5uSUtBgc4IapS/GtR4Mt7R1kFMzLv2at82+AFkPdRuVoVmTUoGHBsoy7rcq
	eSAhkd9rmHBW1SWMwI8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbWpR-0000000DuO1-47tD;
	Thu, 10 Dec 2026 05:36:29 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbWpN-0000000DuMJ-310A
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 05:36:28 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso92845a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 21:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796880985; x=1797485785; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OvEAxfnHiEubg94473/ZTyizrS/G5vN+HeJqmW2SREU=;
        b=p6n7/eqgBixB+xRXyBGyaZk6PBsOHZj1Wax0P2mUq78LPwu8vQiMwdOZHewnbO4gfD
         9QXxG9CsCWdSJ1UQNBBOTB3xP+SQDussNBC8neMCjoEwZmz+bAsniYMdxrGGPsOJHk6H
         o5JR/GZuyOf1kgpLuBs0JbEcGbZ5TcEdflXAAh/cQ1TsTsiKGVxTZgDRZo6G3x7PFWUg
         aXYEFxiSm9P2LntbALn+MCd5mbHEDGQ5u1DnEjcSyfUQrrRWqyMYghdVVUoVD3VIUHub
         0YqQY6UW0Rd8708tiXx+OcFfR1Nr24qaJ7EmpNKL1OqW4PnngkaRAMosfABaoK4ZaOOr
         COOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880985; x=1797485785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OvEAxfnHiEubg94473/ZTyizrS/G5vN+HeJqmW2SREU=;
        b=kpqp2gB4FCB6bGcqIBp32cuHOHGBsi/aUkgc+Rdnpa+g6+Wwr0cO3AI6M13Iqc/9zk
         +d2ft7bJH4TAaBfHcR9a1B/x3HsmuEB6wsF0Gna+azUyY4hXeFL0h5Fqd2xtTTNp+8wP
         SRHp24x7FwI6VNpiJ9aKv8F0tbP36iIVJJTgtxQ4gelOJG6pwCm1FUxOLikvYm4j43Yq
         QmvhTX79XUpTLMElUcGPbAZi6poeBoWe2c4dq8dnrH6KiVFM11EHYIMFuqYEbo6n8REY
         ngCofTxWDTv3eDVUepWyaRpnQ25CM2sKnSRgw4kf94jw6igQd1rX8oNV/TbpGjsBXUEt
         WyUw==
X-Forwarded-Encrypted: i=1; AL+hErGK7UoFKXnEJdKuq0jk9alA/5e71ExLystpNRiPmQSF4R/ZGInuxaxlXVW6XJQiHIIoD01UPy+D4pEQ5jfEtoWe@lists.infradead.org
X-Gm-Message-State: AB4q+uGhtRy5H+QIOg7vxFYSDm7DqodbtQt5BF2tSyzgmvx40EiaXtvq
	xbRoV69b/YXC4RatpWZKeN5Gx4EqfuJJnV5LsrM5+22Rs0YAVMdCmOg8q34k3rP2DQ==
X-Gm-Gg: AZFdTZdFW/EUOAAHviw4uosNnSO5npqmoSJ54pinD2sOd19mfGKioi+AwW2VxOFsl45
	bhgRfI/8ry+7EX+bNQfU679pcvGz2gm5SXGf7XuGcOrEW4GCPqcQfopNzf+4xdSfF/WQvieINzT
	n18vKACnUXTAZ87nQoxGyd+096eGrNCX6TQ7ap3KLWGSkFmqIAela2UVjVzdc7Gf1glR6+WSRK6
	36nPNlFZKnR7ycGWnK4XGTKJhoUOxtpG0AkoqzECPXoAzkpkuzJCzM5JmWP/+L2vg8M8Os2Cp7V
	TW0k71BFKpysbaLfkOe1E+pRV5zd1g5IVDVBz0qhvJZaoIyN77vXhxakfricTluewylXiWYlObb
	FNbQbA6AVSBrRY3sw6+AfA8I8vnfU9i+MUGQ0TRo7opDjQOOc/dgKIHHDpgD5sve1TsWckIz8Gx
	TeJO5cHoSXNGyUzJWayB9D4H8nZEjoyfbKHniWLBdISSQnIAu/norLpyYY6TcYiVn/3Xd3j/tOZ
	dBcR9wNhtJybPFK5qZ/4M8LZtcYAzlP8P+vFOK1Nd40+UHUMTtfKPIX2nvbXRMPcqnTw349s+4L
	vJL9hHvZUpfHcfRLRISAftwDTlLlt+NIOCM5EcrTVdUItdGvDTjeu74+IXWzfzc0RO0IvO1ReMU
	ValHw06C5HBQD4T2AyBc=
X-Received: by 2002:a17:90a:c42:b0:3b8:a67f:ad8c with SMTP id 98e67ed59e1d1-3b8a67fb8femr246178a91.11.1796880984683;
        Wed, 09 Dec 2026 21:36:24 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a065d800sm1566315a91.15.2026.12.09.21.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:36:24 -0800 (PST)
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
Subject: Re: [PATCH net-next 3/3] net: stmmac: xgmac: enable the timestamp interrupt for external timestamps
Date: Thu, 10 Dec 2026 12:36:19 +0700
Message-ID: <20261210053619.855170-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179687389093.3148.8654486438985964993@kernel.org>
References: <48d549481bd38de9be4cf9f5f05ede6274ba8d2b.1796744156.git.jjc@jclark.com> <179687389093.3148.8654486438985964993@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_213625_766648_A8E7D154 
X-CRM114-Status: GOOD (  11.06  )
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

> [Severity: Low]
> This fixes a user visible bug, but the commit has no Fixes: tag. It also
> doesn't say whether it is meant for net or net-next. Should one be added?

As with 1/3, I'll add Fixes and Cc: stable+noautosel in v2.

> [Severity: Medium]
> Is TSIE restored when the hardware is re-initialized? This
> read-modify-write is the only place XGMAC_TSIE gets set.
[...]
> There is also a related pre-existing issue that affects all cores. The SWR
> is expected to clear PTP_ACR as well, and nothing restores the channel
> there either.

Yes, this is an existing issue: stmmac_resume() does not restore
external timestamp state after a reset. It would already happen with
GMAC4, and I think it is better fixed in a separate patch.

> [Severity: Medium]
> Can enabling TSIE here race with a smtg_crosststamp() in dwmac-socfpga.c
> that is already running?

As with 1/3, this is an existing bug in smtg_crosststamp(): it drops
aux_ts_lock before it triggers and reads its snapshot. It is fixed
separately by:

https://lore.kernel.org/netdev/20261209121054.695949-1-jjc@jclark.com/

James

