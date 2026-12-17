Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948BA606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hA2HH69R;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MPUUolQ+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:Cc
	:Subject:From:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o72b6E3xTrzsyaG9uTV8y7YrEEu3WoS9VCew5j1QOiQ=; b=hA2HH69ReXQfTD
	hHcOOFxz7AJzesIRtNWEMoHoooY+iD/ce+7/AewKBUSGrhrmq2Jt3KLXzGneNzaAvwy0PBje7M1MR
	p/8dAlQn78nKhnfNQCnzRLxr7SX+gVj/NSw/MCt/VpeObfxXEnqQMdGRIE6hmLeZzmvSf1NWJ8Ouc
	ZPQjSOgNPYz8la4DSBpmGBvID5k99ONiMICQJabMHlBimbqksJ7S16l9ou+JE0vh9nu27ET1rsrnY
	FoGsN4h3b2k/hdR1iDpaptnlEH7uLYewkfkj42aMUHPMWMIJglibUWcJi89gkoW3XNaFAzimZaA13
	ASXaPogoP2PHnGwsFkbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFrq-000000001xN-2pss;
	Thu, 17 Dec 2026 18:06:14 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFri-000000001tN-0hpO;
	Thu, 17 Dec 2026 18:06:11 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E927F1A1B08;
	Thu, 17 Dec 2026 18:06:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AEA8A60439;
	Thu, 17 Dec 2026 18:06:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6ECF7103C1126;
	Thu, 17 Dec 2026 19:05:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797530757; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=o72b6E3xTrzsyaG9uTV8y7YrEEu3WoS9VCew5j1QOiQ=;
	b=MPUUolQ+efYs9d4RuwJMGWRFZXw2VG07Xto3gkD07HMMcBuIFy8dz/LoWIOa+2sWNTNvzk
	SiZg/kw08cAymAyV1Q1izhJBTjs06BpwavSLug+0hDM1m4RJh8PWj2kCSpcjotzfmf368o
	wd8c1q7Ns8+Xo7cvy8j7tTW+wv1HWCpZ5hZMFOXTOxP8lyFrnyoZIaI1WMDgTL7D6osDaE
	wdDzckqKWQMF7ErKpw2+IzgHuhKPWLopOIMSx9JubIIyVS20euGvCzfG61xkWnl5shEhIW
	+fdrDTsdwdcCA2aB0+0yHCUmtms7DycLKYjMX4LqjHnSAJlH1a6VBORJQZ34Pg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 19:05:45 +0100
Message-Id: <DNN7GWGWVQ9U.2RVJH0YD8D4TH@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v11 68/74] drm/connector: Remove
 drmm_connector_hdmi_ini2()
Cc: <kernel@collabora.com>, <linux-kernel@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-sunxi@lists.linux.dev>, <linux-rockchip@lists.infradead.org>,
 <linux-fbdev@vger.kernel.org>, "Diederik de Haas" <diederik@cknow-tech.com>
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Dave Stevenson"
 <dave.stevenson@raspberrypi.com>, "Dmitry Baryshkov" <lumag@kernel.org>,
 "Andrzej Hajda" <andrzej.hajda@intel.com>, "Neil Armstrong"
 <neil.armstrong@linaro.org>, "Robert Foss" <rfoss@kernel.org>, "Laurent
 Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman"
 <jonas@kwiboo.se>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Chen-Yu
 Tsai" <wens@kernel.org>, "Samuel Holland" <samuel@sholland.org>,
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>, "Raspberry Pi Kernel
 Maintenance" <kernel-list@raspberrypi.com>, "Raphael Gallais-Pou"
 <rgallaispou@gmail.com>, "Sandy Huang" <hjc@rock-chips.com>,
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, "Andy Yan"
 <andy.yan@rock-chips.com>, "Algea Cao" <algea.cao@rock-chips.com>, "Daniel
 Stone" <daniels@collabora.com>, "Liu Ying" <victor.liu@nxp.com>, "Phong LE"
 <ple@baylibre.com>, "Helge Deller" <deller@gmx.de>
