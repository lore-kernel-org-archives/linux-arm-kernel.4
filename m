Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036A9606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G1agQh0/;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dFW9JkMa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZK6jr57JdwKlxQXMueUtj0YXxwvuXKoTgm3FhALJVDY=; b=G1agQh0/aEXasw1FIEgUFUp5NT
	EiKpjXVzJANmG6jr8IQwRbtO4Eih8/EDGLK/DzN4HFhWQquHAZqfYHXStDsup9kkfPxXyP7Y24OXp
	nTQQ6jJVEOctmtpFl8VNwLvurqN7F7db0EX2vqG6AUwNSgpWwzGZIj4K+3ZkakJOTc4470HkuphKs
	pHw8AQYJGKkdr0RJswyuTxNVdY/U7ULgx1f6lBZBLvdSfv7Hc8hAEywM/xqd4K5ix468OAaErcciW
	I6cHavd/x32EJzLKXABpygET6MXCvbpP0KrXCPhc52qFrVU0jtMi7gruG1jQJex2HI3gFgEO1toB0
	axP7jskQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJBD-0000000708r-2XbY;
	Tue, 01 Dec 2026 08:25:40 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJB8-0000000708H-3GSK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:25:38 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A9D5F201BD1;
	Tue, 01 Dec 2026 09:25:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796113530;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZK6jr57JdwKlxQXMueUtj0YXxwvuXKoTgm3FhALJVDY=;
	b=dFW9JkMae9NO992Q8hgzGqQpoPb8/UDb8HapBCl/J1G/sZba1XqV5mNOQK++xKeTXfuV6P
	JQfqlaSLQbDZErICQlTxeNnStXnZIq7Dl+9B2ykeOczTvHcYvZEvElByADZ4IH9g+wK+fj
	m+RL/I3BpIZe4DlETkwmedXyShPLVUjQJeZp/j2CQ84+F6Qp78p4CjHAW+dxXnfTQrbCMI
	0ShgR1f0c5stWsiYA4SpUmfoR56ZYUBqx4q20zbcza0KEeZArGrVkhMQ0+0gmNz3csto5r
	sR5508dwAg7LqvGJaf0neUHVnOS1ciLoHkgjj3fP5+9Y/jRd1alcRAd0PCl09w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796113530;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZK6jr57JdwKlxQXMueUtj0YXxwvuXKoTgm3FhALJVDY=;
	b=IUFiXGPjFu51VOP4S2KXNsiz46ax5HMZbDp1FIY69iqe9ZoGf/4SfzC8xCCY3By24jolIt
	rdZGtWOQLbd+uFMn5svjtXawbAVODzmnzMLLHjpzoqrBbY9LZbfX4c1WCKLsXX5bGxpF9U
	mExv1GBDLWf46Y8LAamZ6irABE4NnEf/xxqUpjjSLMGu4CvCHvSp2V+YGyuVcQJgByZ9UF
	aIhjiMQk6I1XOHwNYq4XpunI9p8WATH+oQOdCq5Gq2dx1QF1v8v35pb3n24F7O/Z2VPep3
	wgeN2UFl9ufiw9PXSJr3AhWSIp9qPIOk01hOta7KX7JmCRFB0cH9uV2AIazBXA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796113530; a=rsa-sha256;
	cv=none;
	b=QPwkPqWlzv8ZG+vhLoy+NsKMYg9d4KlwGFSnb2NSmL/dGW1qq2abxKOAAMICjd/k6gBZ7E
	+ZjR5Sh2hdy1gKTnvkd83S1bePe4FRirhSZIzn54QeakZqFyBfcpKDUASTeM/O803o8vKt
	DohJekavliA11E73gO6f8OFxeQ+UxJHGzMQn/b1snyhOaY5uY4lZQV29ysGo3OvsmIvDv2
	ky65SC1U1aivcpcP4MA39El2xFjStgN3AshZoLI+QP84BSj7kS2Ts/88E84ZAtdN43Kw73
	Ex/PKwiCCT6yEA6wi0kT2h+jmL8RNYDQIlG4/LmYpw4gdg4Rl1mjBbLNfo4UAw==
Message-ID: <4d3f900e2ad2cfb142c2572ad6c645bdd43fe4a5.camel@pengutronix.de>
Subject: Re: [PATCH] media: imx-pxp: select REGMAP_MMIO
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Pengpeng Hou <hppiscas@163.com>, mchehab@kernel.org
Cc: Frank.Li@nxp.com, s.hauer@pengutronix.de, kernel@pengutronix.de, 
	festevam@gmail.com, linux-media@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 09:25:30 +0100
In-Reply-To: <20261130132932.84604-1-hppiscas@163.com>
References: <20261130132932.84604-1-hppiscas@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_002535_121141_45C4F17B 
X-CRM114-Status: UNSURE (   8.18  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mo, 2026-11-30 at 21:29 +0800, Pengpeng Hou wrote:
> imx-pxp.c initializes an MMIO regmap using devm_regmap_init_mmio(),
> but VIDEO_IMX_PXP does not select REGMAP_MMIO. The driver can
> therefore be enabled without the required register-transport
> implementation and fail to build.
>=20
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: 4e5bd3fdbeb3 ("media: imx-pxp: convert to regmap")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>

regards
Philipp

