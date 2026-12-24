Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2062606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 15:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zn8ldC9P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gjPvB7gmsFclYUNUA7+BB9XOV7Chbz8WDj5j6orLbKk=; b=Zn8ldC9PhngsyS
	9aSQxipo6TO+2kfOY40FnVE9LQtIsgrSXUwqufMielGwxlWiATH8v8n4EwYFN9w9ccOQSWygZy3dw
	uHmfIvia1aJ5+0Ta2nFPXFfn5LdYNJgv3WIzRGHCTd4d7D6POG9FbM+8Q5kFWPAQnS9cNB8gXvL2m
	oQxpYno0aB1j75bgatO7gU52b6dhGNpO3hnt10UesYz7oJ0KYW5VGuF52fAbdbhQgqMTMRHLdck3o
	GD88Kl3gDoyatQUuzv3BeIeyfMW/hQSqtgpAhnBZ5TB8+FICpGE61iASiXVqnQstt7aSbgKJaD4mh
	0/nSzbMh8mxE5l5o9oHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkpd-0000000FMJV-1108;
	Thu, 24 Dec 2026 15:34:17 +0000
Received: from mx.gpxsee.org ([37.205.14.76])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkpZ-0000000FMIU-1mu8
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 15:34:15 +0000
Received: from [192.168.1.135] (unknown [85.193.41.45])
	by mx.gpxsee.org (Postfix) with ESMTPSA id E899C9ED47;
	Thu, 24 Dec 2026 16:34:06 +0100 (CET)
Message-ID: <5458eaac-0614-421d-b140-d833be7d55e9@gpxsee.org>
Date: Thu, 24 Dec 2026 16:34:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] spi: xilinx: Fix broken PM suspend/resume
To: Mark Brown <broonie@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>,
 =?UTF-8?Q?Martin_T=C5=AFma?= <martin.tuma@digiteqautomotive.com>,
 linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261130163715.4835-1-tumic@gpxsee.org>
 <179805738005.962067.7921125647846401361.b4-review@b4>
Content-Language: en-US
From: =?UTF-8?Q?Martin_T=C5=AFma?= <tumic@gpxsee.org>
In-Reply-To: <179805738005.962067.7921125647846401361.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_073413_615773_1801C300 
X-CRM114-Status: GOOD (  12.44  )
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
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 21:23, Mark Brown wrote:
>> Add the missing PM suspend/resume callbacks that properly reconfigure
>> the xilinx spi HW on PCIe suspend/resume.
> 
>> This is required in cases where the HW is on a PCIe card connected using
>> one of the Xilinx PCIe cores (e.g. XDMA) like in the case of the Digiteq
>> Automotive FG4 grabber card (mgb4 module).
> 
>> +static int xilinx_spi_suspend(struct device *dev)
>> +{
>> +	struct spi_controller *host = dev_get_drvdata(dev);
>> +	struct xilinx_spi *xspi = spi_controller_get_devdata(host);
>> +	void __iomem *regs_base = xspi->regs;
>> +
>> +	xspi->write_fn(0, regs_base + XIPIF_V123B_IIER_OFFSET);
>> +	xspi->write_fn(0, regs_base + XIPIF_V123B_DGIER_OFFSET);
> 
> This should call spi_controller_suspend() to shut down the message queue
> before we touch the hardware.
> 

Ok. I will add it in v2.

>> +static const struct dev_pm_ops xilinx_spi_dev_pm_ops = {
>> +	SET_NOIRQ_SYSTEM_SLEEP_PM_OPS(xilinx_spi_suspend,
>> +				      xilinx_spi_resume)
> 
> Does this avoid -Werror with CONFIG_PM_SLEEP=n?
> 

No. I have no idea why I have not updated this patch to use the 
DEFINE_NOIRQ_DEV_PM_OPS macro like I did in the xdma case...

I will provide a v2 next year, when I'm back at work and can test it on 
the HW.

M.

