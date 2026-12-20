Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6815F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 04:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2YdyBIQB;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=hOWtRQDo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0cm/LxjMtNomm9kkNy+P7Qr6I8rH/yVMCXiw3e6guFs=; b=2YdyBIQBVQAQrE
	GLskUVCchi2wQHWclo2Napa7kJoCT0/B5zAjSdcZIsRmsjliEvysAbSj5AByKOZLOhnzw7lJ1O232
	ZJVKhuTT11v5l3SaWupKPhKZv+3bcjNX23WLF8pz8qP4IXzTP3s20HioccS0bV/xFj8hUSUOhqmRl
	EeWVK0CzSHTKlH40kTzAv3mSsWKt+6BSqFMCQi4lVZKtpspn0oeRrElQteuYX1/+QNUvSMjJk1RRi
	gYTZK0tNGk6BVT1237JZhvGz5mOwmCu1gWQieOQddMvc0ylY3X9XQGBdjRqBjEL9DW1enDni3Oy5d
	cHJbl0qZLGjrSC5+Vsbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf8Zm-00000005hde-12A8;
	Sun, 20 Dec 2026 04:31:14 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf8Zh-00000005hck-0rH8
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 04:31:11 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c526cd606f0so490894066b.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 20:31:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797741067; cv=none;
        d=google.com; s=arc-20260327;
        b=YiIBpv4QADF/q9Atsi0XAWvHeRK+6QL79z5ZhgzFEQy1lXI5Mv9EY7W/L1WryewNiN
         iQVHz84QCVQvfTiMkxGN2Pe6Sa6rjJ1xMLsMBiuKCprYBN9vsMOrfrhpGTZvZmHEta+s
         46a+PvZDmTM1SjK+VPsTP4fqamo4w5ZZzPaU9LKbu2ZJD6++xi2haXQYGyVuIK4c7HW2
         djL/bZXjIqHAUZjShovpoym6OgtfvJRjSCQPVG375HNlJPlVpTkCDw3MdAvB521Gs2wb
         X1Ho/42ebDlKsccDvALH9wn48shoaav3e/q7EvcR9Vlhxaxq1ciMONJ6Ds+gUhFVuSVK
         s4Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0cm/LxjMtNomm9kkNy+P7Qr6I8rH/yVMCXiw3e6guFs=;
        fh=U4Vswk3PWkOA5ju/BF5HiEcBS6OGmPzI21/IWMj6HSA=;
        b=ntznPtd63uMrZHwSbm0DfjTyhchw9tmr83MkYE7SZxYCBo+rz4wGZ8pV5bCmRrUcbs
         ExcqhLuhYGwM4nIW+lmdLsrwTVIxwn2y5rIq5m2+p7RQloN3GwOHE9hen0YZh0qQOvfP
         OFYSN+Zy0LyOCeSfFW0c3NIrsITXCCnfF6pRnWP/0nk2BQosHp8oBGzxNX+DnCbdLGmU
         ywhbHomKRXQ+kG96HD6DclcFkJYgD9QDShXuUKNRZpCcDzrB5jSaZLNsYDzkWtOU2T/1
         uzlGFtyhNobA7fPNekXd+DIt/OPdfsbisltKQ/T4hVoDXKINPlV96132khc8sYOK3xDk
         kXiA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797741067; x=1798345867; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0cm/LxjMtNomm9kkNy+P7Qr6I8rH/yVMCXiw3e6guFs=;
        b=hOWtRQDogIP1Qjgq2BEpl+Cj4Riy3TPz/+9w2Qzbed44LfQJRPr8lTgf4l9LPkliFf
         /zYUr3ofPYXryAKCnGHr6iMu7QNdjl+rgflqjVUqtEPlfMV1/qOAmn9HfVE8uI7nXRBq
         /zjhndF7GAI2mZtnmzN15tJDPWOISgOMiTm9FJpwdj+iqYytphsgpdpU0r1LZc6RQ08Y
         7m4sIkrBKv3lIUrkvbPTyVbVvUAZsgo7l5ZFUtu3GwtYSPB6ia34zF252i/ZwvxO/lv5
         mbshSuSfy3FeXs84Auy646UV3zLSyQ3WWfxIB7FmWrh8DZqZdghWxZLulsFVr4uOdrN9
         13Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797741067; x=1798345867;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0cm/LxjMtNomm9kkNy+P7Qr6I8rH/yVMCXiw3e6guFs=;
        b=jrLN5Rty3tICihAfEZj6fwDCYgb9bR9mKNDpuQV2yLTeF/rEYbv8w0F0jTcc597+sO
         EOj5LuL3qJ+UbhYF/f3xYbwgMKQYeezP9g6wtnYBHRB1NdtijrxKiDPZMbR+NYva05Fm
         vMezQA9Gq6n/tAbWVbPgSXlwknOdT/YKNpY71I3HmdC2JuPa7d5P4PzIPOFc/m5Soqcs
         47jBmL6KS4//9pkKdPfnWeYMChLGuMpLBPvw/u3+5MRtjByRQs86z+iSJK0if1QgNj/Q
         xp9uK7FpntR38vyUFiZMPyrlIxaMT9m7yozSx0s3JNe3jBybNtPF4RViw4ZjjnmFS3ww
         tCgA==
