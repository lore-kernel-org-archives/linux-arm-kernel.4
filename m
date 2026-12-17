Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2D6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q19nGc6N;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pJQUQ8zY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bnsw61Gm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3DvkyI4RL93WNOLzvKIvJ6nCp5Gk1AkZZN6yPx8wgJ4=; b=q19nGc6Nvm+loG
	dYZ24s68O41DUBxO7PXgxggwdvzlZj+BE/KMTBPfH4EtItJ1/ArbU0jb2obzwz7lIyIASUYMYs7du
	JG3v6UbUCHV4ba+dDiqmvy8ShZY1fUQopc+rufNaG2Hqsk9cE+ygWwlb2BhB7ga9MHFPGonbp8tVG
	+4TdCsZuZBDIgiCt+4Djt2Vo9ofh+xmG4h0YljYBroeiKa8pG9ozWbLsyBBZD9cIujQYzmqgnXTea
	VPGd3NZd3q0KJynFjoqYteCjJS7biuF45aU+M1YBdnZNaWOTsBIy259sFUKTxz75rhb/bLVIB+5Lx
	KxTYxYR7wEtq/sw0aDyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEVb-0000000HP8i-1AkE;
	Thu, 17 Dec 2026 16:39:11 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEVW-0000000HP7d-2coI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:39:09 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFch8h4027935
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 16:39:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3DvkyI4RL93WNOLzvKIvJ6nCp5Gk1AkZZN6yPx8wgJ4=; b=pJQUQ8zYTw1LfzVl
	bIIZ+zFE1Prm5Xp8p/FIOrGvtmeRpO6oMeIL1ul6q96jyYUfKAak+jnor9xEAZ1X
	bFujqZvEdhpBA9nWdMJE2+7wP7KZggLoVyOTKyXeSxdguaJOd9OW8AmR1wIzCM0W
	E5qK0Eaw4nqkyE3XjQKYnkc92yraXoW9+IlFx8veVaK0VVqr3eIptrBB/SEjy9tN
	A2CXrYZd32EjAQURhtNqn/f7HJeG9HTvnrN1a5qFYMARqP1IhIBwj0rlumNqxtBo
	aDpskfIZkhohTO5KE4UTzo9qAvkZth75yZnVRDP6bPylFqMQw/GfKMb+4UQtsvLA
	72j1Qg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgk373-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 16:39:05 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f26dd2165so275197485a.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 08:39:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797525544; cv=none;
        d=google.com; s=arc-20260327;
        b=UBXWb7oDmE+KsNsHkjeyBHcGJwmLr0VvRxQG2JhFAYjr4DjwNI9WJknDzYPiWhC3Es
         PoLmqRcX4+vzwHgIONK5rJlPSqWfvsK5fgDL06Ltye4FzLAibN7bxOz9ADWZV/xAwANY
         N2hAU3Wqc1cgej8xoNIC892GQXgdfL2x9vvbgkLJCFrOrMcRk2E3jBv9zn4O4fIwMm2I
         YqRxcUTUG2MbfB1zuEAUYWtUxP6whZAsQBZKNJ4/ep/Dvhhhq2HX0vJKki/qfIK1qdSJ
         WCztQOaYlms5DYUklmY80nt7MEQyiA2G5i0TvWh47K1rVQWfQlKmzO2kEJJI+H3xe7Lj
         wrFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3DvkyI4RL93WNOLzvKIvJ6nCp5Gk1AkZZN6yPx8wgJ4=;
        fh=tvcr8BzXWHU4ehTDpUvIANsfEAXgBeep56DHWKfx77w=;
        b=ob5PWCNtmHKUIPOvkmK6zOI0Z7zl3xOjHHdrqJa/QKogg/3knObwkNU0P/0ZoEa17Y
         Mix0TpIle1X967S0MZznDVxTqQbg4Ka5nOhS78Y6kydKUf/eSus92mWpLTPixh2yHZi8
         Iq2ca0AvkqBMhTQ+RE9NWZzftncVtn+vUW4+nWIQFtGg8DDActmoN+TnSb3yfZfuNVDY
         0cOMREALPJXn6ZATN42MfNR4GD3bAQjHAwr19VzpvsmAh/5YNrHT15GzRi4SKg3yWBZ/
         YXvXde7Kq6CjEyYypOWTaAcCIRsO8/5I/ZRdiqZec83Xw/U/g72csZ1NJGNxQpKEIEsn
         qVvA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797525544; x=1798130344; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3DvkyI4RL93WNOLzvKIvJ6nCp5Gk1AkZZN6yPx8wgJ4=;
        b=Bnsw61GmcQcnnbOTUjievmmCxtjXK85tDHKd57ufQ1iF7f2yqfS/NZdf0L3/7E7orw
         wiFmnqztFkqVSlHn7FD+0RVBI0Np6uN++tCQhArSiZuMtGq7p0jLjEKbjofbLp7+JRb2
         /fUTKfdXBcD36ugmdJbRm1OsnlMRN7YTNKfCEp71AqUW4NwKyTQU3F5xy75ag/1z1BSt
         BgiENTH9hjxSe+8zxzl5wPpwE8e/F1s6bO3swrWTCBpfL6LelfUmxyPoJdyVvaYZSC78
         pI5F5KuICEKBIFHzc7yWcgwGcQ1hcs6v5g6ARINeZzxkpu7ykfBf5SABfQuTs0suDxS8
         j3wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525544; x=1798130344;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3DvkyI4RL93WNOLzvKIvJ6nCp5Gk1AkZZN6yPx8wgJ4=;
        b=iMQ+JzEb3alWg+guLSWX0HyK0HPVvSaqfQniZtuMAiFT/lsj9T4xpV99ttjJT4XPSw
         aYDNRV5pukWPmoXKQxVnA7zrmmMM05l+Ld1roiLCYXXTe8Vkcx5XvD4oqTZ3GQCuwm/V
         cWA7IRatBDY2ieSLZyKELnfXQ89IJM6TtsjuW5XltBjunE3Dw7RrsGrVB7eiyvAOL0Ku
         /IOvwUIGKCE4EFQDL+dFxO0nl7Qo9LMR80bw4z7ygF++wKPCZ04MeSYZQhmhT1ht/Mwd
         LUHTdDr2ukBofEO4EVODObmLXcdBiHORILxC8OhSs0gn/b/wN6aCUhPdi/kLelLDEp/G
         gg4A==
