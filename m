Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445EB606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FhqiP+yq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/GqhCnL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QWWsEm+L7k3hpsCtoMRWQ/XY8tcIZ79/uWVc21pHWYk=; b=FhqiP+yqUYhw9Jyz+hukC8IJbv
	b3v6UjADTd8aowlCIXww4WeROiuTwRaGpu1hrbHJC7uDCzrdhfzHhiuH4H+1YjvUu6j1v1Tl7AKv+
	3zDTjP6AEjJVElLNjw33/xawP8Cr2qg3eg1F9cz9o0MMD6MtXHYcP7CEe7zTcsaTt8Q+6Sxoue5tb
	GI/SSYZtd8cYiHVkb0ZjG/vnHGVzP6ElqUzOkbH0xYGJG8fkL0A1Wq0oDcVHmGOpwZCqG8+/xUaeV
	qoEtCUrhjjS1yRVDJlWqOu/FxhDQ44wCDK4gO5KX4MJ0RwBYVlJLPwT3TAlUTllGbTmvpMob54hOT
	PUZxsVWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTQt-00000009CHS-1Z4J;
	Tue, 01 Dec 2026 19:22:31 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTQr-00000009CH2-3Nlk
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:22:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 10392615A3;
	Tue,  1 Dec 2026 19:22:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8146F1F000C1;
	Tue,  1 Dec 2026 19:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152948;
	bh=QWWsEm+L7k3hpsCtoMRWQ/XY8tcIZ79/uWVc21pHWYk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A/GqhCnLHvm4haA+bQi3r6IJKucE1DPfmN4oe3EP4VtuDOstdgkVvrML7MXcW9l9f
	 dQXtVjjUwIKC6PjLbaOjlZep+XItdnZmyTHVZgqDtB47AFR9qCqgGN3sQgIi+v6PTm
	 iZn5ppUe3CLGpFfCVFtOXkZHjZkqdakayjv1+W5Q79CPyjSAAXH7kHEMSMaIe6RYUT
	 IpboTEVeLfWuILohWv10NptGmfJBgKXvP4yHnWvYDTir7G9qM+CGUjVyy2tRb3Dt29
	 Px9IzyqGbo7WjTop3LZTsiEIfjt01taWyH44qDUGAc8dXLZ6MKW1zQ+6vykD3TKcnU
	 VnhTn63g60BUA==
Date: Tue, 1 Dec 2026 13:22:26 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Vincent Jardin <vjardin@free.fr>
Cc: Fabio Estevam <festevam@gmail.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Ioana Ciornei <ioana.ciornei@nxp.com>, Frank Li <Frank.Li@nxp.com>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	imx@lists.linux.dev, Jacky Bai <ping.bai@nxp.com>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	NXP S32 Linux Team <s32@nxp.com>, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v8 1/6] dt-bindings: pinctrl: add the NXP LX2160A RCW pad
 mux
Message-ID: <179615294580.2975946.1139966437623174144.robh@kernel.org>
References: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
 <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-1-d01bc837593e@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-1-d01bc837593e@free.fr>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 18 Nov 2026 12:00:15 +0100, Vincent Jardin wrote:
> The LX2160A muxes its IIC, XSPI, SDHC, UART, IRQ, EVT, EC and USB pads
> from fields of the RCW: read-only in RCWSR12..14 and RCWSR27 of DCFG,
> changed at runtime through the override registers of its DCSR view.
> 
> Describe the pad mux as a child of DCFG at its RCWSR12 to RCWSR14 and
> RCWSR27 windows: the override registers are at the same offsets of the
> DCSR view of the parent. One group per RCW field, one function per
> encoding.
> 
> Each group lists the functions in the order of the lx2160 RM
> (Reference Manual) and of the driver tables, so a pair the driver
> would refuse, such as can on iic1, is refused by the schema.
> 
> Suggested-by: Vladimir Oltean <vladimir.oltean@nxp.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Reviewed-by: Vladimir Oltean <vladimir.oltean@nxp.com>
> Signed-off-by: Vincent Jardin <vjardin@free.fr>
> ---
>  .../bindings/pinctrl/fsl,lx2160a-rcw-pinmux.yaml   | 417 +++++++++++++++++++++
>  1 file changed, 417 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


