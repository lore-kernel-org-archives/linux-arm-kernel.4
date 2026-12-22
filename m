Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772E6606A339
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 07:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A6txjfoB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWZL1CSo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=55WQiqtCi3feAz0vTLDhjm2zyYCKluZHyv8IOLWRlcY=; b=A6txjfoBzIFwy3
	ILwQUUSWH3JBA9QanoJ8z5DLYd+pJcXorMvbj+XXWIEDGXkeDCC15orGJtqfb8YdFEJw2lA2pS1dM
	/AFNvSiCPJPalrMl8PAMskr9cNZK1YWfatYLGCaPFyeAz6BYT3ub6bpepSZHLj0wvjM4LjfZ3oUYw
	XIWT33d5ZGBDOuA74H6820Lccz8/w8IGa1hvsKXTtJFHFDN6yw1RyG4fY1iIsPM0Gz8rJEP1ULRgk
	QSVV96Eu/Ppt/xiQTLHJsYOZcbyR4gbZdRr5SBnMOVKn8FKJZigdcG0YfX8B/As7U3ytiRAp1+w2B
	hk4A6r/TVVwIPT2OcDLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfukK-0000000A0U6-23z1;
	Tue, 22 Dec 2026 07:57:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfukI-0000000A0T9-1aVK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 07:57:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 853C7448FD;
	Tue, 22 Dec 2026 07:57:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C18341F000DC;
	Tue, 22 Dec 2026 07:57:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926237;
	bh=55WQiqtCi3feAz0vTLDhjm2zyYCKluZHyv8IOLWRlcY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LWZL1CSooF53yeotbGo0TKg4ts06xFZYvoWhj74gA8GEwXaoBVWsJb4r1yYMaBPtB
	 QV2fq0fcvsU85aZcIrl4ewZDOPlRLXPhV9B3bzH7PSIO8myakisZgcpTqFPUz6uwuT
	 enOPVKrgkPFJ5FS0YEm2MbHvp9XxjScXvc2hX3Z3883yyMN0kbm+5uqj7P9P1SLX30
	 Nh2u1Bgr6XYn5AH15tDXmwNeqXbvgwQBg5cms52sx0FxVsiwwGsc2We72lmOiXkFwv
	 tWh6TcnsTQzsnp5fhKRNGrHQZfheDWFvoVShxzgDb+GXGibWz/BBL0ktw4pKo9vXrx
	 j+rV/rpKfzcZw==
Message-ID: <5466e918-70d5-4247-b95c-3272e3823dc3@kernel.org>
Date: Tue, 22 Dec 2026 16:57:14 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ata: ahci_st: Resume host if asserting power-down
 fails during suspend
To: Lee Jones <lee@kernel.org>, Patrice Chotard
 <patrice.chotard@foss.st.com>, Niklas Cassel <cassel@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Francesco Virlinzi <francesco.virlinzi@st.com>,
 Alexandre Torgue <alexandre.torgue@st.com>, Tejun Heo <tj@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-ide@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261216155845.2474435-1-lee@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261216155845.2474435-1-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 00:58, Lee Jones wrote:
> In st_ahci_suspend(), if st_ahci_assert_pwrdwn() fails after
> ahci_platform_suspend_host() succeeds, the error is returned without
> deasserting the power-down reset control or resuming the host.  Because
> syscfg_reset_program_hw() writes the power-down bit before polling the
> acknowledge bit and does not clear it on timeout, resuming the host
> without deasserting drv_data->pwr would leave the controller powered
> down and unusable.
> 
> Deassert drv_data->pwr before returning when st_ahci_assert_pwrdwn()
> fails.  If deassertion succeeds, reconfigure the OOB register (as
> st_ahci_resume() does) and call ahci_platform_resume_host(); if
> deassertion fails, log the error and return without accessing MMIO on
> a powered-down controller.
> 
> Fixes: 761a8c2765df ("ahci: st: Invoke AHCI Platform Suspend/Resume")
> Closes: https://sashiko.dev/#/bug/linux-56256f75-315b-4a3b-a3e8-41382524c28d
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied to for-7.5-fixes. Thanks!

-- 
Damien Le Moal
Western Digital Research

