Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDECE606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 00:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WppfyOGi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DLz2CwVv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vS/m9M647Is7luwGhnwlw7zQ6npPV7t4lD9jA3cyqPw=; b=WppfyOGi9NAD6q
	H5pol7v/h/dYRTkuJ633jSO1aehmIPkdxNzVwGgQ5xTRqF4xbu7nl1vksaQ6vYupYkUtBHXVaY4Cz
	JufdKSWPfai2WV96xdxsJQoAjSEunyx7kroeargW3AjevTG+gXijyjynEUtno0KMzJKdU6FJ12/k0
	b2GNllNqaSf7M3+dLKMJNPle/P3icg1gVU26NNFOj8oyPuhvjHq6UWK9GQPk/JqqnJ8jt8Ihm77di
	A3BhLhakts1NC8eKeSF7rakhjnPy/VhuGsB2M6hbIjFqSO4N21JP9lfIvwHhv9aE9F6JViO0PK3FB
	gnb1yiErdxSdTVZ97Ynw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb5BS-0000000AbZZ-3BJT;
	Wed, 09 Dec 2026 00:05:22 +0000
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb5BR-0000000AbYu-0ExB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 00:05:22 +0000
Received: by mail-qv1-xf2a.google.com with SMTP id 6a1803df08f44-923b32790c6so4155876d6.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 16:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796774719; x=1797379519; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vS/m9M647Is7luwGhnwlw7zQ6npPV7t4lD9jA3cyqPw=;
        b=DLz2CwVvEUtTBw2at5HeH6MvVpMOFBw6zzmFd/xBDwIetp0eepw6wh2bu/VaAJajwM
         YWfhf9rwVFur1p+txUbnvKkp9lIARzvb/SUfMWJzFtqQGk0maLHZ37NX47jMd8VMhvDw
         d12qxyn7BGTaF8KtGT7DKp5LddSbLqVgI5VGsNDOazguXfZf7oSy6VOGq6HcVEEEjS/T
         nz9/4dXJBrkGZ9a+MmrI6BROiH4NLTa9dk/EZ0vjkmQGqjxGLjIr6kjyQBK0HtIaWPIL
         DfQkzIWCy2pTE1hDDR/KlqyTG6zCYCpIqG9LpPEHs7/0RBdYsfDQw/rusmfg6YZDzoKq
         XHQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774719; x=1797379519;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vS/m9M647Is7luwGhnwlw7zQ6npPV7t4lD9jA3cyqPw=;
        b=pW9ipJh1jEXJaG83QELsjhpsBJWxGBYX+EcQcdwJqbBSBYZctbTQcf7EozhiWMIRFP
         JFkwNx321S7aPYzetityASONjgzgQUjw53z58P6WtpH5XaxxzJTUvnYpKPuqi6FB+Yzz
         E1ug7PeTGnwyEGPOyHQEfr4P4iktpEGHCv/Ci7ZSdd80fU7QEjUYDtMN1+LRzMzy8VbJ
         a5i+/9hgfHTGu3l4MJ6VNCybPoy0nVD0pzwyKl9ELRYuTfmRueq3S2nUvaMH2NprCWKD
         5ssirFVUIIG/Rf9kzljws7t8Xd8oSwVg7rks5Ykg97T7CvHt8Q2/9DpdpRuQf2fZHEsK
         riAw==
X-Forwarded-Encrypted: i=1; AL+hErGCR+rID0EU4Pa3efKt00kRgurElD+RKPMQe7Lq3wAhdKoZGzS1x1uY9cv4PKcI72FZ2eDj7vkJfbhb9QJyUHWZ@lists.infradead.org
X-Gm-Message-State: APuU4Z952p+WhHzncJTdstFRMjtq5MKyjRGugK4Nn0UtFafNI0QqYxL9
	WEJHxodW0rZm0UpUoQh5FRwFVacREVsV4sNeXF4p5oe2pfPi/gf7LAfw
