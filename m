Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F79A606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 02:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fsUomPyN;
	dkim=pass (2048-bit key) header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=Nge/v8QA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+IT2qrpsBu6XCbvuX9c2XB2+oK2k1RrOS0VDhwrdD5k=; b=fsUomPyNRSyWjt
	BpEjLmsW9J/4FAJSArCcABhIPzh/9px+jMTSG0cO+0CtT4htatNnqAMzTzo0n9cwC5TBvdzHMwgro
	vLLRoD/LuDGKekX9Xrr5ZBBH0RecMewt9jSUUC6MrPCEAzyxM8ZQFZq+hlp7KfTacb+GIvDoOWVC+
	H1NH4MhjZ9LauvYvDRwxwjsSixIwtyqyNqW/IgeTvqZMZbGrpoC1/s2NCRI+4rLpdsTn4imsSG1RY
	7AXj+tm9xNrVkc/q1Yle66+mY1Y4X1DjvCzBscfg4bzT+QEVcI33MawoQFAMpW9DCaoBxwhX1/ZET
	/wTsnlknUfutspHZIV7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZxU-00000009wc1-3gky;
	Wed, 02 Dec 2026 02:20:36 +0000
Received: from mail.kernelriot.com ([74.208.142.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZxS-00000009wbY-2zJA
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 02:20:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernelriot.com;
	s=kr2026; t=1796178033;
	bh=+IT2qrpsBu6XCbvuX9c2XB2+oK2k1RrOS0VDhwrdD5k=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:From;
	b=Nge/v8QA2k3PkI6Er7Uekx+OzgnkoaF/5oD+HKlbexLvt4MzxFeL67F8WpQUuqs8g
	 HjZELU6NSCtCrSlIKXyePW5A/FJ6s5aP3bY9t5kwOg+bhrK06boIyIvYTKB6/EoEAL
	 DGK4NA1AmNBmoo84oIfCBNg3zxgPtye8jIJ11pvM0ODEF4YQCfE4EQfHqctlbkSlB8
	 c5X8qWRzGX/pUa+00guMPvIoldlYjHBcrze56oLQWRyuYL2hKLrnhDj15SEKBZhpTV
	 rCNSKfqs9ONVYiwq+MeaI9cefhmgr545wXc5Lm0GFcXAhlBzJm23ACv/0BR1LoQpXf
	 NEXcAzu3N+ZKQ==
Received: by mail.kernelriot.com (Postfix, from userid 995)
	id EB61F81B3F; Wed,  2 Dec 2026 02:20:33 +0000 (UTC)
From: Magnus Leatti <magnusleatti@kernelriot.com>
To: netdev-bot+sashiko@kernel.org
Cc: Yao Zi <me@ziyao.cc>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sai Krishna <saikrishnag@marvell.com>,
	Giuseppe Nespolino <g.nespolino@gmail.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 2/2] net: stmmac: dwmac-motorcomm: support Wake-on-LAN from S5
Date: Tue,  1 Dec 2026 23:20:14 -0300
Message-ID: <20261202022014.2055591-1-magnusleatti@kernelriot.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179612030337.3146.5561100766700468211@kernel.org>
References: <20261130101700.1715598-3-magnusleatti@kernelriot.com> <179612030337.3146.5561100766700468211@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_182034_814370_6C1B9A00 
X-CRM114-Status: GOOD (  10.58  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 10:18:23AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can the value of wake go stale between rtnl_unlock() and the netdev
> teardown?
[...]
> [Severity: Medium]
> What happens here on boards whose eFuse holds no MAC address?

Both were asked on v2, and so was the Low one about the delay. No code
change since, so same answers [1].

> [Severity: Medium]
> Does the self-arm sequence started by motorcomm_reset() have time to
> finish before power is removed?

No, and it doesn't have to. I read the registers at the end of the hook
on a test build: the chip hasn't armed yet, PMT is still 0 and the MAC
filter is all-ones. "Power down" comes about 0.3 s later and the chip
finishes on standby power. It woke 9 of 9 here, one of them after 15
min off, and it woke on Giuseppe's laptop too.

[1] https://lore.kernel.org/netdev/20261124131805.3303833-1-magnusleatti@kernelriot.com/

Magnus

