Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCC16190753
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 17:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GwJvo+nl;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PZFbnRFL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8f6HST8S34tjhOELRQU+t+zCLY7ni8wC0jC9kl8l4sQ=; b=GwJvo+nlcTZATOOByIt56cCURh
	8aT32DGd31ExX5yGsajEEUFUFPIyFT5Z6L0V7ZSZwiepbOqGMnkbmqapfVmU6KVVU6t30jhCNcbnH
	Bx+xzgR/dPRbcB77dGsmuI8WdwKFjlWPJmhxHbA81k5mz2wgkt6wurXuZAgXavHZ0EzuRvPYu8Niq
	AP84/ez/hsFFHEg8DQWYlGA2dAJCT5hgJFsE0t7p1RlNzYL6ok9VLnp6c9J1wUbBTCQ/YGM7zYzce
	rKMiKugM0F1yNLTThgEKhq3IpXRJ56Zts3C9m11OoluvUv9JKQCnFYYiQ9hkkwledL0iG5h6JXPDg
	j8xr2Qzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhTR-00000008p0j-072A;
	Mon, 21 Dec 2026 17:47:01 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhTM-00000008oz4-124F
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 17:46:59 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4E712150C;
	Mon, 21 Dec 2026 09:46:52 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9F9EB3F86F;
	Mon, 21 Dec 2026 09:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797875215; bh=8f6HST8S34tjhOELRQU+t+zCLY7ni8wC0jC9kl8l4sQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=PZFbnRFLEqjfZpYwDsqZnhfnliIRLL6rsaNufbcflTka/d9yFK7SH0pBpMdQTXP/p
	 pQVzmlhLH36ERDNn2G+MZSFEWI/J5l4fWAB98e3DIHOJWiAdBUV2GzzBMdLkC4JrvC
	 Mym3TEqnhOAmwSqtVEqUGRwswlcFn+Z9xSr70V+w=
Date: Mon, 21 Dec 2026 17:46:52 +0000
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
Message-ID: <20261221174652.GT7232@e132581.arm.com>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com>
 <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
 <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
 <20261221161135.GS7232@e132581.arm.com>
 <20261221-agama-of-sufficient-wind-a4c69e@sudeepholla>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221-agama-of-sufficient-wind-a4c69e@sudeepholla>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_094656_321278_672E1603 
X-CRM114-Status: GOOD (  15.42  )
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

On Mon, Dec 21, 2026 at 04:24:57PM +0000, Sudeep Holla wrote:

[...]

> Even on OSI mode, I do remember some SoC was trying to handle this
> in coresight even though the platform uses OSI. So I am not 100% sure
> of the above is something well tested and known to work. Happy to hear
> otherwise.

I think you may be referring to Yuanfang's CoreSight series [1].
https://lore.kernel.org/linux-arm-kernel/20251218-cpu_cluster_component_pm-v2-0-2335a6ae62a0@oss.qualcomm.com/

It's a bit ironic that my AMBA patch took an approach similar to
the one we rejected in that thread :)

> Indeed. I am bit confused if the problem is just that the CPUs are in
> deeper idle state here or is it that CPUs are not yet powered up. I assume
> former as the commit mentioned above just allows CPUs to enter idle
> much early now. So, I am confused as why the issue wasn't present before ?

Dario's explanation in another reply makes sense to me.

Just a _hypothesis_ why CPU0 matters in the reported case. If the
hardware requires CPU0 to be the last core to enter idle before the
cluster can be off or clock-gated, and if ETMs locate in the cluster,
this could explain why access the ETM registers is stuck when CPU0
enters deep idle.

> initcall re-ordering will always comeback and bite us 🙁.

Agreed. This is a trade-off at current stage.

Thanks,
Leo

