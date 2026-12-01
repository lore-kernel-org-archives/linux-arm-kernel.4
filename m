Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16134606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JEHz1eDT;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=1Fxl5bnW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rkPZN59no/NeGAesJJjwgWm6a9rlIii9b6JDu9QpUNg=; b=JEHz1eDToIAG7d030XOe0cmU2H
	v8YgqBqsUkCywW9bEfDRUtGyGw/xlXKUxnKEQgux29jc3bb07gox9BaK+tWnmlWbP5pDOmxal8rq5
	+D512YoFdnUOm7XZDqtQ28tAANxaxqopV1Vztji1JHwEOKxUFF0XN60XgX+eSiKtqT2xSpVnMjbsB
	+Kh2OYf47LwPbd2fWpT84rg9dU/2Q0ft4t2fsNwcqCmQXYr9ArIxEKRHWaB4IF0YdrnZQZKcYTpGy
	seQGCNqri6qo6Km9Xl9N+MJvyldCWJQa7kFQWMbkl2ul9hVp6lwWVrAG4xWyF01UQbcYt26Xa7TYf
	F/00/VXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMxh-00000007lmx-020w;
	Tue, 01 Dec 2026 12:27:57 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMxc-00000007lmK-19KF;
	Tue, 01 Dec 2026 12:27:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=rkPZN59no/NeGAesJJjwgWm6a9rlIii9b6JDu9QpUNg=; b=1Fxl5bnWe9WEXLqKjmBcOqjPdB
	nfTuIVwW9/uGl19rh/rY1WETcD4GWTanT8+qdlYvTPAkftN739CU3Ur0LNkZJnoiGASncIvUNxgr3
	pKpWQ0MYh+DJeWl9Wbm0O8uxWGs71APC7Z+MiuuxN85cB6f+ayAkOkrk3zQ3qbqmJ7yEFG1cIFg3F
	hfJNGWXayT7LpS1It41XTRstfxO5goQqCVSi8412SAQ9z/on4/s13Ce9oSw1s32zcy7T1ANwh1Lzf
	TxtKE5IdFwQqn6+5WSPDjCSyWQGe4444aLZnemUxXPm34HvwLjKPxXdStICiBpMWJVywQvC7r8LJv
	HKldEi0Q==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Tobias Merkens <tobias@merkens.bayern>
Cc: linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-mmc@vger.kernel.org
Subject: Re: [PATCH 1/1] arm64: dts: rockchip: Wait after SD card power-off on NanoPi
 R2S
Date: Tue, 01 Dec 2026 13:27:49 +0100
Message-ID: <GoQZw9l_R8OZisfbH_rLmg@sntech.de>
In-Reply-To: <2998B5ED-59E8-4EA5-967A-027526B1ADCD@merkens.bayern>
References: <y4l6ZwP_SdyhgbQK0CfbMQ@sntech.de>
 <2998B5ED-59E8-4EA5-967A-027526B1ADCD@merkens.bayern>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_042752_331970_C24A8327 
X-CRM114-Status: UNSURE (   8.99  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey Tobias,

Am Dienstag, 1. Dezember 2026, 11:55:29 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Tobias Merkens:
> Hey Heiko,
>=20
> Thanks for the quick response.
> I have a look at my mailer and also trying to get a shorter commit Messag=
e by my self.=20
> Then i would submit a patch again but for the rk3328.dtsi=20
>=20
> sorry for the inconvenience, first time getting all thinks together.

no worries, everybody started somewhere - the learning is the important
part :-) .

The mailer problem is due to the amazon mailer mangling message-ids.

I.e. this patch itself says (probably correctly)
In-Reply-To: <20261130174550.2304-1-tobias@merkens.bayern>

while amazon mangled the message-id of the cover-letter to:
Message-ID: <010201a22d90cdae-7d210d26-ef8c-4326-b6a3-c1b9db5e53b3-000000@e=
u-west-1.amazonses.com>

hence threading breaks.

b4 [0] has a web-submission thingy, which prevents that mangling altogether.


Heiko




[0] https://b4.docs.kernel.org/en/latest/contributor/send.html



