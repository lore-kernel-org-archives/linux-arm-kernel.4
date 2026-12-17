Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EC3606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WZwh469T;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e4aVjIgr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SmiEZAH5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O8lb/aFNJik5Hlgu4vt48FeiMtuNhX1mdEsv7lqAFeQ=; b=WZwh469THH7mjP
	AOxQB5Lv5UX3148Hf2eaEpzs6s3Xij02bl9iKFgoF3pNsk+WFqESm8DIhMJuo9HSKSJKEjw/OgCiE
	nGV0xzZ6I2dP5wSD28cEUdDgQ0zf0+zEBtWiZZbKdmnSdO/9MsZh2IDh3O9APeEX41twT30b5llIW
	kyalucSMtqlZOcHoFUwxZj5UnPuwg6psZD1K8eUegFwgrr+NB0flpMEe2YRPHggHO5cifwkp28tEi
	5xkffIqo8f1WEOhiwGF1gvKQ4epIyowWkAYhw5zzPD11D9Ojuf13j5LtxYb5Cm51rfX/iIQOlMEpE
	XsY/i/H7YG+JArnfdiUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHj-0000000HMON-0RRd;
	Thu, 17 Dec 2026 16:24:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHg-0000000HMKf-2sQV
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:24:50 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcbs43860169
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 16:24:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O8lb/aFNJik5Hlgu4vt48FeiMtuNhX1mdEsv7lqAFeQ=; b=e4aVjIgrDNdmJepM
	TpV6j+faB+RuaCzvl8D1OoJrpn1cfJHVoU5nQYfMkeBT0vknACga/C8apyWB7Nog
	rqj/nZK6VCKzPfa5sm088jDQIKyxKCHPNRH44qIJ0hQzkq6kgERB2F/6X969kzKu
	PvML4Kernz2oUJQrVkQpfPKT8hCiu2Wv74N4hToefDlNUSCp+MX1k/selCTdhl1U
	RduIdu1u6nB5jwA84NEFjMFh9v4eDzwzWnIJnXitc8e45DhAcPQww6XGPSX0SLni
	QPwvHXT8MxW6fGDWRkjhBGP7k9Wj6XY4RPUY1qXJYORS9AqWtcb2kz7jvvIEHtK/
	RZ7+JQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yj5ex-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 16:24:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-946038e22f5so212402985a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 08:24:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524687; cv=none;
        d=google.com; s=arc-20260327;
        b=BTjFvmmOcUI/zKV5OmvaEMK3IQJP+n+pSA4+6Gn0Ntb2Vk2q1W7rnJsGG5U4d6hhXH
         siKi3M1JheE2VxXJnENWA/VOkix9kNfMF8flRBCqdq3i9bgKYNCT2UELMaIbwO8UpPaT
         gzP9+6nFlC30poEoTDxqT/pIhN85wu/5YGXu0X7fW2/uApxOKOBCQOUZquFZvUYyGySc
         fxl+cUACUQSdBc/9oc/R2x9FllMBBjvD9gJwqUv3TtI4PJbmXbKTL8SaCW/nCjQwIckO
         oeANc2LIoglw3jEj5IdmLI4PmoGg1twbaF8GdgDIPuSI2fyvKiZVdIM6tlwckiogzzbC
         bI3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O8lb/aFNJik5Hlgu4vt48FeiMtuNhX1mdEsv7lqAFeQ=;
        fh=ob15WwI8udgWFDjfNcwXobtgRIkUHEyzYRyqfVYQg4s=;
        b=Q0Ga1hImwem4O0o6bupy9dKiQvHwMGL5YD6YCXW7Livc/qxB7Of0Uc7/iPry4EFpe4
         oOnx4f9gLlYOpg1/OSBR63hZnGAHBe+wX+zhmGcPZ2SScY0QTfN+w5G7sJpYAReLyYXf
         f8rpx9JHFNxjDAKhCZQBXM155TriXYsV/0ZbIQxOU3R6qxN07SwPZXR3UhKhntqVdbYw
         5dYwNXClKtbdgCAbbm/uyWqtqRZIswkswBycRUFHUSr2YcyjNVNcK4Zvth74yhzLLTzr
         vsElNlxNSTthfU2oF9acR9rqEWjdfGdygX5auZxOlpO50zfcfy7FPA/NP2c9vG0HF9mW
         pS2w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797524687; x=1798129487; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O8lb/aFNJik5Hlgu4vt48FeiMtuNhX1mdEsv7lqAFeQ=;
        b=SmiEZAH5rUKla0CoHNzHpZ52/LoZ89QVGVsHrbIsXwdeD3Ikcp0BBgCoNFZ3+EubG3
         HBhYqMxzrxzvHNrzKzes/YZozuT/VHEP4PH7p9FfITYNJgt9Gn42yIlKdQA9VVPPajJZ
         RnXHFpWcIO6f25l7uFm0zhbPW2ty1XTVv6O6HG3zn+wb+insJNROH/UdBV8DjFeRRmWb
         VX+vrBihyucbC002BbfQ2M0sffGrV0ZDUzyv4tYJlbjm7aesk50hr+Dc9wbV1iM3S6L+
         RwiqpzaxnJTTPFl4j6AYP7gzNxvd62qaQVbgELCCN3h7IJ5aUI7on5BMY3RxdpcGzOwI
         oJQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524687; x=1798129487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8lb/aFNJik5Hlgu4vt48FeiMtuNhX1mdEsv7lqAFeQ=;
        b=0yKVs7Ao3m0/tjmV9B7ijvjLL2ssxlh2sp1efmSsQtbLWl3K2nw+iw/cK2nAP2CYWW
         BWea/0FdP+A6exX7pmRKAzEJi+eeBMhG1rCaSXxttGV62tmGLVGHw7jUqeasa+xwG8mS
         zjltbi+UnpVP7J9W+Zp/K/3Cx+VZK+H6oKczS8r3up09lqb62mDic6p14KlZbaV25l5o
         w+CmmEmQRfVNrGc9umFAl8GYgsBN7dYkN1FygB5JHcsgNwS9dBez8H8nPH/72W6NbAbp
         GoDotcuWS8fdzJoFAIHsVsmwf0ZYQju0G6vXJvoo6aBgZwZ6RdC8yYGfAX00ssbjiZ3+
         Kz7A==
