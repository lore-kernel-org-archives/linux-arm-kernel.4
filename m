Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3933606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jDIkVv/w;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mKzlNkHw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C5WvOqSafh5AFj1BfynCaFxFeDg7ToJD6yg14+kbggA=; b=jDIkVv/w9CIalQ
	AxxddkqF0DRcDKYcFI9gqAeQ4vAWQ/rBdxGG84GddrQf03088L0yCeXc45cQbfYqwomPf3s4PjQ+r
	13pgGYINPggzgMLmpYKyN0qnQHyA8jTHQUt+LGdV3wdDpBGCImzyHCBAVK7VN7X7Z8ihjrjB6fFAb
	iCJ9SwOFDVoolESQyTO0T2SqrkHo+AwxyQsdGdX+///1ExUkEVyOPGm1pIJAxhS620xbupB+6HCk1
	pqOUY6O+97/jAYCKIP6WLaH5PAaHGPEj8ujf7Ruz3wa66f8YkHgYfFIHZT9LawyUtvF8BFlpY5rat
	1LqyMOChQA47aWRNqnpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZVy-0000000E8b5-0rBu;
	Thu, 10 Dec 2026 08:28:34 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZVt-0000000E8Zk-1o5B
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:28:32 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5C4941A19F7;
	Thu, 10 Dec 2026 08:28:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2E6A3604ED;
	Thu, 10 Dec 2026 08:28:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0B5EB11ED18CA;
	Thu, 10 Dec 2026 09:28:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796891306; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=C5WvOqSafh5AFj1BfynCaFxFeDg7ToJD6yg14+kbggA=;
	b=mKzlNkHwZZJaWcN0807K3x4QKtgt1XeVdvmdInzVS0qzxs2rVlkIcRA+mbeLvgUUDBGzuE
	XQXbToYDEUdA7In+pKMVSXKlzB51Kp3bTMz2ERXbBxdyH4prCKEsl5sSZCkm5DRTLM19s+
	wO3X7BOheF4otBllQpgeYjMSq5IjfFHdWXYaj6aZlqL5ZqSWtg2GIY20fv4q+OdcXobHou
	PxBt2617Ei6PbR6MrSN0c9UMPlFQs8PQwOv29qNwf5K9Y7zpys7P3AzlVNMQh1LYruTPzA
	Hfli3aPituS4DUEvPLALJZpceJN+jzHeuEuAccbvmtlSO2ZQgHOcclzMCkprhw==
Message-ID: <f9738396-9933-4df9-8f9b-95e79b84430d@bootlin.com>
Date: Thu, 10 Dec 2026 09:28:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 1/2] net: stmmac: implement ndo_set_rx_mode_async
 callback
To: netdev-bot+sashiko@kernel.org, lorenzo.bianconi@oss.qualcomm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org, rmk+kernel@armlinux.org.uk, jacob.e.keller@intel.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
References: <20261207-stmmac-rxc-clock-fix-p0-v1-1-9ae54485710b@oss.qualcomm.com>
 <179686467423.3148.4449783753922969804@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <179686467423.3148.4449783753922969804@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_002829_619075_783C19B0 
X-CRM114-Status: GOOD (  12.14  )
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

Hi,

On 12/10/26 02:04, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] Four stmmac ethtool self-tests now fail every time:
>   stmmac_test_hfilt, stmmac_test_pfilt, stmmac_test_mcfilt and…

> [Severity: Medium]
> Does this break the filter tests in stmmac_selftests.c?

Yes it does :

https://minimaxwell.github.io/stmmac-ci/days/2026-12-08/series.html#s-30e572aea5dc-stmmac-selftests

But, that's not a reason to reject this work though. If there's any
issue here, it's the selftests.

[cl|s]ashiko says to use netif_rx_mode_sync() in the selftests, so far
it doesn't seem to be a function used in drivers, but for selftests I'd
say this could be acceptable ?

Lorenzo, can you add a fix for the selftests in this series ?

Maxime


