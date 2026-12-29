Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41AB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 09:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bT0YTt78;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ltCEv/Py
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:From:
	To:Cc:Subject:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Des27trQGS/RVMTo4W7QE/+QxySrgfOWxN6AT3k+RI0=; b=bT0YTt78CMXQcr
	krT3wza7oCgOYojvNYUq+O8ziBQTT6//QA0TS3RVL01A2/fB84EDgBOJn0k58pTbAvI0jXmkYgxIj
	ETZMS5kRVcY1A+qFktqkxKyQfUdz7JLY7SD5pKSfkH3YNqkr8toJ7PdwJlIKGqDTq0evpTuiOO+Iq
	jL+gmDWNJKoIJGaaUTnmrFlsQekR76J4oe/nqCixUBY6fFxwr4H18vla3mzz/QnYOHG/ewWtj80mQ
	O0Q80vaH4QOMduwlPTQ12rRKt1+y6wM81ISmWTaaFibmYzJ/s+I/V4qQg0JQeH4lxSUlMeJTQevFi
	GHbOsP1TujM6JmrKULCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTN2-00000003hv9-1b3W;
	Tue, 29 Dec 2026 09:19:52 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTN0-00000003huR-2bDU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 09:19:52 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E98AFC12D6C;
	Tue, 29 Dec 2026 09:19:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 905F460772;
	Tue, 29 Dec 2026 09:19:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CEE3111550051;
	Tue, 29 Dec 2026 10:19:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798535987; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Des27trQGS/RVMTo4W7QE/+QxySrgfOWxN6AT3k+RI0=;
	b=ltCEv/PyxngLJE2zQvdUwgnC76iOkKgo0psFNDUkwkIszQskv6OxHql33SJM3G+ICQTn4F
	7M3Eq1iBjulPjgJFpHl3kQakMN/kRXy6eXkFHkxt8SlwIUbu9fP8eUoNc6nsv2LfBqAOYo
	1bcIibjrdfz5d3GRnSFIvXX9RUlfNfbWT916BRg5tjvhCGnooamk3QCz0Lb4GGAnB/lu/J
	irA/Vvv/rly8NoPWb0H8IsR+45pHIc1O082h/02nWrAywWviwvC0sHlU2dE4NM0J2ANVOg
	3ovNqQneu2fgO15f5GsS9kOOe5ve/SjO250CphDSj8zyGmsP6DlPer63UBjsGA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 10:19:40 +0100
Message-Id: <DNX3SN8SU6U6.318K8CCHSAMTJ@bootlin.com>
Subject: Re: [PATCH v4] drm/rockchip: rgb: switch to
 of_drm_get_bridge_by_endpoint()
Cc: <andyshrk@163.com>, <chaoyi.chen@rock-chips.com>,
 <damon.ding@rock-chips.com>, <mripard@kernel.org>,
 <luca.ceresoli@bootlin.com>, <dri-devel@lists.freedesktop.org>,
 <linux-rockchip@lists.infradead.org>,
 <linux-arm-kernel@lists.infradead.org>
To: "Samir Alam" <imlunex2011@gmail.com>, <hjc@rock-chips.com>,
 <heiko@sntech.de>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261221164757.62669-1-imlunex2011@gmail.com>
In-Reply-To: <20261221164757.62669-1-imlunex2011@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_011950_804965_A093F84F 
X-CRM114-Status: GOOD (  16.03  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Samir,

On Mon Dec 21, 2026 at 5:47 PM CET, Samir Alam wrote:
> The panel_bridge API is deprecated now that every drm_panel carries
> an embedded drm_bridge (see Documentation/gpu/todo.rst).
>
> Replace drm_of_find_panel_or_bridge() + drm_panel_bridge_add() with
> of_drm_get_bridge_by_endpoint(), which returns the downstream bridge
> directly with a reference held. Drop drm_panel_bridge_remove() and
> release the reference with drm_bridge_put() instead.
>
> Compile-tested only
>
> Signed-off-by: Samir Alam <imlunex2011@gmail.com>
> ---
> v4: fix teardown ordering, drm_bridge_put() now runs after
>     drm_encoder_cleanup() so the bridge isn't freed while the
>     encoder still references it (potential use-after-free)
> v3: rebase over the (linux-next) conversion to avoid conflicts;
>     remove dead NULL checks since of_drm_get_bridge_by_endpoint()
>     never returns NULL, it returns a valid bridge pointer or an
>     ERR_PTR() on failure.
> v2: use of_drm_get_bridge_by_endpoint() instead of the also-
>     deprecated devm_drm_panel_bridge_add_typed(); release the
>     bridge reference on all paths (reported by Sashiko on [PATCH v1])

Thanks for the changelog.

Having URLs to previous versions would be even more useful (I had to search
manually). Consider using b4 to track your patches, as it does this, and
more, automatically.

> @@ -107,12 +105,14 @@ struct rockchip_rgb *rockchip_rgb_init(struct devic=
e *dev,
>  			continue;
>
>  		child_count++;
> -		ret =3D drm_of_find_panel_or_bridge(dev->of_node, video_port,
> -						  endpoint_id, &panel, &bridge);
> -		if (!ret) {
> +		bridge =3D of_drm_get_bridge_by_endpoint(dev->of_node, video_port,
> +						       endpoint_id);

Can this fit on a single 100-chars line?

> +		if (!IS_ERR(bridge)) {
>  			of_node_put(endpoint);
> +			ret =3D 0;
>  			break;
>  		}
> +		ret =3D PTR_ERR(bridge);
>  	}
>
>  	of_node_put(port);
> @@ -123,7 +123,7 @@ struct rockchip_rgb *rockchip_rgb_init(struct device =
*dev,
>
>  	if (ret < 0) {
>  		if (ret !=3D -EPROBE_DEFER)
> -			DRM_DEV_ERROR(dev, "failed to find panel or bridge %d\n", ret);
> +			DRM_DEV_ERROR(dev, "failed to get downstream bridge %d\n", ret);

The common practice is calling this the "next bridge", so please update the
commit message and use the "failed to get next bridge\n" string here. See
also the drivers changed in [0].

[0] https://lore.kernel.org/lkml/20261217-drm-panel_bridge-remove-devm_drm_=
of_get_bridge-1-v1-0-ef065e26b301@bootlin.com/

Otherwise looks good.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

