Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDB0606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZsYsXDPD;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fHenqE8u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:Cc:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RFgcZYh9+xSxFVbvcjNtpbZMe4mhIjp4IFjC6haEipg=; b=ZsYsXDPDgK/372
	Q5IekdIBpMqX8K2qVoh96hDz3EnQB6TyRmNtvUsNSWktlabUBEo/FDaCmNIDOFynDl09v/VXfMjkh
	LFIsRZSr3cEJU5n+l7lAJEEsOJYbDwF/jmzXOw4iTgEOj2CR111o7VHMmB7mybwRjdGlFh9Dr3BPv
	7J3gkrOvYIwgYR4poeg89paTO1El57C2RZ+6gEADjv+osk95NBEDT59y95jeim53KXlrDSRFvVJRR
	zxVEXJOLdxRxy8soU+1hPQKsGLRU5SACKTiZikNhkf/RBD6pzxmX+yE+e23UfOoqHrp6iJ5cSP23b
	f8wU0B9xdx9X+hZ1r19w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwwH-00000003ndC-2EHc;
	Mon, 30 Nov 2026 08:40:45 +0000
Received: from mail-m16023652119.xmail.ntesmail.com ([160.236.52.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwwA-00000003nZk-2y13;
	Mon, 30 Nov 2026 08:40:41 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 567d522fd;
	Mon, 30 Nov 2026 16:40:29 +0800 (GMT+08:00)
Message-ID: <5b757016-3926-4123-a02b-d7348448b535@rock-chips.com>
Date: Mon, 30 Nov 2026 16:40:28 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, =?UTF-8?Q?Enrique_Hern=C3=A1ndez_Bello?=
 <ehbello@gmail.com>, lpieralisi@kernel.org, kwilczynski@kernel.org,
 bhelgaas@google.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, heiko@sntech.de, dlemoal@kernel.org,
 devicetree@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/2] PCI: rockchip-host: Make the PERST# inactive delay
 configurable
To: Manivannan Sadhasivam <mani@kernel.org>, Igor Velkov <iav@iav.lv>
References: <20261104215848.2087944-1-ehbello@gmail.com>
 <20261104215848.2087944-3-ehbello@gmail.com>
 <179596114526.2288.5995800864070065544.b4-reply@b4>
 <20261129-rockchip-pcie-ltssm-order-1@iav.lv> <aw0rinzOKMPaQlPU@debian>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <aw0rinzOKMPaQlPU@debian>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa22b9cda8303a4kunma8d2a1caede644
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQ0JJVktJTRkeTExKHksZTlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=fHenqE8u+/69Nw9D1tVbSFL7QNQ4NoKL4gdM+RI/hp80VqX0ZI7sXt1ZLZp14yIAFnCUGNrzf8qg4AhIHg1jKXymvPoCjY5+z8e8+JrxfpyxTInAoRchMjEFlPul29O1seBkzRM0gKUDNPyCtIHAhhk4oGQ4rwiTWZ+Yf1bW+zs=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=RFgcZYh9+xSxFVbvcjNtpbZMe4mhIjp4IFjC6haEipg=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_004039_453413_ACA7DE0A 
X-CRM114-Status: GOOD (  17.72  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

在 2026/11/30 星期一 15:57, Manivannan Sadhasivam 写道:
> On Sun, Nov 29, 2026 at 08:20:36PM +0200, Igor Velkov wrote:
>> On 2026-11-29 19:35 +0530, Manivannan Sadhasivam wrote:
>>> Basically, I just moved the LTSSM start after PERST# deassert and increased the
>>> status check to 1s as per the spec.
>>
>> The diff does not move the start of training: rockchip_pcie_init_port()
>> already sets PCIE_CLIENT_LINK_TRAIN_ENABLE for the RC, in the
>> PCIE_CLIENT_CONFIG write before the core resets are released. The moved
>> write only sets the bit again, so the 1 s timeout is the only change.
> 
> Ah, I didn't look into the implementation of rockchip_pcie_init_port(). But it
> feels super weird to start the LTSSM in two successive places without a comment
> in the code.
> 

Looking back through the git history, this appears to be a leftover from
the rework that added EP support. In practice, rockchip_pcie_init_port()
should not enable LTSSM, that call can simply be removed. The LTSSM
enable in rockchip_pcie_host_init_port() could then be moved to after
#PERST is deasserted.

>> To start training after PERST#, init_port() would have to clear the bit
>> for the RC (PCIE_CLIENT_LINK_TRAIN_DISABLE).
>>
>> Enrique, a test on the ROCK Pi 4C that needs no register change:
>> move msleep(PCIE_T_PVPERL_MS) to before rockchip_pcie_init_port().
>> The pulse stays ~100 ms, but training starts only just before PERST#
>> is released.
>>
> 
> That reduces the delay window, which can help. But ideally, LTSSM should be
> started after PERST# deassert. But doing so would require some code reorg and
> need to ensure that the sequence mentioned in the hardware manual is not
> disturbed.
> 
> Perhaps, Rockchip folks should make such a change?
> 
> Shawn, comments?
> 
> - Mani
> 


