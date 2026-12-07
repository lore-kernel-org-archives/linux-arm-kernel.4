Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F658606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ypSHKlmd;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=aqfEGiUK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=us00uDXyYKrxwf+LMdKEyV4+58HU+D0hy/eOnnsthH0=; b=ypSHKlmdF9Qz5ZMq7TeHI8a5GH
	fTHyHqaIhD88FE9Z/N+UvmMT/n/vXx2bGubc4VNk9n8OPTc6WdcnZlPa6OM1JrfX7tfPh8NKlYgGS
	w9dvemuqPdr0aCj4D7EBG8gdNer425x+LmrIbnhFsvUzPskBu/0EqztdUgrNGZlEh0jcJ4Ezg3myr
	sOzQ8/B5kkcSgonqTW0GlRDHgKw97q1cZy5Ohgau2XUVnsI1Oyf9o/GGFmtxWlfnpkWeLhe0ul1eF
	Gy7hN/LTMNoXwpUyH9LLtj38Xnerh4Ga0ZuVEZ8lbguf0f76IxqlTogO2TbfvyGqPCzZi+aajLP7Q
	iCK+I/tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagZ5-00000007WPK-3igm;
	Mon, 07 Dec 2026 21:48:08 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagZ1-00000007WNl-0oze;
	Mon, 07 Dec 2026 21:48:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=us00uDXyYKrxwf+LMdKEyV4+58HU+D0hy/eOnnsthH0=; b=aqfEGiUKuo48hIfnQGV9rJNt26
	2b5lOtgsGTL+UwlyHggP9I+l9rymH/ZeJJ6DSvBqmmZul2lG4wVJ+DYwEbyrdBf6BBmr2qt8raO5E
	KfpwufRZj0RrEBjdm+GE2oPIYI5P+o1BFRkzIfYbIrLsTFH4ZYax1P/J2oKwaxp9lqVV4T1ggZjQb
	6uV31Z5AQjUdvq0DkXhLpRl6+6UtMNCAkyEwU3/jQ6OZstDaSbyJ8HUn9k+rg6kKKmsFLqX/mxIB/
	/nOUYEBr+yB1FD/ySvhlT7OkHyT9Fw/EhKC0S24WRPsKTzyUurqWBDc5yJlpZgnRCgUPATJTFwfMQ
	tKj+S8vg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 Christopher Hoover <ch@murgatroid.com>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Christopher Hoover <ch@murgatroid.com>
Subject: Re: [PATCH 2/4] thermal/drivers/rockchip: Support RK3308 SoC in the thermal
 driver
Date: Mon, 07 Dec 2026 22:47:55 +0100
Message-ID: <XKIKNX7RSZuS3B2Klkaitg@sntech.de>
In-Reply-To: <20261130060147.4048953-3-ch@murgatroid.com>
References: <20261130060147.4048953-1-ch@murgatroid.com>
 <20261130060147.4048953-3-ch@murgatroid.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_134803_237734_5ED68117 
X-CRM114-Status: UNSURE (   9.11  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Montag, 30. November 2026, 07:01:45 Mitteleurop=C3=A4ische Normalzeit sc=
hrieb Christopher Hoover:
> The RK3308 TSADC has two channels: channel 0 senses the logic domain
> and channel 1 the CPU, as used by the Rockchip vendor kernel.  It uses
> the same register layout and code table as the RK3328 TSADC.
>=20
> Add the RK3308 data, based on the RK3328 data with two channels.
>=20
> Signed-off-by: Christopher Hoover <ch@murgatroid.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>



