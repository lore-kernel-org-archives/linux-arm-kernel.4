Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5036606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 01:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W53V6JEJ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TQOoQa9o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mvQX19EdgCMLJybzdckHUFqI24wxLR+S1I4/AlL7Q8g=; b=W53V6JEJ5bQac93Z5kfrwV7fKA
	OFZ1dHO/bKn3SrKHmsnmzMrOvoC+eWw0fcwlKlnNzRyJPxR3ZINmDFuEoYvhjAgK4xnqRhu6v516l
	RMHzpNGVd/uM7/UWPdtpwK7ClukreQty+hms/te3RWSBHSwJh9yTb1Y3O8dWf2cLvBNntD7+6hnTV
	kvNz6OwK11v63mbA6OtAVb5r2hsYgvpNIw5oBDGvErv+R9tbZuWbpIXZEMewn7rzFHTQM7SU45zOF
	rAtvDNqi/n5weVu+M2rvPG44Hxp4gADrpe/W/MxEQCZwf2FYV5nDnD0AY5JnpYixRsG6Net+dL32i
	5m1y1tmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSkI-0000000DcCx-0ljR;
	Thu, 10 Dec 2026 01:14:54 +0000
Received: from mail-qv1-xf45.google.com ([2607:f8b0:4864:20::f45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSkF-0000000DcCX-2HhK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 01:14:52 +0000
Received: by mail-qv1-xf45.google.com with SMTP id 6a1803df08f44-921d9a3a6edso2017686d6.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 17:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796865289; x=1797470089; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mvQX19EdgCMLJybzdckHUFqI24wxLR+S1I4/AlL7Q8g=;
        b=TQOoQa9oEh3jo+UOsbtUh/wRunK61TiwdZT65+VekymBFICBzzo3aO5v7QNwZ/GfPt
         u8MSTsf/fNnLNrFke7VMzu1L5Vj5FhcVAlQhS+brPpxZZRpbaCxY6xvRHqNsSHCSxWTf
         tsizQRJvAB8vQgFSUbf6OlS0OGdoT5o3TokjY3h//2hTgvB1WjM2G2clnAmXE/K6LmFd
         C/d7inibIDzNw46xPVAW9PDMIYl2ng2HXkLrHkYlYTj1QJA1J9WoMqIEyhb+e+wUYRx8
         ngVNwBuLJxgYvIZLBjDgeyGMsCqbObNO+f/0LSFTv1Wyfr0D+wBGbbgRwfXMxl+9OeQx
         OlFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796865289; x=1797470089;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvQX19EdgCMLJybzdckHUFqI24wxLR+S1I4/AlL7Q8g=;
        b=EjHz9fLltlg7uLXNfggdQvoOYvO8QMQ7hACM5WnIi3Scn6OrtQTlT76vKSAzr6jkC+
         5UWK9oNM6Q30I5fXfcWn2qtW+T7w51MAb49mqEIaSvF/bo1q7WOjZQsrLj8x6hK8HXrC
         BISVuPcVVaQ65lGRnbMRXKBswKenZ4kAtlQTOMKNfuw7VQBIi+mf7A5UjtcyPwTmI2xE
         hD8rAjWT+AnSQoUor3AlSkJV8S/mVHfRq7yypOobe32+jVDpHmUvMDXkacq7khXwHdlU
         HT1S4M871DnV9AHDZHdelO7pRKLVarQSUeZKyKL+kkhKPRutUm1GfSfabqEHkqX9ns1u
         GErQ==
X-Forwarded-Encrypted: i=1; AL+hErGaRPff1WJPFgcekMY8cjHpUir5VHcVzvdjI7E2jgE7lkPQ5S0MeI5juzPXU7ZnPBCZFFkSmzRi+n58FSA8MwWU@lists.infradead.org
X-Gm-Message-State: AB4q+uH91nd5DbOV4jv2ydwmAwQBnRmqZpes8EE/C0VSV5E7BKXgCkUy
	MOBtQeVYxkAJ7De+UPtEGneFVWkRupjigwyObNXqru/E8HcKJ/LbtDhvxUN4qMZXwtSHTVVqCLX
	+b1z2Z+2u6g==
X-Received: from qvbiw9.prod.google.com ([2002:a05:6214:f29:b0:921:3237:5413])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:5ae9:0:b0:921:d456:2999
 with SMTP id 6a1803df08f44-923c36e5799mr74119986d6.11.1796865288989; Wed, 09
 Dec 2026 17:14:48 -0800 (PST)
Date: Wed, 09 Dec 2026 20:14:47 -0500
In-Reply-To: <20261203160717.GA811382@bhelgaas>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-s2p-d103-v1-1-4304d05f8af8@mbzuai.ac.ae> <20261203160717.GA811382@bhelgaas>
Message-ID: <willemb.3659193a1ced8@google.com>
Subject: Re: [PATCH net] net: stmmac: intel: Do not call pcim_enable_device()
 on resume
From: Willem de Bruijn <willemb@google.com>
To: Bjorn Helgaas <helgaas@kernel.org>, arina.kharlamova@mbzuai.ac.ae
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?B?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?=" <kwilczynski@kernel.org>, Philipp Stanner <phasta@kernel.org>, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-pci@vger.kernel.org, 
	Vaibhav Gupta <vaibhavgupta40@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_171451_598376_D94738EB 
X-CRM114-Status: GOOD (  25.75  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-24.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bjorn Helgaas wrote:
> [+cc Vaibhav]
> 
> On Tue, Dec 01, 2026 at 11:14:13PM +0400, Arina Kharlamova via B4 Relay wrote:
> > From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> > 
> > intel_eth_pci_resume() calls pcim_enable_device() although the device
> > is enabled in probe and intel_eth_pci_suspend() does not disable it.
> > Since commit 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled
> > status bit") each call raises the enable count. Since commit
> > f748a07a0b64 ("PCI: Remove legacy pcim_release()") each call also adds
> > a pcim_disable_device() devres action. Both pile up with every
> > suspend and resume until the device is unbound. The call does not
> > touch the hardware, because the enable count is already above zero
> > there.
> > 
> > The device stays enabled across suspend, so drop the call.
> > 
> > Fixes: 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled status bit")
> > Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
> > Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> > ---
> > I found this while checking the other drivers that call
> > pcim_enable_device() again on resume, after the discussion of the t7xx
> > fix:
> > https://lore.kernel.org/all/20261201-s2p-d64-v1-1-c9147b2eedb0@mbzuai.ac.ae/
> > 
> > With the help of an AI coding assistant (Claude); I reviewed the
> > analysis and the fix. Not triggered at runtime. Compile-tested only,
> > not tested on hardware.
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c | 6 ------
> >  1 file changed, 6 deletions(-)
> > 
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
> > index fcd8008545c2..d624f61a35d9 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
> > @@ -1269,15 +1269,9 @@ static int intel_eth_pci_suspend(struct device *dev, void *bsp_priv)
> >  static int intel_eth_pci_resume(struct device *dev, void *bsp_priv)
> >  {
> >  	struct pci_dev *pdev = to_pci_dev(dev);
> > -	int ret;
> >  
> >  	pci_restore_state(pdev);
> >  	pci_set_power_state(pdev, PCI_D0);
> > -
> > -	ret = pcim_enable_device(pdev);
> > -	if (ret)
> > -		return ret;
> > -
> >  	pci_set_master(pdev);
> >  
> >  	return 0;
> 
> This looks like another candidate for simplification.
> intel_eth_pci_driver already uses generic power management via
> stmmac_simple_pm_ops, but that ends up in intel_eth_pci_suspend() and
> intel_eth_pci_resume().  Both of those look like they're probably
> redundant and could be completely removed because the PCI core power
> management should take care of what they do.

Arina, is that a better approach and skip the current fix entirely?

This late in the cycle, either is net-next material.

