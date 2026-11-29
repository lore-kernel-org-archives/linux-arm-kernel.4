Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AEEC606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 07:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L+NIdbt8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OOt9W4GGxXkrt89NJQmcsxVymIQ+eEhMtt5abJe1K/A=; b=L+NIdbt8fBbV7O5jzls5oVw9i8
	xK7Yzvx1w4JtU5xGGgIoK2zKd3oyfZjG7GMpRpU0YODkdViaVUbTDEYAVO8Yk05vSxk0Ukl0+SCC/
	glSRQ2JGWmmyDvCyG0NA4/3xMI+NzBKfaqGyHA4Xnv/psx1SAhTUpgYa14qVnGJTMaHrtUx3iY2SB
	djLKXUo90+vToIvIOtjmGZaQaDJdyE8nptWDSgP1AEvNYtPhuYBTCGKxLzgVrG9ZDXi60yuxISx1m
	GAsyocXBR7i2MEfUOgj/BZOm2/5XgeaPMm96qha3RndEz0vFuSfhL0+BVkFF/fq1dpQ7YxJI921Zh
	79dJ2yqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXYtk-00000001dNa-2AOm;
	Sun, 29 Nov 2026 07:00:32 +0000
Received: from smtp81.cstnet.cn ([159.226.251.81] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXYtg-00000001dN2-0MNV;
	Sun, 29 Nov 2026 07:00:30 +0000
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.102.207])
	by APP-03 (Coremail) with SMTP id rQCowADX5ZZzzQtrCDkJAg--.28148S2;
	Sun, 29 Nov 2026 15:00:05 +0800 (CST)
Message-ID: <d6ce12d1fe788a227f034232c4c69c9d396669ae.camel@iscas.ac.cn>
Subject: Re: [PATCH v2] drm/bridge: dw-mipi-dsi: let the glue compute the
 hcomponent lbcc
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong	
 <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, Laurent
 Pinchart	 <Laurent.pinchart@ideasonboard.com>, Jonas Karlman
 <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>,  Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>,  Simona Vetter <simona@ffwll.ch>, Sandy Huang
 <hjc@rock-chips.com>, Heiko =?ISO-8859-1?Q?St=FCbner?=	 <heiko@sntech.de>,
 Andy Yan <andy.yan@rock-chips.com>, Liu Ying	 <victor.liu@nxp.com>, Chaoyi
 Chen <chaoyi.chen@rock-chips.com>, 	dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, 	linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Sun, 29 Nov 2026 15:00:03 +0800
In-Reply-To: <20261128162913.2534854-1-romain.tisserand@gmail.com>
References: <20261101143031.880389-1-romain.tisserand@gmail.com>
	 <20261127095556.1794628-1-romain.tisserand@gmail.com>
	 <125b59ea3e5c6d48d325b3ea0c04dbba140bf1c2.camel@iscas.ac.cn>
	 <20261128162913.2534854-1-romain.tisserand@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowADX5ZZzzQtrCDkJAg--.28148S2
X-Coremail-Antispam: 1UD129KBjvdXoWrtFy5Ar18ZryUtFWDCrWrGrg_yoWkurb_X3
	W5Z3Wqy348WanrJFs7tF4rZrWfWFWUWF1xZw1rGr18u3s3KFs8XFy8Ja4xZryfArWfCFWS
	9rs0qrs2k3sFqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbsAYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Xr0_Wr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7
	MxkF7I0En4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r
	4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF
	67AKxVW8ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2I
	x0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2
	z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnU
	UI43ZEXa7IUYsSdPUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_230028_523845_F7A36BBF 
X-CRM114-Status: GOOD (  13.13  )
X-Spam-Score: -4.2 (----)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E5=9C=A8 2026-11-28=E5=85=AD=E7=9A=84 17:29 +0100=EF=BC=8CRomain TISSERAND=
=E5=86=99=E9=81=93=EF=BC=9A
> Hi Icenowy,
>=20
> > I have to copy the ugly extra lane bandwidth logic from the rockchip
> > glue to make my panel work.
>=20
> Then the callback should help you too: with it, the TH1520 glue can
> return its own lbcc from its lane rate instead of the core guessing it
> from the pixel clock. If you try it on the Lichee Console 4A, a
> Tested-by or a comment on whether the hook fits your glue would be very
> welcome.
>=20
> On the GPD XD panel burst mode is not an option: the ILI9881C on it
> gives a black screen in burst mode, it has to run non-burst with sync
> pulses, which is where the lbcc mismatch shows up.

It's strange...

Let me check ILI9881C datasheet for any possible configuration flags.

>=20
> > BTW is it worth to get a GPD XD for $50-?
>=20
> For mainline hacking, I'd say yes: RK3288, 2 GB, 5" 1280x720 ILI9881C
> DSI panel, RT5631 codec, ESP8089 Wi-Fi. Display, sound, pad, Wi-Fi,

Ah ESP8089...

~A little trauma~

Thanks,
Icenowy

> touch, accelerometer, LEDs and suspend work on a mainline-based kernel
> (6.18 + a few patches); headphones and HDMI are still open. Boot is
> from SD with the vendor RK loader.
>=20
> Thanks,
> Romain


