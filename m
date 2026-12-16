Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF02606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 14:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rjnIAuQq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QBHdIugW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a4Mhwe33
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=888WaJ19ZAjBxEOlrmv68HAxWlyMBfetx9+MCQ0yFgs=; b=rjnIAuQqj1/4mBe/cIhfZQCNG7
	djkABEtVAZcTwXx+5SYACQYJT52blCf/mmTcqswccExW5b1R2kOa2D/bnTJH/dX3d38syYvV/0/f8
	hN/vnsO+KkscopwuxQRzyHFGw7g2lB8exFS2CfHw77BCrHbSt4H85EDBmuN+8kqhcSHRru6bTqU25
	xhXtZr+h0MSFDCo0D/z+PPoq7X4woDQtxbbUYNXVFYpX0O73Q4y/kcVrNCzt4riNP0FP9yiT8W1p9
	s/g9nPiI61U7HQ48F92Q/OoFwTqv+2m7k9rgQ71/zpWEOtEVbC4tTju+2Q6fJWUwfx/+u4PJ5rXKp
	gXuimPIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqCd-0000000E3ZX-1uQ4;
	Wed, 16 Dec 2026 14:41:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqCF-0000000E3XM-1z3X
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 14:41:56 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb5Tf3380512
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 14:41:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=888WaJ19ZAjBxEOlrmv68HAx
	WlyMBfetx9+MCQ0yFgs=; b=QBHdIugW1DOa6sduhuZlxUT2EEeDjyGYlFBKsTQr
	eSuJPT2gra9hlaLWxWg4SjvLNtWo3t8l4M2mGHpFdsfQP4m49f/lgde0wOHrKKuK
	T8yzbrDD/KZ9R6fUBFNXZ02w31D5NGwxHcm7G9YidO6T9SYLBIwaNDp+Oeoq+m5n
	cZETpA3FhZUQVn3ntsOzJ3dRoyV2nugBlzBXT5iaVoUnf2Y/YlSAak7+2kiux9yY
	Q4L79PlEO4k1oUlV/ixFBTrqJXEm4zm64De9ZHN0fcNt7QFY0NTCKrODABJm/dKM
	9qsp7GtCulytSC9/uGiaQ8ohxRddEhFA4dwqEzFVBLNing==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9jvk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 14:41:34 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602169ed7bso39454451cf.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 06:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797432094; x=1798036894; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=888WaJ19ZAjBxEOlrmv68HAxWlyMBfetx9+MCQ0yFgs=;
        b=a4Mhwe337W083MgAViQ2D8VcPdtqpmYsxRpWDE4tMFPBj+BOB371SO2hr5GCaBScKG
         dccJLSakhyh+gp/26jXvDt9oQl/7kYaNgXFvLKDNy7orI2RLfjDYmZygmOMecpb9JxXM
         e1KsE7iR/oPJwSVe5dzZcU0C+kWGAIsleD5P/iJ0sRhyx9nQ3Off4o/ZwXMBlyMNscV6
         YppIQWU5SkvjOlHKmjkzHV/sTTEPJVUvBzcnBpvsTz2WVn0oGAxRO/hJWMJiBBdKLdgK
         Wh22HhB4cenUUvihX33y/yQYIKNuiNO29eY9ZG43zDJhneLGy6TuXNkG1sNCJOc9BnJE
         yXQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432094; x=1798036894;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=888WaJ19ZAjBxEOlrmv68HAxWlyMBfetx9+MCQ0yFgs=;
        b=Ioa8/o5RQgRbGj/av5qhVrFfvCOoVSyUc61OmbKauCWfkAaQTfTyPYq+IN+EmhdqwF
         0uTvSCExhSEW49xELc1zpT45PZDlyly1onYMGu9WTpoHm5iFeS4EinYGjKqL0hpgPhxY
         nj7p34DqoaC28LMO9/5V/BxRJ3mCmueYApwVap+4BA0dz8IZiiSsB2/6H/CKlQ/JWBKo
         7UxAsOXm/V1lsJ4sKUqbHsxlq7iCE72vCN5oQDPGkTE8JSE3/HMT8hS3syCcKF2fxSuU
         LiIJOlGiSA5pc4jetdwxvlgCtpVJclFREgxPc7O8k1sMfM4cYolJYCh3/1ZuJmw6v25w
         nIsQ==
X-Forwarded-Encrypted: i=1; AL+hErEI+BuOpiu+YfjQFOQyGefbn+cF95oHt/RvuHAWjNb12gZRoWIxsiGceyeO5Y1W6u1QgXCZbrRk5+dGbVbWRHaO@lists.infradead.org
X-Gm-Message-State: AB4q+uH1G76rBWIb8NgYBmDcOUbL+FHJSwBZQX0rYeBD1YGwFZj6kBpv
	H/EJcFiDWfuj12OQc377rihBSRKCJz5LlJrKBEOYe+WCArk7TXgnPM0I4+9buN6b9OjaZ0FBqRV
	HBXf93YkWqGeRh7NEMsCL7dqJvbDMqoDbDhIPvuM25XeEAr8BbyS9M/D32vF6sYNMw8dnvD8sxh
	/k6w==
