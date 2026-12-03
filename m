Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C85606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 12:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t87NOKgp;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G5dAamLo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2tJYhkLAGNd/rxg1kMHf33Nw7h4wFIqVwTEIarAPu/g=; b=t87NOKgphLX684
	jRtd+6+asF2AMaZa77bqxevqOsgS4kISPo1J5+F7f5o+yfHr5cyJMbxuX4EbDZ+a1l5WMXuwlaNvM
	VB42CIoWfXpudaHUxyL3jjus1uL6i2umvZ4YYhGBkaT/ToBYFAgi2IPNS7fq5gyKNQP14hCLyvqlX
	HQjpT2ArdrFfsFWgYhv8gvEqb2sd2vej2nR/ia/UCZ2rbJftHrmKNIKST18gbopBLEOQymB/OV4d3
	mLJA7bLMXhlsJ2LIoOhXIgECPag10cshP6FCJ6t1yz3+qvIqBZp+mniIo4z63Bh4goFxy6dpVvK3O
	LS7NEHXp/E6zie+zTQ8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5aB-0000000EWf6-06Ht;
	Thu, 03 Dec 2026 12:06:39 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5a6-0000000EWd8-3mZh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 12:06:36 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9249C4E4185D;
	Thu,  3 Dec 2026 12:06:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4E04B604ED;
	Thu,  3 Dec 2026 12:06:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0032311EA1811;
	Thu, 03 Dec 2026 13:06:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796299586; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=2tJYhkLAGNd/rxg1kMHf33Nw7h4wFIqVwTEIarAPu/g=;
	b=G5dAamLoWc3iDrxvjqGX2n+ihg2R6UjKNKDIMginXvVmqMW0r1OZkr4oTz5QrYoGasO9vP
	8DZ8ArWhUexJnRgoKoIGxN/6a/jEvti8Ze3IwBl0l1dH6XE7myCq8GEeiHLMzGK1rKI9RS
	puMF4kTpgPl66dv797DPUSc8rfgc4kHHuh3kKfkivvbGrJgFQ5dsnvD7qxE3ppil863qR3
	6gJFvtYi6AWcr1j81+d/yMF0XsKry0wrj4Dsxk1vhjo/t4Cwh4NSsEHH6u3CNe5faA/5rt
	wSm//RQA2YZgaxKARGBWir2uJYqIa4zoSOCJuUuUP8iVebBJVmI9ulCbGjeTBQ==
Message-ID: <0ddc4d46-571d-4983-a23d-883bba494f7b@bootlin.com>
Date: Thu, 3 Dec 2026 13:06:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: stmmac: intel: Do not call pcim_enable_device()
 on resume
To: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Bjorn Helgaas <bhelgaas@google.com>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Philipp Stanner <phasta@kernel.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "linux-stm32@st-md-mailman.stormreply.com"
 <linux-stm32@st-md-mailman.stormreply.com>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>
References: <20261201-s2p-d103-v1-1-4304d05f8af8@mbzuai.ac.ae>
 <84a0c06b-134d-44be-865e-dc7c8d072b4a@bootlin.com>
 <4031B36D-2B34-407A-80F6-DB4463A58C6C@mbzuai.ac.ae>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <4031B36D-2B34-407A-80F6-DB4463A58C6C@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_040635_411630_50514397 
X-CRM114-Status: GOOD (  26.13  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/3/26 12:20, Arina Kharlamova wrote:
> Hi Maxime,
> 
>> can you audit as well the stmmac_pci_plat_resume() call ? [0]
>> It does the same thing but with pci_enable_device instead of
>> pcim_enable_device(), and maybe the right way is to get the generic
>> stmmac helper correct and use it in the intel glue ? Just an idea.
> 
> I looked at it. stmmac_pci_plat_suspend() calls pci_disable_device()
> and the resume calls pci_enable_device(), so the enable count stays
> balanced for its three users and nothing piles up, unlike the intel
> resume. So I do not think it needs a fix.

Ah ok, thanks a lot for looking this up ! I appreciate :)

