Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A31606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j16243KP;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EuLMneDy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:Cc:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rUQ0Zd4YxTdINqOszZyXtqoXxmbc/rdcdrCF901HeI0=; b=j16243KPJ/VROr
	sxtAN8gRPKy2oPOxjSsov+ROi52M/UvwPxCyRygb3ZEzmSh4u/f4JUXjXO2X57cbaK3jrQXUndwbq
	vhfdFJtbDkHqfUkkgTdyHSnRW06R0zLFLsJbJh/XuKPoZ6jLSI8GRkDEkxWdnHGMajXKSR0dqEw9I
	w0C+2hut6FRWp6ishUE+N5scXK7sIROWRKkZuGx2+V59mNXauYa7eEGMvbarI9sYauG3Ek61rFedW
	gFV0CsUL/Pcy66GiMAJNeh/71Y0Phfgx+rdSM54nJ6z/r7GSa6yNE9yU14TLCjzd6b6vF4uLbsgro
	3weJFGtqEwxEDASf6o/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNbn-000000089Ld-23GQ;
	Tue, 01 Dec 2026 13:09:23 +0000
Received: from mail-m158234.netease.com ([47.251.158.234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNYT-000000081U0-29Od;
	Tue, 01 Dec 2026 13:06:00 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56afb6577;
	Tue, 1 Dec 2026 21:05:52 +0800 (GMT+08:00)
Message-ID: <04986d10-87f2-40ba-aeb4-486c1d39ac72@rock-chips.com>
Date: Tue, 1 Dec 2026 21:05:51 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, robh@kernel.org, maz@kernel.org,
 pgwipeout@gmail.com, linux-pci@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] PCI: rockchip-dw: Fix potential stale INTx handler on
 probe failure
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, lpieralisi@kernel.org,
 kwilczynski@kernel.org, mani@kernel.org, bhelgaas@google.com, heiko@sntech.de
References: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa231b62d1c03a4kunmaea2941f1babc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSBlCVkgZGU8dS04eGkMZQ1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=EuLMneDyanNwyra5XguVPKP3L8Axh/UHrWKbIC1K+6dQ7gxYt3N2BYpe0HMWzNamDD3QMIB+fD0mZg3BfWVqLxHHy/7iYG76IP7UhdoYSopufduGRsLV7FAaNqQ2Z2t6yaJLWMRFHYRtS6/K7fnW2C/f0z3vDBdtZolpSR6+tUI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=rUQ0Zd4YxTdINqOszZyXtqoXxmbc/rdcdrCF901HeI0=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_050558_569121_2DB01E87 
X-CRM114-Status: GOOD (  13.66  )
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

在 2026/12/01 星期二 20:29, Guangshuo Li 写道:
> If host initialization fails, probe cleanup releases the Rockchip
> controller but leaves the chained INTx handler and its domain
> registered. Both retain pointers to the freed controller.
> 
> Clear the chained handler and remove the unused domain before returning
> the host initialization error.
> 

Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>

> This issue was found by our static analysis tool under development.
> 
> Fixes: e8aae154df61 ("PCI: rockchip-dwc: Add legacy interrupt support")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>   drivers/pci/controller/dwc/pcie-dw-rockchip.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> index ab2e26699409..138f69d0a18c 100644
> --- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> +++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> @@ -736,6 +736,8 @@ static int rockchip_pcie_configure_rc(struct platform_device *pdev,
>   	ret = dw_pcie_host_init(pp);
>   	if (ret) {
>   		dev_err(dev, "failed to initialize host\n");
> +		irq_set_chained_handler_and_data(irq, NULL, NULL);
> +		irq_domain_remove(rockchip->irq_domain);
>   		return ret;
>   	}
>   
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> 
> 


