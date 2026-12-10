Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4424606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R6IVk77t;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ay2lu8ra
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KardZDxjbNIhwRYOqN4nbN/kzzzpzVHKOtIsuDavK+w=; b=R6IVk77te+BrRhqOXsQQfCZr3B
	JTxzNT4dGJDynUGonnT0AIUuO72Q+x97TOy2Zu6MPQdrT+pGo3TR0n31F5Xhfp9ffkZ1IEobFC8dg
	3iQSfaDPxoRRmIexyAcMI87aQnhH3ztiKwwzlo5LGinOqmldG4Jng5FT3wqIZyD3/lrEce0B9y0rG
	LN63Dx+dJEtFrQS3zqAuBw3lDFWwaVj0cdTcie9UqNuQ5ufx40jRtp6YzRovXC2JlVhBkbERfKNB0
	NR/gPmr53A4B480pfxIM5xts9oz/LrE9rVGwkIozfLti/KwFTEGF5FHem3+a/0hxmVPIqyL4KuXrf
	r4iIsbLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl9F-0000000GbeM-2RjF;
	Thu, 10 Dec 2026 20:53:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl9E-0000000Gbe0-3JJY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:53:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 78F7B409FB;
	Thu, 10 Dec 2026 20:53:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 294AE1F0092B;
	Thu, 10 Dec 2026 20:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936032;
	bh=KardZDxjbNIhwRYOqN4nbN/kzzzpzVHKOtIsuDavK+w=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=Ay2lu8raHVni3XEBOLj6Y+DAJht76so17v6oT+MqA6BYt6WXSf/w3PiLa5qgNcjHa
	 xZToUtMAM2eINyY8LiOXeB1joLLdf8zmGqDiNNc2z4awIKtySm1mulmok8HzKxZ6Qw
	 cCpIDv1FBkpEV7XoxCseRYjXkpNZB/J3AKS7qtb3KXeO83Hrw73N7ssAin8H47e+6v
	 4x1Sa+F6s4Ko8/xqGhKLpWE+FYLgSjL/5DCZeAzO435DstbM7MIhC00rggdCBQ/Mx8
	 xVXzVowuhB8lfxjfxgfXMgK+MGfUrf/eaF85jzTJaTePCblGCNN4u6EV/1mdx58z0n
	 3bsdZx8P1jyQw==
Date: Thu, 10 Dec 2026 14:53:51 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Richard Zhu <hongxing.zhu@nxp.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Sahil Malhotra <sahil.malhotra@nxp.com>
Subject: Re: [PATCH] PCI: imx6: Fix kernel oops on user-mode external aborts
Message-ID: <20261210205351.GA1760965@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124131432.695946-1-stefan.ghetu@nxp.com>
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

On Tue, Nov 24, 2026 at 03:14:32PM +0200, Stefan Ghetu wrote:
> From: Richard Zhu <hongxing.zhu@nxp.com>
> 
> When a user-space process (e.g., memtool) accesses an OP-TEE protected
> memory region, the SoC raises an external abort (FSR code 8). The
> imx6q_pcie_abort_handler() registered for this fault code attempts to
> decode the faulting instruction by directly dereferencing the saved PC:
> 
>     unsigned long instr = *(unsigned long *)pc;
> 
> However, for user-mode aborts, the PC points to user-space memory. This
> unchecked dereference from kernel mode triggers a secondary domain fault,
> which is not hooked by any handler. The fault then escalates to an
> "Internal error: Oops" and crashes the kernel:
> 
>     Unhandled fault: page domain fault (0x01b) at 0x006e3316
>     Internal error: : 1b [#1] SMP ARM
>     CPU: 0 UID: 0 PID: 1415 Comm: memtool
>     PC is at imx6q_pcie_abort_handler+0x4/0x7c
>     LR is at do_DataAbort+0x3c/0xb0
> 
> The abort handler was designed only for kernel-mode PCIe configuration or
> I/O space accesses and never hardened for user-mode faults.
> 
> Fix this by:
> 
> 1. Checking if the abort occurred in user mode and returning early to let
>    the normal fault path deliver SIGBUS to the faulting task (as already
>    specified in the hook_fault_code() registration).
> 
> 2. Using get_kernel_nofault() to safely read the instruction for
>    kernel-mode aborts, preventing recursive faults if the kernel PC is
>    invalid.
> 
> This ensures user-mode aborts are handled gracefully without crashing the
> kernel, while preserving the existing fixup behavior for legitimate
> kernel-mode PCIe access faults.

A SIGBUG is definitely better than a kernel crash, so this is good.

I think the SIGBUS is different than the behavior users would see on
other arches, isn't it?  E.g., on x86, MMIO reads that terminate with
a PCIe error like Completion Timeout or Unsupported Request typically
look like reading ~0 data to a user program with no SIGBUS (and that's
what this function does for kernel reads).

This mentions OP-TEE specifically, but I suppose the SIGBUS behavior
also applies to accesses to a PCIe device that is powered off or
doesn't respond?

> Fixes: 415b6185c541 ("PCI: imx6: Fix config read timeout handling")
> Signed-off-by: Sahil Malhotra <sahil.malhotra@nxp.com>
> Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> ---
>  drivers/pci/controller/dwc/pci-imx6.c | 20 ++++++++++++++++++--
>  1 file changed, 18 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
> index 0377d72b54ea6..9a9cc35f6559f 100644
> --- a/drivers/pci/controller/dwc/pci-imx6.c
> +++ b/drivers/pci/controller/dwc/pci-imx6.c
> @@ -669,8 +669,24 @@ static int imx6q_pcie_abort_handler(unsigned long addr,
>  		unsigned int fsr, struct pt_regs *regs)
>  {
>  	unsigned long pc = instruction_pointer(regs);
> -	unsigned long instr = *(unsigned long *)pc;
> -	int reg = (instr >> 12) & 15;
> +	unsigned long instr;
> +	int reg;
> +
> +	/*
> +	 * This handler is only for kernel-mode PCIe config/IO space accesses.
> +	 * User-mode aborts must be handled by the normal fault path, which will
> +	 * deliver SIGBUS to the faulting task. Dereferencing a user-mode PC
> +	 * from kernel context triggers a secondary fault that escalates to an
> +	 * unhandled kernel oops.
> +	 */
> +	if (user_mode(regs))
> +		return 1;
> +
> +	/* Safely read the faulting instruction to prevent recursive faults */
> +	if (get_kernel_nofault(instr, (unsigned long *)pc))
> +		return 1;
> +
> +	reg = (instr >> 12) & 15;
>  
>  	/*
>  	 * If the instruction being executed was a read,
> -- 
> 2.53.0
> 

