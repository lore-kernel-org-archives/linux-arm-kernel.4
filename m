Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A92D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 12:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VJuezVn3;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=vpcUfUky
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SbwNt9G6h9suOc8J3mZt+9FSvnli0/yQjL0RkmtjC0k=; b=VJuezVn3nif1vPF8CBOgSF9jjb
	Ll/LbBHrsZz1nzscXzBvEInhdgxnsdBjQQWtRK6ssXnwJiAZz3oASOJbmRB0tIZO2RuZCtdoT5PkX
	gCn5NvgNmgRPwuNl5MjiPzfap8CBb3m8BOVsNZ0keTzWT3WH9wZ0q2Cnk5+ecKVCLR1A2oPQq1nA+
	mo7ZOES8sEJzdULQGuzrhO9gjfcgN0ky4hye6y0mNZ7OHvZWI6+lZrxu7gEDqjoCpkW4MSxzmdQd0
	M5GPKES/oAZ1me1JzLqux92VCkbh/NV0omUjUBz3fJMOKp7iNwa6dpas+kThv7RCKuFMVZbeItXVI
	4z81gWyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaugt-0000000916Y-00BM;
	Tue, 08 Dec 2026 12:53:07 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaugm-0000000914k-0dld;
	Tue, 08 Dec 2026 12:53:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=SbwNt9G6h9suOc8J3mZt+9FSvnli0/yQjL0RkmtjC0k=; b=vpcUfUkylt4yWyVd/CW2QpFDt/
	9BykKS6d2Fbz9w2v+28522N7VsrgaGpjXQQAuu8mTRdtRPpv+qfFKrKIvXG2lxTVr55KR4v+/Y4nA
	44i8hwrKVqLVM2B0yw0J1MslrJ2VsXYxZv1+kCZWzIwm0jBHN7HutZ7RcGCL2LDZ9ueZM44eR3cef
	bVkpwGADWUZW16560DVf3bAcsLYOXV0Ug77Ef4s/TyhaFoZVEI/Ag3to4CH8J5hXc/9PXEhQMU+kK
	qxW5FFusTgZ5kQKJn928yNv3ANYcndo5DQhTPbunzE621rT805hgvPx6SASjT4GZvwreOehmEr6xp
	nZAEWjAg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Chiyuki Akatsuki <thesnowfield@sakurapi.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Damon Ding <damon.ding@rock-chips.com>,
 Yuanpai Zhang <ssp97@sakurapi.org>,
 dri-devel <dri-devel@lists.freedesktop.org>,
 devicetree <devicetree@vger.kernel.org>,
 linux-rockchip <linux-rockchip@lists.infradead.org>,
 linux-arm-kernel <linux-arm-kernel@lists.infradead.org>,
 linux-kernel <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308
Date: Tue, 08 Dec 2026 13:52:44 +0100
Message-ID: <qGCyiQvTRxClTdfiq3kYmA@sntech.de>
In-Reply-To: <44c477b2-e311-4522-ad44-370e8b1b0dbf@rock-chips.com>
References: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
 <1a2507ef625.222204e0226351.605676303231942560@sakurapi.org>
 <44c477b2-e311-4522-ad44-370e8b1b0dbf@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_045300_261607_7799D241 
X-CRM114-Status: GOOD (  15.88  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Dienstag, 8. Dezember 2026, 03:40:18 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Chaoyi Chen:
> Hi,
>=20
> On 12/7/2026 8:33 PM, Chiyuki Akatsuki wrote:
> > Hi Chaoyi,
> >=20
> > Thanks for the review.
> >=20
> > 1280x800 is came from the VOP chapter in the RK3308 TRM-Part2 (Revision=
 1.1, Aug. 2018),
> > although other sections of the datasheet/TRM mention 1080p.
> >=20
> > Since there seems to be an inconsistency in the documentation,
> > could you confirm whether the RK3308 VOP hardware actually supports up =
to 1920x1080?
> >=20
> > If 1920x1080 is the actual the limit, I will update to 1920x1080 in v2.
> >=20
>=20
> It seems there are two chip variants: RK3308/RK3308B
>=20
> The two seem to differ in terms of maximum resolution, but
> unfortunately I can no longer find the records.

Looking through a lot of the RK3308-variant-datasheets the internet
all of the rk3308-variants - including the RK3308b (and b-s, h1, h1-s,
h2, j, k) list a resolution of 1080p for the VOP.

So it does seem 1080p is the correct value here ;-)


Heiko



