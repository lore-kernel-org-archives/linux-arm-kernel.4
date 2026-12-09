Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A003606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F45IvyXU;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HKHH9nJN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UAHRxtShsz6UwCmT2nFbwR/YkB70Gm7CBCSUL2F+Lfc=; b=F45IvyXULzwvgS
	guKOyDRqq9BUx7pF2yTRRpF0Xt0lBvxu3RAcfT9sRRSNwZtz9jUFRFphpctfbT3T0AAEovbCQqga2
	XpcTPf0R4WpGtbw6dR8dotbvQ7ijOOKmoW0kZUFvR9NEtZS2paMkB4sGSB3szTgm3jAIfqEZZvHM0
	JGNwgWqOVXJjkoFhgKnTWBw+worhfqRBK7UpRt9sEQ9skplCloD/TQ7nlRudV0Q9DWiLk9cQ3yCxr
	bNgvWraSc78B8KL6GDx0r1+sZiVY7kT7IpDAwB0SLWtlXakLMCbEO3jvCzTL+b4BXvT5LFk5a5uXf
	wmlTyxRcydvrCy33B0rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbI5l-0000000CBZ2-0zCa;
	Wed, 09 Dec 2026 13:52:21 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbI5h-0000000CBXv-2gX5;
	Wed, 09 Dec 2026 13:52:19 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E53E61A19E0;
	Wed,  9 Dec 2026 13:52:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B851C601DE;
	Wed,  9 Dec 2026 13:52:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4397011ED1852;
	Wed, 09 Dec 2026 14:52:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824330; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=UAHRxtShsz6UwCmT2nFbwR/YkB70Gm7CBCSUL2F+Lfc=;
	b=HKHH9nJN2f/gA8oWu99uI7TZhLzZK+VoDRY/IUNfBMeB8WBV57cvD/4JEpoCG39QaFPTrs
	haKz6aKY9BUE3T8i7R55KZxFhaPXin72fvnhP+JAdroQYQhqGD4fC3+jIPl/OrfgFJoAcb
	nJ5LGoYg9zcle/GOKDj07zHEwwDcSmQ7mtJhqzNjoIrYeOUZbW8SA7ns/OSRyZ9YIu8V7E
	Dzcua7HSihwsbvQ3kvuW/jAuKGvo3XzRPRTI8MLi+NrTR/5lp/y4aqBRbTkgGL7X97sij3
	A1AeI+C/CP9LgVwxm5QTDjg52rbXh4QFEGbkPZ/TYAElcXyk9Pqtu8By9SBpjg==
Message-ID: <75099c13-4118-49e6-9c60-c6142e0148fa@bootlin.com>
Date: Wed, 9 Dec 2026 14:52:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: stmmac: dwmac-rk: Stop the DMA on shutdown
To: Alexey Charkov <alchark@flipper.net>, Heiko Stuebner <heiko@sntech.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Roger Chen <roger.chen@rock-chips.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 stable@vger.kernel.org
References: <20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_055217_821815_D6E6BA63 
X-CRM114-Status: GOOD (  12.93  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

On 12/9/26 12:07, Alexey Charkov wrote:
> Close a running interface on shutdown, so that the GMAC stops its
> receive DMA before kexec hands its memory to the next kernel. Do it in
> the glue driver, as it lacks a .shutdown callback and nothing else on
> the platform bus stops the controller: received frames otherwise keep
> landing in buffers the old kernel had posted, until the next kernel
> probes the GMAC and resets it.
> 
> Don't rely on userspace taking the interface down first, as kexec-tools
> does by default but not with --no-ifdown, nor an initramfs loader that
> issues the kexec syscalls itself: on an RK3576 board with the link up
> and LAN traffic flowing, the next kernel then fails to unpack its
> initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> frames sent after the handover found in its memory.

I'm wondering if we should generalize that for other platform glues
in stmmac, this is generic enough to consider putting that into
stmmac_platform.c. Let's leave the other bus types alone, dwmac-motorcomm
does its own thing for example, but it's on PCI.

sun8i has a shutdown, it would call the new helper + do its own shutdown
thing.

Can you implement it that way ?

Maxime


