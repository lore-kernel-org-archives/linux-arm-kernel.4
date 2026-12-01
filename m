Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBBC606A6A7
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 07:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pnuyF+nP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7CaB8p+8tKKbPRXHGl5r46fdNEiK3JFw7XOQtgdl4Gc=; b=pnuyF+nPO8RtuD
	RAwW64LwynDQOS6hAFrP+nabePxa3uscJGOAVpIuGkFt+G6vCeNXEAdLdfncoMTRM/2PSVwab2+SR
	qFrqLkAP8xFd1I9h2JjrOXsbswsjTXpEel9RLpaTs9Pq5Zzr5NFaBiOcqvyN9QU4ZRObwnpxgRhtA
	xVypDzKxNpqLoPtDm2uTL9QWeud0nAFbZ4ytI//6mY7Q1z4ashH3vutrVx5cU5EbZcmCOUEFTxePC
	U77P0S/6ix6E9vPWJFfjYUw65LN4kCnJsChMPpQuOI5THLG7d5mgGuWYCss85hu/KjOUrPEBMbimR
	liKsEGxXZqQO34lG+7JQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYI2Z-00000006s71-0lcn;
	Tue, 01 Dec 2026 07:12:39 +0000
Received: from mx.socionext.com ([202.248.49.38])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYI2V-00000006s6X-3YAR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 07:12:37 +0000
X-CSE-ConnectionGUID: 2/CCztYCSmixl89QUjD4gw==
X-CSE-MsgGUID: kjO7IhC6TY+pAndGiw3lqg==
Received: from unknown (HELO kinkan3-ex.css.socionext.com) ([172.31.9.52])
  by mx.socionext.com with ESMTP; 01 Dec 2026 16:12:32 +0900
Received: from mail.mfilter.local (mail-arc02.css.socionext.com [10.213.46.40])
	by kinkan3-ex.css.socionext.com (Postfix) with ESMTP id 74BDB2068E57;
	Tue,  1 Dec 2026 16:12:32 +0900 (JST)
Received: from iyokan3.css.socionext.com ([172.31.9.53]) by m-FILTER with ESMTP; Tue, 1 Dec 2026 16:12:32 +0900
Received: from [10.212.246.29] (unknown [10.212.246.29])
	by iyokan3.css.socionext.com (Postfix) with ESMTP id 0981910D843;
	Tue,  1 Dec 2026 16:12:32 +0900 (JST)
Message-ID: <8ad64e84-bd13-4379-b2be-2f6c89461202@socionext.com>
Date: Tue, 1 Dec 2026 16:12:32 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI: uniphier: Tear down legacy interrupts on host
 removal
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, lpieralisi@kernel.org,
 kwilczynski@kernel.org, mani@kernel.org, bhelgaas@google.com,
 mhiramat@kernel.org, p.zabel@pengutronix.de
Cc: robh@kernel.org, linux-pci@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261130-7242f82796-u44-0@mail.sdu.edu.cn>
Content-Language: en-US
From: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>
In-Reply-To: <20261130-7242f82796-u44-0@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_231236_023560_EDCBEA48 
X-CRM114-Status: GOOD (  14.47  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 2026/11/30 1:30, Guangshuo Li wrote:
> The host driver leaves its chained handler and INTx domain installed
> when host initialization fails or the driver is removed. Detach the
> handler and release the interrupt mappings in the host deinit callback.
> On removal, stop the root bus before releasing the controller resources.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 7e6d5cd88a6f ("PCI: uniphier: Add UniPhier PCIe host controller support")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>   drivers/pci/controller/dwc/pcie-uniphier.c | 38 +++++++++++++++++++++-
>   1 file changed, 37 insertions(+), 1 deletion(-)

Thank you for the patch.

I reviewed the changes and they look reasonable to me.

I also tested repeated unbind(and port removal)/bind cycles of the controller
on the real board like that:

   cd /sys/devices/platform/soc@0/66000000.pcie
   echo 1 > pci0000\:00/0000\:00\:00.0/remove
   cd driver
   echo 66000000.pcie > unbind
   echo 66000000.pcie > bind
   cd -

And the controller was reprobed successfully and the root port was recreated
without warning or errors.

I don't see any obvious issues with this change.

Thank you,

---
Best Regards
Kunihiko Hayashi

