Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F354A606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 11:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pzeFblHM;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bmM7mvoE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHNpV1Fq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k113fL22EqaBT0fOmoVBNIjul10ZB8WV5dyRgltnRv4=; b=pzeFblHMEdNQw5fWAT2qUw/F6m
	ACH11QqArIzIulEWdQwwygmQ9D/uPjJjOHrxrx5oku86oRpzRvtsCguTCIZEGv7so9MZCWoV/87Rp
	ekUgQPLM2taPxfI8XF1igPYOnheKoOVHn1Go2divIrrwC56gYat0ETrMUi0EJSfHIPGH3eKlYNiyV
	ivlIGBLPGqeRghBqOKq3mKr6fSeOUkBb+SItLtmEVrZ84N5Vlmw/JHmB41tkWMQGmH9B9s/6OEk9g
	HwfOcCTKb7GAOXpwfrcbqJ8KMhNAngBnenwltPk454BZVLCQjLiSU8mDMgBDidDqEucfpCM+l8p1x
	LdDNvmBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatKz-00000008rAN-1gVv;
	Tue, 08 Dec 2026 11:26:25 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatKw-00000008r9p-2mcc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 11:26:24 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQ9WF565344
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 11:26:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=k113fL22EqaBT0fOmoVBNIju
	l10ZB8WV5dyRgltnRv4=; b=bmM7mvoEgRib/KPB9Vkm9So3/X8gizqB/G8KHRqm
	eJE5XSCuigGSl8Zsvfc/aCGsmFoOW3obb9RvpY9a3j4Si1LisBAxiKoko+ChajAl
	hmJuxsyTot6zbLOsa1I+Ko93+NqlpTYdugwFVrC5sxhrwNeK5L7ZiIgnq/DlSdmh
	RmH7MuCtk5GOR2bNV4ZSm7//r3Nw1VlWgf2cJLzjmGrRV+WfNtCOnGgM/IhS6JqQ
	t8l9uQPu+GIngAJ+oRQK+geaquvVVU6RRsTk2I1ub77xXWRsQ2VckTqygTRFLzKB
	W9qJhieZq2hEmg6ejx5SRiRCQNQTHGFmwzF7QQXYs3bOSg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890n9d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 11:26:21 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc3a482af7so3354588137.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 03:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796729181; x=1797333981; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k113fL22EqaBT0fOmoVBNIjul10ZB8WV5dyRgltnRv4=;
        b=cHNpV1FqbazrSukuo+6mQ7knOSzxLcrHYclUlN8yxakOYAtbe/ZAgSbT5qPguN0SKc
         TofUPUSHelLH/Pthqc1FLpGJvbq6YJzJakw/rqaMR+XSss5yXIbWsEOPwZZc3Ta3OYEb
         9o0rEuMIBUQOMJw9bNM2IQjKKhsx3s00JN6bdXwYzqJwOOyFM1rVSJnUkdsi+ngwnD1O
         F3bg5nYAqc8N+KKXC/32CRGodVLCNTQ/NY1Vvp+y3bxPN/T7OYb8tB5U9XTePXa6AJtr
         437a0svCuK0f7lqc13xIA2WRxBeMOS0D+iJANzf/eAgCoPKm8n2gQGaILnI2Dh+dmjTa
         dnkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729181; x=1797333981;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k113fL22EqaBT0fOmoVBNIjul10ZB8WV5dyRgltnRv4=;
        b=buqXPOzorb1iNR9NVoAswLiX2RJ84gnP5euQHHOEw5Z7wPSOE/O4KuRiRPLK/j0OLI
         52RtWKvBgk2sYSfi+1rZmMrZiEIShh4krjsq2G1vUjqOShndZv1zCwSj6XjjbQ90H/Cb
         ygtH7EkOfJ2gtyKYEAuaEOhc9kYA5vrVGs/8PrhBo/pgYuozSMyvQ+IaQC6Y72KCd3VK
         EjYbbzfzP6iw1UYkhg7KcJKTSClD9jCe5c5AU7iOTbV1LKJwb1OjPH+XQtGh4CQJBjYY
         bvbCSp3u1x+ZfUc6zOCS5g0GBe5ZZN5egIUSEhv4eNbZ0U9tcJs3XGtdk3PkGDZ2WcQv
         9RxQ==
