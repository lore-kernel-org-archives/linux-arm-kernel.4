Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CC4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 02:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IioO0qJh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEQyu1et
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sYngKzMfCYG7jR+bYjAExyE1U2GgIXmnUa6CTN0dcV8=; b=IioO0qJhlkW3XZ/9Mu9NNqGVFI
	SYbp19n1VStlU+/9oSV+uf2zLMoyfrMe2RTxt/fGm42NGpg9xUuKyi6s/NqxfyYWluOTOgrs63gYS
	KhgpZ03zsfinmXrjsSvI22z5qaG0crKZ14VlhpiVygC9bdj3cm0b/ssweAIo7rKSSJi9ZZgBs6B7J
	4ZdI5LvqH4KpqOSnIWlCRktbN7k6dc5dvoSRsLgGWdigCElFOXtXU2sXM7smKDqkhN5C2oxa9iSPR
	XtY9O1GJsSkfT/0W1iBpMfSeYDEnTPAGu8+e9KFyYRKZcRE+5risQVkoR45xkbTSMfsrY+uWQZP8R
	0LX9HPxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcCrq-00000002L0E-1djz;
	Sat, 12 Dec 2026 02:29:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcCrp-00000002Kzk-1KV4
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 02:29:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 533BF60E96;
	Sat, 12 Dec 2026 02:29:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8582A1F00936;
	Sat, 12 Dec 2026 02:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797042584;
	bh=sYngKzMfCYG7jR+bYjAExyE1U2GgIXmnUa6CTN0dcV8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UEQyu1et49vs0KyPQujEd2wghK9rEVa0UAbFCjJzRljMdnLxSidRe8cDoERiT4f92
	 cibGIauPwoJBiH1mXpYElid3OlcjZUfaQxkUSpPdRkBGnR+zXKkv6VvlamTsRqYQEb
	 t9pIE9qxAUk3/vQAeo1RaV+ZfpbhpPtLl2yjZr7md1ccNhuprzaptd6ECossdAWm5z
	 eVbCOXVvxpZuPIJ799RB28mm56doCYnWmRS7kWcE8n6x8UfWDqiZxTQWLQdF2CMe0T
	 58m3qJTujhAMyCeQkwARSInPUKgDCjA8blRe7nFHGSRukv1Pbh+W7DrCUQF6gmBN47
	 tECe52jWJREBA==
Date: Sat, 12 Dec 2026 07:59:28 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Christian Bruel <christian.bruel@foss.st.com>
Cc: lpieralisi@kernel.org, kwilczynski@kernel.org, robh@kernel.org, 
	bhelgaas@google.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	linux-pci@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, fabrice.gasnier@foss.st.com
Subject: Re: [PATCH] PCI: stm32: Skip polling L2 acks
Message-ID: <axywUT07pWd8KyTF@debian>
References: <20261208165239.962501-1-christian.bruel@foss.st.com>
 <axrT4G2ffQl1v-lW@debian>
 <29424300-1c48-4abb-91e1-795730cac93d@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <29424300-1c48-4abb-91e1-795730cac93d@foss.st.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 03:26:44PM +0100, Christian Bruel wrote:
> 
> 
> On 12/10/26 17:38, Manivannan Sadhasivam wrote:
> > On Tue, Dec 08, 2026 at 05:52:39PM +0100, Christian Bruel wrote:
> > > STM32 PCIe does not support L2/L3 Ready, so the poll is not
> > > meaningful here. Thus set skip_l23_ready to skip polling the L2/L3 Acks.
> > > 
> > 
> > I applied this patch, but realised very late that the commit message is
> > misleading or incomplete.
> > 
> > What do you mean by 'STM32 PCIe not supporting L2/L3 Ready'? Controller
> > initiates the L2/L3 state transition by broadcasting PME_Turn_Off TLP to all the
> > downstream device and the device responds back with PME_To_Ack and then
> > PM_Enter_L23 DLLP indicating the entry into L2/L3 Ready state.
> > 
> > So the statement, 'STM32 PCIe not supporting L2/L3 Ready' is quite misleading as
> > it is the property of the device, not controller.
> 
> You are right. What actually fails is the LTSSM status read through DBI
> after the PME_Turn_Off broadcast. Their is a timeout occurring during the
> DEBUG0 read, before checking for the L2_IDLE or DETECT.
> 
> The STM32 does not support L2. Sending PME_Turn_Off seems put the controller
> into an internal idle state but without transitioning to L2_Ready
> 
> > 
> > > Similar issue was addressed on imx6 platform:
> > > https://patch.msgid.link/20260114083300.3689672-2-hongxing.zhu@nxp.com
> > > 
> > 
> > On i.MX6, controller doesn't support querying the link status post PME_Turn_Off
> > broadcast and hence this flag is set to skip it. Is STM32 also has that
> > limitation?
> 
> Yes, the LTSSM DBI read becomes inaccessible after PME_Turn_Off is sent
> 
> A better commit message could be:
> 
> "
> The LTSSM state cannot be accessed on STM32 PCIe after PME_Turn_Off has been
> sent. Set skip_l23_wait to bypass the LTSSM state read, similar to what is
> done on i.MX6.
> "
> 
> What would be the preferred way to fix it? Should I resend the patch with an
> updated commit log, or would you prefer to amend it locally?
> 

I've ammended the commit message, thanks!

- Mani

-- 
மணிவண்ணன் சதாசிவம்