X-Gm-Gg: AZFdTZctewjaMfXCCTJlCS1NpSAPGRl4r7qjdMSa2JFUDs8dIlFX5FK/Chvy3j+OD8R
	LMSpDWnQkIzVa2MeoDXkoKmxNGVCWh7gmaRazIJd0yySzJbv5Dt8QHyfLOt95pUVnoGLWb0POqh
	ysgSrJZVC7AGDy1d7vq3+2AToFcqFXQgYT45pNYj7Ue86Qp8PwOphjN6KT1ATN22UpF4lXIojVf
	hf5Zc1NH7zI50wwvaC1W3nnzJv+2DZfF9AlHFmsTvi5pxl6TqkMavj0eYcM3wy7ZmNU3MfEgZ8p
	1gbO8vm1lOfMEvOr9F3VPHe0FBLZooS2xUicpaBdQrGtcgXi2p+GGPI/YQYL7i1uIFZ43OPRkIs
	OGpdkm2aM7ux0hQp4w/LI49NQZPxsvlnfGBRkhJVXIvjFwuFiqxyCTNWF6wYnwdbQ+Svcv/HAml
	cqRymgMKGoXgM1tGCbWVDCdnW+/4NWzOETnlfwScg+AtqXHPMEOKFRZ6a3mwCXyG7zVgahKcXHd
	5fQp2H+EWOyTZWgLVX3CUWYLg8yxjAapWxx8XJ/cHFZIZVhrNFp3vsI7r4O2/+Q6FwHctv31LMX
	CSw+7FkjJunv6gLjWrgIT/yFiH5F5et81dIj4lDYVMO9A8G4jUnCvhcoQoOX0TaCFiBQY3FGhy+
	8bazxLb/hqwkU91+Z3dNNTPkN0joS9vqf9+Zb/z9NgoO5v1IHmig=
X-Received: by 2002:a05:620a:2b96:b0:949:7b15:95c9 with SMTP id af79cd13be357-94ac2f4276emr190193985a.39.1796774718982;
        Tue, 08 Dec 2026 16:05:18 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f90cbsm45521085a.15.2026.12.08.16.05.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 16:05:18 -0800 (PST)
Message-ID: <1890c707-ff83-417f-ae56-a94f5dfdb321@gmail.com>
Date: Tue, 8 Dec 2026 19:05:17 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 02/13] drm/mediatek: Implement Display Stream
 Compression support
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 chunkuang.hu@kernel.org
Cc: p.zabel@pengutronix.de, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 matthias.bgg@gmail.com, jitao.shi@mediatek.com,
 dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, kernel@collabora.com,
 justin.yeh@mediatek.com, jason-jh.lin@mediatek.com
References: <20260916110825.102631-1-angelogioacchino.delregno@collabora.com>
 <20260916110825.102631-3-angelogioacchino.delregno@collabora.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20260916110825.102631-3-angelogioacchino.delregno@collabora.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_160521_116846_06C0C284 
X-CRM114-Status: GOOD (  15.44  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 9/16/26 7:08 AM, AngeloGioacchino Del Regno wrote:
[...]
> For the time being, even though the latest MediaTek SoCs do
> support DSC v1.2, only DSC v1.1 pre-scr support is implemented
> as an initial contribution (which is rather big, and 1.2 would
> make it even bigger - but that can anyway be implemented later).
> 

[...]

> +static int mtk_dsi_set_dsc_params(struct mtk_dsi *dsi)
> +{
> +	struct drm_dsc_config *dsc = dsi->dsc;
> +	struct device *dev = dsi->host.dev;
> +	int ret;
> +
> +	if (dsc->bits_per_pixel & GENMASK(3, 0)) {
> +		dev_err(dev, "Fractional bits_per_pixel not supported\n");
> +		return -EINVAL;
> +	}
> +
> +	if (dsc->bits_per_component != 8) {
> +		dev_err(dev, "%u bits per component is not supported\n",
> +			dsc->bits_per_component);
> +		return -EINVAL;
> +	}
> +
> +	dsc->simple_422 = false;
> +	dsc->convert_rgb = true;
> +	dsc->vbr_enable = false;
> +
> +	drm_dsc_set_const_params(dsc);
> +	drm_dsc_set_rc_buf_thresh(dsc);
> +
> +	ret = drm_dsc_setup_rc_params(dsc, DRM_DSC_1_2_444);
> +	if (ret) {
> +		dev_err(dev, "Cannot find DSC RC params\n");
> +		return ret;
> +	}
> +
> +	dsc->initial_scale_value = drm_dsc_initial_scale_value(dsc);
> +	dsc->line_buf_depth = dsc->bits_per_component + 1;
> +
> +	return drm_dsc_compute_rc_parameters(dsc);
> +}[...]

Hi Angelo,

I ran into a related issue on my MT6835 tablet with BOE/HX83102J panel.
mtk_dsi_set_dsc_params() right now always overwrites dsi->dsc even
when the panel driver already populated its own RC parameters.

The panel on this tablet hardcodes its own PPS/RC table instead of
taking a standard PPS packet from the host. Its expected table matches
DRM_DSC_1_1_PRE_SCR (except range 14 max_qp = 13) so neither the 1_1 or
1_2 helper tables match the hardware.

Would it be possible to skip the drm_dsc_set_const_params() / 
drm_dsc_setup_rc_params() / drm_dsc_compute_rc_parameters() block when
the panel already supplied them, e.g. if (dsc->rc_model_size) return 0?

Perhaps that could keep the current behavior intact for panels that
only fill in basic geometry while allowing panels with fixed/custom RC
tables to use their own without clobbering the SoC encoder side.

Thanks,
Haipeng

