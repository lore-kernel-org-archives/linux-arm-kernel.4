Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993A6606A336
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NUNdNtd7;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dhI+LkgC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p37yyntj87HKsJxN7ryggEQAswPWEZbNRMKkBRJ6JpU=; b=NUNdNtd7qIYP5G00Q6VLaVsK6G
	cYhOrfnYgrPzC3VdNYimn5besy+5dG0mJq1ZwFRj+J3rscSC8iYYW7P0Ancu9AWjp3zwX4+Ze4Ll3
	MlUyGidnF69vwsBquVuZLqjDSl48pFaCcHWnZw4bcaRrloNEAIQMzOcyFgRcuR2raPBryWnIKs6Bi
	BlEsXnr8I7dXDgCH0lGTwnzTSXd/i/UFbmPflH/dFOvo4F6FNiQRc3W8RpzsFtHMp9nqUHCXUUFi2
	V063w6dAtl29zVgS2ywJDRI3r1heOLGIkPYI/bVGddQpJk7u4Ft1c/9j6caUcZkgUiWLMbKnM0EDh
	7VKZq2Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbPZ-00000007oW7-0hFn;
	Mon, 21 Dec 2026 11:18:37 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbPV-00000007oVl-2zgp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:18:36 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 801CB150C;
	Mon, 21 Dec 2026 03:18:29 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C3A1F3F85F;
	Mon, 21 Dec 2026 03:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797851912; bh=2VKcTlflZF+6FFZnTqgaAvYa9QLtuufShovqNxsLJ/g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=dhI+LkgCklMq76BMvFFB9mVTTc1rvJ8xfA8rhWtfLxD0NcGbUu3bm5sSOUHPHCVH0
	 MwaZlZUI2BV7jfcGN3RDLkyse5sEchN4btcZ90pK1dScFOE1XtRh8LDUDkFUsPFmHL
	 mTU36fzkCRZu8JCwzNYzdovzVV2T52FUbaZj0vY4=
Date: Mon, 21 Dec 2026 11:18:29 +0000
From: Leo Yan <leo.yan@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org,
	regressions@lists.linux.dev,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Sudeep Holla <sudeep.holla@kernel.org>,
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
Message-ID: <20261221111829.GP7232@e132581.arm.com>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <058746b6-6b46-49b5-95d5-173fb9fb24be@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <058746b6-6b46-49b5-95d5-173fb9fb24be@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_031833_818176_07B99759 
X-CRM114-Status: GOOD (  16.59  )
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:41:16AM +0000, Suzuki K Poulose wrote:

> > > Provide the peripheral ID in the device tree, as it was before commit
> > > ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
> > > nodes"), so that the registers are no longer read at boot.
> > 
> > On i.MX8MP, the ETM nodes have a "cpu" phandle but no "power-domains"
> > property. AMBA enables apb_pclk, but that alone doesn't keep the
> > associated CPU awake.
> 
> While this is true, there are a wide variety of AMBA devices and they
> each have their own bindings. "cpu" is what the ETM uses to bind it
> to the CPU where it belongs, but another device could have :
> 
> a) A different "property" to the CPU

For (a), the patch leaves ID reads unchanged for devices without a
"cpu" property.

> b) A different meaning for "cpu" property.

For (b), the common Devicetree schema (dt-core.yaml) defines "cpu"
as a phandle to the associated CPU [1]. I asked AI to check the in-tree
DTS files and couldn't find any AMBA device that uses it differently.

> So, generalizing this to the AMBA driver doesn't sound like a good idea
> to me

We'd need to add arm,primecell-periphid to each affected platform's
DT, potentially for CPU Debug and CTI devices as well as ETMs.

My main concern is backward compatibility. With a DT-only fix, newer
kernels could still hang when booting with existing DTBs. That's why
I suggested handling this in the AMBA driver.

Thanks,
Leo

[1] https://github.com/devicetree-org/dt-schema/blob/main/dtschema/schemas/dt-core.yaml#L26-L31

