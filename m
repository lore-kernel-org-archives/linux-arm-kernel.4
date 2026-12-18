Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE60606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TqIgPr/+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SwPuMxGP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aaHsDvFq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=; b=TqIgPr/+sKj3wI
	Bm0xbjqPk0FD8H64xIJnxoAFT279xhjdt+c/CgU/Z1+4EurD/YnPuKWkNFb/uzoXMwwyqxSlsvxA7
	oCSPfo2YNKHKodvKjaBeZVBfzSt6iN1SqtHEbtTFREosSD9ATpVJqGyju8kbYgK/u8pSe2i41hjNz
	awUH7zbSC46FRArFEE1cb0Nyq8oCj7L4wPCFvUlyU1T+qFU3C1I5ky73HdePEF1hoiD7A4htrxNYb
	LYJQlq5Vv1cUhdTNW09AOvYLCo6l0Z2gz0gqItg/RUF9+skjtXXidraOTTnZmLn0hN2Ng6wowvaQ4
	v6KWstiGQYZhcR9eownQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYdn-00000002kAP-3pmF;
	Fri, 18 Dec 2026 14:08:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYdm-00000002k9b-0AXt
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:08:59 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmO13727561
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 14:08:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=; b=SwPuMxGPRkB5OXZX
	NDul2gQM7nCDcZIjXY2kYo3hupGFzn12283Bw1NVfL1UxRsuX8hBRLG55WDEUNiK
	VYpnSZSrdAkXrbZ6RQUH2YjALBVL28YIpV8ZefuSsARXdDgm0l+6RV6uPUIkGmMb
	SFAvoiaWAls29ger5ovN6sXY/R5gwkVKmF/0xn91UuSR0EooAk4FfhQQavJMjw7d
	ok9KztDQfcynR0N3LGBpQB7Bo1LFhLefNcoG+xrOn4etlUjawVXOX4FvYsLqpFym
	RBY9OoRpwUK56vcbpZREXu047VNvWl1pBAkcu6tkj7GX+xcaFaUVUMemU0BkY/5E
	dnW4bw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9t3s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 14:08:57 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1d4045c27so837e0c.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602936; x=1798207736; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=;
        b=aaHsDvFqtZJQ6HVDyu911gF3gujngcmzg6Do0DvPsofmMQ+gjgA2qZGIVcz15uj5Dd
         xkp4I+uFkfdZuh2cR1WjwI1UvZ5oWNGAuYhBn1o5pZetkqgnye7LjJFyyGG3Wbdu1Lez
         YzDlHR+uhMFhKCw+ESkrnYxJX0HGsyz1ro4ZqhUoIvR+lAdAR0rscJ4yDQHnOD5+dgyz
         PWC3PZmCu9bkYQST7pb21nkdlMVngxfsgc6HHus73c/3a/u1m0XRIUbl2vj4/+WVYNfk
         r6ATKBaPdZyF+FD7DwswuX1W7xLwX/GehErVei65oKlV9VQGcR4f2Dx/yQLnMNYgt9kk
         9Gng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602936; x=1798207736;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=;
        b=LnAlQ6VMsUtW7ABZBi+hM9u+l5qcfuEpOVuU+1J7qrDKIRBJfHQRSOJGYd0Gl7ETUA
         aMJtRAqzrbaNgsHGfteFtMBxjblzvyWCK67xZPFh4T/1c+QX6QWZKaiY1Zo6KdGUhnNh
         YHxmmJkZ8tZNKDgsJfHxNio9BYJxUlHtYNROvNUrqjdrADbmRgazzuCXOWwJJymeUw7I
         sh8RgtTqUgaOHA+pMgx34y7lv1Zdhtxj4ngxACV1g1/nXdOsrDcPeZywMtEhjepVxiJt
         ED8lNtveELKvMNVUS8D8kOSAkxudPgUT9vU7qs36WHjDgVKyzY6fY+pmQO7b/7cBcbb/
         f0EQ==
X-Forwarded-Encrypted: i=1; AL+hErF2AQ9yv3g4UU2LtTX+P/oJKz7x+e8n59Oi7mDclPTeRvm5VIbegoF+zPTBhE/jjqUZ87w+ek9flfXEUH2kJvbD@lists.infradead.org
X-Gm-Message-State: AB4q+uG2UJMPIraw16/2fjR7Mo6Q0hr9HqjG1dfrR3pJlkGUwe4RODDx
	ij7F0tOIxaNvW2NSSo05fHKTC/KL6Y27jkIYl43YqnjkelWdqFJis9s+prFHEGEKfICC1ILzxRw
	fnNg5wup26aA/A+3V+vwPopT1dyVztHGbL7av3XOAbogRji+4liKX8pb7BmEPPJUuSqciFzmO8M
	UFlg==
