Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E76606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EnHMGXSv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktXUQSXI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xqzT2vLkwf72slFfzWSfc3LgX/0EbkCt8dYe9izEuoU=; b=EnHMGXSvuFV00EL/W/h/u5iH0p
	0bFGmwUHi0c2KmvOB8BEynB8+PerdkdzNWfwGkzyHiQ06EvEvy83Zvw7vB30qCI+N7LBjQHwKCyCQ
	CNxWLt29vgAuxIeCw0xfMPGCHQHVgxWcQRs0z3cV8Yv2YVzZCiClflXkA+dpRhpqH8vMjC/r8FVhC
	K+gqaYmuj6wjeFfSU5uxMJ9C2WXOnRRot8vCzsRLeV20aF5Op+vXNPE1irzGc7hpxjKWUUi9x7//y
	ucbZ3Uf99KgQ8aHCSthvMIg/lnBOUvXllC/G+ECNhr01PNyOJF1rhurVsmRz8PKwWXpb/JM2SDB8B
	4HMmspsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPZ3-0000000A7Bi-3pce;
	Tue, 15 Dec 2026 10:15:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPZ2-0000000A7BW-3wfU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:15:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 030E06225D;
	Tue, 15 Dec 2026 10:15:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2423E1F00936;
	Tue, 15 Dec 2026 10:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797329719;
	bh=xqzT2vLkwf72slFfzWSfc3LgX/0EbkCt8dYe9izEuoU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ktXUQSXI5oE/qlZQO0yKSHKXgZVVqk0EaQSvc0SOm+lk8PSnveiE2GfdG9RnmLA/j
	 YvxHs+oWl88OmA3yjQQK4X4ga32/Ozoa1//nX695jCUjLXSzY++FybRP4YnXPCBzem
	 5PXBLsRISdASEU6XZog5XuqfP6Nv4jS7eeSEgxdmBHJp0fAn35y/rqQ8R62/QCRF/i
	 rajpKJXey6ugoVT6+kiU1FQIew0kK7d+4Kpg1UsKocb7XZdgYHgnD/BttZu8PSNYu7
	 LCISWOmYkvVoZh6TgA+TtU4lv4IbKyN0ZZ2Wwh7DsSMqxyRKT89TFt3sSFeRY8eMzm
	 b0rd2QbwzddCA==
Date: Tue, 15 Dec 2026 11:15:16 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Suraj Jaiswal <quic_jsuraj@quicinc.com>, Serge Semin <fancer.lancer@gmail.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, Andrew Lunn <andrew@lunn.ch>, 
	Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Subject: Re: [PATCH net v4 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
Message-ID: <cd5w2hj662q4u57dvnsih7zgjv4vsbvny76urui5fp7rgyldyn@wss2madr4xrd>
References: <20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com>
 <20261214-safety_fix-v4-1-46e0555123c9@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-safety_fix-v4-1-46e0555123c9@oss.qualcomm.com>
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 01:41:44PM +0800, Hongmei Xu wrote:
> After a functional safety error (TXUES), stmmac_reset_subtask() performs
> dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
> the SerDes. When dev_open() calls stmmac_reset() shortly after
> serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> 
> Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
> in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loopback
> and function clock enable), and performing the pre-reset check in
> stmmac_reset() before the actual DMA reset in stmmac core.
> 
> Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
> Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 

