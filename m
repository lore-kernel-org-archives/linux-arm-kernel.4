Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D735606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 14:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lSdOHJRk;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OegcquEQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eTgLDUsP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZS5yrHVEQsOqi1+x8ysWBNKZ1RTdNsWwVzQIHG0UUbM=; b=lSdOHJRkhEN6ulkD1Qc8WaUy5l
	R8vmWoZo4RcUD4vSDkzhK120V5z7zII5zo3gBoGiWjAQkbusRVqBd0AaEuOfLgGtsLyAMa0DtOzsA
	U+fe/jM0+flfQ0eZkpPEbC1Db/ettmU2FCnE0LxR8Q3N4Z4lRT3/tn+FwCtHlRkl0J4kWGabPpvkK
	kJghRBXqY3kTa3Ko+LFOiuWhFUB0eptE776Q1LuJeye2jPsjESn/KzZ1DbVCtancMzcioofW2hYWI
	F6M9f9NdPjr0EUze94X1R4MP4+8/Yb+TfpKb8/JtWDLaxvivVJj3jeCKVs4sIK4TjTlQzkm8zkQiY
	E7OJwZIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpsQ-0000000E12d-0cog;
	Wed, 16 Dec 2026 14:21:06 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpsM-0000000E11q-3jz5
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 14:21:04 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbDoQ088757
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 14:21:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ZS5yrHVEQsOqi1+x8ysWBNKZ
	1RTdNsWwVzQIHG0UUbM=; b=OegcquEQaNTh4agdRt5bx7bgui8PBjUbnCQsqA1B
	2qVbZKxrjD8GJD7tfDusC5iFgKAFfBg6t1gfqU8sxo5iMyrpd1PyjzElWCYADNtb
	vvQSvStj17oIWuFK2T08d3XxCg1LNoZm8BjwW9WPRqXDkwssQRuLa2i5T1q9T5wv
	j9h4hUqrwZiG6Dv/yUpM3jyoDWsvXmBTl9PwRHBMwMu/9vM3bLtWQr2KQRxw/whE
	9fkXcmzsbhvt4Xkg5HIE4OGV8RGOzUQLb+Rx/WWAPmigCnR6kgHFcDOPEYc2eaDR
	QrL6dyruatiVQFTT3o5oGGxnSMTa+WS7TbGvK5Nbd809wQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs327t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 14:21:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56022179fdcso34436111cf.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 06:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797430861; x=1798035661; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZS5yrHVEQsOqi1+x8ysWBNKZ1RTdNsWwVzQIHG0UUbM=;
        b=eTgLDUsPii+fNDjITwhigN3AP3/1Aa9/KDp/5K+2XZ5tgJiwo5w0Xk6UY8TYhCaxZb
         KWUTLMyulrXtRclabnmXJbpyvm6kb5KChZK+2Gpau7IhKnVURT0bqva6obMz7DfDQK3g
         Dsu/l8ETjTB9yPtpCf5q6Q/UDxOH5aWK0LU6mQVGthPlKZvX5scQ0Udw9IkOsTiQ612/
         QVaiwzMkxsj6WuLj34fXIBoTiZWBFZI06/r7BsJ0Zu1iUfaVJWz8J/oQmDy++JrbuACF
         8w7zwi09mzExd9Qsw7jOD+JkJso12MeBkP4zQ4gfK8VV0nSa5m6A2A5Bj8o4t5hFKLxd
         +yqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430861; x=1798035661;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZS5yrHVEQsOqi1+x8ysWBNKZ1RTdNsWwVzQIHG0UUbM=;
        b=ytsEQ/UzQN5zgR/rVOsIOqwkOjdU6sO8aWwUSYyqLB5qWMBTcDx1tDzP6HmB8UGZ/0
         rv3a4orLlUMkTv453Ylx1JLscJ0QossjP9M7gBY8Ntc0A0Kewy5uI7uK1GQdfnH2WZl9
         gcMDF/26WfB0KSigDYl0I/yCeejYQZ7g2feA0CbcQckEiWjJ6K/7d9IT8IFqdUF6pVAp
         scFROlYhpBDtCVRUkTk/FDNZAwMS9rY7uInrsG8wOiSJaJIJum4OKPRZuqucXXQp+duG
         bZz+bpmDOl8cgayb4K6Dc9xwqwYoUhIklToc4OUWMyzpgs3RoOScVvL1qiTRrfdZTbjF
         feeA==
X-Forwarded-Encrypted: i=1; AL+hErHzfJiZZ0pwmoCPvsGVUSxTfE4nE9ptbEBj4kH6nvOlBaGSbnhs4VvRB5TNns/kW29lL7bNL0RxfRCWUtAeZpZr@lists.infradead.org
X-Gm-Message-State: AB4q+uGpwpxmlyA106UkamDaFyQQl+jGt1+Cyepecr60GwnR5tnK6Lmk
	TRF7e+DBZGq4FDfFNjwoNvGAa9jayqLxFTG3rNfz6wOCB3A1pnwZKUknVdZq5uclss5zad+SZnF
	VgFcKygf6V6uI6GN9c5yYnrcM7XzJPSpp0RFN9LHIiNyVsr/kYF6nR4arocd0uRRIB3451Q80R9
	iHrA==