X-Forwarded-Encrypted: i=1; AL+hErFrArBEtniBY5GcC/qLcBoe+JuiCZG1I3KuP/UPUZqZYWA1c324iSq/0xIzP1/V4jZUX6Yg8lwv6BTMwpYWul0w@lists.infradead.org
X-Gm-Message-State: AB4q+uFopPkijp+ooxgadSo+ka+IQmOccHCEMt1C4Ce0PAlRKy/TfKKh
	bEfsgBy0QrCNJ1CTj4yOeFhdQyiYwn+ocJfCiys2RhEw/KDtBU8PIg4Z5W5rWYiwtwP+tL0idgO
	25WaF8L/J8gFEVQsNvFax8kFlZ1Lee0qkOU2WJC2zKGVOCkOlgVcGm0eP3Tm1ZeXm5tcl0HwMHS
	xJYyyorI6UqbRefusvKzDkCA8ZqKmVEpCvs3ZgjdFEEbySgNIQk2UF
X-Gm-Gg: AZFdTZfwwf56jCzJc1qNOhYuIs7mreoPFhr9wDxkn35grhwMK2u0P5pU/HGPGLpOXHZ
	Qy5iQLy//nd2CJwNw1iN0ULpbTVWL9jinbAx8S1o2x8EH0JunIfKytffS3dpYxykVt1/crPNphT
	8FY92NrrMg/S06gVBC+rNIWOPMW/akFALcG09nmj2rlC3WYE8yCXNaDLKs2YZyYzuD1kYcp3FsA
	irjdQQr2T7GnN6Iy7X13isnVV2zlrVIueDnYhF0Y2Jzon4rLlWgmSFtiCbttEx22G26Ue5SERXk
	bCFkB+jJ9+1kml8p75GF9qHcB9DqrMoxcvdFYzI=