X-Forwarded-Encrypted: i=1; AL+hErH0/QUcoqszawUOZ2SFzb1HYuI/6mpOa2orX3GLeSGLVaVjghhE5NjRYNvAeEWbfk78ikk/mjRtYRthpf78fhIR@lists.infradead.org
X-Gm-Message-State: AB4q+uHTFrr+ZVEZ4+wUHW/IcfkaBjYun4GoLsW7DDgNMpWKFeHO8yCW
	zrO11mAWgDGX1x+35g/MlcXH7/Yz2skM9ddHFuyWHOjsRWZyvRyQmXE30IpGZnLH0LNDVkcSmYN
	k8EhKI729KcB5HeHCe3106vaoyHB8o0m7KGQSEkn2wA==
X-Gm-Gg: AZFdTZe71WSIqgQGFPGFNN7GKUWc/iCH8hH461ebE3cgHt6Xh2mN6UXFeEl71xn8H7A
	spXulni03xGj0H4SsooDruKW/Ocjqehub+0H47WMHkiTj46zdrrzz+c7S5LveaRjveq9LTfE9kA
	JxctghtaN/uY6MUd0r1GYl4XeOCHO08LrCHf03onUt9IFnfszjntw4p8Y0fSfm0ItCiFYUHXW/A
	J9OthvqR8DGQIgDPL60Rb9jO7UbqpmUFIcNSNurURMkWt7Vv3c375v+Rrkwc6R4F0jf5fpN+0l9
	vqE8pd/c8V0uO0Y7jsTtpYbtPjwx9LJRBrKst5gLTZY1xdYSptOB47sBNnrkEHx8bz+XHUtI2oE
	Yd/YDJLW7fIoNJm5qPMrgC/mxgOwzdhkZr3SHy+ZZextN5VUMoUEn8JgcoB9YkfTf11t9JZ9TmJ
	SQySycWRneu/JT
X-Received: by 2002:a17:907:3e1c:b0:c49:8fa2:4a22 with SMTP id
 a640c23a62f3a-c599c70c8f0mr153216366b.41.1797741067264; Sat, 19 Dec 2026
 20:31:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com> <20261219-vop2-check-dclk-v2-2-9b60655e3cd6@rock-chips.com>
In-Reply-To: <20261219-vop2-check-dclk-v2-2-9b60655e3cd6@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Sun, 20 Dec 2026 08:30:55 +0400
X-Gm-Features: Aa3M54o0SbpgqYCxJc5VRQQj9HyG5OIZFLRwc0bvrNk-mJaZ8UjsYhyEUZWKmXg
Message-ID: <CAKTNdwGRN0V3WFTi1AMtM7KOn8sH2_KetcHHKHq3CyKc0AdxPA@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] drm/rockchip: vop2: Extract HDMI PHY PLL parent
 selection helper
To: Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_203109_259199_9C3AA2C0 
X-CRM114-Status: GOOD (  15.45  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaoyi,

On Sat, Dec 19, 2026 at 11:33=E2=80=AFAM Chaoyi Chen <kernel@airkyi.com> wr=
ote:
>
> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>
> Move the HDMI PHY PLL parent selection out of vop2_crtc_atomic_enable()
> into a helper for reuse.
>
> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> ---
>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 44 ++++++++++++++++++----=
------
>  1 file changed, 28 insertions(+), 16 deletions(-)
>
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.c
> index 76d151b8bc52..c7e68981707d 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> @@ -1816,6 +1816,33 @@ static bool vop2_hdmi_phy_pll_usable(struct drm_at=
omic_commit *state,
>         return rate && rate <=3D HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ;
>  }
>
> +static inline struct clk *vop2_hdmi_phy_get_parent(struct vop2 *vop2,
> +                                                  struct drm_crtc *crtc,
> +                                                  struct drm_atomic_comm=
it *state,
> +                                                  struct drm_crtc_state =
*crtc_state)
> +{
> +       struct clk *pll_hdmiphy =3D NULL;
> +       struct drm_encoder *encoder;
> +
> +       drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder=
_mask) {
> +               struct rockchip_encoder *rkencoder =3D to_rockchip_encode=
r(encoder);
> +
> +               if (rkencoder->crtc_endpoint_id =3D=3D ROCKCHIP_VOP2_EP_H=
DMI0)
> +                       pll_hdmiphy =3D vop2->pll_hdmiphy0;
> +               else if (rkencoder->crtc_endpoint_id =3D=3D ROCKCHIP_VOP2=
_EP_HDMI1)
> +                       pll_hdmiphy =3D vop2->pll_hdmiphy1;
> +               else
> +                       continue;

I'm wondering if this clock source is also applicable to eDP?

Best regards,
Alexey

