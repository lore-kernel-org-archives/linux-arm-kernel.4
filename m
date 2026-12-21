Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14E4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 15:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3gNUZDMS;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=gqUd/7HW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dhJX8aZCG1wVRtR84KTE7kazh6ulfG4j6X/2iiWoxPg=; b=3gNUZDMSVImQhXhF7pItjI60ck
	5JkHLIerd67ipKxC4dNHiSobU+8NXR/rXKZMnvZdUJPJuULxlVlQRMH+bh3OqBMBVx4nsFTq4/4P0
	CYnNIRpOZRtRpz2qDMou96wjsIupQr9vqlXPgSEyOdhnC8pkJ/PkJbvhgeySH+3VEW8hqtj1BFdEI
	h9RQ2XS7wyoBKr+v72mSp8exuMiP+FMwWcursFxOHKsWUb4HI+NXm6Mw/J45RT0jbG5LkEyJEGDrS
	RaCi++Ek3/C8lQmI/Vm8l+MNh6EGMI25BkxaPA3uTpCy1tj6eIVKPbzD3r+ML3aJ/hNhByu0ogH9o
	PF3hlK1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff78-00000008Lwv-2OM7;
	Mon, 21 Dec 2026 15:15:50 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff74-00000008LwD-41j8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 15:15:48 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5C7DC1576;
	Mon, 21 Dec 2026 07:15:42 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AEE3D3F85F;
	Mon, 21 Dec 2026 07:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797866145; bh=8WgNTU1trnODdLA9vCBMC7QF1NTv3YnwKY+UDTLbE/8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=gqUd/7HWlZYUyPNMD2OZHSki0khswKtGYVPLqiRjXWUlIBSf2D5m3PoyWG11P7Gwv
	 L6iCOVwv2sIOovLvYAbpHk5zFQOVkl82g62IPyBGoeYVB6LwBPcYjDcaNq9jygqYjy
	 vAqLol/GSF3QCQV8ef4MN0aKjCf/3MphaqeBkaYo=
Date: Mon, 21 Dec 2026 15:15:42 +0000
From: Leo Yan <leo.yan@arm.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org,
	regressions@lists.linux.dev,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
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
Message-ID: <20261221151542.GR7232@e132581.arm.com>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <CABGWkvq4CjD=6aZK5kfc8-RoWXAFmHBF3OAykeZB5_NLyAYqwQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CABGWkvq4CjD=6aZK5kfc8-RoWXAFmHBF3OAykeZB5_NLyAYqwQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_071547_126579_E6DC17F9 
X-CRM114-Status: GOOD (  12.86  )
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

On Mon, Dec 21, 2026 at 03:26:36PM +0100, Dario Binacchi wrote:

[...]

> > On i.MX8MP, the ETM nodes have a "cpu" phandle but no "power-domains"
> > property. AMBA enables apb_pclk, but that alone doesn't keep the
> > associated CPU awake.
> 
> From what I measured, on this SoC the read depends on the power of
> CPU0, not of the CPU the ETM belongs to. A read of the etm1 registers
> from CPU1 blocks while CPU0 is in cpu-pd-wait, and CPU1 powered down
> does no harm. So reading on the associated CPU would cover etm0 only.
> This is the question I asked Frank and Peng in the notes of the patch.

Sigh... In that case, my proposed patch isn't sufficient for the
i.MX8MP. I also overlooked the case where apb_pclk isn't ready, as
you pointed out below. Please disregard my AMBA patch.

I'll reply separately with a possible fix (essentially it is about
handling PSCI's PC vs OSI modes).

Thanks a lot for testing!

Leo

