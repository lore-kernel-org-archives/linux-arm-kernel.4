Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34DD606A698
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P4bIgXuz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFTUQQrY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AOvEKSb025A3xJPrygPZyDY98x1MewyaLym6B1oqwlU=; b=P4bIgXuz13aWmTUYxcZRI3usST
	PrCcCpBhXpWs1NT1rPyH2sx+Q0BwchG4Ba+FUCe38qz5ea/rtnTXfRWC7lX20bNXqWeyN4zmUon4g
	3/RpBxbMKS4xPlspiXMESg1YY5vH47f0PKqUpblxV1AEc0sQZcOWiRhUeUPishM8dE3g8ne9MdoFr
	YZAl01doLC/1FOdBnwcsNMrXaenUdfjlyqkDrWZQaUmAL0ICgywOhnIIdBZ+ZvIufZ0OuLzJ1VrNt
	/j8sl433DVpNKoQ8UxaY4UEfs5Sv/Ix0OqCIxYz1kytlnigqI1WzNDA39oa+zoAnRP7cC3ViNfXw+
	6igija2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbeU-00000007q2k-3fnR;
	Mon, 21 Dec 2026 11:34:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbeT-00000007q2K-465l
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:34:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 720DA44F06;
	Mon, 21 Dec 2026 11:34:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5F4F1F008B3;
	Mon, 21 Dec 2026 11:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797852841;
	bh=AOvEKSb025A3xJPrygPZyDY98x1MewyaLym6B1oqwlU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dFTUQQrYtOXwheP+FORqaX1bYPZ0FF/ZPfHQFW0XHxefbNZDTtpH4SojdfAa6p2bF
	 QTWfFU7MlDgJ4/czPc8ALMbBZUJJ+ATpvvkGt8JuY5yQUhIzeJrS3jUsgmXgnAlon+
	 120BJedUxXIzxYkyC1e3VRaSIXs9ZIyrJYJS/0cpR4s78fB5vi9ga2M4RIjtL0x98e
	 4gYWyI5wwnJu8W2iWDNBBbDyf1BgzuBMu2I7m+fB7d0WnbQQibT1+0vqwaBe88wKld
	 QPTgFEBY1E0q4+M+xP8kjA6JjSrpf3jYi67q0JAihglbhW8DQaGvg3LjMBl2eMvCyU
	 nnAPnLnG0L9pg==
Date: Mon, 21 Dec 2026 11:33:54 +0000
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
Message-ID: <20261221-new-sage-elephant-bdcd20@sudeepholla>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221101846.GO7232@e132581.arm.com>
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

On Mon, Dec 21, 2026 at 10:18:46AM +0000, Leo Yan wrote:
> Hi Dario,
> 
> On Sat, Dec 19, 2026 at 08:50:48AM +0100, Dario Binacchi wrote:
> > With CPU0 powered down, a read of the peripheral ID registers of the
> > ETMs blocks until CPU0 is powered up again.
> > 
> > Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> > earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
> > the AMBA bus reads them. The boot then stalls or hangs until the
> > watchdog resets the board.
> 
> Thanks for tracking this down.
> 
> > Provide the peripheral ID in the device tree, as it was before commit
> > ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
> > nodes"), so that the registers are no longer read at boot.
> 
> Restoring arm,primecell-periphid would avoid the read. Could we handle
> this in the AMBA bus driver so the fix also works with existing DTBs?
> 
> On i.MX8MP, the ETM nodes have a "cpu" phandle but no "power-domains"
> property. AMBA enables apb_pclk, but that alone doesn't keep the
> associated CPU awake.
> 
> The change below uses a CPU hotplug callback to read the ID on that
> CPU, either at device registration or when the CPU comes online.
> Could you confirm if it can fix the issue?
> 

Well that is still not complete solution as we may need to take care of
the same in CPU suspend/resume path ? Just disable coresight on this
platform or don't do power management. Looks like both are mutually
exclusive features on this platform(either because of h/w or f/w limitations)

-- 
Regards,
Sudeep

