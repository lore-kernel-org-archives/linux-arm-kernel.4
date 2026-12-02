Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65F8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PwxLNa0k;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DO2+/mNP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s3obPWrFuOKjkd2lQ4EMVNbGhEFHdV7pgpDxx5X4OW0=; b=PwxLNa0kBp3VTs
	CON7VIB7fpNctnevxxsQq2ffppcdFNBE25JFFiEti7g1I1jteurGmiTwPVHevqOcD/FFYmk9iE/dn
	mZDuHwp+Aghz4hEjlp/wRNsIDdT/erBSMmipvY8dvuJBZxgRAek5yPrdTivmDsukdc5wX4TyAGuTc
	lvyM9rIAf2YIRrgwbj7KDCEgCwBxzJ1PhH2PZiz4bANTGtaatHsAJ5v95tnhMXHH2EUjYErgzyWfd
	dg2jGKypN/pmkfNtx8iEBPKGKgIT0lHNSuHlFFGKK93b4jipQEsK34fG8thC4rcCZ/RnCmWyqa2xK
	xNOU/WYyrP1kMxO3lEzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYixW-0000000BNyM-1NWR;
	Wed, 02 Dec 2026 11:57:14 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYixT-0000000BNx7-3Phf
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 11:57:13 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-48e3b22e971so6658957f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 03:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796212630; x=1796817430; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s3obPWrFuOKjkd2lQ4EMVNbGhEFHdV7pgpDxx5X4OW0=;
        b=DO2+/mNPo/JwVWxDlCiqxrGiE9yNbWJQfrLQaxKEjHHACcFWpNolhXuYgYvh0eTIpb
         kiWMU+8igFUnq2w8esSoowuFCR2KGr1xCX1MiPQ9N3Ch+sIXjXuO9CtqW23Rev56mQ0P
         DpR0moRR6d9wEWEyHpeU6zAHw8DfVjZBg56EDav1muyWODN7gprQT5uYXMq4QZW4CceR
         soxElR8Jcj89okrWmRYdxeck1Yla8Nh/pdKBem3Zfm4BenRE+7DXXF29TELOjRtusZQP
         wSKuMiyl+oQ/7mvg0EvDgKb+94X1FKR1eyrNmVJE17ichwoC6vCXyKBozuVRP4i+wtJY
         Vedw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212630; x=1796817430;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s3obPWrFuOKjkd2lQ4EMVNbGhEFHdV7pgpDxx5X4OW0=;
        b=hnGd1KVkaJ4310YGHgIWarVZED+50q8JDHtTqk1blm0fUCAPfgsFRG+mjMCGX2i6hI
         2JN2y+MH3v1kd8ID0BwQFEWinQ3ELdpwiBXjCmB+KfOhgeJdcK7re8tyrNkERTLR6WZG
         chJFn0P7XpV+DiOMnHoSp1z5xjTJRKI1x7euC4PPoZKT7LkspRYuMzmP7E64062A+tyA
         0W4CXKanOzHtR8Hu2+B51/DIdME9rR33xJia64qjNwuGDsk1iMmlS6MWUya9oHg/cww9
         HzpRCyKhqEksidSM/HQBjIzAsYkpvTF/Q1Hk4Uig1nB/xxLkz/JGVp3DaWaCmP5az987
         dagQ==
X-Forwarded-Encrypted: i=1; AL+hErF+drVcLdIecykqYs2RYwRJ6gckpeyBZzkIcLrKqC9S6eKoeoMBDV8nlPZQI/EhSOvo5FHsPYHwaELs8dRKRyji@lists.infradead.org
X-Gm-Message-State: APuU4Z9Z7U2J2wdbt/W6SLozJOukevllX9e41DLF7SLY9EGC98SkYV9C
	aorkKpng0HBAEdpkCedV3Hr+o7fvXHKMXQm2ALPUfqJ46sd88EI4BdpdjOVZJMtxqKg=
