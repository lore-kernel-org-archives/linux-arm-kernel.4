Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBFA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 04:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f9blRF8O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Content-Type:
	Mime-Version:From:References:Subject:Message-Id:Content-Transfer-Encoding:
	In-Reply-To:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IENb+S67zFkZqk/L0Y1anPdYg9pZwvy+uxWKtkIDkg0=; b=f9blRF8O1mdAZJ
	I2EFBILOs/AIj4eM+0nR7DsTXMW/CHIEQG6LB0EHKEsZCa2EuTwWnZQjfH3eLiNKVoxGNcwGoaKNt
	FPuydsK6ZTSM+89BT9FuvyNK8ypqNz2x5qgRVHijAC2CIKtGJCztokhr93GxYTqf23wq5/hgcPOyZ
	nldUwmD6Y9sAgERnOO3Xwq0R8uPWoZT9lMjwRyZOS21mn3d6UXUzq6BAK9Sw2Sqw4ZMdAYe17CAhU
	oiQoeYLIZWFTqegao/WQpuXAWKEY6/nTVq+28n0Di06g1qQjqAroPiunQohoCOnFI6kef8uyyMio2
	FaReHMPKAyWxT7maUuyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsKP-0000000HGyT-09gz;
	Fri, 11 Dec 2026 04:33:53 +0000
Received: from out28-217.mail.aliyun.com ([115.124.28.217])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsKK-0000000HGxj-3zgA
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 04:33:51 +0000
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.08805442|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.00562844-0.000858275-0.993513;FP=17293783804716393843|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kLLFLMt_1796963622;
Received: from localhost(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kLLFLMt_1796963622 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 12:33:43 +0800
X-Lms-Return-Path: <lba+16b1b7d24+3c9366+dragonzap.com+wangxiaolei01@kaihong.com>
In-Reply-To: <CAD++jLkBw8QCzi1e8HHRxxsbdgMV_zC1Dc7x2=ONfmXSENAqkg@mail.gmail.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <e457d7c64cc913174affb10b272225cc3cbe88a3.8b667295.0d65.46a0.a268.f3f759593c02@feishu.cn>
Subject: Re: [PATCH v3 1/2] pinctrl: rp1: use raw spinlocks for the GPIO and RIO regmaps
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com> <20261210085905.3478639-2-wangxiaolei01@kaihong.com> <sashiko-outbox-260622@kernel.org>
	<CAD++jLkBw8QCzi1e8HHRxxsbdgMV_zC1Dc7x2=ONfmXSENAqkg@mail.gmail.com>
From: "Xiaolei Wang" <wangxiaolei01@kaihong.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 12:33:40 +0800
To: "linusw" <linusw@kernel.org>, 
	"florian.fainelli" <florian.fainelli@broadcom.com>, 
	"daniel" <daniel@dragonzap.com>, "andrea.porta" <andrea.porta@suse.com>, 
	"iivanov" <iivanov@suse.de>, "phil" <phil@raspberrypi.com>
Cc: "sashiko-reviews" <sashiko-reviews@lists.linux.dev>, 
	"linux-gpio" <linux-gpio@vger.kernel.org>, 
	"linux-arm-kernel" <linux-arm-kernel@lists.infradead.org>, 
	"linux-kernel" <linux-kernel@vger.kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_203349_175359_6CB5947E 
X-CRM114-Status: UNSURE (   8.40  )
X-CRM114-Notice: Please train this message.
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,
Thank you for reminding me.

> From: "Linus Walleij"<linusw@kernel.org>
> Date:=C2=A0 Thu, Dec 10, 2026, 20:59
> Subject:=C2=A0 Re: [PATCH v3 1/2] pinctrl: rp1: use raw spinlocks for the=
 GPIO and RIO regmaps
> To: <sashiko-reviews@lists.linux.dev>
> Cc: "Xiaolei Wang"<wangxiaolei01@kaihong.com>, <linux-gpio@vger.kernel.or=
g>
> On Thu, Dec 10, 2026 at 10:09=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>=C2=A0
> > - [High] pinctrl: rp1: pads regmap omits use_raw_spinlock on atomic GPI=
O
> > =C2=A0 paths
>=C2=A0
> Address this comment in a reply or send a new version fixing it
> so I know what to do with the patches.

https://lore.kernel.org/all/sashiko-outbox-260622@kernel.org/

Sashiko is right. Such a theoretical path does indeed exist, and since
rp1_gpio_chip declares .can_sleep =3D false, I'll add it in the next versio=
n
unless anyone objects.=F0=9F=98=8A

Thanks
Xiaolei
>=C2=A0
> Yours,
> Linus Walleij
>=C2=A0

