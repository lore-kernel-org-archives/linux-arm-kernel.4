Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D9B606A339
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iJ1NJp6/;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MTj+0MdZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AlJcctML5dX7CXzJvDN2DsPXgjGwwtpekmQnwiPFRYc=; b=iJ1NJp6/NuwCpg
	5WzvSI7IkBo84mzul0I7Pwkqync8rSbbl5ZlCVgCqmjAjGGk1ihlS7lp/7t7u4J4tYkzfv5Gl/bIx
	2aYW77v/Rl/TYKMVcsIc0ThRsebOPDa9N9bSHQwjoBSuB+hSmWGBIULE9hWONIrj8dRal/xlM4x/Z
	3lPQpkk0hMG4LjN1Kqbf17MT9eV30dcRwAoPcWh9Jjc5bNDIg2dnutk4v8ivyXEcqD4LAzkFtpLrR
	UlIowADUZ2ZS3DzdupsAA7avoIaJbQZeWONuhxOsyZt5ZcvnSsYZvn+A/zpZOP8NfXpw7Kn/d65gs
	1PWpf48lF4CaPZcQI7VQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3T4-0000000BBKO-3Hc9;
	Tue, 22 Dec 2026 17:16:06 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3T1-0000000BBJV-3s8u
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:16:05 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D573B1A1B9A;
	Tue, 22 Dec 2026 17:16:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A5B6A602E5;
	Tue, 22 Dec 2026 17:16:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0FE6C103C1595;
	Tue, 22 Dec 2026 18:15:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797959755; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=AlJcctML5dX7CXzJvDN2DsPXgjGwwtpekmQnwiPFRYc=;
	b=MTj+0MdZmiKT3ouGLj5O9UL2/zYJQgL+swjbBgQoJtVubGfkE1uPuPSec1rAZd+AYtg+9w
	3S6Ljjk2rVRG43vnRyALWEiwRV1WPPsQzjMbXiWS/2lETBKbGe4cFlqUpkngGPHsUs7dzw
	If8dYhgyoX61Fcj/ksCbnlNskdxZ0ewVlje+8/kg9arfek+UZNaLyC0mCFuZ5uIyxZw0wO
	8xNcHl37SwoZ7Bnymhtnvz5o2YsXQD1BNvqPpsid2Vyg+terk2HZ9StXyevrRax/Z2VRHX
	MNsSH0lKReigRD6lHpjuYbTpvIji07kbuHBvktaWJ9aVcJ80V+5TRfHbNLSh7w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/3] drm/bridge: inno-hdmi: fix swapped HSYNC and VSYNC
 polarity
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Yakir Yang <kuankuan.y@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Maud Spierings <maud_spierings@murena.io>, 
 Byron Stanoszek <gandalf@winds.org>, Dominique Belhachemi <db@domibel.de>, 
 Owen O'Hehir <oo.hehir@gmail.com>
In-Reply-To: <20261127-inno-hdmi-ddc-of-node-v1-1-465622e1b7ad@samsung.com>
References: <20261127-inno-hdmi-ddc-of-node-v1-0-465622e1b7ad@samsung.com>
 <CGME20261127161906eucas1p10d26e6dbbfd4a93fe8976cedfc8c1267@eucas1p1.samsung.com>
 <20261127-inno-hdmi-ddc-of-node-v1-1-465622e1b7ad@samsung.com>
Date: Tue, 22 Dec 2026 18:15:35 +0100
Message-Id: <179795973567.362218.11546629216929335478.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_091604_102637_AFB85206 
X-CRM114-Status: UNSURE (   8.19  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 17:18:59 +0100, Michal Wilczynski <m.wilczynski@samsung.com> wrote:
> v_HSYNC_POLARITY() and v_VSYNC_POLARITY() write the wrong bits: the
> hardware puts HSYNC in bit 2 and VSYNC in bit 3, the macros do the
> opposite. Most CEA modes drive both syncs with the same polarity so it
> goes unnoticed; it only shows up on modes where the two differ.

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


