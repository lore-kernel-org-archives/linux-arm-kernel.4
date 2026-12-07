Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A4E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BXxq/KCO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtIBl0YZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dimnSUTxikiJJwM5XzGfsqX+FPHJr2FW/t3PgMaFvcs=; b=BXxq/KCO2+fXg7ULpuxgamxKOw
	5WoEIlF8oxe+pchk1wOp3szSoVswRAEPHoqmWj+miXxPE66pKx2s9CgeLVx0A1GxPFWARHFYuwVgh
	MC/N1rRYgKMyZM8v8MhMG6+Yjl1ZStx1zrWIPdrpcZRT8mi1uRY/V5Qy8AhGHuc2eOSUd/E9hZIhv
	nLCJlWwv1j+AZMmzSL2L9kVdXGp93kx+ifqpkLZGqwhuBza81CykSa0C29KJFDl358V4/zpye2tsu
	+I8EVwv6II9DdT4iWSRAmy0uiLgPCHlqcHtOTk92uE3aq3V2w1J0+b0T3BR8y3h/8qHh0rzXSE2H1
	W3PH/GKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabrJ-00000006WN1-0kmk;
	Mon, 07 Dec 2026 16:46:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabrH-00000006WMJ-3OUP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:46:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 42A0F600D8;
	Mon,  7 Dec 2026 16:46:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AECDC1F00A07;
	Mon,  7 Dec 2026 16:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661995;
	bh=dimnSUTxikiJJwM5XzGfsqX+FPHJr2FW/t3PgMaFvcs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XtIBl0YZctAfmVciRYWifQAEK7F/zVghCU/oh93EW40DS4GhdDum/lwLlsOaTgRIt
	 Bgdjnd6M8TRWb6PQWdC2VD2+Wcw7ZInE1eDPOkRNiFIsIDG0DDYm6NWKA5AhJ1sbvk
	 hxg18+QQGEPBLZZwWED7yGkBbtefE1uqANBU7x+SLiHXOB5up3csKVEMINMA6KWbjL
	 ubCcPkI/QIv1xzMiT6LpanNYMHpwig5jG9L1sTv6mwZAvMXki8BYgEoc8jD5XLRoK7
	 gKw7BYvYxNExl3+SQnwumRtmY09wHjcRip3bYpT7KJQLekVkFt+kEco/NvUaGI6+g7
	 Jq1MTXC1IbIjA==
Date: Mon, 7 Dec 2026 10:46:32 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Gerard Marull-Paretas <gerard@teslabs.com>
Cc: Lee Jones <lee@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	mfd@lists.linux.dev
Subject: Re: [PATCH] dt-bindings: mfd: st,stm32-lptimer: add resets
Message-ID: <179666199218.981677.8047372027167196493.robh@kernel.org>
References: <20261125132225.90891-1-gerard@teslabs.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125132225.90891-1-gerard@teslabs.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 25 Nov 2026 14:22:25 +0100, Gerard Marull-Paretas wrote:
> The RCC has a reset line per LPTIM. The STM32H7 errata (ES0445, 2.17.1)
> advise resetting an LPTIM through the RCC rather than clearing its
> ENABLE bit, which may leave its interrupt stuck and keep the device out
> of Stop. Allow a reset.
> 
> PebbleOS, whose STM32H747 port uses an LPTIM of each core as its system
> timer, describes and uses these resets.
> 
> Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
> ---
>  Documentation/devicetree/bindings/mfd/st,stm32-lptimer.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


