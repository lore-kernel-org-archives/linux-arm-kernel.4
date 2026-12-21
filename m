Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A372606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 16:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=byXGYNeO;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WCF+pfua
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TazQOIyTGMk1B5Xj629SmQMoioh9cNRn9yUm39uLngI=; b=byXGYNeODB4v06fM+iiYUH6cLR
	xKVYaJLIhmO2K92q4LFe/eR2i4+lydDyi27dq0Ch7wvhzjC97Z+n1822fUfyTo+/wWx3egZgvQrQ9
	HQzdV/MdEuxamODWX6QxcVEp9aUoFGAzaczLerT6sMRI/WyEhck6XY2CSjNfuT5V0soYbTLLVdK/m
	Kkh+bL6LeaGJnQBfT6NKsiS/eMIpkAaeFKq4H8o6blm2/YiueOM/11CPFA2rvfJmkaEvwQ7cVFcf0
	lpPiB4R9n0iLlWK+Ah8pWLV14zJyScA/sdO/TMo/ix96X0lDQpRv4xIitSaosEZhXx0pkgyragsG4
	Nk6e481A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xffzB-00000008XEc-3aVx;
	Mon, 21 Dec 2026 16:11:41 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xffz9-00000008XEG-10lv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:11:40 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2DA0A1576;
	Mon, 21 Dec 2026 08:11:35 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6AA023F86F;
	Mon, 21 Dec 2026 08:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797869497; bh=56ZS35fM/PzKs4J9tMyLVkUQKaVZWqDzJut0KnNHMZc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WCF+pfuapUtLUdL+ytFidEf5vPg6tca3g1vi9bmzTlIjswXgHxA/ukNuyXXrNImXp
	 BtmofsrTS290VvhhPVYSLrNIv3VYcIKawPBUz+iXuSAOUvhWCI103QSH8DBG8WLUft
	 gmTx71Z6NDYvoYpavUGjrmeOt/FcicSjPvocjQZo=
Date: Mon, 21 Dec 2026 16:11:35 +0000
From: Leo Yan <leo.yan@arm.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	coresight@lists.linaro.org, regressions@lists.linux.dev,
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
Message-ID: <20261221161135.GS7232@e132581.arm.com>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com>
 <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
 <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_081139_345427_8D855C0C 
X-CRM114-Status: GOOD (  13.26  )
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

On Mon, Dec 21, 2026 at 03:31:00PM +0100, Dario Binacchi wrote:

[...]

> > Ideally, it should be just power domain needs to be turned on to read
> > those registers.
> 
> That matches what I see. The ETM nodes of imx8mp.dtsi have no
> power-domains property today.

Commit 9e8dff8e0978 ("pmdomain: core: Allow a non-CPU device in a
CPU PM domain to do power on") allows genpd to wake an idle CPU to
power on a domain it shares with another device. The Linux PSCI
idle driver uses genpd to coordinate CPU idle states only in
OS-initiated (OSI) mode.

For platform-coordinated (PC) mode, the PSCI specification
(DEN0022F.b, section 4.2.3.1) states, "In this mode, the PSCI
implementation is responsible for coordinating power states."

I assume the i.MX8MP uses PSCI PC mode. Its DT describes no PSCI
power domains, so adding the "power-domains" property to the ETM
nodes alone wouldn't allow genpd to wake CPU0 for the ID read.

Given that we're still some way from supporting power domain
control in PSCI PC mode, we could revert commit 65705b18162b
("cpuidle: psci: Move initialization a bit earlier in the boot
sequence"), although this might delay probing on OSI platforms.
Another option is to use subsys_initcall() only when OSI is
enabled and device_initcall() otherwise.

Can we agree on this? I'd also like to hear Ulf's thoughts.

Thanks,
Leo