X-Received: by 2002:a05:620a:f02:b0:93c:664e:e212 with SMTP id af79cd13be357-94f11ffdd6amr395717285a.32.1797524686577;
        Thu, 17 Dec 2026 08:24:46 -0800 (PST)
X-Received: by 2002:a05:620a:f02:b0:93c:664e:e212 with SMTP id
 af79cd13be357-94f11ffdd6amr395711485a.32.1797524685941; Thu, 17 Dec 2026
 08:24:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com> <20261217-multicontext-v3-15-29a163b875eb@ideasonboard.com>
In-Reply-To: <20261217-multicontext-v3-15-29a163b875eb@ideasonboard.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:24:34 +0100
X-Gm-Features: Aa3M54pQ6JnvS2z-DvT0fD6tMpGKpOThB4FYztrA92vzXCEesZqn6TWVRrNYH0M
Message-ID: <CAFEp6-03_yvPfXze0rkxGiCkGjq1fiA9OO1cZBqRvui3geBRXw@mail.gmail.com>
Subject: Re: [PATCH v3 15/24] media: v4l2_subdev: Introduce default context
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Jai Luthra <jai.luthra@ideasonboard.com>,
        Dave Stevenson <dave.stevenson@raspberrypi.com>,
        Naushir Patuck <naush@raspberrypi.com>,
        David Plowman <david.plowman@raspberrypi.com>,
        Hans de Goede <hansg@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Anthony McGivern <anthony.mcgivern@arm.com>,
        Vincenzo Frascino <vincenzo.frascino@arm.com>,
        Nayden Kanchev <nayden.kanchev@arm.com>,
        Konstantin Babin <konstantin.babin@arm.com>,
        Linus Walleij <linusw@kernel.org>,
        Michael Riesch <michael.riesch@collabora.com>,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Antoine Bouyer <antoine.bouyer@nxp.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
        linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b240cd0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=P1BnusSwAAAA:8 a=STMytGDikqAq9TzdN5UA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXzwTICB0hl5LE
 R0F9PJf062OG8kJgxMAGJpjLmRgEDVwFukF1Myc49fHW54oQKJiu038PhIlZC69ebG715eVT/sa
 rwkZKerSzyGDBqx6RW7aPYsS6mWFi6Q=
X-Proofpoint-ORIG-GUID: jl5GSRMdhRZPX3QM9tLvqOGIriIO9A3q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX9g4H8vsiMlIL
 3VA/mC/F4uvNCtLNm/i9OVTpjuAccw9robqtCc2DQYyhKR/U8JxF1AGmQRHiYQwg+K8qAhzjMq9
 m8QNiEAY/kBq1aXUL18whpFoWnvub+nJH808ZxLruKmf1p8a678ViQBasOlNA3pnE6TbI+aNWRw
 V+0p4bNrlau5XdA1t02I+1MbUD2tbXRTZHi4UeyUqMqZfz7W9XlY6UaodbQAigluaA+qkQTTOIW
 m7kUzpupn3QoTlIjv/1OlG17jjraPg7MeojVLfFB/D2giN5onZuFff3IbG87MhjlokLgyOQHbPl
 EqyUPphimckvAv477cVe6J5s8zCvilNrS728k5mu7h8YsECZGdWsozCasiNq0F5AtnTDX2ZQGj4
 h7FAY7Xb3w5V0xdO8uX40Au7/rGIleNiXhzcwsqa1hxWg1rMRO71Whw0kxfOqZQsXPTdYG4OeBc
 E4/KofBjZrkSYo9Da/w==
