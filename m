Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751D0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 14:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HYMH1e1z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khF3tMLl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fryjRJVYJMPZ56xzMXswzSYcxJQvIR00Iv9kR5yUZ3Q=; b=HYMH1e1zokyxf5/YpL6V52rJ/C
	Q2kzrWuiBTrzxoU5iF9Uo9hEXvC8qSdNr5dZPQdDKewfWyf7S1XWh0IS3K6FO6IASmzl726/Qy5L8
	ytN1EjBQHwtBDwGJCeaATox5KT2K3dgMMFGZrG/d8bcvI638JrwaVKhFAqx0BsW6c78s02I4PnrB0
	wjbR+GA0kqPVjLDzVuR3kX6MBLJvPvwlq4qePDvfg6GrP/4wkw7Rre0bGPpVNBQvpFN1b6GlWL/A2
	q473JP9qvNGMq4HVqss/pzt0wqkgvA9SdDSrVPiBpVwq3HBHI9OX3mksZR7RO82hGiSyhswXu7YY1
	VR3dq6pQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNGa-0000000Dd1K-3xfI;
	Wed, 23 Dec 2026 14:24:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNGZ-0000000Dd0m-2NqP;
	Wed, 23 Dec 2026 14:24:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B162060CF3;
	Wed, 23 Dec 2026 14:24:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C0F41F000DA;
	Wed, 23 Dec 2026 14:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035870;
	bh=fryjRJVYJMPZ56xzMXswzSYcxJQvIR00Iv9kR5yUZ3Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=khF3tMLlg/d+tldnpwZ+iM1BlXQFVz4O2rLo23y5imvKzLjxJXNZnVpBCEgPdbssv
	 Oj9fjHf9FhPr0U2MG7T5SzgVqXmTzrQzTVbFZRV1FZjYKLRwZjxn3ZYLvtzJN2UCPx
	 API3baOIdaJ1gofFvvXI28iLLYML0gcjGMyyBoqUcBLJP5Bld1dNpPNu4GUPLW7RbV
	 5XT7MFDfMYkYqyvy0d8sWswC5RaipX+3xDGre38mzum++nGbj8ACeFjVhrxUc+oQZc
	 B0RqgttxMDH4FKXWcXoQkTtqYyCtdtWHJs4Yi6H0jxMtkD6WWIrN1cCSaU+McGR/xA
	 TeIco4EGxak1A==
Date: Wed, 23 Dec 2026 19:54:03 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: "YCLU4@nuvoton.com" <YCLU4@nuvoton.com>
Cc: Joey Lu <a0987203069@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	"YCHuang3@nuvoton.com" <YCHuang3@nuvoton.com>, "SCHung@nuvoton.com" <SCHung@nuvoton.com>, 
	Hui-Ping Chen <hpchen0nvt@gmail.com>, "linux-phy@lists.infradead.org" <linux-phy@lists.infradead.org>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v9 4/4] phy: nuvoton: phy-ma35d1-usb2: extend to
 dual-port with OTG support
Message-ID: <ayvZeBAuP8YbTeUm@debian>
References: <20261111073137.381966-1-a0987203069@gmail.com>
 <20261111073137.381966-5-a0987203069@gmail.com>
 <179578192017.13164.17032072234431650540.b4-reply@b4>
 <fc0f61f4-cad1-464b-9bea-b520e9cf7e2c@gmail.com>
 <SE1PPF99493944556A6A1577A88D5F10FD5F54E2@SE1PPF994939445.apcprd03.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <SE1PPF99493944556A6A1577A88D5F10FD5F54E2@SE1PPF994939445.apcprd03.prod.outlook.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 07:44:11AM +0000, YCLU4@nuvoton.com wrote:
> 
> -----Original Message-----
> From: Joey Lu <a0987203069@gmail.com>
> Sent: Monday, November 30, 2026 10:02 AM
> To: Manivannan Sadhasivam <mani@kernel.org>
> Cc: Vinod Koul <vkoul@kernel.org>; Neil Armstrong <neil.armstrong@linaro.org>; Rob Herring <robh@kernel.org>; Krzysztof Kozlowski <krzk+dt@kernel.org>; Conor Dooley <conor+dt@kernel.org>; Arnd Bergmann <arnd@arndb.de>; Catalin Marinas <catalin.marinas@arm.com>; MS10 YCHuang3 <YCHuang3@nuvoton.com>; MS10 SCHung <SCHung@nuvoton.com>; Hui-Ping Chen <hpchen0nvt@gmail.com>; MS10 YCLu4 <YCLU4@nuvoton.com>; linux-phy@lists.infradead.org; devicetree@vger.kernel.org; linux-arm-kernel@lists.infradead.org; linux-kernel@vger.kernel.org
> Subject: Re: [PATCH v9 4/4] phy: nuvoton: phy-ma35d1-usb2: extend to dual-port with OTG support
> 
> CAUTION - External Email: Do not click links or open attachments unless you acknowledge the sender and content.
> 
> 
> On 11/27/2026 8:18 PM, Manivannan Sadhasivam wrote:
> > On 2026-11-11 15:31 +0800, Joey Lu wrote:
> >> PHY0 and PHY1 use the same power-on/reset sequence in USBPMISCR, with
> >> PHY1 control bits shifted 16 positions relative to PHY0.  A separate
> >> driver for PHY1 would duplicate this logic, so the existing driver is
> >> extended to manage both ports.
> >>
> 
> --------------8<-----------------
> 
> >> diff --git a/drivers/phy/nuvoton/phy-ma35d1-usb2.c
> >> b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
> >> index 0b9976fb15c1..bc706356c434 100644
> >> --- a/drivers/phy/nuvoton/phy-ma35d1-usb2.c
> >> +++ b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
> >> @@ -1,6 +1,12 @@
> >>   // SPDX-License-Identifier: GPL-2.0
> >>   /*
> >> - * Copyright (C) 2024 Nuvoton Technology Corp.
> >> + * Nuvoton MA35D1 USB 2.0 PHY driver
> >> + *
> >> + * Supports PHY0 (USB0 OTG port, shared between DWC2 gadget and
> >> + EHCI0/OHCI0)
> >> + * and PHY1 (USB1 host-only port, used by EHCI1/OHCI1). The hardware
> >> + mux on
> >> + * PHY0 switches automatically via the USB ID pin.
> >> + *
> >> + * Copyright (C) 2024-2026 Nuvoton Technology Corp.
> > Are you affiliated with Nuvoton? Your email doesn't say so. So you do
> > not have the authority to change the copyright (not even extend it).
> Sorry about that. I'll restore the original line and keep it unchanged.
> 
> Hi Mani,
> Yes, I'm a Nuvoton employee, and this reply is sent from my company address to show that. I submitted the earlier versions from my personal mail only because the company mail setup goes through a proxy, which is unreliable for sending patches.
> I'll restore the original "Copyright (C) 2024 Nuvoton Technology Corp." line in v10 and leave the copyright untouched.

Thanks!

- Mani

-- 
மணிவண்ணன் சதாசிவம்

