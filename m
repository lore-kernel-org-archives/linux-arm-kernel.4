Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68957606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 21:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=doRa37Au;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m6q9Bl1Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SW7KujOT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ztLyjtT6SpHzxTA1/+v3R3Md07Foay4psMCfWWUQ4r4=; b=doRa37Aub6y5XcUPVt/uvax4pr
	aOZcbabe/cbSx4/U9nwbCxpqBnllaISwGJOLfY+1Zh0VrXuD8sZO7YKU3cr886tsjRzJ6I5q/rlyW
	PVWmOR/UlhzNSODX9yCXpg5MPoEXN/iLj/dv4zNRH/j2CyjCh93LD2TvXWP34+Dc9L855C7krq8kx
	e2g+W4//K4XAxahD33OCSz0/9OhJlGnvk6yHWsFvXxW6T2Wm7IpUOjxggxMNdM98Y/W1MlmPayV0g
	IZ9uUYs6TnfM43IpYUImMShEOvwSnREg0hCjFM4gjJOLF7rFxkXrhwSdEyxxxdC5Cw/znzGCpkv2L
	s1y6+ThA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhvPx-00000001Iog-0FCQ;
	Sun, 27 Dec 2026 21:04:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhvPv-00000001Inp-0gBX
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 21:04:36 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK1QYd3247713
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 21:04:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ztLyjtT6SpHzxTA1/+v3R3Md
	07Foay4psMCfWWUQ4r4=; b=m6q9Bl1QX97DV1BlOFy/6fqS9LflJpoaLbIzTYJk
	zWy9H5QhjxYDaXMebKjyRgC45nurk8Vvco8m3APpyLUuIa6QcvSHyod1u3CoT7F1
	micw3XtByf8r5pG1ajNloynMfPUStkibros2COslxXQI9h+CJ8rwif+qsm4c1Fax
	2MEdlmVQIaxmDKgXY5C+glKlgRP+cIqM4Vp8e45jpDsjXfxs1s7vCI6kqlnLNnCR
	sOtiq9jDPItRM7IAWuE9YIBKe/lXk7PHIhOhhyDr2xspdOy9iFJce895nE/AagO8
	qCFm5x5cAkNRnNo4Un3MLcOK6Y9otArZPYKRxcrU+DBxCQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rju0uj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 21:04:34 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9525571f5ccso288723985a.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 13:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798405473; x=1799010273; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ztLyjtT6SpHzxTA1/+v3R3Md07Foay4psMCfWWUQ4r4=;
        b=SW7KujOTUOCKgsX+SuugEcck4nChuds786PEBLoFx2KCrt0nGlA8fWxvltOsJ7ZXuO
         eSPvHKxnOcO7My+Nn9M9SH9oHPQ97mMUz6ExrWwBhw0loVWvppul4tbqxog9HoHdGRxD
         TiJlYHSlcb02cwPfPMhS2iMo8SuoPcnNotWqhurs6pkHjZP/jxlX2h6RxGW/w6a1iRiX
         yf+NrqRVBGsjd0ZB42mmSfLfKj5wpV9RF1Wg1uAYwYA0RRBnGqbJbnMDpMNpP1K77jD9
         c2fSKxgIzzz7USCAlcntv2s/kmj1GOGhUE7rMMPJkstDyn6RzIqB5Aj/zZVPCIBRZNJH
         gzvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405473; x=1799010273;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ztLyjtT6SpHzxTA1/+v3R3Md07Foay4psMCfWWUQ4r4=;
        b=Tsf4ChJJAzc+3tm66EUlH9KPvIy8goi5ZNK4SwltjqMs7xCSQNnRhEVyCaAzYocbo2
         cs4vMYNGN1/sxFN7pi75ZCjcCbq1SR++gCpi6dsTsjHaunMmzR8sT+0FRRvDtTib88AE
         MmiSMWWEIXUn87x/laRUCv6IbcbFT+DbSSYAMolgSk0buaJIHJYAJJmqsl4u3n1tGbKv
         pv6G8rosehIeWGQBr7oocZZvJ4Q0kw7859//XIqN8RbodXBWw7EXSb/AzuS6MIhi2Og1
         mwACgl2vDJmdU/OAgpHjsP577d7AIQrBwAfzAxnd5lFkNXwJC6OlRKG3/3R8ran0uVv6
         7UOw==
X-Forwarded-Encrypted: i=1; AL+hErE+XmHmiJcvgboR/exT/+pOLRDYm2p4+mFgmPwged213zWb0BY4mWrbvT+WUmilXvvB6HgaGJBV5AbdJUmudEM1@lists.infradead.org
X-Gm-Message-State: AB4q+uEvKeTdzkLy81rAKSVgTto56lwzXZVL9ufb99FuVu2GEbE0R5o9
	TukPB03ihy2ySvyhXzcSvrAItYORU/3kmPSKzJlEgT4wYqkRet4MFFXxdoSCvxazvrAlQgSdddd
	fHykFgiw7I0Ir+Osnc3Dwodswld2RtpMIYZy6BOeTmkl6QAZQSs8vf1A1ondFb7UJNcyavhFauB
	X3pw==