X-Gm-Gg: AZFdTZeqohhrI5ukO5YmwwjB/MHjbRjQ0M5uvUv/ae0NMxafzfRGzFJdzk7VIF4t0zy
	QmofMii0ZvPF+ytmNRZFZStRAMWRyuBTTRNU0n5/dkjQwLjTShj70HCwkwsDJlDZepZhbZwDXq7
	hjYvNADoVOW5VH3jZbb6YqbOpNSEPeC9GKW8PdVTaTJZWng1um9XNrnNJfxPMfYKKGh/OnarrIS
	i+0/D25Wudr3e01oVvjkl6CEJSiLdHf1WG6lxinPucNk1aQ5XRAB2RUHHLZ/8oER0nCk6/hFGnu
	jrg0cwlLmIAS/RxUQJcMkJ3z39qQMvFBX+uV1a9hZwrLZs/UpRMl8iIoI5Z6ly703MWvjDFdKFc
	hql0FMl59EGp/7akaBI0M7VV9EOh45h59AwdCH0QJnQ1Q3zDwqoUN1KA66rjUV0Kd90OjtUXJnU
	UyRZIkWvtIzX8cQxw6m6+uOgJr6sNxRaMvs/OqegzTeEb5UTnrJls09eq3UQVQ3yOYnIFRPRKn
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id d75a77b69052e-5603dceb503mr46913371cf.25.1797430861061;
        Wed, 16 Dec 2026 06:21:01 -0800 (PST)
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id d75a77b69052e-5603dceb503mr46913001cf.25.1797430860553;
        Wed, 16 Dec 2026 06:21:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de99526csm6833351fa.27.2026.12.16.06.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:20:59 -0800 (PST)
Date: Wed, 16 Dec 2026 16:20:57 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Maxime Ripard <mripard@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] drm/sun4i: dsi: set the connector orientation from the
 panel node
Message-ID: <2cvgwo74v2wnrfei7ndicl5of2aexvcrq5hmwwxu5jo2tz6ntm@puxt3ndl27tu>
References: <20261101203406.1360656-1-romain.tisserand@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261101203406.1360656-1-romain.tisserand@gmail.com>
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b229e4d cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=pGLkceISAAAA:8
 a=vi0JG3hCgOGJNKvf3Z4A:9 a=CjuIK1q_8ugA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: Il1-vualiixDRkNdxOlg69FIYFa-IGGZ
X-Proofpoint-GUID: Il1-vualiixDRkNdxOlg69FIYFa-IGGZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXxGwbbQBYW0O9
 1klGSGkXezmrUD6HIRrAMEEMMfjrop/Y2hlr+2hzKhx5CzuUm8SFI7xTQ1Rytz5lS5Q9BvqKeDF
 oIhoJmJTNZl2l4hSybCVWNAmP/ZFUyQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX3CZf9sGwXBne
 cPABd80t2+nWIrL0Sy4zrJB9D9W5a3tazJ6+5kMM/wXA8ATcjcqE09TM0UqAvYe4OtdQuudgHxi
 cV31zU6xG1e8XkXpK+1O/l92AuqmOifsi7XDPJcoHTdPECCe45FtrVbxHIdvfruWaVsXCncs2RB
 Q6TddQWLnBi7P8jmo+9Pcllys06Ecv+e/Um/oc6NNbpoKiQfpujz1Hi209K2zg2CsIvygTWVnv3
 WzexK3DytFL/sYurI+C4kxRe3/crOOgkCx5hg1T0OBNxBmqSFR+sD0Jh++eM1WXcENvWvZm+yje
 uPhA4fy6zDnst/1B57O1y7nAtbdBdnrKU5n44Yc8dhRU500rFGgwWIduf105R0zSMM3mhygDKLD
 1A7GQM4Nf87jJXYHYFeyxzoTWj1L94jbE9N0QwYUJbAXnOdywdV4WYt9RWj+xOgvlYcvf7VKPsF
 XeC0SwiIXoHRXVQZVYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_062103_065859_A95F5C52 
X-CRM114-Status: GOOD (  26.11  )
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 01, 2026 at 09:34:06PM +0100, Romain TISSERAND wrote:
> sun6i_dsi_attach() only accepts the panel once the DRM device is
> registered, and returns -EPROBE_DEFER until then. By that time the
> connector can no longer get a "panel orientation" property: it has to be
> attached before registration. The fbdev emulation is also set up from the
> hotplug event of the attach, so it gets no rotation hint either.
> 
> As a result the rotation property of a DSI panel on these SoCs is ignored:
> on the PocketGo S30 (A33, 320x480 panel mounted for landscape use,
> rotation = <270>) the console and the boot splash stay in portrait.

I think, the sun6i DSI driver is susceptible to a binding order issue.
There is no guarantee about the time when the panel driver is actually
probed (and thus the panel is available). As you have the hardware,
could you possibly rework the way sun6i handles the DSI panels?

The issue (please correct me if I'm wrong)
- sun6i registers a DSI host
- it proceeds to bind all components,
- once all components are bound, the DRM device is created.
- If the sun4i is loaded way before the panel driver, the kernel might
  attempt modesetting, making the panel not in sync with the kernel
  assumptions.

Suggested fix:
- Move binding of the DSI component to the attach callback of the DSI
  Host (and unbinding to the detach). This way, the panel is always
  probed before the DRM device is created, the atomic callbacks always
  can access the panel and handle preparing/unpreparing/etc.

- Check that we don't have sunXi upstream devices where the DSI host is
  enabled, but there is no panel/bridge underneath. If they exist, you
  need to handle that (e.g. by omitting the DSI component or by forcebly
  binding it from probe).

> 
> The panel is a child node of the DSI host, so read its orientation from
> the device tree when binding, before the device is registered, and set it
> on the connector then.

This works, but it makes it hard to add support for DSI bridges (or stop
using the DSI panels directly).

> 
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>

-- 
With best wishes
Dmitry

