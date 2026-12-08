Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72190606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YeV/3H+L;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=BLDzrzaj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+d77q7Q9LO0eeUtnc1mlTA1OQa1OC2fH72Gh2r4IfJE=; b=YeV/3H+LUW+qm7dznZX8rD3D2g
	SlBVgj/n0WRjTVHVml1I0qE1RSDlyv68wlPWqmxCWjt5rI8LahgO4cQ/s3zMaQTEYfeSgl3HjZB3a
	xyl85G0H3O5vrcr5Itpck6rAWT+6xwQQyVHjJzX2N9FUqusWhYlHzVAAMMa7AfEPOWLMjRJB8xG7V
	WDMeWpTllsY+i5s+JgaDHuZme11Cmgp1Mf7St4PP7G6XiaVUWswxAnFoHZzCcQIWfopNfzVZxaI3b
	TwgI3BtynzC62epPvuj6Tpg3spGzinbjerVZSyCe+eMpzBOEIe1ovGsxA4NgBMJmWtEXEkkFTxvMP
	Ux1/HgvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2WT-0000000ANPd-1Ye4;
	Tue, 08 Dec 2026 21:14:53 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2WL-0000000ANP1-3DZd;
	Tue, 08 Dec 2026 21:14:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=+d77q7Q9LO0eeUtnc1mlTA1OQa1OC2fH72Gh2r4IfJE=; b=BLDzrzajK6SzbJ4E+6XBU4fzFc
	xHvIdKNsmexS6UNGUGTQdWO6h9XDml61mC8IAZlP15wXyWcXRhfPL2LgC/c3sDINAtHRhNRJT08SZ
	9ls8UzbgAEquOwSNI03mH1LcUyDVWHYfKMi/OrqACb2DNzB+hO4WW2jrWvvS9ooFllupUIArpu0Vq
	ALl9Z58S8hGW47Pyb0CW+mgSt3/MqycE4dX9PbzfypwAL49W0PbNt3eHe+NFxb8FpblklclzCmlF1
	noRz3+/Pe7+CO2h2lljL8QCPi5JwN5Libp30BpK9c8X5d3FzRWusCf0LPqn5ebMN3AiAngNaJxTJl
	cNdESEYw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: rockchip: Mark the Orange Pi 5/5B Type-C port
 self-powered
Date: Tue, 08 Dec 2026 22:14:29 +0100
Message-ID: <yzPOIsQWQ6itBhxOQ6fCWA@sntech.de>
In-Reply-To: <CAEy9hNXiBRaj-JtjOAy4de_BQV1jAKUjUCkYzSpksu605HTNZw@mail.gmail.com>
References: <20261112-opi5-typec-self-powered-v2-1-751906d65b70@gmail.com>
 <lAAxUnzGTXWSlQTm8PmFcg@sntech.de>
 <CAEy9hNXiBRaj-JtjOAy4de_BQV1jAKUjUCkYzSpksu605HTNZw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_131450_226030_DE272635 
X-CRM114-Status: GOOD (  14.59  )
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

Hi,

Am Freitag, 13. November 2026, 08:44:56 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Arun Iyengar:
> > As you describe this as fixing a stale state accross reboots, does
> > applying this before the tcpm patch degrade current functionality of
> > the device?
>=20
> I don't expect it to, but I have not run this patch on its own, only
> together with the tcpm series.
>=20
> Without the tcpm patch the tErrorRecovery wait at boot ends after a few
> microseconds, so CC is only open for a moment and boot should behave as
> it does today. A later error recovery opens CC for tErrorRecovery,
> which is what a self-powered port is supposed to do. The warm reboot
> with a DP cable attached often fails today, and I expect that to stay
> so until the tcpm series is in.
>=20
> If you prefer, hold this one until the tcpm patch is applied.

yes, that is preferrable,


Heiko