X-Gm-Gg: AZFdTZcWHBD0jk166Yk6awB5HBHPTZMWs19PoEf7xHZmuwaW+kCWQURm6w3TRe8/3P+
	+r7hlEPvpJAQqOoq+2RXJDE6wjoeVgWy/UrWJ9EgQM0MeN8Qyz0Cva+ziE2vRBn8GkPbDjboJIQ
	lHj0pDIoL26UkVYxoI5bDxW7aB7GtkYt+NLlBJKqSXg6V9IWg5+pb2zUR2soyZ3CrU214LH00Cg
	nh7YTiTryvTAPFdaz3PwEYHyntNj9zfQEnQJa9WBB69bCZuRQ0tEi6APaIQvOpIKc9orhaugDkY
	ePTZ6pSnABec9j911xcaOHuMF+IrwX9GxTC5IgiAofr9ELLkggqSZnM0mcTz3Sw9i7t0kFKw6dB
	TZ89IverPaHLl2UtftzfPTk4qAXjtlOIlg+QgtCaNhHFOds0mdGqdUk11MlnUmInwKP0pM8wNwC
	JeBWJOasvkvYgj94KBoAW6i/P+ouoKakscfilB+HOk/0ls5FZ3nZSrl9zJVOG+rnXlujOGfmud
X-Received: by 2002:a05:620a:44c7:b0:951:ff81:1d8e with SMTP id af79cd13be357-95627a356ddmr2936060385a.2.1798405473391;
        Sun, 27 Dec 2026 13:04:33 -0800 (PST)
X-Received: by 2002:a05:620a:44c7:b0:951:ff81:1d8e with SMTP id af79cd13be357-95627a356ddmr2936056185a.2.1798405472924;
        Sun, 27 Dec 2026 13:04:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf6ea53ce8sm54280991fa.5.2026.12.27.13.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:04:30 -0800 (PST)
Date: Sun, 27 Dec 2026 23:04:28 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>, Daniel Stone <daniels@collabora.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 0/8] media: add CI for V4L2 M2M decoders
Message-ID: <uwf3ct2fciitunzlejxwnbenocmtqnhpyvztux7sdziwukq2ie@4ingbfp4xzt5>
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
 <4dff9af9-9066-4c49-8303-fbb9a7e5584b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4dff9af9-9066-4c49-8303-fbb9a7e5584b@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfXwzfD1i58KzIZ
 PN+FgXQtZrdw4vDEiBvCfNXWNzQZm/OoNsP+mYCbDrljy9DdaXyUSEAlWwpIM53vchzEG51zaBH
 yKV0c0dzYcKQwHu08fXj9WM0Iz/m84M=
X-Proofpoint-ORIG-GUID: 4doNx-ueTKx3bzEsLj7UOJri8r6xEszW
X-Proofpoint-GUID: 4doNx-ueTKx3bzEsLj7UOJri8r6xEszW
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b317d62 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=e5mUnYsNAAAA:8
 a=QQeLAh7waIJTev7zmgYA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfX2hW99b8650UL
 p8eG58041qINUY296KuuJm0cGMHZtK8WIH78Xbtqx/yabdKoGzQtVdJ9/zwLXQzIaRYSnxPDvzj
 v+DpL6mYDhJUxJLJbGobUT1E7xgLpEfLYARI6u1dgGC3KgOpp8xCQIp/MRlSIspOz+E2dXKyY6m
 EUR7Mb4tjciAsM/ccOxkNDUppEv4L7+BTlmtFii+L4j8gSbsZuGUn5Moxe1+fYNWEawSfEy0RO+
 nmrC1WBKykC5gIEglgVpWWca7T/CUL4EvIwGdJ+VSkQk1gqVT7Mu1SlyxhIjn5xsMU/xrz5EJVI
 mBwTsErLR9+8yo+X6NCW+snFG+3r6sZ4RP6QYWcmKJR+vzVsoY0cFFtA17wZrtrnw1WqQYu9+Hg
 L2rN1Ks/k1G28xqd3zdVmwnIlZGzWegto8Wqg1zMlV2yrLZkSKLiaS8nRoSyx9VVi37cEQ15w9v
 Hx3s54e+1pm6zhvmTpA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270083
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_130435_280824_81FEEE6F 
X-CRM114-Status: GOOD (  21.85  )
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 03:08:52PM +0100, Konrad Dybcio wrote:
> On 12/18/26 3:04 PM, Dmitry Baryshkov wrote:
> > V4L2 M2M decoder drivers have no automated testing on real hardware, so
> > their regressions are found by hand, if at all. DRM has been running IGT
> > on boards in the freedesktop.org farms for a while through
> > drivers/gpu/drm/ci. This series does the same for the media decoders: it
> > adds drivers/media/ci, which builds the kernel, boots it on boards in the
> > Collabora, Qualcomm and CI-tron farms and runs the fluster conformance
> > suites through GStreamer and FFmpeg, with deqp-runner comparing the
> > results against expectations kept in the tree.
> > 
> > Each stateful decoder has two jobs, one for GStreamer and one for FFmpeg.
> > Both fail the pipeline on an unexpected result, a firmware crash or an
> > IOMMU fault, except for FFmpeg on db410c, db820c and sc7180: there the
> > firmware crashes at random or too many results still change from run to
> > run. Stateless decoders only run through GStreamer.
> 
> This is amazing, thanks for pursuing it!

Let's see if it gets any feedback from media maintainers.

-- 
With best wishes
Dmitry

