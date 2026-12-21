Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6160606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 16:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SUCoFNBE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXLnX1nl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U3k2RhJCjiAkgUL2FMYlm+o0o+PLKXgYJz1NCC1YmU8=; b=SUCoFNBE/cocV0jO7DB6frI0pY
	q+VbF46Bxgcq0vR86ujr2Z5OOpZ/dTc4GFq4L+2l/SMkBjukVlPPwb0uUiHaLXJP5kT/pTomRv9lu
	dlRIhDS7wZob2URGr5GQI8utipnzbvJtxwBbtLoKKqYotz4QwZ0GyGMSB52Lkh/0jvvROgWNImfAk
	CQPHMsuZjPRJpKRVbYOlJxf9GIWHGQCY9dF9zi3IK6WLtMtXeIPY7dQOARZF+J6y4pBA4O+Ok0ZTd
	CV0Oy9SMH/5SupwK/+8z/h01tInMJfz4tQfV6paoKu/3B8xGLZy5cnMKt+b5yXhHbCs8BDwIBeXfE
	vQLf7RBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgCA-00000008Y5U-3BdI;
	Mon, 21 Dec 2026 16:25:06 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgC9-00000008Y5B-0sKn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:25:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 46B366217E;
	Mon, 21 Dec 2026 16:25:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1B551F000D9;
	Mon, 21 Dec 2026 16:24:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797870304;
	bh=U3k2RhJCjiAkgUL2FMYlm+o0o+PLKXgYJz1NCC1YmU8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QXLnX1nl+z6fanvm7FM2Z3ayagubaH9oODq6T1Gnusk2+InVqm431L8jmOnAEbNoN
	 R/pB5yZzX4FL3DKgtvc+E1MAQbd6uuF4pfsovD5hgbHGOsGPv2rLQx1d8TmG9xd9Og
	 t81EcXsIpRxyKvAxXE6FDgP0RoNCapAfuO0dyFMJIaiuqWt/x4vAw3+FHyKFC4Cdxz
	 1DnVQ7d8/szn3naE2JZH0y22CQOt0k4pJk6Qee8wg4RpCQiymDdYmfCNK0dvhUFOcu
	 zFpvDlfv4rDtOvgZdcFc1kXyvZB9fv7O8M5nLUQASshZDQkV/+OdaFSTNAJfFaQFdk
	 EKgsCdSFcSUfA==
Date: Mon, 21 Dec 2026 16:24:57 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Leo Yan <leo.yan@arm.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org,
	regressions@lists.linux.dev, Sudeep Holla <sudeep.holla@kernel.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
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
Message-ID: <20261221-agama-of-sufficient-wind-a4c69e@sudeepholla>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com>
 <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
 <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
 <20261221161135.GS7232@e132581.arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221161135.GS7232@e132581.arm.com>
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

On Mon, Dec 21, 2026 at 04:11:35PM +0000, Leo Yan wrote:
> On Mon, Dec 21, 2026 at 03:31:00PM +0100, Dario Binacchi wrote:
> 
> [...]
> 
> > > Ideally, it should be just power domain needs to be turned on to read
> > > those registers.
> > 
> > That matches what I see. The ETM nodes of imx8mp.dtsi have no
> > power-domains property today.
> 
> Commit 9e8dff8e0978 ("pmdomain: core: Allow a non-CPU device in a
> CPU PM domain to do power on") allows genpd to wake an idle CPU to
> power on a domain it shares with another device. The Linux PSCI
> idle driver uses genpd to coordinate CPU idle states only in
> OS-initiated (OSI) mode.
> 

Even on OSI mode, I do remember some SoC was trying to handle this
in coresight even though the platform uses OSI. So I am not 100% sure
of the above is something well tested and known to work. Happy to hear
otherwise.

> For platform-coordinated (PC) mode, the PSCI specification
> (DEN0022F.b, section 4.2.3.1) states, "In this mode, the PSCI
> implementation is responsible for coordinating power states."
> 
> I assume the i.MX8MP uses PSCI PC mode. Its DT describes no PSCI
> power domains, so adding the "power-domains" property to the ETM
> nodes alone wouldn't allow genpd to wake CPU0 for the ID read.
> 

Indeed. I am bit confused if the problem is just that the CPUs are in
deeper idle state here or is it that CPUs are not yet powered up. I assume
former as the commit mentioned above just allows CPUs to enter idle
much early now. So, I am confused as why the issue wasn't present before ?

> Given that we're still some way from supporting power domain
> control in PSCI PC mode, we could revert commit 65705b18162b
> ("cpuidle: psci: Move initialization a bit earlier in the boot
> sequence"), although this might delay probing on OSI platforms.
> Another option is to use subsys_initcall() only when OSI is
> enabled and device_initcall() otherwise.
> 

initcall re-ordering will always comeback and bite us 🙁.

-- 
Regards,
Sudeep

