Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA22606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 08:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YD1elbqB;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=zG2rTDae
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FNLpFhvceocLXS6wElPe/VE1H3QI9DG2HOE0vMnMlb8=; b=YD1elbqBKThq49
	Owp6Iyu1dR/4xnaJ+SgIulBoqvBUfrAcnHzvWZGFoCOB37VjRz49IHJpz67GXWKLdTbH189FQh+W7
	8E834m/y6icJEVgkVeEfQpZq6Pam4cuMyGnjBE1ZHCL1U3Exbr5IKES3MGc8FSzLmbmJ3P+btaNRT
	KoCMT7P12mMAlCQyizq0QWtcKpV5VyZf9vkC8zUO9XxKDqUZRVWVAjuKPAqjHPup7L1fxC1X4frFG
	2f13dsabbf6K3RHli4grFv0bZy54VDVR0tAV3Ebc8XwuMTG6ylUYnRWdU710OgrYP0VbKBNY9Y20Y
	Yp+0pQ9qMHwEi5H2tTjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfKK-00000004N2d-1ZNC;
	Sun, 13 Dec 2026 08:53:04 +0000
Received: from mail-106121.protonmail.ch ([79.135.106.121])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfKG-00000004N1w-44gh
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 08:53:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797151976; x=1797411176;
	bh=FNLpFhvceocLXS6wElPe/VE1H3QI9DG2HOE0vMnMlb8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=zG2rTDae6+OVZme5Zd7G0NcGjtnFv6h1XdSwVim4Y3qYyiLFYUfWeIUtr7zsZFqB3
	 MKEGWbWlYR+2S8dcuhrcRS0zZfVYnTmbOscUdrTsXGi4V13tv+2PuvZyPpcCJUL7pI
	 Ougr3WsGMV8EOhI71//RH3V60zLTxxKAG/k5Eq6r4Yzbc7gpbAXx/iab86SHAaBHsI
	 WVYRiB+upBcPlw4oqFJH2lS1tKScfYGCJi/Z5VbZCgyQferYkhIDIEqKj51Z2118IQ
	 QiQ4sLCBev07xNxp6Qub6O34ZwfqsnYj2JRJAERdg+g1R+ixpbXRhi28Lpeet76OUq
	 TkC6+aN2i8TpA==
Date: Sun, 13 Dec 2026 08:52:51 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: watchdog: mediatek,mtk-wdt: Add MT6983
Message-ID: <Ik3IdzcaKnmvcVPqOVWeAOv1s43Go6ayufUgTAe8mkjv_06-OsnETQ6gOeqJ8-UzhjNIUSke1XznZnOmJ8hFNRjbgC1hW36kDEjkIWTVkjs=@protonmail.com>
In-Reply-To: <20261213-aries-wdt-v1-1-de94f8a6eba0@yahoo.com>
References: <20261213-aries-wdt-v1-1-de94f8a6eba0@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 9a92de63c0f32dd9d2927c78c2e08f6922474122
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_005301_161682_A5E5403A 
X-CRM114-Status: UNSURE (   5.44  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sunday, December 13th, 2026 at 10:40 AM, Venkat Yadlapati via B4 Relay <=
devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> The MT6983 (Dimensity 9000) watchdog is compatible with the MT6589 one.

It's almost certainly not compatible with mt6589. Does mt6983 happen
to share exactly the same reset bits? If no, either add reset support
or at the very least make it a standalone compatible.

Best regards,
Roman