X-Forwarded-Encrypted: i=1; AL+hErEQubzJopo9AUBi/OQJIEikcNcq2Y/YvYHPxe5FMVFBpSxys8ibAvf/0Xx8HCR9qnhBtd71Q54O6MNVpKodHZwu@lists.infradead.org
X-Gm-Message-State: AB4q+uFSZzxHhfWQctK7ZO+gFzD0RGgGAYiGVSEa6KzXvY25ZGOltI4j
	PIRTHllRe+K0TIU26/ODOQg+oTSRo+8TQJ4G7yBg/Xl1XCrvsvvEds3079f4YdzSUmxJcxlE2sN
	e23C9nNQm+Tg091j5GlTbNQAxZQeeo022aG5U6IPf/0soY+aSzNiXqxHRhYDdQij3dAHwb0Ores
	2RaYDusTATv63eRc2nco+XryxC10i6tMLQWJmLdlxYHTO3ZvDEywxs
X-Gm-Gg: AZFdTZdWfzFLb/diHbrkBEs/SQJIGM+f9FGo8yPwAbIWRx9LfigFF6gfrZqk+oW45av
	7Kx+6qU01g89z1GdvNqSCIPA5gLrTXpEee/LKtWJ2My+12lk1XALc10ICJWKeheSA02HkjFu3j0
	rJbbt750p2HqY72s4vfbUasF6gjqlySy0wTJmoQbnTz1tuW7Bt0TzVYNMl6qRI7OLfAaEhO0mj8
	BHUqV5oNsn4NlCVhHTpy7enksrs+Uvp1to9qvQSHWMAB+SAHHYq/FZ3GzQXkrCxNLlGqC+xVAZb
	Ul0ejUoKUaeMzvDULycCqZ9NdBQDuyqM+82sUUg=
