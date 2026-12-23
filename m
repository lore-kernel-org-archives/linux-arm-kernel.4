Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B691606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 14:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bHcDen31;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tiz4Y3Ah
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:From:
	To:Cc:Subject:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l2X0fBfJGesZDuUQw5cCdLuMS9d2XHIacxc8Hiq8rZI=; b=bHcDen318fFmBe
	g5NcUtmH2xtMZAoi0muQFHuR09gqDzngYtogcpHRWpsMRfXDUM4pI1tNRQbKqZ3PGhnpwCwlWcgD6
	p51aNasUYL1AlXCjzN/8UX8bbK5RZEC81gVHwLpZX3gCvwOcrfNEURTZpAM7yG0yx+CV5PYbFxa3b
	qYzgbPGs6RMF+/Kl999mRPcmh5z0AxZHCoZ3HErcNSEDp53F+phORKJVhNeeq2yV0DVGwRC8VD1sg
	mwpcXRPfowpyfsE0WH3hChByiC2kBj1wpdv83v+DjU/FxGLz+gQu5dyWxyomLZqyHbBUF4I+5yrxg
	8pd7hOq24lup+2xPNG4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNfV-0000000DgX2-07hy;
	Wed, 23 Dec 2026 14:50:17 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNfS-0000000DgWa-0Ju3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 14:50:15 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9612A1A1BC7;
	Wed, 23 Dec 2026 14:50:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 647376088F;
	Wed, 23 Dec 2026 14:50:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7F425103C1A89;
	Wed, 23 Dec 2026 15:49:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798037403; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=l2X0fBfJGesZDuUQw5cCdLuMS9d2XHIacxc8Hiq8rZI=;
	b=tiz4Y3AhGfvKcck8nUQe66L44ySVYxcqTnFOT7Ne7Tnd/sGOuayhRSrUCCx675W7gSZA96
	qgdg871L4OGP6+5jaQYV2JgeRcJiejvy/lYpbJRfy/N7FsLfpLyzbUcbrEOc64XY6ijHzV
	kEa4lOs+QQ/S4Ucrzoww75uNU+yqfCsuGWAZb4V/W8oMGNi051phF3b7JnM9U65uRjjaW9
	kFLMYB6jG78c/ehuTbyGu0mqj31h3TK1jZZFfZYsdHHPYlWEn7npKY9ZjS9sLQHw+2SCKZ
	JO0zLU3YjfXJQP+q0z8NeTHR2MtJiWr4r+/orkHrAq4Q+SiW4dhT7eLkXFUNrQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 15:49:50 +0100
Message-Id: <DNS7267YHYJA.1U3HXF8DSL13S@bootlin.com>
Subject: Re: [PATCH v4 27/32] drm/atomic: add drm_atomic_shutdown_encoder()
Cc: "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Thomas
 Zimmermann" <tzimmermann@suse.de>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "Andrzej Hajda"
 <andrzej.hajda@intel.com>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman" <jonas@kwiboo.se>,
 "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Inki Dae"
 <inki.dae@samsung.com>, "Jagan Teki" <jagan@amarulasolutions.com>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Jessica Zhang"
 <jesszhan0024@gmail.com>, "Douglas Anderson" <dianders@chromium.org>,
 "Marek Vasut" <marex@denx.de>, "Stefan Agner" <stefan@agner.ch>, "Frank Li"
 <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>,
 "Javier Martinez Canillas" <javierm@redhat.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Hui Pu" <Hui.Pu@gehealthcare.com>,
 "Ian Ray" <ian.ray@gehealthcare.com>, "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <imx@lists.linux.dev>,
 <linux-arm-kernel@lists.infradead.org>
To: "Maxime Ripard" <mripard@kernel.org>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261125-drm-bridge-hotplug-v4-0-822722850492@bootlin.com>
 <20261125-drm-bridge-hotplug-v4-27-822722850492@bootlin.com>
 <aw7kBGM8u2XJX_qg@houat>
