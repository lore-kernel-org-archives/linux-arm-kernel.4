Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7F1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 06:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yi7RvTx6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8MHUKsP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8b/asTrpp2KghF+aHRe268M44q47IucChGsk7XPiqTc=; b=Yi7RvTx6TrUgN/Xg5izeq6ROZu
	LyivOuqOzpxnRIg6VPWuAlItzXq1M2/4NPvO2re9EZ21xqeTK+O5CgyxcHnhwKkqbH0/WSwmOCSLe
	amiEAWGHQK7CwxIfr0Gyhj3vEqk3q2SR/DwZrMnF13G7txEavhzv5naoYkDxD36y5cnje2Q6sOoGV
	DA3ZykSJTbYoU+FQ47U4qKe29evEWjTlsBwyq/0Hd9RdiPbEUJkM288ArWqiOep2xCdD8HO9+orYR
	AFC4q6yn3HaoIFo9w2fvOO8FSDi9ZoD0SA2SoT5PvYdObaC78i8xschNH1Rt5UrM5W95nvhdnkd1j
	9AcUuizQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5Bc-0000000Fs8z-2dAG;
	Thu, 17 Dec 2026 06:41:56 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5Ba-0000000Fs8a-20Vh;
	Thu, 17 Dec 2026 06:41:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 85A3D60E12;
	Thu, 17 Dec 2026 06:41:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0571F00936;
	Thu, 17 Dec 2026 06:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489713;
	bh=8b/asTrpp2KghF+aHRe268M44q47IucChGsk7XPiqTc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F8MHUKsPvE+JTRXjeFVB+zTjDvn1SqL6G5R7zXZnsKTU/Cw+0jAyit8zUmuNaz6n6
	 ZW8/QkyGsAZcganp+E0KmaVAsx4kAxF05vVxMae6kaBoMaEc8V21s/LqRkl9DVKwuC
	 bLQgiDDiqAdFy46vlAX9qCFuIKciOIhvCqn9UPhBsNukvj22EJ2iH6clbhcVpQBo3t
	 LaIU3K03ap59z1cXcEc+JNx4VlO6QOKGnwM/GWSCyYsvtcZT4neA++nddjabmNvAxr
	 0lcaUsKhZiZ4s6QLR6llOzqd/Dp00aZMPWhhIP+d+cJ1P5LIotboMLnKwoUU9uYvqC
	 eYgwCXwZIM6rQ==
Date: Thu, 17 Dec 2026 12:11:43 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Igor Velkov <iav@iav.lv>, Yue Wang <yue.wang@amlogic.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Andrew Murray <amurray@thegoodpenguin.co.uk>, linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
Message-ID: <ayODANTynIlnSsRh@debian>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
 <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
 <32a9f47d-137e-4054-a849-daef1397014e@oss.qualcomm.com>
 <20261216-205045-re-4fed118c@iav.lv>
 <b6a8297d-dc60-4ff3-ac00-785ba67eeb75@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b6a8297d-dc60-4ff3-ac00-785ba67eeb75@oss.qualcomm.com>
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
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 10:11:55AM +0530, Krishna Chaitanya Chundru wrote:
> 
> 
> On 12/17/2026 12:33 AM, Igor Velkov wrote:
> > On Wed, Dec 16, 2026 at 14:28 +0530, Krishna Chaitanya Chundru wrote:
> >> On 12/12/2026 1:07 AM, Igor Velkov via B4 Relay wrote:
> >>> On SM1 the controller sits in the PCIE power domain, which genpd
> >>> switches off in the noirq suspend phase.  The driver has no PM
> >>> callbacks, so the controller comes back unprogrammed and the first
> >>> config access to the Root Port after resume hangs the CPU.
> >> If genpd is powering off then you can use GENPD_FLAG_ALWAYS_ON on that power
> >> domain.
> > The flag is per domain. genpd requires an always-on domain to be on at
> > init, so meson-ee-pwrc would have to power the PCIE domain at probe on
> > every SM1 board, also where PCIe is disabled, and genpd would never
> > switch it off. Setting the flag only when the bootloader left the
> > domain on, as the driver does for VPU, makes the fix depend on the
> > bootloader.
> I would suggest to see this series [1] and incorporate genpd patches, which
> allows the controller driver to decide to turn off or turn on the GDSC to your
> series.
> 

I hate using GENPD_FLAG_ALWAYS_ON in GDSC providers as it always keeps the power
domain ON, causing power drain even during suspend. But I do love to see
controller drivers making use of genpd APIs like dev_pm_genpd_set_hwmode() to
dynamically control the genpd state.

That being said, making use of dev_pm_genpd_set_hwmode() API is not
straightforward as it involves modifying clk, phy and other platform drivers.
So for the time being, I'm OK with the implementation of this series.

- Mani

-- 
மணிவண்ணன் சதாசிவம்