X-Proofpoint-GUID: jl5GSRMdhRZPX3QM9tLvqOGIriIO9A3q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_082448_759398_E1D0FC05 
X-CRM114-Status: GOOD (  32.77  )
X-Spam-Score: -2.8 (--)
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

On Thu, Dec 17, 2026 at 10:53=E2=80=AFAM Jacopo Mondi
<jacopo.mondi@ideasonboard.com> wrote:
>
> Introduce a default context for v4l2 subdvice.
>
> Drivers ported to use multi-context support that used to work with a
> non-context aware userspace (which doesn't call VIDIOC_SUBDEV_BIND_CONTEX=
T)
> shall continue to work even if they are context aware.
>
> Provide a default context in the v4l2 subdev and bind it to the media
> device default context when the subdevice is fully registered by
> providing a v4l2_subdev_registered() function.
>
> Release the context when the subdevice gets unregistered by the core,
> providing a v4l2_subdev_unregistered() helper.
>
> Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
> ---
>  drivers/media/v4l2-core/v4l2-device.c | 11 +++-----
>  drivers/media/v4l2-core/v4l2-subdev.c | 50 +++++++++++++++++++++++++++++=
++++++
>  include/media/v4l2-subdev.h           | 29 ++++++++++++++++++++
>  3 files changed, 83 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/media/v4l2-core/v4l2-device.c b/drivers/media/v4l2-c=
ore/v4l2-device.c
> index 67e3073de132..c22f01f04760 100644
> --- a/drivers/media/v4l2-core/v4l2-device.c
> +++ b/drivers/media/v4l2-core/v4l2-device.c
> @@ -146,11 +146,9 @@ int __v4l2_device_register_subdev(struct v4l2_device=
 *v4l2_dev,
>         }
>  #endif
>
> -       if (sd->internal_ops && sd->internal_ops->registered) {
> -               err =3D sd->internal_ops->registered(sd);
> -               if (err)
> -                       goto error_unregister;
> -       }
> +       err =3D v4l2_subdev_registered(sd);
> +       if (err)
> +               goto error_unregister;
>
>         sd->owner =3D module;
>
> @@ -274,8 +272,7 @@ void v4l2_device_unregister_subdev(struct v4l2_subdev=
 *sd)
