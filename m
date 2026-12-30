Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D973606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 01:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bSkt28d7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3sG1v/j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v3TxlM1JRC8SYhRTXscev/FCh4xMl6lhjSt0T4DDexU=; b=bSkt28d7fB3QJ+
	jvEDKXZmFjfpJghJ4tAwwG1b819bQwnee9xvHcBH0aJLbPb9M/GwQ7N6ekcnI6tInneJCAqNeE8L1
	piWS0kcT0HwOfa+QVKNDaZTKXGhke33Qzx09ciliE4NrAyHAR2xpuUCWDtEXv83FIuAhsUs61nmF+
	9K6C8IDMeLEC9gO6BQMLBttukuWEPtVxQs/3V2jsxpdrNV4qds6nxb1+j67ocZq6cwQ9nYt67jtBL
	kqXoaGYioU5BOrfojbmXcLN9zFCfO4mohCJlEX88SgW9XfkOqS6FC6IihPQhoFrdCy8l1lbDniphn
	vJT1afGNDSZXDfNZnEpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiisi-00000004tjC-1Mvp;
	Wed, 30 Dec 2026 01:53:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiish-00000004tj6-2uxV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 01:53:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D5EF6605DF;
	Wed, 30 Dec 2026 01:53:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39BEE1F000D9;
	Wed, 30 Dec 2026 01:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595614;
	bh=v3TxlM1JRC8SYhRTXscev/FCh4xMl6lhjSt0T4DDexU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=G3sG1v/jdKes5Dzk1AaY8OqXQaOn91IVKi7CiP+7vHK3rxavnF8mQtfRuT/+0eFyC
	 27kv15aSCkdfNRqM1XPrObf5VFXePiCoj23UdVvQ4oujOK8YK2ZSTRLZRIBuecbaCq
	 ntu9XlbnL01n7QDieiw+mKYaSOqiFkvkey2ijG+OcyH/3IptbNQOGLVZVENMnFDjfA
	 pjt8tpU8lPPuhP1cxyhInGLYHFT+MKEevVTUcv53XoLG+O7agJksu5cz7/TMWVqpDv
	 pc8KH6kxFGZbiOBaouE+WCl7gkTn+xJb8CiDtseQ+7uBjvpfP8eDTUEZ4d+xZsucjl
	 DMXiAooSan7OA==
Date: Tue, 29 Dec 2026 17:53:33 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev-bot+sinfo@kernel.org, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Peilin He <he.peilin@zte.com.cn>,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: restore xmac RX checksum depth limit
 for DWXLGMAC
Message-ID: <20261229175333.67734c21@kernel.org>
In-Reply-To: <ayvuBsN6YQJSIVke@lore-desk>
References: <20261223-stmmac-fix-vlan-coe-dwxlgmac-v1-1-f02b13b92346@oss.qualcomm.com>
	<179803234069.3287.10655544732108432756@kernel.org>
	<ayvuBsN6YQJSIVke@lore-desk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 16:51:34 +0100 Lorenzo Bianconi wrote:
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> > 
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.  
> 
> The issue has been reported by sashiko in
> https://lore.kernel.org/netdev/179772814015.3147.13873630655765076704@kernel.org/
> 
> > 
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages.  
> 
> This is a theoretical problem, I have not been able to reproduce it since I do
> not have the specific hw.
> 
> > 
> >  - What hardware the change was tested on. For driver fixes please
> >    mention the device (and if relevant firmware version) used for
> >    testing, or say that the change was not tested on real hardware.  
> 
> I tested the patch on a Qualcomm rb3-gen2 board.

Could you PLEASE start adding this information to the commit messages.

