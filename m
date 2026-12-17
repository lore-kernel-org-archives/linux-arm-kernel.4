Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DC5606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4IXnobR6;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=HLGMU6BB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OfeqAWCAAbSTf7GXpQLSYaV2lEkxjWxzVzDlMwsqCJw=; b=4IXnobR663fZpuw4Za9aHKdpOJ
	xg/cXk69npgFRQjg1e/deKdB3ICfFZ645r9o+xe+nYBtMV35osUSZH+qodGmN4CgL7oDDAzw214qz
	nMrZWmEPTeHuVr76mg+5robQKR1QjUtY+PhgN3tsIgQxn4G5UAa5Ks4HbZvpqapJaVf0iuESQr89w
	l9sEilIUS2RdW5naJcK2CS+fTFsRk/bkMJlp6w7DvKvu4jNZtfRX0Cw9LxHUEdSE7GEP/7gRuPbyZ
	cXr86doq6DeZX0M7wtqGGyR1JkwqwBbWX7rineJ9NBn4+A8yqnSwoBkRf4CE/E0qDsQXORkBjMJA7
	Lp0n6OCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeA9p-0000000GfEm-3Ja3;
	Thu, 17 Dec 2026 12:00:25 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeA9n-0000000GfEG-0qoT;
	Thu, 17 Dec 2026 12:00:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=OfeqAWCAAbSTf7GXpQLSYaV2lEkxjWxzVzDlMwsqCJw=; b=HLGMU6BBCI6zMFcDuQXmp13lSh
	MgWcrNrpXG833uK4urYco5kBYGHitzy19kW0gcMsPTeELia2euUBKm16pPYs5kFdDoCKve3A0Pq3U
	qALtbbUh77M2SYkBaRMhcu2z1FdJuGipvezFwIrbcXdg9+IjnrOopo4IzMP8GDL68/CPXroOQCIEa
	wHv9kGs7aHPAhXXbRTRLNrON8BNaezxkKKewVpYNDkk708x5jLeHJlyu84/Ze6N/zZVm+Q2b60e+I
	RJpQxWkI6yJfIyzhrxBDT5t9rtg6XoSCfFayo9aRtvHMq5bq49nMKrKxzCz1lR5D2TFYj8OxV16M1
	WViOum8Q==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Conor Dooley <conor@kernel.org>, Arthur Saylor <me@asailor.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, shawn.lin@rock-chips.com,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Date: Thu, 17 Dec 2026 13:00:03 +0100
Message-ID: <bUhPTkswQO2GM8OO86VNtg@sntech.de>
In-Reply-To: <010001a2825a9be3-8760b29f-adc1-418d-9ef7-7b4785cb38da-000000@email.amazonses.com>
References: <010001a2825a9be3-8760b29f-adc1-418d-9ef7-7b4785cb38da-000000@email.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_040023_323777_4DEFEB41 
X-CRM114-Status: GOOD (  11.96  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Donnerstag, 17. Dezember 2026, 05:55:05 Mitteleurop=C3=A4ische Normalzei=
t schrieb Arthur Saylor:
> On Wed, Dec 16, 2026 at 07:05:01PM +0000, Conor Dooley wrote:
> > Where does "NLnet" come from?
>=20
> Hi Conor,
>=20
> I took "NLnet" from the board's existing firmware sources. The 2023
> XiGuaPi V3 announcement [1] describes it as a DIY board and links to
> the 6ang996/lede repository. The post is in Chinese, but the device
> definition [2] lists the vendor and model separately:
>=20
>     DEVICE_VENDOR :=3D NLnet
>     DEVICE_MODEL :=3D XiGuaPi
>=20
> The V3 DTS sets the model to "NLnet XiGuaPi Board V3" [3] and includes
> rk3568-xgp.dts, which already uses "nlnet,xgp" [4]. Both iStoreOS [5]
> and ImmortalWrt [6] also use "NLnet" for this board.
>=20
> I couldn't verify a connection between this board and the company
> you mentioned.

vendor devicetrees often just copy existing ones, without adapting
correctly - especially as finer dt details are often overlooked.

=46or this reason we sometimes also end up with "rockchip,$boardname"
as compatible.

I _think_ this could also be one of these cases, where just an existing
thing was copied.


Heiko



