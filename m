Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B063606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 14:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EatNNJe8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkwqjZrG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EZH5BScfdDfbh6yx4RatWu8TLwsl8vNQm2zjuXpxk4o=; b=EatNNJe8OWl8pOu0Qf+dwTeED5
	Zr1vv8f3mEWAqKPQzY6AXMsI86e+jI0HFEYQzIzT6G7XfEGyAMprZMG39f/p5YJf4hPtENmarDzmL
	bFE7sGPAFSiqcYDceRYdfi+3bpLiwZCUTzYlefZrrjOn2jFCY7E5GxxnoW+8d+ery6XTRLIAFfpiN
	QKnD8ADuiKpVrTApLHfhZpuXrpiLQqb8P2oqQNnB3x3FrU5efkKHdEIOa5S7eavwc5AGSOQsyjWpf
	DkWsIPLObWKHK/4WkL8ou9h692fmDYPjvoSc6wNZjhVy1gUVQM8mLvIJ27T4nJzX8Xl9+Mjl/GNge
	SEh0oeOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdw2-00000008Exf-1cHy;
	Mon, 21 Dec 2026 14:00:18 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdw1-00000008ExC-0jfR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 14:00:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 89AB94409E;
	Mon, 21 Dec 2026 14:00:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0490E1F000D9;
	Mon, 21 Dec 2026 14:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861616;
	bh=EZH5BScfdDfbh6yx4RatWu8TLwsl8vNQm2zjuXpxk4o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CkwqjZrGH1UJEo56fP8rq8zjgN7ylhMYxwQQG+0aiZ0DhFTMixYb4USgrxP2PWKfP
	 Mvd7TmyGx5L/4E1lHyYr6UbCdFRylMxcLNl7Li3GW8RY6+ea6QwSySTHV0xdXjPu8W
	 qS/yDEOM+O+3HQSqZnzs4sOLMnB2oMnLtHtwOCDBoPSCNYBmluPnJu2bXlJ9fFNzy9
	 RAKVKtg+pjM/08riZrLYuZEmdzQdNfS1db7ivHyIHkuwJ9UBwKtxOGVxbYDcfwSBvG
	 h16ew9ERGGm6uaotkMV1D5yg1pXBgmfBuqQ8hNWokS6X9KZJg0qXAqEVjRy2Ib2vFp
	 xpN78P/WIYdiA==
Date: Mon, 21 Dec 2026 14:00:09 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Leo Yan <leo.yan@arm.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org,
	Sudeep Holla <sudeep.holla@kernel.org>, regressions@lists.linux.dev,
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
Message-ID: <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221115957.GQ7232@e132581.arm.com>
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

On Mon, Dec 21, 2026 at 11:59:57AM +0000, Leo Yan wrote:
> On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:
> 
> [...]
> 
> > > The change below uses a CPU hotplug callback to read the ID on that
> > > CPU, either at device registration or when the CPU comes online.
> > > Could you confirm if it can fix the issue?
> > > 
> > 
> > Well that is still not complete solution as we may need to take care of
> > the same in CPU suspend/resume path ?
> 
> If the CPU is already online, cpuhp_state_add_instance() runs the
> callback on that CPU. If the CPU is idle, it has to wake up to read
> the ID. So I don't see how the local read could race with CPU
> suspend or resume. Am I missing anything?
> 

OK, if it is always local read, then it should be fine. I was thinking if
there is any sysfs entry that can be force read on any CPUs.

> > Just disable coresight on this
> > platform or don't do power management. Looks like both are mutually
> > exclusive features on this platform(either because of h/w or f/w limitations)
> 
> It's common to enable both CoreSight and CPU PM.
> 

Understood, I was referring only this platform.

> The ETMv4 driver already reads the ETM registers on the local CPUs.
> CoreSight also has callbacks to save and restore context across CPU
> suspend and resume.
> 

Agreed.

> I think we can keep both features enabled if the AMBA bus driver
> also reads the ID on the associated CPU.
> 

Ideally, it should be just power domain needs to be turned on to read
those registers. We can't may AMBA peripheral ID register reads CPU
specific, that may need some new binding. As Suzuki points out, the cpu
property doesn't explicitly call this out today and (re)using that may
cause issues as it was never intended for that and we may break
compatibility if we try to use it now.

-- 
Regards,
Sudeep