X-Gm-Gg: AZFdTZd85MlWZOvyBUculnH8EOhzoEdEw5y1mCLJj2bDkFGManGjEzGDXcfy3I+pCnf
	c54ne6QF9y43ZlnvbE9PzHi5U7Up+ezFs2QqQ4S9eJsoceH0gnCXlGmI3L5U3C5Yfa8cs/q6Uo1
	csrqEDcJWlxpbPoHAg4L7WVwbleNERVxKo2JAo4GgU2qfTQnWFGKillEzYXJOU1d7FaM0hGdABT
	l8XfW3BIqZfXprNVLC+sRRCNpT2CHopOhpV85bFRyo+VyXYrAVe9bKzQzmAq/6iHC95mlzBX2Dh
	Q8qTQQqJGE8KHUZqwhGj63XHl0yn9ROOvajmaW0snrl8E3KWn7JtP1cw8sE4ToISjb1V2mYFKOm
	tFf5eSux+UMykvj1rOPEFmmjN0NaK5V8sJTy9J82R39EhrJQWNfToGV3dGLmGnAWY89BE1Jyv6q
	/AVsjfTYFYG2jeHPeWd01uoP9hbppi25qZ296YmIzwtIrHfFiyG2ZD/sshanoOr42wWTH+H9Sy
X-Received: by 2002:ac8:5987:0:b0:539:c527:259 with SMTP id d75a77b69052e-5603de35e95mr52753841cf.76.1797432093901;
        Wed, 16 Dec 2026 06:41:33 -0800 (PST)
X-Received: by 2002:ac8:5987:0:b0:539:c527:259 with SMTP id d75a77b69052e-5603de35e95mr52753101cf.76.1797432093244;
        Wed, 16 Dec 2026 06:41:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dee80fc3sm6957411fa.30.2026.12.16.06.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:41:32 -0800 (PST)
Date: Wed, 16 Dec 2026 16:41:29 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>, dri-devel@lists.freedesktop.org,
        linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 22/35] drm/panel: drop the orientation workaround from
 get_modes()
Message-ID: <tbwxhsbjhnikchpfryojcjllcgfn5tgacrgh2l4jeqoph3c5wf@j2lmmz4g6jwt>
References: <20261026-drm-panel-funcs-v1-22-5e3070a3478f@oss.qualcomm.com>
 <20261112143330.2576419-1-romain.tisserand@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261112143330.2576419-1-romain.tisserand@gmail.com>
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22a31e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=3cdMHPLEaSdhk_cltxsA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: zdf34BNCuHH9MNguHYYLaRSd34joFfW3
X-Proofpoint-GUID: zdf34BNCuHH9MNguHYYLaRSd34joFfW3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX5ghScKP+ISy/
 +qHWjEBvbXTqMLaLE6oaUp0Ncb3yofUwIB5gFxwcqMNe+3Pyp8WTROSsyR3IQA2SRhVtvV1N1Sg
 qFy5wn459io6ZIpdv6sjaHg2imVf8CQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX0xlejLcNpv5u
 jcvVzcvuSo1VcauVwPQn57pPSfwxVd7Js3VnPnjgIwUztTMVY0uxoqzy4wHdkEmtu24S3idepBI
 BbloPMsk+1wwkyrG9GQP6Vg1ew1fF2yQva+cm6bOzpI0UWcaozSYDQy87yqcueFJVgq2zxqKqe8
 k9DRo1aidSN6X8eOOsxCU8tYaincuIZJzWiJzMAHObQi+CFloTTL1fonFxVXC4Ec4qe0OmZlI7N
 gEJHBI3tnzeYpKffxE77X2hyifr5vkZhOoQC0uWu6JQ2lcUxuuaXFRfrL5W76CdOGnVoHw+MgoE
 WPas+Wy+vPGS5/XXqrXeu5l3S2F/dJWxKpcS+2MnX2QrCrLTlL6M7nfJTCtQhtCGt/3UMSKtjXC
 5W532n0T3G4C209zkHW/FGslS55sfR3Hw22VNKnIMED44z6qzR9T7SJJs8QwIZIrsW1OIWZW60X
 2UtS+1w9F2vtoVGkymg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_064136_671242_5326A616 
X-CRM114-Status: GOOD (  25.75  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 12, 2026 at 03:33:30PM +0100, Romain TISSERAND wrote:
> On Mon, Oct 26, 2026, Dmitry Baryshkov wrote:
> > The exceptions are sun6i_mipi_dsi, sti_dvo and the Tegra DSI, which get
> > the panel only after the DRM device has been registered.
> > None of the in-tree boards using them has a rotated panel.
> 
> Two are on their way for sun6i_mipi_dsi, both A33 handhelds with the
> panel mounted for landscape use, rotation = <270>: the Miyoo PocketGo S30
> (ILI9488, panel series at [1]) and the Miyoo A30 (ST7701, not posted yet).
> 
> I sent a fix for this gap on 1 November [2]: sun6i_dsi_bind() reads the
> rotation from the panel node, a child of the DSI node, and sets the
> orientation on the connector before the DRM device is registered. It
> does not rely on the panel driver, so it keeps working once the
> get_modes() workaround is gone, and it skips port/ports nodes, so it
> does not mind whether the board also links the panel through the graph.
> Tested on the S30; it still applies to drm-misc-next as of 12 November.
> 
> Could your repost of 15+ take it, or point at it for sun6i_mipi_dsi? It
> reads the DT itself rather than panel->orientation from your 23/35,
> because the panel is not there yet at bind time. I am happy to rebase it
> on top of your series if you prefer.
> 
> [1] https://lore.kernel.org/all/20261109160706.2272332-1-romain.tisserand@gmail.com/
> [2] https://lore.kernel.org/all/20261101203406.1360656-1-romain.tisserand@gmail.com/

I will point out [2] in the cover letter. Thanks for the pointer (also I
commented on your patch).

> 
> Romain

-- 
With best wishes
Dmitry