X-Gm-Gg: AZFdTZcmA3gIDFdfrL0f6VAR5TY/Ue+W+d/WE4gxaY502lreI5Nh2mBpPKSpO+wuMJ5
	VjxlmjcumKqP70fzZV92qqxo1CQ3eGMEDjFTMQPmhX5DokYqyFvYm4/FwXJDGgniCjw8qE9QLu8
	05c2uwzlnDKIwmICxXUFOKppBtNbPbGL3YplIMBAXar5oy10VX3vhVr0AIcYfVwGc+8jhoO/Y+i
	uF6AoWA8UWxHH8iCILoJk8aOe4DVY9wLADWYRAjZT9NqipyKhwHfjYLM7fs2XQdfVl5qNo9FKCz
	xps4pmbKFqYcyJ3hgdo4YxDCLspIcj2VR0J6r95FoZ54MYDQsbyWQUAgDDE5oGtPavtIrNiNYcn
	9eBhwR85bgoNXw7EF8okyTJX0bcK93uM4+aSnuGnGi+glIZC4SLKBmdNlGAwLSxcmQpJMeYQFl6
	+r74ZLsA==
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2936492e0c.0.1797602936511;
        Fri, 18 Dec 2026 06:08:56 -0800 (PST)
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2936432e0c.0.1797602936006;
        Fri, 18 Dec 2026 06:08:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm18159766b.37.2026.12.18.06.08.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:08:55 -0800 (PST)
Message-ID: <4dff9af9-9066-4c49-8303-fbb9a7e5584b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:08:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/8] media: add CI for V4L2 M2M decoders
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>
Cc: Daniel Stone <daniels@collabora.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1Rwg+n7kNRJ3
 iNkA+pQ8JYibHLTKg41/jnf9ZOK5y36v6uqLikiP3KgIljgan8TXq+WcddfFzSKN2xq1fs95GPg
 0TW5tq1IB4kJkGCdWOHI7DaoQHmSMIK8hnKb9nFsLbyho06nx6U8zLLY72Q6MBGSpwp3+YUuFNB
 eQEpmS6/hKa6d6xghqp/SG1atSNmmSE23xbOiVoyVG/1BottrqDaSx5N027OfNxZDPU9UIkb6bZ
 ajVYxn4ze9fE/vTAzwEkWXXQq2YA+mUz/93BSdGju40VHGghIRkOrNxlbp0gj5k8Hf0+T6hcfPX
 bg0QNjsBprIs+4L6Fps/NBsSCvPlJ+xcsPxkZEEF2Ctbkm4B5cSdrWiauwRWRk0zdX5j5uIrPu+
 aXJSaMv4/RsLm6nrG/LWKVkGrLpt2NyRzkLAIjHrHW4uXK+w3Y1VhPQ62Bsi6u2Ub57H9IJNmrr
 3Iiej861BR8NrSX7toA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b253e79 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=e5mUnYsNAAAA:8 a=e54U24X_J-Gu5ZCBGYAA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: LxoMWuxuM5eVDyYFpgQr7sVBrSd8TigX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX80M2QZ34FiwC
 V95uR4dMsg4dcmY92jQaVrfQH34saKhu3XP6hzGsTuXTslsEJ7sfQHLTy6lfd01NPZzE/wYNwaI
 BZPvQhPQpx5Q8nhelA310XO+mI9vt+I=
X-Proofpoint-GUID: LxoMWuxuM5eVDyYFpgQr7sVBrSd8TigX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_060858_123475_4745D493 
X-CRM114-Status: GOOD (  16.51  )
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 3:04 PM, Dmitry Baryshkov wrote:
> V4L2 M2M decoder drivers have no automated testing on real hardware, so
> their regressions are found by hand, if at all. DRM has been running IGT
> on boards in the freedesktop.org farms for a while through
> drivers/gpu/drm/ci. This series does the same for the media decoders: it
> adds drivers/media/ci, which builds the kernel, boots it on boards in the
> Collabora, Qualcomm and CI-tron farms and runs the fluster conformance
> suites through GStreamer and FFmpeg, with deqp-runner comparing the
> results against expectations kept in the tree.
> 
> Each stateful decoder has two jobs, one for GStreamer and one for FFmpeg.
> Both fail the pipeline on an unexpected result, a firmware crash or an
> IOMMU fault, except for FFmpeg on db410c, db820c and sc7180: there the
> firmware crashes at random or too many results still change from run to
> run. Stateless decoders only run through GStreamer.

This is amazing, thanks for pursuing it!

Konrad