X-Received: by 2002:a05:620a:480b:b0:946:2a0:a11b with SMTP id af79cd13be357-94f126c80c9mr443545685a.35.1797525543649;
        Thu, 17 Dec 2026 08:39:03 -0800 (PST)
X-Received: by 2002:a05:620a:480b:b0:946:2a0:a11b with SMTP id
 af79cd13be357-94f126c80c9mr443534285a.35.1797525542800; Thu, 17 Dec 2026
 08:39:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com> <20261217-multicontext-v3-18-29a163b875eb@ideasonboard.com>
In-Reply-To: <20261217-multicontext-v3-18-29a163b875eb@ideasonboard.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:38:50 +0100
X-Gm-Features: Aa3M54qfz9-v1yaY589a9q8StLQCqFvAxfJyos4rVZSK4XhQ9EK17Dvkw54QDY0
Message-ID: <CAFEp6-2aoQ_FRk=FJrgLvZ92BK-KMLjHtb407NMo+-6niMNZNQ@mail.gmail.com>
Subject: Re: [PATCH v3 18/24] media: media-entity: Support context in pipeline start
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
X-Proofpoint-GUID: r_jC3fKFKAeIljaJ9Eu4vyU-xyd6Wxon
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfX8JzjHeRYnsK3
 iVm5rsgpS7GSk57bv4+JYJ/ShlhdaLxk0w4dTcjFs+hTCHs8IHE21jwiFIv4cAtIoC+GRHWZekc
 BEimdLBbbmaRvkZPLW0fdaOLwL51pa4WfJL76gPGvwqvBjcakGMXrKV1lfeoH7fExK5J2Wxd3/U
 o7H52ulngbie6XiGkrTNC+Jik6EUM/2lJW/KC0drsP+RYp1mSm+a/DS7ruvoiZUmOpMIkk9kfG6
 4FhrQQDoqjX//oiT+MtdkDyXHMGLqYIy7QMF1xgHEok8vRfASOehe6gwD+fBEcoPAJPDVAV6vd0
 aYwQ438vrdOPPk2UMwiPKWa7a/D97UoUSu0AlQg7VVwp9bw4vx2OW3vsjpQ0kuGplozhoqNuyIO
 1f6NBKLHq4e99wCRdTEUZBAEGVQ131/iqSqOfbL/XanedQJtKRpFNtNELzXQQlnK16At8tCcRyG
 TdLbBmif1vBQr2vjniw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfX4CMpF5HbMmEp
 o/E5QFnV4GIR9ZhetAtTp/bLNyHjabEhH7HSI1whxT5+AcKH3f2Fzn3T5oU+5RVlL4ZDRDRb43N
 uGGupKUeL2Se070ulyp9jqnvVjOlL+w=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b241029 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=P1BnusSwAAAA:8 a=o2NEQ3SqNzGrECgs80oA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-ORIG-GUID: r_jC3fKFKAeIljaJ9Eu4vyU-xyd6Wxon
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170066
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_083906_858748_745A4D28 
X-CRM114-Status: GOOD (  34.68  )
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

Hi Jacopo,

