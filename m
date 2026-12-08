Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D9F606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 22:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vZrAjFa+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcMuwDCj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=efkQeEnxg4VQbTB8bVufARbUWUHvFT0T2JhIQFRTOXQ=; b=vZrAjFa+UVkA90L8SCCB92uOOW
	e0mfZskkqtS+oTXzR8ok0TGCxkvq4axjVM47TLRhzmO5k48cFJWYcoFMfoWL2I1IPP3PInGWI3q7k
	yTO9c1pz9PW76rgXPshka+wuYgvlpzHmIuX4GvtdNBaf2olA1aWnbzfPRlp3rQu2tjUDXMAr/ynJe
	KvcLtoB8QxU4+FU0vGUnTAAvNsKjN+1qcWTACuG4SW9/nPz0xSpnIKPt0WR5NYIaCl4Y+Az8EAD1M
	AIriWAtopKUDHJ5IkXN8AzsybxMc3Eg09pdlm2LrBlHDWy9sxe1a/m3kPp7R5taf6MlxddFxe/f2E
	H7WuhtZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb3Yw-0000000AUQu-1848;
	Tue, 08 Dec 2026 22:21:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb3Yu-0000000AUQe-0I1R;
	Tue, 08 Dec 2026 22:21:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F156260051;
	Tue,  8 Dec 2026 22:21:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61E951F0092B;
	Tue,  8 Dec 2026 22:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768486;
	bh=efkQeEnxg4VQbTB8bVufARbUWUHvFT0T2JhIQFRTOXQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NcMuwDCjdprsKmrTReuN8zI16CRN0gTkfoSFodhXgA1ZjHJoZXgmxHIW7trwKAZze
	 dXTW7JTcd9xDrctB7C0bVQxVhVuu9mukh+e5cnjSuQjSpdNZ+63iM0C80D7m/Fb72k
	 f9AiaZ50/NeU1RxhZZAsl2DhV6VVwsb4WGAywHJGzz6xRqMKcwFGOWgOUZ4cT1xkGB
	 OEzyRKm20X3OiHWZp9IZM4G70J5bcBkXpQqkn03Fcx6jkjNgsIVslGKB/gMSMTc9L+
	 lGxqDcnNJSVlSJG/ru9ZB39ewmLAwkpmjyLE9rmePY6wQDGfGjjek1w5Em11Qo0Y7L
	 oVCvkW5VGwgUQ==
Date: Tue, 8 Dec 2026 23:21:18 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Yue Wang <yue.wang@amlogic.com>,
	Hans Zhang <18255117159@163.com>, Keith Busch <kbusch@kernel.org>,
	mx2pg@pm.me, Lukas Wunner <lukas@wunner.de>,
	Frank Li <Frank.Li@nxp.com>,
	Mahesh Vaidya <mahesh.vaidya@altera.com>,
	Ricardo Pardini <ricardo@pardini.net>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rob Herring <robh@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Myron Stowe <myron.stowe@redhat.com>, Jon Mason <jdmason@kudzu.us>,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 2/3] PCI: Configure Root Port MPS after scanning its
 hierarchy
Message-ID: <axiC3mGLlW1q0Toh@ryzen>
References: <20261020122854.1500883-7-cassel@kernel.org>
 <20261208212255.GA1593242@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208212255.GA1593242@bhelgaas>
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:22:55PM -0600, Bjorn Helgaas wrote:
> On Tue, Oct 20, 2026 at 02:28:56PM +0200, Niklas Cassel wrote:
> > With the default MPS strategy (PCIE_BUS_DEFAULT), pci_configure_mps()
> > only matches each device's Maximum Payload Size (MPS) to its upstream
> > bridge.  Root Ports have no upstream bridge, so their MPS stays at
> > whatever firmware or the hardware default (128 bytes) left there, and the
> > hierarchy below them inherits that value even if the Root Port and all
> > devices below it support more.
> > 
> > Once the hierarchy below a Root Port has been scanned, and before drivers
> > are bound, set the Root Port and every device below it to the largest MPS
> > they all support, even if that is more than firmware programmed.  Do this
> > from pcie_bus_configure_settings(), which the host bridge, ACPI and
> > hotplug paths call after scanning, and from pci_rescan_bus() and
> > pci_rescan_bus_bridge_resize(), which don't.
> 
> I can't parse that last sentence.  Which don't what?  Maybe this needs
> to be split into two sentences, one for
> pcie_bus_configure_default_mps() and another for
> pcie_rescan_configure_default_mps()?

pci_rescan_bus() and pci_rescan_bus_bridge_resize() don't call
pcie_bus_configure_settings().


If splitting the sentence:

Once the hierarchy below a Root Port has been scanned, and before drivers
are bound, set the Root Port and every device below it to the largest MPS
they all support, even if that is more than firmware programmed.

The host bridge, ACPI and hotplug paths call pcie_bus_configure_settings()
after scanning, so do this there, in pcie_bus_configure_default_mps().

pci_rescan_bus() and pci_rescan_bus_bridge_resize() don't call
pcie_bus_configure_settings(), so make them call
pcie_rescan_configure_default_mps(), which does the same for every Root
Port hierarchy a rescan may have added devices to.

Tell me if you want me to respin.


Kind regards,
Niklas