X-Gm-Gg: AZFdTZfGFPGOeu35HQtO93dxUiWozn/nfQ+Fd6Rv9NMNPFAk7Inrv+2D7wgX2LkRqqm
	vi1yatv4b9/IQc6iCUh2BBoIXnBXsayNe7ej2gvgQA1Vo5zMo7DOx0j7V4eZwp4dhtogzTqslR7
	025Bh1SMyfcwzDkORaj2fjIB0/BgReBEfqNwCBr6gc/+o3ORlq8OdehMRMyLi7DqXswUcJI8VP1
	6VL4mkAMNmIMIa85G8hRdDA3rtTAKjk9zaC0YqdgG7JEB0jhMDr1cbQs7ihBymQl9Ff/3f3czdi
	d2p44lNH20u+e4L0wg0SX/6IZmb7FuN5QJIk2c98Rhd4CxbS6jEqzEI1IeadaQ646zTAKQzDEFM
	gxGLg8F3K52BbgBi41if9bxJZlnSzhM8P1ackw/cKrwaHfF13ckMgs8WVcz+g/M/qs6PUi5t/VE
	BM5QEDHWC7tzE0qiCqUz2+V842hxKNrp5Wp5DENvuvqCebVoj4rYRNDKGJ0qzjNxCt9KJcJh1Z3
	06kr9ILwk91Y+YbHh90ZXCIBx9+d6zV0+QDIL89RrbV++dy2sIW21MM+HWIaKPd5XAs88Yqhm0N
	yAA+bY4KTIhn4d8SwAa1DcyIeeRt7kWRuyNvRddDt9BgQjTgrMLvhG7SW4edBHI4gIFFXeCXv9B
	SRg9Z2ddDUdPtwc0C8IDarNXj9RQ=