On Thu, Dec 17, 2026 at 10:53=E2=80=AFAM Jacopo Mondi
<jacopo.mondi@ideasonboard.com> wrote:
>
> Add helpers to propagate an execution context when starting the media
> pipeline. Starting a pipeline with an execution context implies that
> when creating the streaming pipeline all the entities part of the
> pipeline shall have a valid context associated with the media context in
> use.
>
> When creating the media pipeline increase the device context use
> count to guarantee that during the streaming phase drivers will
> always operate with valid contexts.
>
> Add 'overrides' for all the video_device_pipeline_start() and
> media_pipeline_start() variants to support contexts.
>
> Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
> ---
>  drivers/media/mc/mc-entity.c       | 146 +++++++++++++++++++++++++++++++=
++----
>  drivers/media/v4l2-core/v4l2-dev.c |  44 +++++++++++
>  include/media/media-entity.h       |  56 +++++++++++++-
>  include/media/v4l2-dev.h           |  57 +++++++++++++++
>  4 files changed, 286 insertions(+), 17 deletions(-)
>
> diff --git a/drivers/media/mc/mc-entity.c b/drivers/media/mc/mc-entity.c
> index 0b4d2127efb6..eb94430082c2 100644
> --- a/drivers/media/mc/mc-entity.c
> +++ b/drivers/media/mc/mc-entity.c
> @@ -773,8 +773,49 @@ static int media_pipeline_populate(struct media_pipe=
line *pipe,
>         return ret;
>  }
>
> -__must_check int __media_pipeline_start(struct media_pad *origin,
> -                                       struct media_pipeline *pipe)
> +static int
> +media_pipeline_validate_context(struct media_device_context *mdev_contex=
t,
> +                               struct media_entity *entity,
> +                               struct media_pipeline_pad *ppad)
> +{
> +       struct media_entity_context *context;
> +
> +       if (!mdev_context)
> +               return 0;
> +
> +       /*
> +        * It's not mandatory for all entities in the pipeline to support
> +        * contexts.
> +        */
> +       if (!entity->ops || !entity->ops->alloc_context ||
> +           !entity->ops->destroy_context)
> +               return 0;
> +
> +       /*
> +        * But if they do they should be bound to the same media device c=
ontext
> +        * as all other entities.
> +        *
> +        * media_device_get_entity_context increases the ref-counting of =
the
> +        * context. Store a reference in the ppad for later decreasing th=
e
> +        * reference count when the pipeline is stopped.
> +        *
> +        * Fail validation if no context is associated with this media co=
ntext
> +        * and be loud about that as userspace should be informed it has =
to
> +        * bind all entities of the pipeline in the same context.

Isn't it a bit too loud for a user related error though, it should
already get an error returned, maybe a simple dev_warn would be
enough.

> +        */
> +       context =3D media_device_get_entity_context(mdev_context, entity)=
;
> +       if (WARN_ON(IS_ERR(context)))
> +               return -EPIPE;
> +
> +       ppad->context =3D context;
> +
> +       return 0;
> +}
> +
> +__must_check int
> +__media_pipeline_start_context(struct media_pad *origin,
> +                              struct media_pipeline *pipe,
> +                              struct media_device_context *mdev_context)
>  {
>         struct media_device *mdev =3D origin->graph_obj.mdev;
>         struct media_pipeline_pad *err_ppad;
> @@ -834,7 +875,15 @@ __must_check int __media_pipeline_start(struct media=
_pad *origin,
>                 }
>
>                 /*
> -                * 2. Validate all active links whose sink is the current=
 pad.
> +                * 2. If we have a media context, ensure the entity has a=
 device
> +                * context associated with it.
> +                */
> +               ret =3D media_pipeline_validate_context(mdev_context, ent=
ity, ppad);
> +               if (ret)
> +                       goto error;
> +
> +               /*
> +                * 3. Validate all active links whose sink is the current=
 pad.
>                  * Validation of the source pads is performed in the cont=
ext of
>                  * the connected sink pad to avoid duplicating checks.
>                  */
> @@ -880,7 +929,7 @@ __must_check int __media_pipeline_start(struct media_=
pad *origin,
>                 }
>
>                 /*
> -                * 3. If the pad has the MEDIA_PAD_FL_MUST_CONNECT flag s=
et,
> +                * 4. If the pad has the MEDIA_PAD_FL_MUST_CONNECT flag s=
et,
>                  * ensure that it has either no link or an enabled link.
>                  */
>                 if ((pad->flags & MEDIA_PAD_FL_MUST_CONNECT) &&
> @@ -910,6 +959,9 @@ __must_check int __media_pipeline_start(struct media_=
pad *origin,
>                 if (err_ppad =3D=3D ppad)
>                         break;
>
> +               if (err_ppad->context)
> +                       media_entity_context_put(err_ppad->context);
> +
>                 err_ppad->pad->pipe =3D NULL;
>         }
>
> @@ -917,19 +969,35 @@ __must_check int __media_pipeline_start(struct medi=
a_pad *origin,
>
>         return ret;
>  }
> +EXPORT_SYMBOL_GPL(__media_pipeline_start_context);
> +
> +__must_check int __media_pipeline_start(struct media_pad *origin,
> +                                       struct media_pipeline *pipe)
> +{
> +       return __media_pipeline_start_context(origin, pipe, NULL);
> +}
>  EXPORT_SYMBOL_GPL(__media_pipeline_start);
>
> -__must_check int media_pipeline_start(struct media_pad *origin,
> -                                     struct media_pipeline *pipe)
> +__must_check int
> +media_pipeline_start_context(struct media_pad *origin,
> +                            struct media_pipeline *pipe,
> +                            struct media_device_context *context)
>  {
>         struct media_device *mdev =3D origin->graph_obj.mdev;
>         int ret;
>
>         mutex_lock(&mdev->graph_mutex);
> -       ret =3D __media_pipeline_start(origin, pipe);
> +       ret =3D __media_pipeline_start_context(origin, pipe, context);
>         mutex_unlock(&mdev->graph_mutex);
>         return ret;
>  }
> +EXPORT_SYMBOL_GPL(media_pipeline_start_context);
> +
> +__must_check int media_pipeline_start(struct media_pad *origin,
> +                                     struct media_pipeline *pipe)
> +{
> +       return media_pipeline_start_context(origin, pipe, NULL);
> +}
>  EXPORT_SYMBOL_GPL(media_pipeline_start);
>
>  void __media_pipeline_stop(struct media_pad *pad)
> @@ -947,8 +1015,11 @@ void __media_pipeline_stop(struct media_pad *pad)
>         if (--pipe->start_count)
>                 return;
>
> -       list_for_each_entry(ppad, &pipe->pads, list)
> +       list_for_each_entry(ppad, &pipe->pads, list) {
> +               if (ppad->context)
> +                       media_entity_context_put(ppad->context);
>                 ppad->pad->pipe =3D NULL;
> +       }
>
>         media_pipeline_cleanup(pipe);
>
> @@ -967,14 +1038,14 @@ void media_pipeline_stop(struct media_pad *pad)
>  }
>  EXPORT_SYMBOL_GPL(media_pipeline_stop);
>
> -__must_check int media_pipeline_alloc_start(struct media_pad *pad)
> +static struct media_pipeline *
> +media_pipeline_alloc(struct media_pad *pad)
>  {
>         struct media_device *mdev =3D pad->graph_obj.mdev;
>         struct media_pipeline *new_pipe =3D NULL;
>         struct media_pipeline *pipe;
> -       int ret;
>
> -       mutex_lock(&mdev->graph_mutex);
> +       lockdep_assert_held(&mdev->graph_mutex);
>
>         /*
>          * Is the pad already part of a pipeline? If not, we need to allo=
cate
> @@ -983,18 +1054,33 @@ __must_check int media_pipeline_alloc_start(struct=
 media_pad *pad)
>         pipe =3D media_pad_pipeline(pad);
>         if (!pipe) {
>                 new_pipe =3D kzalloc_obj(*new_pipe);
> -               if (!new_pipe) {
> -                       ret =3D -ENOMEM;
> -                       goto out;
> -               }
> +               if (!new_pipe)
> +                       return ERR_PTR(-ENOMEM);
>
>                 pipe =3D new_pipe;
>                 pipe->allocated =3D true;
>         }
>
> +       return pipe;
> +}
> +
> +__must_check int media_pipeline_alloc_start(struct media_pad *pad)
> +{
> +       struct media_device *mdev =3D pad->graph_obj.mdev;
> +       struct media_pipeline *pipe;
> +       int ret;
> +
> +       mutex_lock(&mdev->graph_mutex);
> +
> +       pipe =3D media_pipeline_alloc(pad);
> +       if (IS_ERR(pipe)) {
> +               ret =3D PTR_ERR(pipe);
> +               goto out;
> +       }
> +
>         ret =3D __media_pipeline_start(pad, pipe);
>         if (ret)
> -               kfree(new_pipe);
> +               kfree(pipe);
>
>  out:
>         mutex_unlock(&mdev->graph_mutex);
> @@ -1003,6 +1089,34 @@ __must_check int media_pipeline_alloc_start(struct=
 media_pad *pad)
>  }
>  EXPORT_SYMBOL_GPL(media_pipeline_alloc_start);
>
> +__must_check
> +int media_pipeline_alloc_start_context(struct media_pad *pad,
> +                                      struct media_device_context *mdev_=
context)
> +{
> +       struct media_device *mdev =3D pad->graph_obj.mdev;
> +       struct media_pipeline *new_pipe =3D NULL;
> +       struct media_pipeline *pipe;
> +       int ret;
> +
> +       mutex_lock(&mdev->graph_mutex);
> +
> +       pipe =3D media_pipeline_alloc(pad);
> +       if (IS_ERR(pipe)) {
> +               ret =3D PTR_ERR(pipe);
> +               goto out;
> +       }
> +
> +       ret =3D __media_pipeline_start_context(pad, pipe, mdev_context);
> +       if (ret)
> +               kfree(new_pipe);

Do you want to release pipe instead? what new_pipe is used for?

> +
> +out:
> +       mutex_unlock(&mdev->graph_mutex);
> +
> +       return ret;
> +}
> +EXPORT_SYMBOL_GPL(media_pipeline_alloc_start_context);
> +
>  struct media_pad *
>  __media_pipeline_pad_iter_next(struct media_pipeline *pipe,
>                                struct media_pipeline_pad_iter *iter,
> diff --git a/drivers/media/v4l2-core/v4l2-dev.c b/drivers/media/v4l2-core=
/v4l2-dev.c
> index d38c7e6780f9..87a05eb716b8 100644
> --- a/drivers/media/v4l2-core/v4l2-dev.c
> +++ b/drivers/media/v4l2-core/v4l2-dev.c
> @@ -1267,6 +1267,36 @@ __must_check int __video_device_pipeline_start(str=
uct video_device *vdev,
>  }
>  EXPORT_SYMBOL_GPL(__video_device_pipeline_start);
>
> +__must_check int
> +video_device_context_pipeline_start(struct video_device_context *context=
,
> +                                   struct media_pipeline *pipe)
> +{
> +       struct video_device *vdev =3D context->vdev;
> +       struct media_entity *entity =3D &vdev->entity;
> +
> +       if (entity->num_pads !=3D 1)
> +               return -ENODEV;
> +
> +       return media_pipeline_start_context(&entity->pads[0], pipe,
> +                                           context->base.mdev_context);
> +}
> +EXPORT_SYMBOL(video_device_context_pipeline_start);
> +
> +__must_check int
> +__video_device_context_pipeline_start(struct video_device_context *conte=
xt,
> +                                     struct media_pipeline *pipe)
> +{
> +       struct video_device *vdev =3D context->vdev;
> +       struct media_entity *entity =3D &vdev->entity;
> +
> +       if (entity->num_pads !=3D 1)
> +               return -ENODEV;
> +
> +       return __media_pipeline_start_context(&entity->pads[0], pipe,
> +                                             context->base.mdev_context)=
;
> +}
> +EXPORT_SYMBOL(__video_device_context_pipeline_start);
> +
>  void video_device_pipeline_stop(struct video_device *vdev)
>  {
>         struct media_entity *entity =3D &vdev->entity;
> @@ -1300,6 +1330,20 @@ __must_check int video_device_pipeline_alloc_start=
(struct video_device *vdev)
>  }
>  EXPORT_SYMBOL_GPL(video_device_pipeline_alloc_start);
>
> +__must_check int
> +video_device_context_pipeline_alloc_start(struct video_device_context *c=
ontext)
> +{
> +       struct video_device *vdev =3D context->vdev;
> +       struct media_entity *entity =3D &vdev->entity;
> +
> +       if (entity->num_pads !=3D 1)
> +               return -ENODEV;
> +
> +       return media_pipeline_alloc_start_context(&entity->pads[0],
> +                                                 context->base.mdev_cont=
ext);
> +}
> +EXPORT_SYMBOL_GPL(video_device_context_pipeline_alloc_start);
> +
>  struct media_pipeline *video_device_pipeline(struct video_device *vdev)
>  {
>         struct media_entity *entity =3D &vdev->entity;
> diff --git a/include/media/media-entity.h b/include/media/media-entity.h
> index 873392cf3491..7ce1e95ffbc2 100644
> --- a/include/media/media-entity.h
> +++ b/include/media/media-entity.h
> @@ -22,6 +22,7 @@
>  #include <linux/types.h>
>
>  struct media_device_context;
> +struct media_entity_context;
>
>  /* Enums used internally at the media controller to represent graphs */
>
> @@ -121,16 +122,19 @@ struct media_pipeline {
>   * @list:              Entry in the media_pad pads list
>   * @pipe:              The media_pipeline that the pad is part of
>   * @pad:               The media pad
> + * @context:           Reference to a video device or subdevice context
>   *
>   * This structure associate a pad with a media pipeline. Instances of
>   * media_pipeline_pad are created by media_pipeline_start() when it buil=
ds the
>   * pipeline, and stored in the &media_pad.pads list. media_pipeline_stop=
()
> - * removes the entries from the list and deletes them.
> + * removes the entries from the list and deletes them. The context field=
 is
> + * populated only if a valid context has been associated with the pad.
>   */
>  struct media_pipeline_pad {
>         struct list_head list;
>         struct media_pipeline *pipe;
>         struct media_pad *pad;
> +       struct media_entity_context *context;
>  };
>
>  /**
> @@ -1219,6 +1223,39 @@ __must_check int media_pipeline_start(struct media=
_pad *origin,
>  __must_check int __media_pipeline_start(struct media_pad *origin,
>                                         struct media_pipeline *pipe);
>
> +/**
> + * media_pipeline_start_context - Mark a pipeline as streaming
> + * @pad: Starting pad
> + * @pipe: Media pipeline to be assigned to all pads in the pipeline.
> + * @context: The media device context the pipeline belongs to
> + *
> + * Mark all pads connected to a given pad through enabled links, either
> + * directly or indirectly, as streaming. The given pipeline object is as=
signed
> + * to every pad in the pipeline and stored in the media_pad pipe field.
> + *
> + * Calls to this function can be nested, in which case the same number o=
f
> + * media_pipeline_stop() calls will be required to stop streaming. The
> + * pipeline pointer must be identical for all nested calls to
> + * media_pipeline_start().
> + */
> +__must_check int
> +media_pipeline_start_context(struct media_pad *pad,
> +                            struct media_pipeline *pipe,
> +                            struct media_device_context *context);
> +
> +/**
> + * __media_pipeline_start_context - Mark a pipeline as streaming
> + * @pad: Starting pad
> + * @pipe: Media pipeline to be assigned to all pads in the pipeline.
> + * @context: The media device context the pipeline belongs to
> + *
> + * ..note:: This is the non-locking version of media_pipeline_start_cont=
ext()
> + */
> +__must_check int
> +__media_pipeline_start_context(struct media_pad *pad,
> +                              struct media_pipeline *pipe,
> +                              struct media_device_context *context);
> +
>  /**
>   * media_pipeline_stop - Mark a pipeline as not streaming
>   * @pad: Starting pad
> @@ -1325,6 +1362,23 @@ __media_pipeline_entity_iter_next(struct media_pip=
eline *pipe,
>   */
>  __must_check int media_pipeline_alloc_start(struct media_pad *pad);
>
> +/**
> + * media_pipeline_alloc_start_context - Mark a pipeline as streaming
> + * @pad: Starting pad
> + * @context: The media device context the pipeline belongs to
> + *
> + * media_pipeline_alloc_start_context() is similar to
> + * media_pipeline_start_context() but instead of working on a given pipe=
line the
> + * function will use an existing pipeline if the pad is already part of =
a
> + * pipeline, or allocate a new pipeline.
> + *
> + * Calls to media_pipeline_alloc_start_context() must be matched with
> + * media_pipeline_stop().
> + */
> +__must_check int
> +media_pipeline_alloc_start_context(struct media_pad *pad,
> +                                  struct media_device_context *context);
> +
>  /**
>   * media_devnode_create() - creates and initializes a device node interf=
ace
>   *
> diff --git a/include/media/v4l2-dev.h b/include/media/v4l2-dev.h
> index 0fe8248975f2..53d28617ece8 100644
> --- a/include/media/v4l2-dev.h
> +++ b/include/media/v4l2-dev.h
> @@ -602,6 +602,48 @@ __must_check int video_device_pipeline_start(struct =
video_device *vdev,
>  __must_check int __video_device_pipeline_start(struct video_device *vdev=
,
>                                                struct media_pipeline *pip=
e);
>
> +/**
> + * video_device_context_pipeline_start - Mark a pipeline as streaming st=
arting
> + *                                      from a video device context
> + * @context: The video device context that starts the streaming
> + * @pipe: Media pipeline to be assigned to all entities in the pipeline.
> + *
> + * ..note:: This is the multi-context version of video_device_pipeline_s=
tart()
> + *          Documentation of this function only describes specific aspec=
ts of
> + *          this version. Refer to the video_device_pipeline_start()
> + *          documentation for a complete reference.
> + *
> + * Validate that all entities connected to a video device through enable=
d links
> + * by ensuring that a context associated with the same media device cont=
ext
> + * exists for them. Increase the reference counting of each of the conte=
xts part
> + * of the pipeline to guarantee their lifetime is maintained as long as =
the
> + * pipeline is streaming.
> + *
> + * Context validation and refcounting of all entities that are part of a
> + * streaming pipeline ensures that device drivers can safely access devi=
ce
> + * contexts in a media device context during streaming. References to co=
ntexts
> + * retried by a call to media_device_get_entity_context(), are guarantee=
d to be
> + * valid as long as the pipeline is streaming. Likewise, the media devic=
e
> + * context that contains the device contexts is guaranteed to be valid a=
s long
> + * as the pipeline is streaming.
> + */
> +__must_check int
> +video_device_context_pipeline_start(struct video_device_context *context=
,
> +                                   struct media_pipeline *pipe);
> +
> +/**
> + * __video_device_context_pipeline_start - Mark a pipeline as streaming =
starting
> + *                                        from a video device context
> + * @context: The video device context that starts the streaming
> + * @pipe: Media pipeline to be assigned to all entities in the pipeline.
> + *
> + * ..note:: This is the non-locking version of
> + *         __video_device_context_pipeline_start()
> + */
> +__must_check int
> +__video_device_context_pipeline_start(struct video_device_context *conte=
xt,
> +                                     struct media_pipeline *pipe);
> +
>  /**
>   * video_device_pipeline_stop - Mark a pipeline as not streaming
>   * @vdev: Starting video device
> @@ -646,6 +688,21 @@ void __video_device_pipeline_stop(struct video_devic=
e *vdev);
>   */
>  __must_check int video_device_pipeline_alloc_start(struct video_device *=
vdev);
>
> +/**
> + * video_device_context_pipeline_alloc_start - Mark a pipeline as stream=
ing
> + * @context: The video device context that starts the streaming
> + *
> + * video_device_context_pipeline_alloc_start() is similar to
> + * video_device_context_pipeline_start() but instead of working on a giv=
en
> + * pipeline the function will use an existing pipeline if the video devi=
ce is
> + * already part of a pipeline, or allocate a new pipeline.
> + *
> + * Calls to video_device_context_pipeline_alloc_start() must be matched =
with
> + * video_device_pipeline_stop().
> + */
> +__must_check int
> +video_device_context_pipeline_alloc_start(struct video_device_context *c=
ontext);
> +
>  /**
>   * video_device_pipeline - Get the media pipeline a video device is part=
 of
>   * @vdev: The video device
>
> --
> 2.56.1
>

