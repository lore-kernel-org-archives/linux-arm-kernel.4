Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47048606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zUSSF2c3;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=a6Cmv1sM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IysL/O4PGyT+OWN7jtBcGsdM1MhTo0NVu9IPog10p9A=; b=zUSSF2c3fXBttz2qeCXyQAn/7v
	24mXv60mCe50MAuPIDu2po5mJFTXR8vB8hguDOpE8/BVEwMv6vul51fj9ILCm3WaRFlmT7iD0yeS2
	9qNBYFMg3hhdnv9HR+MlbctKgY3KxgkwMBsaBwFjarxd+rZ2v1mc+uGdHB9MdnaLzE1fJW9lJGrin
	bUP9qAmQ+0Ue79H+EhRGM3Sp8vnF1AHDDI/UWdTjzxTPg6pTb5dtUgGIWN4Mgpj9B5Lpg340qOGjA
	Yd/LzWmO2fCt842Fhm6xDeHqU1tlrZqdhBhP2poD0KluEHA82uCgj3Ed6eVbi1Ay5lzKqAl0SCLQf
	I6j9JLCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavT0-000000096i1-30Ai;
	Tue, 08 Dec 2026 13:42:50 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavSt-000000096fd-3iIN;
	Tue, 08 Dec 2026 13:42:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=IysL/O4PGyT+OWN7jtBcGsdM1MhTo0NVu9IPog10p9A=; b=a6Cmv1sMHcrQKYJVtS4BgGTxsr
	PfIIFyXwWly4jIpF+D1fDb77bBFGQDeR4VsL/86cdhO148sNjehYtcAlVOkH4V+o/J1Xa9svjJ9Fe
	BI3qaZF6E33DLyrFEpJ4Ug6inbdYjRNlsF/kL2thajHbuvwCKJQbbJlmdGWOUnuQECFYoILG9rH0D
	5cxwAA+fU8AJzcFeoj+7zLQXGtEZXwMmaECDB9owmAopYXHXeTQKaff8et7Jm8UMh5GzPInt8DmLa
	0uF18QPvZFz+tG69cbt4LbhJDu2LB9q2tyhQOiDKdKvv3dWoSTvpVmjvg25BMf4tWW2WGOUzVM3El
	imkT/I0g==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: linux-sound@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Jaroslav Kysela <perex@perex.cz>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Takashi Iwai <tiwai@suse.com>, Markus Elfring <Markus.Elfring@web.de>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>,
 Florian Fainelli <f.fainelli@gmail.com>, Frank Li <Frank.Li@kernel.org>,
 Michal Simek <michal.simek@amd.com>
Subject: Re: [PATCH] ASoC: rockchip: pdm: Use devm_clk_get_enabled() in
 rockchip_pdm_probe()
Date: Tue, 08 Dec 2026 14:42:39 +0100
Message-ID: <vqW7ETBQSkOyGBkikYpOuQ@sntech.de>
In-Reply-To: <01ed94d3-18c9-4c31-bbef-f97b1ae35ced@web.de>
References: <01ed94d3-18c9-4c31-bbef-f97b1ae35ced@web.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_054247_755062_63E4E6DE 
X-CRM114-Status: UNSURE (   8.37  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Sonntag, 22. November 2026, 14:48:47 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Markus Elfring:
> From: Markus Elfring <elfring@users.sourceforge.net>
> Date: Sun, 22 Nov 2026 14:36:46 +0100
>=20
> * Use a devm_clk_get_enabled() call once more instead of keeping duplicate
>   source code.
>=20
> * Omit a clk_disable_unprepare() call on an error handling path
>   and in the implementation of the function =E2=80=9Crockchip_pdm_remove=
=E2=80=9D.
>=20
> This issue was detected by using the Coccinelle software.
>=20
> Signed-off-by: Markus Elfring <elfring@users.sourceforge.net>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>

but needs a respin to account for
https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git/commit/?h=
=3Dfor-next&id=3D0b520393790001a1cc82afd2c7e904ec74e46e77



