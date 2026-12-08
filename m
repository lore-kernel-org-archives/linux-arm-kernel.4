Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A459606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 22:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CLYLxrTd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPoW0+2H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yJVaCiPtePMJuIW/I/CM48Xk6CYoWKnS/6tA/Mv5i/c=; b=CLYLxrTdO3ljkkmf9qzJmilwIm
	g6BBGjdHVHCP9nwYGCjWNs7lseENjVzzQXuninqUKzpBmeSrxiIofGyV+ACYxjmQd7bfh9G/0skAT
	jVoiKWB4zpgD3IIcNUIhTd4UJdcZ8lJzotsQs+pdYAS/LKjb1iQgjmFROBi6ARGqzC5ZlEAalHh8w
	w5tfTJgn91ypcpa9fNYPQK7g8dIzH/lWdCj5yC/2RVwbkxXf3t8nOneVeLLK8Fm+A3rOLjNq11xfE
	WV+TvyiXADv35vpYn5DsqoekHqD26yD7GIeQjKSXASHGG1zS+ar6+fo64xtTjFHyBXKfi48ZEszfl
	fMLPr0iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb48x-0000000AWv8-3nqd;
	Tue, 08 Dec 2026 22:58:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb48x-0000000AWuW-0DdT;
	Tue, 08 Dec 2026 22:58:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6E298444D1;
	Tue,  8 Dec 2026 22:58:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2386E1F0092B;
	Tue,  8 Dec 2026 22:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770722;
	bh=yJVaCiPtePMJuIW/I/CM48Xk6CYoWKnS/6tA/Mv5i/c=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=hPoW0+2HFOl7EMdV8UdGT7cz54nsqAeMSgOCn1K2uAiShsPcYHgOTZ/6gupEKz/q2
	 7SLmOyg0w4ueuuz4QQ0jHJ5DeqQQsazVGEoRPzRPK03hVW/5WOloazkIksTkGuMRB9
	 2SIUbep5cLf7lHxZQNEHxwbybxXjm9SbvkuiSlcVv9+16Ss6PvsU5W3ee2N7gYc1Rl
	 WZo9Z95cTDHYMZvsNZC/LmQ+hH2QArN8XrRsbk+dtXDMFfIaFBdLJI/35v9PIGIExw
	 Z350+n/+wY6OBhyAr63vLti4qKDcWUJqXEXr6bmbxJmSLiMiPPfnFWtRyZjjCD3405
	 zUYFdwN4eHCTQ==
Date: Tue, 8 Dec 2026 16:58:41 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Niklas Cassel <cassel@kernel.org>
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
Message-ID: <20261208225841.GA1607227@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axiC3mGLlW1q0Toh@ryzen>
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

On Tue, Dec 08, 2026 at 11:21:18PM +0100, Niklas Cassel wrote:
> On Tue, Dec 08, 2026 at 03:22:55PM -0600, Bjorn Helgaas wrote:
> > On Tue, Oct 20, 2026 at 02:28:56PM +0200, Niklas Cassel wrote:
> > > With the default MPS strategy (PCIE_BUS_DEFAULT), pci_configure_mps()
> > > only matches each device's Maximum Payload Size (MPS) to its upstream
> > > bridge.  Root Ports have no upstream bridge, so their MPS stays at
> > > whatever firmware or the hardware default (128 bytes) left there, and the
> > > hierarchy below them inherits that value even if the Root Port and all
> > > devices below it support more.
> > > 
> > > Once the hierarchy below a Root Port has been scanned, and before drivers
> > > are bound, set the Root Port and every device below it to the largest MPS
> > > they all support, even if that is more than firmware programmed.  Do this
> > > from pcie_bus_configure_settings(), which the host bridge, ACPI and
> > > hotplug paths call after scanning, and from pci_rescan_bus() and
> > > pci_rescan_bus_bridge_resize(), which don't.
> > 
> > I can't parse that last sentence.  Which don't what?  Maybe this needs
> > to be split into two sentences, one for
> > pcie_bus_configure_default_mps() and another for
> > pcie_rescan_configure_default_mps()?
> 
> pci_rescan_bus() and pci_rescan_bus_bridge_resize() don't call
> pcie_bus_configure_settings().
> 
> 
> If splitting the sentence:
> 
> Once the hierarchy below a Root Port has been scanned, and before drivers
> are bound, set the Root Port and every device below it to the largest MPS
> they all support, even if that is more than firmware programmed.
> 
> The host bridge, ACPI and hotplug paths call pcie_bus_configure_settings()
> after scanning, so do this there, in pcie_bus_configure_default_mps().
> 
> pci_rescan_bus() and pci_rescan_bus_bridge_resize() don't call
> pcie_bus_configure_settings(), so make them call
> pcie_rescan_configure_default_mps(), which does the same for every Root
> Port hierarchy a rescan may have added devices to.

Thanks, I think that reads better.  I amended the commit log for this.

