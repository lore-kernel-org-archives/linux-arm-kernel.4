Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB55A606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NqewOG9D;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Bt84a4K/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p1TYPHb2Hubcc5KacaVhH4V+Husw/8HdmK14lPxFQeo=; b=NqewOG9DainEJV
	u+AP8eQsP75SjOzF+pG6XG1WNCK/9TQHnpNzoeajyqHihjzrO0WScYmkVuhHFTnBKm9fflS5YYzLL
	jOYobWMYV2fnRkGGlYC4onWyBtLYeRabWU7dFdqOPdYcFs7IvDmohcbwmBHTxh6LeJ/sJy2RNqyiY
	BB9wMpHkLv1G4PFh4YVq6TBEUzB0majtd2eveotYOACSWynGRwgVpuSnqOr3dd7mPI4eo+d4Q02gV
	GLVGgLJp8dbUzwSXva6jg1o9sIgif8ymhylZVcwn2DiVILOINxBNyN3kr0lExr1xFizODOCxgqLSU
	o0znIuLPdTBvd6QVrPXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4f9-00000001Vb2-2Bit;
	Fri, 11 Dec 2026 17:44:07 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4f6-00000001VaF-190k;
	Fri, 11 Dec 2026 17:44:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797011041;
	bh=z2V0tmg0o58CQxmxyd9sjDJW5xwoToc/J7jFIxLPuhY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Bt84a4K/E3It8XiPWEUtzdyDCq0oQTrbICq/p2JMSqpQgjiUyQuk+5Wm21619ZIQW
	 4V7T4Kc1jyLJXnYq/OOiKTIrP4Ib0rujXLcxBVpM60AAmyuazyHSSGOvm8zpLItkfv
	 0HWOLhgIylzzMNzgWdxNCgUlVJ5kWQ/EvQd1DdNkwqR/UtnbuMCuJq7ACmbsPAUk9M
	 Kfb+128ZOMfEyFFFj5xu28VWRN+KYk5FlVsfz/xTgEV0AN2I/ar4sdy58KO4p5RQYI
	 nH+3sj6U6I3OANhaHqo1ZwEI7ecmoYB5gXP6Jd0HONzX714MI0+tKkUHPY692FXgvZ
	 aFLcjoTVfJUBQ==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 85C3217E061F;
	Fri, 11 Dec 2026 18:44:00 +0100 (CET)
Message-ID: <61fd4422-0cd1-4bbc-9ad2-a30d773ccae5@collabora.com>
Date: Fri, 11 Dec 2026 19:43:59 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 68/74] drm/connector: Remove
 drmm_connector_hdmi_ini2()
To: Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Andrzej Hajda
 <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>,
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 Raphael Gallais-Pou <rgallaispou@gmail.com>, Sandy Huang
 <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Andy Yan <andy.yan@rock-chips.com>, Algea Cao <algea.cao@rock-chips.com>,
 Daniel Stone <daniels@collabora.com>, Liu Ying <victor.liu@nxp.com>,
 Phong LE <ple@baylibre.com>, Helge Deller <deller@gmx.de>
Cc: kernel@collabora.com, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org,
 linux-fbdev@vger.kernel.org, Diederik de Haas <diederik@cknow-tech.com>
References: <20260901-dw-hdmi-qp-scramb-v11-0-bc12954a0688@collabora.com>
 <20260901-dw-hdmi-qp-scramb-v11-68-bc12954a0688@collabora.com>
 <DNHZ55MGHEJT.63GMUGXRKY9H@bootlin.com>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <DNHZ55MGHEJT.63GMUGXRKY9H@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094404_472575_CF7B78CB 
X-CRM114-Status: GOOD (  16.97  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Luca,

On 12/11/26 4:30 PM, Luca Ceresoli wrote:
> Hello Cristian,
> 
> On Tue Sep 1, 2026 at 8:51 PM CEST, Cristian Ciocaltea wrote:
>> All callers have been converted to the new drmm_connector_hdmi_init()
>> signature.  Remove the transitional drmm_connector_hdmi_ini2() function,
>> its declaration, its EXPORT_SYMBOL() and its kernel-doc.
>>
>> Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # NanoPC-T6 LTS, Rock 5B
>> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
> 
> Any news about removing the old drmm_connector_hdmi_ini2()?
> 
> As of current drm-misc-next it is used only by tests, so I guess the test
> need to be converted to the new _init() API first. After all, testing a
> function that is unused outside of testing is pretty useless, isn't it? :)
> 
> So I was wondering whether you have a specific series to do that.

Yes, this is handled in [1].  We could merge the first 20 patches if Maxime is
happy with:

  [PATCH v2 04/25] drm/display: hdmi-state-helper: Reject connectors lacking HDMI funcs

The remaining 5 patches are just tests that need R-b/A-b, and some of them have
a runtime dependency on a couple of commits from drm-misc-fixes that haven't
been merged back to drm-misc-next yet.

Now I'm wondering why b4 didn't pick you among the target email recipients. The
only bridge-related changes in that series are for
drivers/gpu/drm/tests/drm_bridge_test.c, so I've just done a quick test:

  $ scripts/get_maintainer.pl --file drivers/gpu/drm/tests/drm_bridge_test.c
  Maarten Lankhorst <maarten.lankhorst@linux.intel.com> (maintainer:DRM DRIVERS AND MISC GPU PATCHES)
  Maxime Ripard <mripard@kernel.org> (maintainer:DRM DRIVERS AND MISC GPU PATCHES,commit_signer:7/10=70%,authored:4/10=40%,removed_lines:114/120=95%)
  Thomas Zimmermann <tzimmermann@suse.de> (maintainer:DRM DRIVERS AND MISC GPU PATCHES,commit_signer:3/10=30%)
  David Airlie <airlied@gmail.com> (maintainer:DRM DRIVERS)
  Simona Vetter <simona@ffwll.ch> (maintainer:DRM DRIVERS)
  Luca Ceresoli <luca.ceresoli@bootlin.com> (commit_signer:5/10=50%,authored:2/10=20%)
  [...]

So you are not listed as maintainer, and b4 seems to trigger separate
invocations, and both exclude non-maintainers:

  scripts/get_maintainer.pl --nogit --nogit-fallback --nogit-chief-penguins --norolestats --nol
  scripts/get_maintainer.pl --nogit --nogit-fallback --nogit-chief-penguins --norolestats --nom

I added you manually to the recipients list in the cover letter so you won't
miss the next revision(s).

Regards,
Cristian

[1] https://lore.kernel.org/all/20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com/

