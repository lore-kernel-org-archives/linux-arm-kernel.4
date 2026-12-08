Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C62606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 03:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ro7Mvfl6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:In-Reply-To:Mime-Version:Subject:Cc:Message-Id:To:
	Content-Type:References:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FBl3//pzWyXdCKgWDfO0UENvI8rnXs61txzyns1RxJs=; b=Ro7Mvfl6y4bCrOmJ/jAPQloqOD
	A54CClVABl68NJxhXgHB2aQWxNdWz/ufslFBQudnJ/f5z+152GNP4ytQvMOJQ8jrNmQMlaTAA2Q+J
	CrNEyoL39iDMSl/6iyE8c9DcRN98Mvi1hnvdL9vlse8sR0po8Z4JzG0l5YwdLUYjCtPC2T9M37+pN
	3j1vAl7VF9L4bBEiolLmXawIlgCdl/Fw4JfZB3FglbnUg3X1aarNWkmA8Rn+MJY2V8HEcogT6ACo/
	/K+swRY4w4uBHSv1Sfd6pHUbeLa5ek4/h0cH9xqv98aMn6+3uv4V3qPb948Pg+bES3I7cGLup2Brz
	5H8fK1HA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalu8-000000085Hm-3dbj;
	Tue, 08 Dec 2026 03:30:12 +0000
Received: from out28-145.mail.aliyun.com ([115.124.28.145])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalu4-000000085GZ-38tp;
	Tue, 08 Dec 2026 03:30:11 +0000
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07628839|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0224452-0.000431395-0.977123;FP=12554799593666110581|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kIv56l2_1796700598;
Received: from localhost(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kIv56l2_1796700598 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 11:29:59 +0800
From: "Xiaolei Wang" <wangxiaolei01@kaihong.com>
References: <20261201090717.2470936-1-wangxiaolei01@kaihong.com> <20261201090717.2470936-2-wangxiaolei01@kaihong.com>
	<axacgvjxg6M6vZZk@apocalypse>
Content-Type: text/plain; charset=UTF-8
To: "Andrea della Porta" <andrea.porta@suse.com>
Message-Id: <e457d7c64cc913174affb10b272225cc3cbe88a3.2b100a3c.5808.40e5.92bc.07c7fd743b31@feishu.cn>
Cc: <linusw@kernel.org>, <florian.fainelli@broadcom.com>, 
	<bcm-kernel-feedback-list@broadcom.com>, <daniel@dragonzap.com>, 
	<iivanov@suse.de>, <andrea.porta@suse.com>, <phil@raspberrypi.com>, 
	<linux-gpio@vger.kernel.org>, <linux-rpi-kernel@lists.infradead.org>, 
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
Subject: Re: [PATCH v2 1/2] pinctrl: rp1: use raw spinlock for gpio regmap
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
In-Reply-To: <axacgvjxg6M6vZZk@apocalypse>
X-Lms-Return-Path: <lba+16b1779b4+b7d56b+suse.com+wangxiaolei01@kaihong.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 11:29:55 +0800
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_193009_004115_5F0C87A8 
X-CRM114-Status: GOOD (  17.12  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrea,
Thanks for the review,
> From: "Andrea della Porta"<andrea.porta@suse.com>
> Date:=C2=A0 Mon, Dec 7, 2026, 19:42
> Subject:=C2=A0 Re: [PATCH v2 1/2] pinctrl: rp1: use raw spinlock for gpio=
 regmap
> To: "Xiaolei Wang"<wangxiaolei01@kaihong.com>
> Cc: <linusw@kernel.org>, <florian.fainelli@broadcom.com>, <bcm-kernel-fee=
dback-list@broadcom.com>, <daniel@dragonzap.com>, <iivanov@suse.de>, <andre=
a.porta@suse.com>, <phil@raspberrypi.com>, <linux-gpio@vger.kernel.org>, <l=
inux-rpi-kernel@lists.infradead.org>, <linux-arm-kernel@lists.infradead.org=
>, <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
> Hi Xiaolei,
>=C2=A0
> On 09:07 Tue 01 Dec =C2=A0 =C2=A0 , Xiaolei Wang wrote:
> > The rp1 gpio irq_chip callbacks run in atomic context: irq_set_type()
> > is called with the irq descriptor's raw spinlock held, and the driver
> > itself also disables preemption/interrupts while accessing the GPIO
> > registers. =C2=A0On PREEMPT_RT, however, the gpio regmap is created wit=
h the
> > default spinlock_t, which becomes a sleepable rt_spin_lock. =C2=A0Writi=
ng a
> > register field from that atomic context therefore attempts to sleep and
> > triggers a "sleeping function called from invalid context" BUG.
> >=C2=A0
> > This is reachable from ordinary userspace: requesting a GPIO line with
> > an edge trigger through the GPIO cdev ioctl ends up in irq_set_type(),
> > so any application using edge-detected GPIO lines hits it on an RT
> > kernel.
> >=C2=A0
> > =C2=A0 Call trace:
> > =C2=A0 =C2=A0__might_resched
> > =C2=A0 =C2=A0rt_spin_lock
> > =C2=A0 =C2=A0regmap_lock_spinlock
> > =C2=A0 =C2=A0regmap_field_update_bits_base
> > =C2=A0 =C2=A0rp1_gpio_irq_set_type
> > =C2=A0 =C2=A0__irq_set_trigger
> > =C2=A0 =C2=A0__setup_irq
> > =C2=A0 =C2=A0request_threaded_irq
> > =C2=A0 =C2=A0edge_detector_setup
> > =C2=A0 =C2=A0linereq_create
> > =C2=A0 =C2=A0gpio_ioctl
> >=C2=A0
> > Make the gpio regmap use a raw spinlock so its lock matches the atomic
> > contexts the registers are accessed from.
> >=C2=A0
> > Fixes: 4732f079cd19 ("pinctrl: rp1: Implement RaspberryPi RP1 gpio supp=
ort")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
> > ---
> > =C2=A0drivers/pinctrl/pinctrl-rp1.c | 1 +
> > =C2=A01 file changed, 1 insertion(+)
> >=C2=A0
> > diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp=
1.c
> > index dd0e85c2ca33..99566a25ecb4 100644
> > --- a/drivers/pinctrl/pinctrl-rp1.c
> > +++ b/drivers/pinctrl/pinctrl-rp1.c
> > @@ -1693,6 +1693,7 @@ static const struct regmap_config rp1_pinctrl_gpi=
o_regmap_cfg =3D {
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.rd_table =3D &rp1_gpio_reg_table,
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.name =3D "rp1-gpio",
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.max_register =3D 0xb11c,
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0.use_raw_spinlock =3D true,
>=C2=A0
> Shouldn't we use .use_raw_spinlock =3D true on rp1_pinctrl_rio_regmap_cfg=
 as well?
The rp1 gpio_chip declares .can_sleep =3D false, which promises gpiolib tha=
t
the .get()/.set() callbacks may be called from atomic context (hardirq).

I'll add .use_raw_spinlock =3D true to rp1_pinctrl_rio_regmap_cfg in v3.
Thanks
Xiaolei

>=C2=A0
> Regards,
> Andrea
>=C2=A0
> > =C2=A0};
> > =C2=A0
> > =C2=A0static const struct regmap_config rp1_pinctrl_rio_regmap_cfg =3D =
{
> > --=C2=A0
> > 2.34.1
> >
>=C2=A0