X-Mailer: aerc 0.22.0
References: <20260901-dw-hdmi-qp-scramb-v11-0-bc12954a0688@collabora.com>
 <20260901-dw-hdmi-qp-scramb-v11-68-bc12954a0688@collabora.com>
 <DNHZ55MGHEJT.63GMUGXRKY9H@bootlin.com>
 <61fd4422-0cd1-4bbc-9ad2-a30d773ccae5@collabora.com>
In-Reply-To: <61fd4422-0cd1-4bbc-9ad2-a30d773ccae5@collabora.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_100607_835317_15AE9E8C 
X-CRM114-Status: GOOD (  21.21  )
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

Hi Cristian,

On Fri Dec 11, 2026 at 6:43 PM CET, Cristian Ciocaltea wrote:
> Hi Luca,
>
> On 12/11/26 4:30 PM, Luca Ceresoli wrote:
>> Hello Cristian,
>>
>> On Tue Sep 1, 2026 at 8:51 PM CEST, Cristian Ciocaltea wrote:
>>> All callers have been converted to the new drmm_connector_hdmi_init()
>>> signature.  Remove the transitional drmm_connector_hdmi_ini2() function=
,
>>> its declaration, its EXPORT_SYMBOL() and its kernel-doc.
>>>
>>> Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # NanoPC-T6 LTS,=
 Rock 5B
>>> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
>>
>> Any news about removing the old drmm_connector_hdmi_ini2()?
>>
>> As of current drm-misc-next it is used only by tests, so I guess the tes=
t
>> need to be converted to the new _init() API first. After all, testing a
>> function that is unused outside of testing is pretty useless, isn't it? =
:)
>>
>> So I was wondering whether you have a specific series to do that.
>
> Yes, this is handled in [1].  We could merge the first 20 patches if Maxi=
me is
> happy with:
>
>   [PATCH v2 04/25] drm/display: hdmi-state-helper: Reject connectors lack=
ing HDMI funcs
>
> The remaining 5 patches are just tests that need R-b/A-b, and some of the=
m have
> a runtime dependency on a couple of commits from drm-misc-fixes that have=
n't
> been merged back to drm-misc-next yet.
>
> Now I'm wondering why b4 didn't pick you among the target email recipient=
s. The
> only bridge-related changes in that series are for
> drivers/gpu/drm/tests/drm_bridge_test.c, so I've just done a quick test:
>
>   $ scripts/get_maintainer.pl --file drivers/gpu/drm/tests/drm_bridge_tes=
t.c
>   Maarten Lankhorst <maarten.lankhorst@linux.intel.com> (maintainer:DRM D=
RIVERS AND MISC GPU PATCHES)
>   Maxime Ripard <mripard@kernel.org> (maintainer:DRM DRIVERS AND MISC GPU=
 PATCHES,commit_signer:7/10=3D70%,authored:4/10=3D40%,removed_lines:114/120=
=3D95%)
>   Thomas Zimmermann <tzimmermann@suse.de> (maintainer:DRM DRIVERS AND MIS=
C GPU PATCHES,commit_signer:3/10=3D30%)
>   David Airlie <airlied@gmail.com> (maintainer:DRM DRIVERS)
>   Simona Vetter <simona@ffwll.ch> (maintainer:DRM DRIVERS)
>   Luca Ceresoli <luca.ceresoli@bootlin.com> (commit_signer:5/10=3D50%,aut=
hored:2/10=3D20%)
>   [...]
>
> So you are not listed as maintainer, and b4 seems to trigger separate
> invocations, and both exclude non-maintainers:
>
>   scripts/get_maintainer.pl --nogit --nogit-fallback --nogit-chief-pengui=
ns --norolestats --nol
>   scripts/get_maintainer.pl --nogit --nogit-fallback --nogit-chief-pengui=
ns --norolestats --nom
>
> I added you manually to the recipients list in the cover letter so you wo=
n't
> miss the next revision(s).

And indeed I got the v3 in my inbox, and reviewed it. Thanks! :)

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