X-Forwarded-Encrypted: i=1; AL+hErEDuOReBKCJzAbP7YtX9pxVtOqq4MX2KdSiXUDFokB/C6YPWtIypKEkLsKUuhHFF7HfBfFPBpSe0O1M8dG+PmjE@lists.infradead.org
X-Gm-Message-State: AB4q+uFynYlB20isJHj18NO3jUotW7Y0eG3MRkNsCcSVpyeRtafswonB
	+rCdHauHuwSIZAne7ES9d6bWTz4fXUaGh7qG68IZNHOh5ia2B88WjZONjg1bfD85/SdsdleA9yN
	VAkqydIdjA05wsiNBVmDkYjOKrjmaaYVUfiM0KfZEmPoKxI19fcsOZVZWe7MJSxqTAXT9wSz7JT
	CgmQ==
X-Gm-Gg: AZFdTZeUbi7uQTrFCemQlgLTW68eGTRipn/PLI6rHXeoW3iFGwRcBf4np04+4Y9zJ83
	O69PCTFfsgA8pHnfT7Xsz0zrk4zQLbneA7PxxzyLLEFyXO5SloDxicckcEJLuP8ah0jvBHJsJZ3
	8UEMEdwTPY0yy8OosrLmIu8KCKM288c9PvStmgADjDvZ24X2uzBosQMUj2M3FV1/1grjUq4d9RS
	9Cz/IA+9cTMUYjvWn0qnQnkzdis1kiraxCpU8P/Sk85p9ye7ccuywCuA48NXxmguKf2+SoUma5V
	gUHcIOX5Pq8u3XqGcC55QrD9R+8pMO1pkd7KMryT30q+ML4nHKCCMZbXEDkB8GHWjMPuk7XmG45
	urAN1IdbwZG9aHE+BZV5hbgScjIg1j+idJNiYYH8aG3Ho5rbhJ6cxtoFi1O6/Tw==
X-Received: by 2002:a67:ee4e:0:b0:7db:e29:cec4 with SMTP id ada2fe7eead31-7db0e29d5a1mr5339752137.12.1796729180747;
        Tue, 08 Dec 2026 03:26:20 -0800 (PST)
X-Received: by 2002:a67:ee4e:0:b0:7db:e29:cec4 with SMTP id ada2fe7eead31-7db0e29d5a1mr5339726137.12.1796729180046;
        Tue, 08 Dec 2026 03:26:20 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm31742835f8f.59.2026.12.08.03.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:26:19 -0800 (PST)
Date: Tue, 8 Dec 2026 13:26:18 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Yiwei Lin <s921975628@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pmdomain: imx: imx8m-blk-ctrl: Fix runtime PM usage
 counter leak
Message-ID: <vxp53xc3ic6qlpf3juanrm4cq2wznzs77jcuebiu4i3txakv3g@q4fyj3efy7wv>
References: <20261207171927.59379-1-s921975628@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207171927.59379-1-s921975628@gmail.com>
X-Proofpoint-GUID: 5u0UHJm_JxPj32hbKVHXEynnl9w3zRC4
X-Proofpoint-ORIG-GUID: 5u0UHJm_JxPj32hbKVHXEynnl9w3zRC4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX2YcKT6NdPRNW
 m4gfEvQ/L2klhvQeB26EdgLN+X069kTN3ug3lJwn34Qz0DrWjZ96I4BMbtwwO03lgpF46XVjc/w
 lTxg0344drjnxUasCzHkxYW7nbGtEM/PemoGdmls9YJ2vd6HFGT97gT9aTufBdKZuUrwHZ8+dSZ
 cd8GhKqr5zLPkh3iw9Gc4KsYddLEpuq4G5xnekr5hAlmPhdP5ounpk2cRnUIt4TG0lzTugdExgV
 gc8PucDJlFAuIryFX/o+36Uhd95ozd+z3NGzZQGmx4wRAjW644R9FUqr4WLHHXRLMJKlfZHLp1r
 NHTYLGgvwP5ofSak+UKUpaHt8z3Kb9Xf3o5kQLxdBstq6W/aAkS1tE/HFnMO8lLUdHHoGz2IsLq
 5fVsqP13HQUAKm3UO1qCeFgdZG2imG0iph2kaxKpzCddatIYIVNpHUolSNSnkn/LSmLlLJbf5cX
 SIhBDSZNfeU25jVOn6w==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17e95d cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-Av990TKnvS0KlA1dWQA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX+blDESQ1qqdM
 jfYwLB3QdqjURTwsn7gWMFT+ZOA9DLRh8C+uxp8t0/A8plzvlDbX8SgogKRGi7Q1mYTJeTg5rbN
 OAeW/U8OZ+Yqv+P3Vd5x9QhwGaLqna4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_032622_886204_FF2236B4 
X-CRM114-Status: GOOD (  10.67  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-08 01:19:26, Yiwei Lin wrote:
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
> 
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

