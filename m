Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D4C606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r+gwioyj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5pwCT0e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7EMrehf5LkjWcnJpDi6CzIoOguksEAV5+S2WP9lXC38=; b=r+gwioyjiyQlfFR4ZbkKAaYoFE
	yE1M1N1e5fZUvuBS3npP+ZbMSM0sV5f6VGl+C0+dRY9Qqwa2OtbqluWBRsR2Mv0n6hUTJPBe1ZC7h
	LNmCsSMbAaaTyeU409P4KlnLNBHMP/tFmpaO8cXpIYnl5KTekISuUzimA7omV8vGHD5pRUTnkxU86
	z8o7aVHpYy29QD1WnepY1b2VXtiBRyj1DSnn2gY+vAo+n1ynS9oNg+9NTPGD6iotWwJjYwA1ggYMs
	b6iD0OaS1DU+oR+mDc6vO7vAASBUuXe3ki9H578XmntUvYxp3xEUQTbM+5Ws2c5V6U9z54ZAufO67
	HC/FZ56Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhAZ-0000000G0Cz-2MvB;
	Thu, 10 Dec 2026 16:38:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhAX-0000000G0CM-46Cw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:38:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3FE87601FF;
	Thu, 10 Dec 2026 16:38:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353FC1F00936;
	Thu, 10 Dec 2026 16:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920737;
	bh=7EMrehf5LkjWcnJpDi6CzIoOguksEAV5+S2WP9lXC38=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i5pwCT0ed3ngxF/Zs7IqF/nhCICZDISofz9U1k+3N4pIu2Vf2/7Hnwvo2syh2WesG
	 RSYXA+hyXzlA11woI+puuxYzP/wMx+v1JdQvfXopUQQ8mg3pNaydTxv0jCG/9lMoYk
	 jg8A8s3CbIVYaUaRGArEfYIov9Zz4NDCIGTHYwGdr6U4+523ZLwo6V++1Qog9Wy3K1
	 rSFli6X4oQByKQwIPRIlcE20uQ0kJXBKRmVsH1Tco+7dkx/XiUiP2j1p5V2nzwEcTL
	 Vden8rw7wTo+4fjDq/qYqRb2PtIvK4aJgsaE4FcGPtP9LV1LhU5sRb7CkkLOt+FEFH
	 +vnTMYaIxF0YQ==
Date: Thu, 10 Dec 2026 22:08:48 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Christian Bruel <christian.bruel@foss.st.com>
Cc: lpieralisi@kernel.org, kwilczynski@kernel.org, robh@kernel.org, 
	bhelgaas@google.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	linux-pci@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, fabrice.gasnier@foss.st.com
Subject: Re: [PATCH] PCI: stm32: Skip polling L2 acks
Message-ID: <axrT4G2ffQl1v-lW@debian>
References: <20261208165239.962501-1-christian.bruel@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261208165239.962501-1-christian.bruel@foss.st.com>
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

On Tue, Dec 08, 2026 at 05:52:39PM +0100, Christian Bruel wrote:
> STM32 PCIe does not support L2/L3 Ready, so the poll is not
> meaningful here. Thus set skip_l23_ready to skip polling the L2/L3 Acks.
> 

I applied this patch, but realised very late that the commit message is
misleading or incomplete.

What do you mean by 'STM32 PCIe not supporting L2/L3 Ready'? Controller
initiates the L2/L3 state transition by broadcasting PME_Turn_Off TLP to all the
downstream device and the device responds back with PME_To_Ack and then
PM_Enter_L23 DLLP indicating the entry into L2/L3 Ready state.

So the statement, 'STM32 PCIe not supporting L2/L3 Ready' is quite misleading as
it is the property of the device, not controller.

> Similar issue was addressed on imx6 platform:
> https://patch.msgid.link/20260114083300.3689672-2-hongxing.zhu@nxp.com
> 

On i.MX6, controller doesn't support querying the link status post PME_Turn_Off
broadcast and hence this flag is set to skip it. Is STM32 also has that
limitation?

- Mani

-- 
மணிவண்ணன் சதாசிவம்

