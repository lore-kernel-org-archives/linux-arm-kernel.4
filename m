Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AFB606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 01:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4mzF+n7l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:References:In-Reply-To:Message-ID:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4E48lA6qkhEHmlLx1y/SaRW73l/E2g5XIhohmTIqPfo=; b=4mzF+n7lDtYztu
	sdPodL63bakpirm4uyJkAZ+zhoweqSiZbXOZHz79VXyniAZFvz42Kshd3UfuLZb5kaUrJopEZ5lRf
	hT7wR3tLdmnaBWjDUHrU5mb9WDZmb8n94Yt4nw5Coc/XE/jEVa9M/uGBUNbOtkitNfNtdaJZnr8CW
	l+um0PSiL/urIV8rtBPvpCvm/WCk1jQyw8eJc7rcNSjsb17w5iL6n19r/rhEbAtYJscO8shZpea54
	JCzaY+ZYTjfj3qG8XuxqpUxTCQKJTMK3juuK5XuOLQTx8a+HPKLHJe1PEOsSdVhhXxGaJY85hCJ5s
	qF1Pegvgq5vQl4pCMJTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6cj-0000000AgK0-0i1Q;
	Wed, 09 Dec 2026 01:37:37 +0000
Received: from sender5-of-o52.zoho.com ([165.173.182.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6cZ-0000000AgJH-48SI;
	Wed, 09 Dec 2026 01:37:36 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796780229; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Okq6SuK3XoJxvuqzfIqk2G7bnHsGgTxfx/9wcVgIH9CstYZAABjIYL2XO0LA0xAD5tamCTJ1jwgk8jwtdNGPFGf3oFjQ92cayRMhoBH31Tum5Vs+KMblVF4CDs9JKFR+ELlRT3TalPFECHIllYpI7FOkYlofViSLU37NAhiVYOk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796780229; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4E48lA6qkhEHmlLx1y/SaRW73l/E2g5XIhohmTIqPfo=; 
	b=P9r4sSa0XZMBLv9bnO5sNysdxFGCHuHv4VSEExtxNQ47GG3wxmecR+FVCgZSn+8JV3eK3uRvhp1dQX9jAEUHoLCPs3shAf/noG2IwwMVdWkWKtyGekSo11F+mosimV4urTL4aXzVIddpKxLzKpUX3JjjbzRTbH0qfhTlnwqh16U=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	spf=pass  smtp.mailfrom=thesnowfield@sakurapi.org;
	dmarc=pass header.from=<thesnowfield@sakurapi.org>
Received: from mail.zoho.com by mx.zohomail.com
	with SMTP id 1796780227150978.8600681866956; Tue, 8 Dec 2026 17:37:07 -0800 (PST)
Date: Wed, 09 Dec 2026 09:37:07 +0800
From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
To: =?UTF-8?Q?=22Heiko_St=C3=BCbner=22?= <heiko@sntech.de>
Cc: "Chaoyi Chen" <chaoyi.chen@rock-chips.com>,
	"Sandy Huang" <hjc@rock-chips.com>, "Andy Yan" <andyshrk@163.com>,
	"Rob Herring" <robh@kernel.org>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>,
	"Conor Dooley" <conor+dt@kernel.org>,
	"Damon Ding" <damon.ding@rock-chips.com>,
	"Yuanpai Zhang" <ssp97@sakurapi.org>,
	"dri-devel" <dri-devel@lists.freedesktop.org>,
	"devicetree" <devicetree@vger.kernel.org>,
	"linux-rockchip" <linux-rockchip@lists.infradead.org>,
	"linux-arm-kernel" <linux-arm-kernel@lists.infradead.org>,
	"linux-kernel" <linux-kernel@vger.kernel.org>
Message-ID: <1a258727a2c.85e1b2da91020.1038216364344112680@sakurapi.org>
In-Reply-To: <qGCyiQvTRxClTdfiq3kYmA@sntech.de>
References: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org> <1a2507ef625.222204e0226351.605676303231942560@sakurapi.org> <44c477b2-e311-4522-ad44-370e8b1b0dbf@rock-chips.com> <qGCyiQvTRxClTdfiq3kYmA@sntech.de>
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_173728_096043_00EC98A4 
X-CRM114-Status: GOOD (  19.41  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for researching. I've submitted patch v2, update the resolution to 1=
080p. :)


From: Heiko St=C3=BCbner <heiko@sntech.de>
To: "Chiyuki Akatsuki"<thesnowfield@sakurapi.org>, "Chaoyi Chen"<chaoyi.che=
n@rock-chips.com>
Cc: "Sandy Huang"<hjc@rock-chips.com>, "Andy Yan"<andyshrk@163.com>, "Rob H=
erring"<robh@kernel.org>, "Krzysztof Kozlowski"<krzk+dt@kernel.org>, "Conor=
 Dooley"<conor+dt@kernel.org>, "Damon Ding"<damon.ding@rock-chips.com>, "Yu=
anpai Zhang"<ssp97@sakurapi.org>, "dri-devel"<dri-devel@lists.freedesktop.o=
rg>, "devicetree"<devicetree@vger.kernel.org>, "linux-rockchip"<linux-rockc=
hip@lists.infradead.org>, "linux-arm-kernel"<linux-arm-kernel@lists.infrade=
ad.org>, "linux-kernel"<linux-kernel@vger.kernel.org>
Date: Tue, 08 Dec 2026 20:52:44 +0800
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308

 > Am Dienstag, 8. Dezember 2026, 03:40:18 Mitteleurop=C3=A4ische Normalzei=
t schrieb Chaoyi Chen:=20
 > > Hi,=20
 > >=20
 > > On 12/7/2026 8:33 PM, Chiyuki Akatsuki wrote:=20
 > > > Hi Chaoyi,=20
 > > >=20
 > > > Thanks for the review.=20
 > > >=20
 > > > 1280x800 is came from the VOP chapter in the RK3308 TRM-Part2 (Revis=
ion 1.1, Aug. 2018),=20
 > > > although other sections of the datasheet/TRM mention 1080p.=20
 > > >=20
 > > > Since there seems to be an inconsistency in the documentation,=20
 > > > could you confirm whether the RK3308 VOP hardware actually supports =
up to 1920x1080?=20
 > > >=20
 > > > If 1920x1080 is the actual the limit, I will update to 1920x1080 in =
v2.=20
 > > >=20
 > >=20
 > > It seems there are two chip variants: RK3308/RK3308B=20
 > >=20
 > > The two seem to differ in terms of maximum resolution, but=20
 > > unfortunately I can no longer find the records.=20
 > =20
 > Looking through a lot of the RK3308-variant-datasheets the internet=20
 > all of the rk3308-variants - including the RK3308b (and b-s, h1, h1-s,=
=20
 > h2, j, k) list a resolution of 1080p for the VOP.=20
 > =20
 > So it does seem 1080p is the correct value here ;-)=20
 > =20
 > =20
 > Heiko=20
 > =20
 > =20
 >=20



