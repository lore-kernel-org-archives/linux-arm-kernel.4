Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D19D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 16:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VW7hgm1W;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvFhqGSh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JqKft5ZGbxN/R1jr+6ecIlyeiINb3TX1ercdrc58emA=; b=VW7hgm1W1HA67G/Lci6GXTgqsN
	X/cOJuKIu4wYUTJKOCtlnEli2Do0yYRSsnFCWBPNICw0swai9TqO5UBYGCSqL7zP0Xh/B+6/NAhtu
	rLr9KrXWcOMq7VgQBMv5fOTBer3FzZf2Y1ihlCvwzYLvs6LW0H3LteX3V14zstMP1XgsiVfcIGCCi
	6/zgR8w//K9a5aj+tjJSslYtzY0/K6o2BQkxP7OzznFNfbnWn5DEWii5LN6Gmh/ziS2mvkOiK7I1T
	AKQLhs6N1iDBIW76uXglngPmZkPEDgrZypYQN470R7Gvi3dPOir9o4QW8lxPUsQ3DKifpBtAwLdhB
	mbr3FksA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgKC-00000008Yv2-0m8B;
	Mon, 21 Dec 2026 16:33:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgK9-00000008Ytu-0LF4
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:33:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 361BF61D80;
	Mon, 21 Dec 2026 16:33:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904CD1F000D9;
	Mon, 21 Dec 2026 16:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797870799;
	bh=JqKft5ZGbxN/R1jr+6ecIlyeiINb3TX1ercdrc58emA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OvFhqGSh8c5klauxlxcO7S7DrrbnC9gXXjnti5wvbfjAhEo0d0+H75q/kfBWLEaDJ
	 eVHYIIrlOWtlpJnNye62RA0fanLj8+dOrAagUNRacrKk7ObpqF1zdQBLNxCkhDLezZ
	 iXfDjGKh2rRzby5zBqvM1ebeTIaBuuH8umGV6eI9+YxInlQrWgSugvf75AElnLqWCK
	 mj5N+3Glbz42gU4B0PRGcL7K+bu+u4ZlKYRvgQveRp2iaNDqTCqtBENEGvBRH01bJy
	 mgGCgxjYSt5VF2MUpiJMjDIbNG4/ycn1/VmpgkgCR/0bD231aoWWBg1Or6qPO1GBSO
	 d+6dKHCUtKzfQ==
Date: Mon, 21 Dec 2026 16:33:13 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Leo Yan <leo.yan@arm.com>, Frank Li <Frank.Li@nxp.com>,
	coresight@lists.linaro.org, regressions@lists.linux.dev,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>, James Clark <james.clark@linaro.org>,
	linux-pm@vger.kernel.org, Mike Leach <mike.leach@arm.com>,
	Christian Loehle <christian.loehle@arm.com>,
	linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>,
	michael@amarulasolutions.com, Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the
 ETM nodes
Message-ID: <20261221-dragon-of-splendid-renovation-dee2d8@sudeepholla>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com>
 <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
 <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 03:31:00PM +0100, Dario Binacchi wrote:
> Hi Sudeep,
> 
> On Mon, Dec 21, 2026 at 3:00 PM Sudeep Holla <sudeep.holla@kernel.org> wrote:
> >
> > On Mon, Dec 21, 2026 at 11:59:57AM +0000, Leo Yan wrote:
> > > On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:
> > >
> > > [...]
> > >
> > > > > The change below uses a CPU hotplug callback to read the ID on that
> > > > > CPU, either at device registration or when the CPU comes online.
> > > > > Could you confirm if it can fix the issue?
> > > > >
> > > >
> > > > Well that is still not complete solution as we may need to take care of
> > > > the same in CPU suspend/resume path ?
> > >
> > > If the CPU is already online, cpuhp_state_add_instance() runs the
> > > callback on that CPU. If the CPU is idle, it has to wake up to read
> > > the ID. So I don't see how the local read could race with CPU
> > > suspend or resume. Am I missing anything?
> > >
> >
> > OK, if it is always local read, then it should be fine. I was thinking if
> > there is any sysfs entry that can be force read on any CPUs.
> 
> On this SoC a local read does not seem to be enough. A read of the etm1
> registers done on CPU1 blocks while CPU0 is in cpu-pd-wait, until CPU0
> wakes up. With CPU0 offline it never returns. CPU1 powered down does no
> harm to a read done on CPU0.
> 
> So here the access depends on the power of CPU0, whatever CPU the ETM
> belongs to. I asked Frank and Peng about it in the notes of the patch.
> 

It is clear from the DT, the cpus can independently enter cpu-pd-wait,
but if CPU1 is running and shares some power-domain with CPU0, then the
platform firmware is expected to keep it on even if CPU0 enters deeper
idle state where that shared power domain is powered off. The platform
firmware will retain CPU0 at shallower state though the requested state
is deeper. This sounds like a platform firmware bug and it just seem to
be showing up now but I still wonder how this hasn't happened before the
commit that moves idle driver initialisation early.

-- 
Regards,
Sudeep

