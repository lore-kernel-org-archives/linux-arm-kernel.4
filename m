Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE25606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WCnt550P;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=cdv8nrNa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XnRtrzytW+1aouiAt+YmJ9B6GxcVWpX4H+gn54efpCE=; b=WCnt550PXWyRP0yc4RkjZfLadc
	CKFy6evxNtEod1PHCe4PI363MC9YmX6wuImosmO4puK2TJmOuDOHP/oQnZ0rxhoYQNXKXpH0mZnoj
	C4bj/EY8uADWiZVzQK0iEMwg8FEQ/NovZ+j+dW5yAwMrIwlwtw11AoKAMjTALztjPdk7p+eeNb4yX
	1krR0Hd689odtvqaR6pGnezNTVqFbUtMfo0qpCxrThMv0inqCPIlITbO16xBR9r85JsMUVPGpm70F
	vJJX30n6bGR/Dt6g3yh9fVro+YgH21w7sgIN/4x3HkwhDE/Ofxox622o0xs5rE2Egnx/h6fghrT6c
	sgnjGlrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7lH-0000000GCzE-0KbR;
	Thu, 17 Dec 2026 09:26:55 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7l1-0000000GCwn-18AA;
	Thu, 17 Dec 2026 09:26:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=XnRtrzytW+1aouiAt+YmJ9B6GxcVWpX4H+gn54efpCE=; b=cdv8nrNaHiU2wLKPROi4DVCFDm
	MPKczmD+7t216Weh5ynZ662rwGi2w7UXZPbHnSJFoCV8kL2p2vLuMT70BKEKjXfkE5tWTAm3KyLxe
	NuFNRXG5swmnD8O+jBY5o7JpyNwXqAWodQ2/lKXhLfxPj53QUsUu3CODgF5jQsRDYoqetHDglCvvq
	T/XToTaImSaWIZ3jtQP8SQUW1gq5VdM8faSKSdXS9foSdSQcVlCRJtdGDClOWP33LfHYKNrXx68JY
	bu077HhueaySdCe+3uSdr9ofdk3iw5bUGLpjepF0jGI0Swzpf8/s5M6QU8o3tthd0KarteqP3WvEv
	yYjvsl5Q==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Weihong Guan <weihong.guan@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Linus Walleij <linusw@kernel.org>, Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
 Zhang Yinkui <yinkui.zhang@nanocode.cn>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 Weihong Guan <weihong.guan@gmail.com>
Subject: Re: [PATCH 3/4] Bluetooth: dt-bindings: net: bluetooth: Add BCM43752
Date: Thu, 17 Dec 2026 10:26:29 +0100
Message-ID: <kz7Q1nJbTLOTjb-D3q-yKg@sntech.de>
In-Reply-To: <20261216135757.2179563-4-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
 <20261216135757.2179563-4-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_012639_333522_79CB51CB 
X-CRM114-Status: GOOD (  12.92  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Mittwoch, 16. Dezember 2026, 14:57:56 Mitteleurop=C3=A4ische Normalzeit =
schrieb Weihong Guan:
> Document the Bluetooth part of the BCM43752, as found in the AP6275S
> module. It needs no driver data of its own, so allow it with
> brcm,bcm4329-bt as the fallback, like infineon,cyw43439-bt.
>=20
> This takes over an earlier posting that added the compatible to the
> driver and the binding: the review asked for a binding that permits a
> fallback instead, which makes the driver change unnecessary.
>=20
> Link: https://lore.kernel.org/all/20260628095500.29810-2-hugo@whynothugo.=
nl/
> Link: https://lore.kernel.org/all/20260629-cope-hazing-0523f9387b0b@spud/
> Cc: Hugo Osvaldo Barrera <hugo@whynothugo.nl>
> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>

a number of subsystems don't want to pick patch series apart
but instead expect to apply all or nothing, and I think net is one
of them.

So I think it is better to send this one separately and link to it
from v2 of the board devicetree.


Heiko