> 
> It does undo a pcim_enable_device() by hand for stmmac_pci and
> dwmac-motorcomm, which is the pattern Philipp wants to avoid. A
> cleanup would keep the device enabled across suspend in the generic
> helpers and then let dwmac-intel use stmmac_pci_plat_resume() (its
> suspend has to stay, because it puts the device in D3hot itself). That
> changes behaviour on the Loongson, Motorcomm and stmmac_pci hardware,
> so I would send it to net-next as a separate series once this fix is
> in net-next. Does that sound right to you?

That sounds good yes, again PCI is not really my comfort zone, feel free
to send, I should be able to tests on motorcomm at least.

Maxime

> Thanks,
> Arina
> 
>> On 2 Dec 2026, at 22:50, Maxime Chevallier <maxime.chevallier@bootlin.com> wrote:
>>
>> This Message Is From an Untrusted Sender
>> You have not previously corresponded with this sender.
>> Hi,
>>
>> On 12/1/26 20:14, Arina Kharlamova via B4 Relay wrote:
>>> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>>>
>>> intel_eth_pci_resume() calls pcim_enable_device() although the device
>>> is enabled in probe and intel_eth_pci_suspend() does not disable it.
>>> Since commit 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled
>>> status bit") each call raises the enable count. Since commit
>>> f748a07a0b64 ("PCI: Remove legacy pcim_release()") each call also adds
>>> a pcim_disable_device() devres action. Both pile up with every
>>> suspend and resume until the device is unbound. The call does not
>>> touch the hardware, because the enable count is already above zero
>>> there.
>>>
>>> The device stays enabled across suspend, so drop the call.
>>>
>>> Fixes: 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled status bit")
>>> Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
>>> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>>> ---
>>> I found this while checking the other drivers that call
>>> pcim_enable_device() again on resume, after the discussion of the t7xx
>>> fix:
>>> https://urldefense.com/v3/__https://lore.kernel.org/all/20261201-s2p-d64-v1-1-c9147b2eedb0@mbzuai.ac.ae/__;!!J2_iJ0WgAoU!cMaND20Ch0Gl56KPn1arUwuvGvqJWPSIJRC3yD8e5b_uCfx5fVqBulMB70qKgxpBbSpC2-OXTqKFYvAeKqPooqPtpg3tVdA2I5IuZw$
>>>
>>> With the help of an AI coding assistant (Claude); I reviewed the
>>> analysis and the fix. Not triggered at runtime. Compile-tested only,
>>> not tested on hardware.
>>
>> I _think_ this is correct with my limited PCI knowledge, however can
>> you audit as well the stmmac_pci_plat_resume() call ? [0]
>>
>> It does the same thing but with pci_enable_device instead of
>> pcim_enable_device(), and maybe the right way is to get the generic
>> stmmac helper correct and use it in the intel glue ? Just an idea.
>>
>> [0]: https://urldefense.com/v3/__https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/net/ethernet/stmicro/stmmac/stmmac_libpci.c*L28__;Iw!!J2_iJ0WgAoU!cMaND20Ch0Gl56KPn1arUwuvGvqJWPSIJRC3yD8e5b_uCfx5fVqBulMB70qKgxpBbSpC2-OXTqKFYvAeKqPooqPtpg3tVdAnrWZqkg$
>>
>> Maxime
>>
>>> ---
>>> drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c | 6 ------
>>> 1 file changed, 6 deletions(-)
>>>
>>> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
>>> index fcd8008545c2..d624f61a35d9 100644
>>> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
>>> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
>>> @@ -1269,15 +1269,9 @@ static int intel_eth_pci_suspend(struct device *dev, void *bsp_priv)
>>> static int intel_eth_pci_resume(struct device *dev, void *bsp_priv)
>>> {
>>> struct pci_dev *pdev = to_pci_dev(dev);
>>> - int ret;
>>>
>>> pci_restore_state(pdev);
>>> pci_set_power_state(pdev, PCI_D0);
>>> -
>>> - ret = pcim_enable_device(pdev);
>>> - if (ret)
>>> - return ret;
>>> -
>>> pci_set_master(pdev);
>>>
>>> return 0;
>>>
>>> ---
>>> base-commit: c712df600d056cc35ef7621e43c8e12513bae886
>>> change-id: 20261201-s2p-d103-40aa9498b98d
>>>
>>> Best regards,
>>> -- 
>>> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>>
>>
>>
> 