>         list_del(&sd->list);
>         spin_unlock(&v4l2_dev->lock);
>
> -       if (sd->internal_ops && sd->internal_ops->unregistered)
> -               sd->internal_ops->unregistered(sd);
> +       v4l2_subdev_unregistered(sd);
>         sd->v4l2_dev =3D NULL;
>
>  #if defined(CONFIG_MEDIA_CONTROLLER)
> diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-c=
ore/v4l2-subdev.c
> index a8733566ab81..971606c3f468 100644
> --- a/drivers/media/v4l2-core/v4l2-subdev.c
> +++ b/drivers/media/v4l2-core/v4l2-subdev.c
> @@ -1359,6 +1359,56 @@ const struct v4l2_file_operations v4l2_subdev_fops=
 =3D {
>         .poll =3D subdev_poll,
>  };
>
> +#ifdef CONFIG_MEDIA_CONTROLLER
> +static int v4l2_subdev_register_default_context(struct v4l2_subdev *sd)
> +{
> +       struct media_device_context *mdev_context;
> +
> +       /* If the driver does not support contexts, return here. */
> +       if (!sd->entity.ops || !sd->entity.ops->alloc_context ||
> +           !sd->entity.ops->destroy_context)
> +               return 0;
> +
> +       mdev_context =3D sd->entity.graph_obj.mdev->default_context;
> +       return subdev_do_bind_context(sd, &sd->default_context, mdev_cont=
ext);
> +}
> +#endif /* CONFIG_MEDIA_CONTROLLER */
> +
> +int v4l2_subdev_registered(struct v4l2_subdev *sd)
> +{
> +       int ret;
> +
> +#ifdef CONFIG_MEDIA_CONTROLLER
> +       ret =3D v4l2_subdev_register_default_context(sd);
> +       if (ret)
> +               return ret;
> +#endif /* CONFIG_MEDIA_CONTROLLER */
> +
> +       if (sd->internal_ops && sd->internal_ops->registered) {
> +               ret =3D sd->internal_ops->registered(sd);
> +               if (ret)
> +                       goto err_registered;
> +       }
> +
> +       return 0;
> +
> +err_registered:
> +       if (sd->default_context)
> +               v4l2_subdev_context_put(sd->default_context);
> +       return ret;
> +}
> +EXPORT_SYMBOL_GPL(v4l2_subdev_registered);
> +
> +void v4l2_subdev_unregistered(struct v4l2_subdev *sd)
> +{
> +       if (sd->default_context)
> +               v4l2_subdev_context_put(sd->default_context);

Should we Nullify sd->default_context at some point (same for the
err_registered path above)?

> +
> +       if (sd->internal_ops && sd->internal_ops->unregistered)
> +               sd->internal_ops->unregistered(sd);
> +}
> +EXPORT_SYMBOL_GPL(v4l2_subdev_unregistered);
> +
>  #ifdef CONFIG_MEDIA_CONTROLLER
>
>  int v4l2_subdev_get_fwnode_pad_1_to_1(struct media_entity *entity,
> diff --git a/include/media/v4l2-subdev.h b/include/media/v4l2-subdev.h
> index b82d01f4f64e..624c09cfaaba 100644
> --- a/include/media/v4l2-subdev.h
> +++ b/include/media/v4l2-subdev.h
> @@ -1130,6 +1130,10 @@ struct v4l2_subdev_platform_data {
>   * @active_state: Active state for the subdev (NULL for subdevs tracking=
 the
>   *               state internally). Initialized by calling
>   *               v4l2_subdev_init_finalize().
> + * @default_context: Default context for the subdev, allows to operate
> + *                  context-aware drivers with a context-unaware userspa=
ce.
> + *                  It is initialized when the subdev is registered in
> + *                  v4l2_subdev_registered().
>   * @enabled_pads: Bitmask of enabled pads used by v4l2_subdev_enable_str=
eams()
>   *               and v4l2_subdev_disable_streams() helper functions for
>   *               fallback cases.
> @@ -1182,6 +1186,7 @@ struct v4l2_subdev {
>          * doesn't support it.
>          */
>         struct v4l2_subdev_state *active_state;
> +       struct v4l2_subdev_context *default_context;
>         u64 enabled_pads;
>         bool s_stream_enabled;
>  };
> @@ -1287,6 +1292,30 @@ static inline void *v4l2_get_subdev_hostdata(const=
 struct v4l2_subdev *sd)
>         return sd->host_priv;
>  }
>
> +/**
> + * v4l2_subdev_registered - Subdevice registered notification
> + *
> + * @sd: The subdevice that has been registered
> + *
> + * Notify that a subdevice has been registered by the core. This functio=
n wraps
> + * a call to sd->internal_ops->registered (if available) and instantiate=
s the
> + * default v4l2 subdevice context.
> + *
> + * Returns 0 on success, a negative error code otherwise.
> + */
> +int v4l2_subdev_registered(struct v4l2_subdev *sd);
> +
> +/**
> + * v4l2_subdev_unregistered - Subdevice unregistered notification
> + *
> + * @sd: The subdevice that has been unregistered
> + *
> + * Notify that a subdevice has been unregistered by the core. This funct=
ion
> + * wraps a call to sd->internal_ops->unregistered (if available) and del=
etes
> + * the default v4l2 subdevice context.
> + */
> +void v4l2_subdev_unregistered(struct v4l2_subdev *sd);
> +
>  #ifdef CONFIG_MEDIA_CONTROLLER
>
>  /**
>
> --
> 2.56.1
>

