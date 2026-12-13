Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 880A7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sCGEbPEd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lttlijNR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ocjKXPQtFSOGkIG+eUuqYa5geH+0DskB+k5jjseJcfA=; b=sCGEbPEdDqF6pymkM3pCrBiGDm
	kIY8dElbClbRDH/1surpm0sowAN5YxKb4775kk6j0g2Jz5763kRNZdVyT8OxmzAlk0971g8ocIdvB
	iePvKorA7xMT1LFHz9gZjwedYVjS5bCPnQ7+K19a6gGDHV2zRaXCkyv2mA7wtuqegahfLziq3z/Dg
	vQzddtX+XRNnoT99yLUoaukYoY8LQtQDxKHIRV2I/eJ0FNsa/waLK3iK/po16rTlHV/0z3KPPqQ0g
	+w6ggnKm7zJFqFA03QNstD5sOjKaVjOE8uKHhZxkfeNtGfpBp/olkOwZeNI7Q2DBEPfZStFuEciba
	zkUDBIHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0T-00000005eeS-3WUq;
	Sun, 13 Dec 2026 20:17:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0K-00000005eJ3-1GnD
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:17:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BDD68611D4;
	Sun, 13 Dec 2026 20:17:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41FCB1F01568;
	Sun, 13 Dec 2026 20:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193027;
	bh=ocjKXPQtFSOGkIG+eUuqYa5geH+0DskB+k5jjseJcfA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lttlijNRZGaR9MW0uHsmHTjRRuD9ebnpwBQIqOhTFf7jiBvr0E7GNtrMwXk+BkGTB
	 kk4IOdv7YISIRHNMhKbZO7WKJZzCy9Dm40FhyKfX09KK3FxueG8Ai6aLVTKxDKbBVz
	 hJ7jPdkmu+YBcqAT8TFDFx3BJN5hR6FY6E6dCaqDyeWdZEfvot1sxgUnknQRVscnkt
	 SmnKwhtqwffo4RAfvz3wwhEqK50jM7xE/BArAPy6J0UpOCEkvIs9Acd5GrfA1Ufm23
	 5oyS8fojboMt5lLVAlNikFt81arooJKPmYfgcHEV1Cyy6utJwxzR5p0ctwkPKsHCJ7
	 YerkKG73dt9iw==
Date: Sun, 13 Dec 2026 20:17:01 +0000
From: Will Deacon <will@kernel.org>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-kernel@vger.kernel.org, Hauke Mehrtens <hauke@hauke-m.de>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	"moderated list:BROADCOM BCM5301X ARM ARCHITECTURE" <linux-arm-kernel@lists.infradead.org>,
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
	"open list:ARM PMU PROFILING AND DEBUGGING" <linux-perf-users@vger.kernel.org>,
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>
Subject: Re: [PATCH v2 0/3] Support for BCM5301X AXI trace PMUs
Message-ID: <ax79Pcoc0R1cE241@willie-the-truck>
References: <20261027175124.3518239-1-florian.fainelli@broadcom.com>
 <auSHoj46Os6gSEUH@willie-the-truck>
 <d1436c92-b7a9-4220-a69a-1ec72eb9f5bf@broadcom.com>
 <763e3242-9d6e-4df0-bf72-6148b071531a@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <763e3242-9d6e-4df0-bf72-6148b071531a@broadcom.com>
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

On Mon, Dec 07, 2026 at 04:36:29PM -0800, Florian Fainelli wrote:
> On 10/30/26 10:11, Florian Fainelli wrote:
> > Hi Will,
> > 
> > On 10/30/26 05:03, Will Deacon wrote:
> > > Hi Florian,
> > > 
> > > On Tue, Oct 27, 2026 at 10:51:21AM -0700, Florian Fainelli wrote:
> > > > This patch series adds support for the BCM5301x PMUs which are AXI trace
> > > > engines present in the chip.
> > > 
> > > Do these replace/interact/support the series from Ian at:
> > > 
> > > https://lore.kernel.org/r/20261002175738.3242646-1-irogers@google.com
> > > 
> > > ?
> > 
> > This is a different piece of hardware, I was initially hoping we could
> > cover it using Ian's PMU driver for 2835/2711/2712 but it's really much
> > simpler and different on the BCM5301X SoCs. Thanks for checking though.
> 
> Will, anything I should be doing to get this moving forward? Thanks!

Send beer!

Joking aside, I had to change this driver from tristate to bool when I
applied it because it otherwise breaks arm64 allmodconfig:

  | ERROR: modpost: drivers/perf/bcm5301x_axi_pmu.ko: symbol '__cpuhp_state_add_instance_cpuslocked' undefined!

so please follow-up with a fix for that if you want the thing to be
modular.

Will

