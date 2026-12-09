Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4512D606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nBeS9y06;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pFntvWOp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=is7KDxrkW4NQJGDxFVrUFt6G7UJnMZcXnW5ALoQnqws=; b=nBeS9y06F1OwR2
	ky2EbIUZOya0dQRppg0pdxkSFvo7OvzdX1CreHYrvz+FvU3FKN837U9iGOSE4t+IGlZck6rnkmPNJ
	ztq7Iizvvy+sA8uOUKOht5gWjq8cO/qKvUUCk1IOMfiVB66PJZ40WYfn52yicbYrS5WEwjxmNhMhk
	+i3F0x2oX5Z+VqLoK2Q7grIJXELJjeMeBXc1+Db8pEnc7W78YckF+rGy08DIRKKkgOiELqDPOh0RE
	zMLQJ9WLE0OdhQjjlIkhXHJG5lqFAlFW4en36+ra4hAaf9ZjbakszesArjs4oOYgDjteQeSOVVqag
	to/ZzyVfW956nin8F9bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbI8V-0000000CBqy-3ocQ;
	Wed, 09 Dec 2026 13:55:11 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbI8T-0000000CBqK-2gCu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:55:11 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 98192C08CA2;
	Wed,  9 Dec 2026 13:55:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 64DC3601DE;
	Wed,  9 Dec 2026 13:55:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7D1CF11ED1832;
	Wed, 09 Dec 2026 14:55:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824505; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=is7KDxrkW4NQJGDxFVrUFt6G7UJnMZcXnW5ALoQnqws=;
	b=pFntvWOpDkDemX/ckPx2GweCzfScMr6SRR/9bqRkfgyzTrzhaSA32vK3LF48LzWKqMRa8a
	+igqRRGROrLhh8ilbzYJYLKee1m5xjAUPO734j3XyYZpq9hJ8uMmwNVCWxOi+hep3NI/pA
	RA9BjZsfhfzGh05b/eN3TQVq6/azQwaH1G52vwrRJKCulotlHhkRcnmFbrWZsm70Sf9ZCZ
	6UUtcmjHXbYGPeBQrRb3p/z9GNDhgcNXtFEcwVaG8Tzh2Rfo5eV48BisfiVQixbpLQ/ahX
	lRV5aXdn0Pgvyj7LYNAGC4BDccohIZZlD4MaIpaRo3RLsFbXeWbLLBybas/oJw==
Message-ID: <f029afb9-8c10-41c0-b194-2046e157b4e1@bootlin.com>
Date: Wed, 9 Dec 2026 14:55:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: stmmac: do not toggle RX VLAN offload while
 running
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Lai Peter Jun Ann <jun.ann.lai@intel.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261205-stmmac-do-not-flip-vlan-offload-v1-1-5b3fa52c306b@oss.qualcomm.com>
 <5d6b1d95-d942-4cb8-b452-29f980223c27@bootlin.com>
 <227d3a1f-cd7c-44e9-ba5f-3951b39acde4@kernel.org>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <227d3a1f-cd7c-44e9-ba5f-3951b39acde4@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_055509_977481_D40B479F 
X-CRM114-Status: GOOD (  20.74  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matt,

On 12/9/26 14:38, Matthieu Baerts wrote:
> Hi Maxime,
> 
> On 06/12/2026 06:56, Maxime Chevallier wrote:
>> Hi Lorenzo,
>>
>> On 12/5/26 18:26, Lorenzo Bianconi wrote:
>>> The RX VLAN offload mode is consumed by the receive path: stmmac_rx()
>>> and stmmac_dispatch_skb_zc() use hw_vlan_en to decide whether to take
>>> the VLAN tag from the RX descriptor, and the software stripping path
>>> uses the advertised RX VLAN feature bits.
>>>
>>> stmmac_set_features() changes that state at runtime, while RX NAPI can
>>> run concurrently. A frame received with one setting can therefore be
>>> processed after the setting has changed, which may lose a tag that was
>>> stripped or duplicate a tag that is still in the frame. The MAC register
>>> update also cannot be made atomic with respect to frames already in
>>> flight without stopping RX DMA and flushing the descriptor rings.
>>>
>>> Since this is an RX offload mode change and there is no cheap way to
>>> synchronize it with the receive path, only allow it while the interface
>>> is down. Mask the RX VLAN feature bits back to their currently advertised
>>> state in stmmac_fix_features() when the device is running, so
>>> ndo_set_features() never changes the mode under a live RX path. A request
>>> made while the interface is running is ignored and is not deferred to the
>>> next open; userspace must bring the interface down to change the RX VLAN
>>> offload.
>>>
>>> Fixes: 750011e239a5 ("net: stmmac: Add support for HW-accelerated VLAN stripping")
>>> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>>
>> This triggered some new failures on the Netdev CI for 6 stmmac runners:
>>
>>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-rk3568/test-outputs/24-vlan-py/
>>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-imx8mp/test-outputs/24-vlan-py/
>>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-jh7110/test-outputs/24-vlan-py/
>>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-socfpga-agilex5/test-outputs/24-vlan-py/
>>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-stm32mp1/test-outputs/24-vlan-py/
>>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-stm32mp2/test-outputs/24-vlan-py/
>>
>> The test fails precisely because we can't switch offload mode while interface is on.
>>
>> Besides the selftest, is it worth fixing ? We may have an error on one frame
>> while it's being actively reconfigured, I guess a lot of other drivers are
>> subject to the same class of problem... Is it a bit too defensive ?
>>
>> I may be wrong here, I don't know exactly what's the netdev policy regarding
>> wether it's OK to have potentially one frame corrupt while the user is
>> reconfiguring offloads...
> 
> What do you want to do with this patch? From what I understand, it might
> be better to drop it, right? I suggest marking it as Changes Requested
> on PW, mainly to drop it from the tests, but feel free to change it to
> New or Rejected.
> 
> pw-bot: cr

Yeah let's drop it, I was waiting so see if anyone would object to this,
but no :)

Maxime

> 
> Cheers,
> Matt