X-Received: by 2002:a5d:5f93:0:b0:48d:fd4b:cdd6 with SMTP id ffacd0b85a97d-4abb0a70fabmr75446662f8f.25.1796212629878;
        Wed, 02 Dec 2026 03:57:09 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda? ([2a01:e0a:e50:3860::642d:5bda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm74604606f8f.38.2026.12.02.03.57.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:57:09 -0800 (PST)
Message-ID: <904db6eb-969f-4111-954d-4402f21ef436@baylibre.com>
Date: Wed, 2 Dec 2026 12:57:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/8] drm/meson: select RGB plane registers by OSD index
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-6-aa982300c20e@baylibre.com>
 <0a3316ae-37f9-4739-a3b7-4b521427abd2@linaro.org>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <0a3316ae-37f9-4739-a3b7-4b521427abd2@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035711_911557_F7C7D842 
X-CRM114-Status: GOOD (  21.98  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 01/12/2026 à 09:32, Neil Armstrong a écrit :
> On 11/30/26 22:57, Guillaume La Roque wrote:
>> Pass the OSD index through plane creation and use it to select the 
>> scanout
>> cache, canvas and control registers. Move the common register writes to
>> meson_crtc_flush_osd() so OSD2 can reuse them.
>>
>> Keep OSD1 as the only registered RGB plane and preserve its AFBC test 
>> and
>> hardware programming order.
>>
>> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
>> ---
>>   drivers/gpu/drm/meson/meson_crtc.c  | 35 
>> +++++++++++++++++++++--------------
>>   drivers/gpu/drm/meson/meson_drv.c   |  2 +-
>>   drivers/gpu/drm/meson/meson_plane.c | 37 
>> +++++++++++++++++++++++--------------
>>   drivers/gpu/drm/meson/meson_plane.h |  2 +-
>>   4 files changed, 46 insertions(+), 30 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/meson/meson_crtc.c 
>> b/drivers/gpu/drm/meson/meson_crtc.c
>> index 27a10508c56e..55edb8e2e1af 100644
>> --- a/drivers/gpu/drm/meson/meson_crtc.c
>> +++ b/drivers/gpu/drm/meson/meson_crtc.c
>> @@ -145,6 +145,26 @@ static void meson_crtc_atomic_enable(struct 
>> drm_crtc *crtc,
>>       drm_crtc_vblank_on(crtc);
>>   }
>>   +static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned 
>> int index)
>> +{
>> +    struct meson_osd_state *osd = &priv->viu.osd[index];
>> +    u32 ctrl_stat = index ? VIU_OSD2_CTRL_STAT : VIU_OSD1_CTRL_STAT;
>> +    u32 ctrl_stat2 = index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2;
>> +    u32 blk0_cfg = index ? VIU_OSD2_BLK0_CFG_W0 : VIU_OSD1_BLK0_CFG_W0;
>> +    u32 blk0_cfg4 = index ? VIU_OSD2_BLK0_CFG_W4 : 
>> VIU_OSD1_BLK0_CFG_W4;
>> +    unsigned int i;
>> +
>> +    writel_relaxed(osd->ctrl_stat,
>> +               priv->io_base + _REG(ctrl_stat));
>> +    writel_relaxed(osd->ctrl_stat2,
>> +               priv->io_base + _REG(ctrl_stat2));
>
> Both can fit in a single line
>
ok i will do in v2


>> +    for (i = 0; i < 4; i++)
>> +        writel_relaxed(osd->blk0_cfg[i],
>> +                   priv->io_base + _REG(blk0_cfg + i));
>> +
>> +    writel_relaxed(osd->blk0_cfg[4], priv->io_base + _REG(blk0_cfg4));
>> +}
>> +
>>   static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
>>                          struct drm_atomic_commit *state)
>>   {
>> @@ -317,20 +337,7 @@ void meson_crtc_irq(struct meson_drm *priv)
>>         /* Update the OSD registers */
>>       if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
>> -        writel_relaxed(priv->viu.osd[0].ctrl_stat,
>> -                   priv->io_base + _REG(VIU_OSD1_CTRL_STAT));
>> -        writel_relaxed(priv->viu.osd[0].ctrl_stat2,
>> -                   priv->io_base + _REG(VIU_OSD1_CTRL_STAT2));
>> -        writel_relaxed(priv->viu.osd[0].blk0_cfg[0],
>> -                   priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W0));
>> -        writel_relaxed(priv->viu.osd[0].blk0_cfg[1],
>> -                   priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W1));
>> -        writel_relaxed(priv->viu.osd[0].blk0_cfg[2],
>> -                   priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W2));
>> -        writel_relaxed(priv->viu.osd[0].blk0_cfg[3],
>> -                   priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W3));
>> -        writel_relaxed(priv->viu.osd[0].blk0_cfg[4],
>> -                   priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W4));
>> +        meson_crtc_flush_osd(priv, 0);
>>             if (priv->viu.osd1_afbcd) {
>>               if (meson_crtc->enable_osd1_afbc)
>> diff --git a/drivers/gpu/drm/meson/meson_drv.c 
>> b/drivers/gpu/drm/meson/meson_drv.c
>> index 94d100d8963c..1a3215bf239c 100644
>> --- a/drivers/gpu/drm/meson/meson_drv.c
>> +++ b/drivers/gpu/drm/meson/meson_drv.c
>> @@ -328,7 +328,7 @@ static int meson_drv_bind_master(struct device 
>> *dev, bool has_components)
>>               goto exit_afbcd;
>>       }
>>   -    ret = meson_plane_create(priv);
>> +    ret = meson_plane_create(priv, 0);
>>       if (ret)
>>           goto exit_afbcd;
>>   diff --git a/drivers/gpu/drm/meson/meson_plane.c 
>> b/drivers/gpu/drm/meson/meson_plane.c
>> index 1c65aedd3926..dca295841728 100644
>> --- a/drivers/gpu/drm/meson/meson_plane.c
>> +++ b/drivers/gpu/drm/meson/meson_plane.c
>> @@ -66,6 +66,7 @@
>>   struct meson_plane {
>>       struct drm_plane base;
>>       struct meson_drm *priv;
>> +    unsigned int index;
>>       bool enabled;
>>   };
>>   #define to_meson_plane(x) container_of(x, struct meson_plane, base)
>> @@ -251,11 +252,12 @@ static void meson_plane_atomic_update(struct 
>> drm_plane *plane,
>>                                          plane);
>>       struct drm_rect dest = drm_plane_state_dest(new_state);
>>       struct meson_drm *priv = meson_plane->priv;
>> -    struct meson_osd_state *osd = &priv->viu.osd[0];
>>       struct drm_framebuffer *fb = new_state->fb;
>>       struct drm_gem_dma_object *gem;
>>       unsigned long flags;
>> -    u8 canvas_id_osd1;
>> +    unsigned int index = meson_plane->index;
>> +    struct meson_osd_state *osd = &priv->viu.osd[index];
>> +    bool afbcd;
>>         /*
>>        * Update Coordinates
>> @@ -269,9 +271,10 @@ static void meson_plane_atomic_update(struct 
>> drm_plane *plane,
>>       if ((meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
>>            meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) &&
>>           fb->modifier & 
>> DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS))
>> -        priv->viu.osd1_afbcd = true;
>> +        afbcd = true;
>>       else
>> -        priv->viu.osd1_afbcd = false;
>> +        afbcd = false;
>> +    priv->viu.osd1_afbcd = afbcd;
>
> Drop this since you're rewritting it completly in patch 8, keep afbcd 
> handling as-is for this patch
>
>>         /* Enable OSD and BLK0, set max global alpha */
>>       osd->ctrl_stat = OSD_ENABLE |
>> @@ -279,14 +282,12 @@ static void meson_plane_atomic_update(struct 
>> drm_plane *plane,
>>                      OSD_BLK0_ENABLE;
>>         osd->ctrl_stat2 = readl(priv->io_base +
>> -                      _REG(VIU_OSD1_CTRL_STAT2));
>> -
>> -    canvas_id_osd1 = priv->canvas_id_osd[0];
>> +                      _REG(index ? VIU_OSD2_CTRL_STAT2 : 
>> VIU_OSD1_CTRL_STAT2));
>>         /* Set up BLK0 to point to the right canvas */
>> -    osd->blk0_cfg[0] = canvas_id_osd1 << OSD_CANVAS_SEL;
>> +    osd->blk0_cfg[0] = priv->canvas_id_osd[index] << OSD_CANVAS_SEL;
>>   -    if (priv->viu.osd1_afbcd) {
>> +    if (afbcd) {
>>           if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
>>               /* This is the internal decoding memory address */
>>               priv->viu.osd1_blk1_cfg4 = MESON_G12A_AFBCD_OUT_ADDR;
>> @@ -310,7 +311,7 @@ static void meson_plane_atomic_update(struct 
>> drm_plane *plane,
>>       if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXBB))
>>           osd->blk0_cfg[0] |= OSD_OUTPUT_COLOR_RGB;
>>   -    if (priv->viu.osd1_afbcd &&
>> +    if (afbcd &&
>>           meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
>>           osd->blk0_cfg[0] |= OSD_MALI_SRC_EN |
>> priv->afbcd.ops->fmt_to_blk_mode(fb->modifier,
>> @@ -385,7 +386,7 @@ static void meson_plane_atomic_update(struct 
>> drm_plane *plane,
>>       osd->height = fb->height;
>>       osd->width = fb->width;
>>   -    if (priv->viu.osd1_afbcd) {
>> +    if (afbcd) {
>>           priv->afbcd.modifier = fb->modifier;
>>           priv->afbcd.format = fb->format->format;
>>   @@ -429,7 +430,7 @@ static void meson_plane_atomic_disable(struct 
>> drm_plane *plane,
>>                       priv->io_base + _REG(VPP_MISC));
>>         meson_plane->enabled = false;
>> -    priv->viu.osd[0].enabled = false;
>> +    priv->viu.osd[meson_plane->index].enabled = false;
>>   }
>>     static const struct drm_plane_helper_funcs 
>> meson_plane_helper_funcs = {
>> @@ -542,7 +543,14 @@ static const uint64_t format_modifiers_default[] 
>> = {
>>       DRM_FORMAT_MOD_INVALID,
>>   };
>>   -int meson_plane_create(struct meson_drm *priv)
>> +/**
>> + * meson_plane_create - Register an RGB plane
>> + * @priv: Meson DRM device
>> + * @index: Zero-based OSD index
>> + *
>> + * Return: 0 on success or a negative error code.
>> + */
>> +int meson_plane_create(struct meson_drm *priv, unsigned int index)
>>   {
>>       struct meson_plane *meson_plane;
>>       struct drm_plane *plane;
>> @@ -554,6 +562,7 @@ int meson_plane_create(struct meson_drm *priv)
>>           return -ENOMEM;
>>         meson_plane->priv = priv;
>> +    meson_plane->index = index;
>>       plane = &meson_plane->base;
>>         if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
>> @@ -575,7 +584,7 @@ int meson_plane_create(struct meson_drm *priv)
>>       drm_plane_helper_add(plane, &meson_plane_helper_funcs);
>>         /* For now, OSD Primary plane is always on the front */
>> -    ret = drm_plane_create_zpos_immutable_property(plane, 1);
>> +    ret = drm_plane_create_zpos_immutable_property(plane, index + 1);
>>       if (ret) {
>>           drm_plane_cleanup(plane);
>>           return ret;
>> diff --git a/drivers/gpu/drm/meson/meson_plane.h 
>> b/drivers/gpu/drm/meson/meson_plane.h
>> index 1460e182cd22..6e891d54bb63 100644
>> --- a/drivers/gpu/drm/meson/meson_plane.h
>> +++ b/drivers/gpu/drm/meson/meson_plane.h
>> @@ -13,6 +13,6 @@
>>     #include "meson_drv.h"
>>   -int meson_plane_create(struct meson_drm *priv);
>> +int meson_plane_create(struct meson_drm *priv, unsigned int index);
>>     #endif /* __MESON_PLANE_H */
>>
>