In-Reply-To: <aw7kBGM8u2XJX_qg@houat>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_065014_258684_635EE001 
X-CRM114-Status: GOOD (  20.53  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

On Tue Dec 1, 2026 at 4:19 PM CET, Maxime Ripard wrote:
> On Wed, Nov 25, 2026 at 06:50:40PM +0100, Luca Ceresoli wrote:
>> To support bridge hotplug we need to stop the components of a card that =
are
>> affected by the removal of a bridge: the connector, the encoder and
>> possibly the CRTC (unless it is still in use after the removal due to
>> cloning).
>>
>> drm_atomic_helper_shutdown() does it, but it disables the entire card,
>> including unrelated CRTCs for multi-CRTC cards. Moreover it is in the
>> drm_kms_helper module, which makes it unaccessible from the core code wh=
ere
>> we need this.
>>
>> Add drm_atomic_shutdown_encoder() to drm_atomic code, doing what we need=
.
>>
>> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
>>
>> ---
>>
>> New patch in v3
>> ---
>>  drivers/gpu/drm/drm_atomic.c | 145 ++++++++++++++++++++++++++++++++++++=
+++++++
>>  include/drm/drm_atomic.h     |   1 +
>>  2 files changed, 146 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/drm_atomic.c b/drivers/gpu/drm/drm_atomic.c
>> index 096f85419b36..536813562f6f 100644
>> --- a/drivers/gpu/drm/drm_atomic.c
>> +++ b/drivers/gpu/drm/drm_atomic.c
>> @@ -2207,6 +2207,151 @@ int __drm_atomic_helper_set_config(struct drm_mo=
de_set *set,
>>  }
>>  EXPORT_SYMBOL(__drm_atomic_helper_set_config);
>>
>> +static int drm_atomic_disable_encoder(struct drm_device *drm,
>> +				      struct drm_encoder *encoder,
>> +				      struct drm_modeset_acquire_ctx *ctx)
>> +{
>> +	struct drm_connector_list_iter conn_iter;
>> +	struct drm_connector *connector;
>> +	struct drm_crtc *crtc =3D NULL;
>> +	struct drm_atomic_commit *commit;
>> +	struct drm_crtc_state *crtc_state;
>> +	bool crtc_still_used =3D false;
>> +	int ret;
>> +
>> +	drm_connector_list_iter_begin(drm, &conn_iter);
>> +	drm_for_each_connector_iter(connector, &conn_iter) {
>> +		if (!connector->state ||
>> +		    connector->state->best_encoder !=3D encoder ||
>> +		    !connector->state->crtc)
>> +			continue;
>> +
>> +		crtc =3D connector->state->crtc;
>> +		break;
>> +	}
>> +	drm_connector_list_iter_end(&conn_iter);
>
> You should use drm_atomic_get_connector_for_encoder.

OK, replacing the above loop with:

        connector =3D drm_atomic_get_connector_for_encoder_locked(encoder);
        if (IS_ERR(connector))
                return 0;

        if (!connector->state)
                return 0;

        crtc =3D connector->state->crtc;

>> +	if (!crtc)
>> +		return 0;
>> +
>> +	commit =3D drm_atomic_commit_alloc(drm);
>> +	if (!commit)
>> +		return -ENOMEM;
>> +
>> +	commit->acquire_ctx =3D ctx;
>> +
>> +	crtc_state =3D drm_atomic_get_crtc_state(commit, crtc);
>> +	if (IS_ERR(crtc_state)) {
>> +		ret =3D PTR_ERR(crtc_state);
>> +		goto free;
>> +	}
>> +
>> +	drm_connector_list_iter_begin(drm, &conn_iter);
>> +	drm_for_each_connector_iter(connector, &conn_iter) {
>> +		struct drm_connector_state *conn_state;
>> +
>> +		if (!connector->state || connector->state->crtc !=3D crtc)
>> +			continue;
>> +
>> +		if (connector->state->best_encoder !=3D encoder) {
>> +			crtc_still_used =3D true;
>> +			continue;
>> +		}
>
> To access connector->state, you need to hold
> drm_mode_config.connection_mutex, how is it enforced here?

drm_atomic_disable_encoder() is only to be called by
drm_atomic_shutdown_encoder() (below in the same patch), which surrounds it
by DRM_MODESET_LOCK_ALL_BEGIN/END(), which in turn calls
drm_modeset_lock_all_ctx() -> drm_modeset_lock(...connection_mutex, ctx).

The design is deliberately similar to drm_atomic_helper_shutdown() doing
DRM_MODESET_LOCK_ALL_BEGIN/END around the call to
drm_atomic_helper_disable_all.

Is this OK?

I'll add a drm_modeset_lock_assert_held() in drm_atomic_disable_encoder(),
to be more future proof.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

