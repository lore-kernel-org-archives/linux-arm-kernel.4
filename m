Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDA5606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 12:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=41uCH+WH;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pI1bqOSU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=80e5CyjcClj2MLte6x4cpNu3n/e1u4vbMGb6FwZ+1hM=; b=41uCH+WHz+e94f8lxzPCkrPmbA
	TR9Uh4dRMND0EUyUCSljOeroy5lT4sff6CK0gK54zGAaRzG+gHerhZlM5dXkBGjn+3nh8jqmXvRHj
	D1xmyhB/MKbRw6SvchPsSkMcDJBGpOqIuSCIdKf/0lzhWDqvvTvmFA4C9j/DwX9dov5D0Mlj60AKq
	ACfnBVzyJlUGYp4pJsSTwUpFG0VCIHT6KLI/eJ9WXw1Bdk2YQb5RCbZxLtCUor+SlV1SIsRm3u0jO
	rFdtVHVdqFGmoAgFpjTN7LZ/MelCmU9TfcY8ZL+4OhLhRdD+jb0ksZsBgd9EDypQOvZ5LmTEiyrTS
	lfyNa37Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc3f-00000007vM6-2QcV;
	Mon, 21 Dec 2026 12:00:03 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc3c-00000007vKt-2nvy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 12:00:02 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A113B1576;
	Mon, 21 Dec 2026 03:59:56 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 009FD3F85F;
	Mon, 21 Dec 2026 03:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797854399; bh=VPAsaLP65TrCW0B2F/nUi3X7gdvhJ70T3pfwsPKy1io=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=pI1bqOSUeUpYlu8soOibAxJit2OlAnQLAh2fWZpcbAGfGCXp4Qz6SomRy6uIvnwDh
	 3j21eJt+p10Pm5ZgM4EUQ0w2etFa2vbIr217E5QTWeoSnPXTl64WyR8u/tSCfvlnm2
	 rp7ofgodcvqQ1JGbNwqClzYD4nkFBp6M0eFmhRec=
Date: Mon, 21 Dec 2026 11:59:57 +0000
From: Leo Yan <leo.yan@arm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org,
	regressions@lists.linux.dev,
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
Message-ID: <20261221115957.GQ7232@e132581.arm.com>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <20261221-new-sage-elephant-bdcd20@sudeepholla>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-new-sage-elephant-bdcd20@sudeepholla>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_040000_826689_85875074 
X-CRM114-Status: GOOD (  16.45  )
X-Spam-Score: -4.4 (----)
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

On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:

[...]

> > The change below uses a CPU hotplug callback to read the ID on that
> > CPU, either at device registration or when the CPU comes online.
> > Could you confirm if it can fix the issue?
> > 
> 
> Well that is still not complete solution as we may need to take care of
> the same in CPU suspend/resume path ?

If the CPU is already online, cpuhp_state_add_instance() runs the
callback on that CPU. If the CPU is idle, it has to wake up to read
the ID. So I don't see how the local read could race with CPU
suspend or resume. Am I missing anything?

> Just disable coresight on this
> platform or don't do power management. Looks like both are mutually
> exclusive features on this platform(either because of h/w or f/w limitations)

It's common to enable both CoreSight and CPU PM.

The ETMv4 driver already reads the ETM registers on the local CPUs.
CoreSight also has callbacks to save and restore context across CPU
suspend and resume.

I think we can keep both features enabled if the AMBA bus driver
also reads the ID on the associated CPU.

Thanks,
Leo

