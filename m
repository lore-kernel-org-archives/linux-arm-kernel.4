Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E2C606A692
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mikktbvx;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UBIzNlcI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gfc2XC5EsMV+nNecLxUAcUnZhdZRFe3aKlN5uPtOqAE=; b=MikktbvxiMlxUS
	s9mvvtZ7n2df3RD0/4iBfrfSTlhFLlIUVSkrBl50Yz7gz33zRdO7lTPnXpgdshjj9JQnrGV3f4Kow
	nFM2NkkHUTySjikyBO3mmWc0S8qdzNSrmBoYg1w8rGcA2vGZviV1Wx2ITpmldkfsLcQGIVBn0z7b/
	lYf8gdAzlPO0CdzfLV3tYO+aK9fRJyYqo40TYm6DqY4EkV0mh4AVvGwg6cwaNXI7UWzHYJKTVuRm8
	QdSeu3oQNgvCqJp+scH1Jct3h1hLAJ4oGGC8yGR85kPorbtbIfS2bB6za2c2RREjmWvafnTO0oSNx
	7G50MAiLnJkNErxDqgGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiozf-00000005Cn8-0cZJ;
	Wed, 30 Dec 2026 08:25:11 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiozb-00000005Ckd-1ncQ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:25:09 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E5D5A4E41B43;
	Wed, 30 Dec 2026 08:25:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B6623604C9;
	Wed, 30 Dec 2026 08:25:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 399C211550051;
	Wed, 30 Dec 2026 09:24:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798619101; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Gfc2XC5EsMV+nNecLxUAcUnZhdZRFe3aKlN5uPtOqAE=;
	b=UBIzNlcIVSR/kdqWD04mw0y++LUyXoZfLpKCwyjT7I9MhZz+4Lqyk7CzrF/5usK4hUllOM
	3bSBGAz+3jYd0tIUY2bi0w4SxLM8tobKCgbiRcCJ4mmzNh+APXoBPtlTGUBjszjGkmcmzY
	OGvyUnW3gBT1Q7MgTOBglPNue+e3Tsx0fe8n2ym5j3xN5WASjn1gzACJrkslTo0TkYSy2b
	RkWs/Pm3xj5Yb8oorDbKwZn5humYnARuTkY9vfZcGJp0CwcGu/qmN9tlqcIeaf60g44ogq
	p/Ek7WHWhbfUMI3Xx1MvT5qzd1+4MsmKLys34LxFFGJ8780W+KpZI7Bn1SJ6Sg==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Yakir Yang <kuankuan.y@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Michal Wilczynski <m.wilczynski@samsung.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Maud Spierings <maud_spierings@murena.io>, 
 Byron Stanoszek <gandalf@winds.org>, Dominique Belhachemi <db@domibel.de>, 
 Owen O'Hehir <oo.hehir@gmail.com>
In-Reply-To: <20261127-inno-hdmi-ddc-of-node-v1-0-465622e1b7ad@samsung.com>
References: <20261127-inno-hdmi-ddc-of-node-v1-0-465622e1b7ad@samsung.com>
Subject: Re: [PATCH 0/3] drm/bridge: inno-hdmi: Fix sync polarity, hotplug
 and DDC adapter
Message-Id: <179861908786.304062.15533933002602203608.b4-ty@b4>
Date: Wed, 30 Dec 2026 09:24:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_002507_599991_0EEACEFD 
X-CRM114-Status: UNSURE (   9.30  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 27 Nov 2026 17:18:58 +0100, Michal Wilczynski wrote:
> Three fixes for the Innosilicon HDMI bridge, which the Rockchip RK3036
> and RK3128 use and, with the series in [1], the StarFive JH7110.
> 
> Patch 1 fixes the HSYNC and VSYNC polarity bits, which are swapped.
> 
> Patch 2 fixes a NULL pointer dereference when a hotplug interrupt
> arrives before the bridge is attached, by reporting hotplug through
> drm_bridge_hpd_notify(). That also keeps it safe against
> drm_bridge_detach() once the interrupt is requested in probe, as the
> JH7110 series does.
> 
> [...]

Applied, thanks!

[1/3] drm/bridge: inno-hdmi: fix swapped HSYNC and VSYNC polarity
      commit: 13c1716ca1a65f2eb035f2017115348d72dd3dc6
[2/3] drm/bridge: inno-hdmi: Report hotplug through drm_bridge_hpd_notify()
      commit: b60d5bcff4a1341f5c8ec137b9a73d6356ba58b1
[3/3] drm/bridge: inno-hdmi: Don't give the DDC adapter an OF node
      commit: 08734541faf9104529a9562173acb9c566dfd6bb

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



