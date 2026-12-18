Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874EF606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hdrLRsOw;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYUd1aKi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YlWdBaXf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=; b=hdrLRsOwj5Se3r
	HF4CHSFbEKhb7ofb5+GoEvorOB6+7JT0Jqy7ODDY/9Doc0M89CcQy4+aOhlyjs5Iwp+fzmBKV+lOJ
	WR0QgtsbBfXeqLNbjbT5QSQklvrlQtfdUAf9P6UrjsR/oNLL4YxjcV1KDmAYax0JmGqhZNBaUk3LB
	6/betMrkyaXQMfm6lsXTA2LkxvzL8ejPTUzA3gFe/V/na3SiosFglscrH62TyX9QhrIs7uuXh4LSQ
	PS/y4tZ0uul66HoqtzaOS7DdyMfzXB76jkStA8E2rF4nxiKr7m9TP8LtTucQlaj0wbbhYsGp0zusK
	dDB1WEkMP45QCV+XWxjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUrk-00000001xvH-43ab;
	Fri, 18 Dec 2026 10:07:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUrb-00000001xq8-2ZD4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:07:03 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PvtK1844573
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:06:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=; b=RYUd1aKiJrQjgBsh
	7c9ppEklY8mIEvdD2bZn2OL2QibfosfnfO9gVFZpVvaMm+fLfKi/J4SPQ901zoNp
	deiQjBlQdRqUxXAh7WsfX82rMAemqU/CUsxIPve1MeZYhKl1IphPwXqYxNkxYnkx
	hrGCMgGZ8mvUZZDIKUxg70BAYfLHNhiZe5tOewARqikIBNSxn868wcS/xw/bBZoF
	/vfYWOOr2ZgOa7LSJ7V+LIXn/UUquaO4V91YeX17+OjdXQZEgAPd8id4FXCmb5Dn
	L5+N/8wjl13YtYmmAKQ+pNpNSl74l4svd8LLGN4u/U5NoA4By65zZ1vYmhEbsB4D
	WPnbDQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0x1f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:06:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94f7c41163fso19082285a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588418; x=1798193218; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=;
        b=YlWdBaXfN7z6ccnySZEBz1li8i/iXcCQh6cWIBptOhfIcYDMHHf4Gs2vG7ij+MY7S+
         FxIzphQWJ3Au4SvwmkgC+nmOrGnZ8z2tWHyaei0/SGBKIauMd0sv+lcAnnX2IHKlu226
         K05irN6+VbizRtI277VPsaLlBN3lppLNJ+u7ZKXSkcCKtiv8I5fCyPk1Aq1OxruJL5EJ
         zre0KzZvscUJGwngQ01ubT9dPHRHU21czhuJ3hAxDcvjjW6QTWqxSy3x1QyzGN8PdOUg
         Qk+PnTOlUWJH7YVyHghfUx525fWnIhy1oPqYGng9BBjInnAuFjDlPs/JS1MthU682TCY
         ibNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588418; x=1798193218;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=;
        b=lDi6WrnDUO9/mQ8GnjiGpN6FfLiWjdMd5GpmPSehr7xANx+BSwYXiZgjXpkSQppH+n
         etow6OVtoveFBbwGnHPOihsejWKKdSCpxMhHdSWPoY/ArQhgZlUD2r8jxxB4G20u/vs8
         QUgs0HHcftQrxr+4VUTNF4Kj20vNRdZFqL2ug0J0toUGsFfN7JwhBsAQq3MDT3zb5Idi
         COcm8flT3TX50ETjOHkNPzAr2QZPBCJL6ocDGQ8dbT1jfzAaVgJBqHedxFomV9DO5J/F
         WrKe4ZCY8PmkkT+KKMQgevTYetY+q56v/0k9w9bR2S/gBVeC7XcU3e+m6LIr0EXSBM/R
         TmjQ==
X-Forwarded-Encrypted: i=1; AL+hErGt6nndnUx9uzooV0yWWmaWv51NrIjwVTVi6gtrbuctJmNIwPxqfQCXGFuOXB3DZTMN+jv5+riPLdYlPIQZwt6r@lists.infradead.org
X-Gm-Message-State: AB4q+uGpRRBuHcnfAZTu/WxwFCZ3yd6/+BL/laqQ3Dq52EoaigMsuycQ
	LHTc5OaAZ/qSjIUDOSwzp5VIEqLzkMR44zy30G2Or1LufxmMIzynibARi/T7cnddPuF3Ijcpa2G
	Ait8MUgZ1amVYSEvT0ezzOrWrEyJ6N67+AgMEKsdO0kyn8f06109zCMBiMNbTP4nBgza0R/e2tL
	+RHhzVm5q8Jw==
X-Gm-Gg: AZFdTZdJ7cC6eTumSbjItjwegqsELrNy6CRnfytnVUZ6PPXzyA8k7JfAehQbFDRNhti
	J5WzJ+Om0Rklbk7g4lIzO+VN2Azow5ZtsctkT4gA2BjHPqLgD9FbwmLH69y8K6UCrBo6fUEOaNp
	d5Fc/p7nUZSyIkUCwX5pyXcYLo017Yq3OMokAjRmhR6QCeIMK3UA/VdnohlEVf3LB5bljRljN/c
	3v2lxoaVihjWdNpHOdph5tScc9llPfVcivB9kQD8BQOUBZKc/f93ib3LEWPE21eHN1y9uCBs0Y1
	mxgC85vNnUiivBqMD/DsPO99KFdD13UVH4jUePeW47bcARU9auNX0BcnOnO/XZKOOrZjQELHWR7
	1+1oTZk53RDVlB63FTGcQFsQKVM4i5I1DVXFdN5nrs9RjZnLpQh0dTbjrchz8/1XAAUen9v+UJz
	Vy+BWcXg==
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr758048385a.3.1797588417878;
        Fri, 18 Dec 2026 02:06:57 -0800 (PST)
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr758045085a.3.1797588417401;
        Fri, 18 Dec 2026 02:06:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm3880194a12.29.2026.12.18.02.06.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:06:56 -0800 (PST)
Message-ID: <f9d32bf5-e349-47e6-bb6c-8c3149d67de6@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:06:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/5] arm64: dts: qcom: sdm845: Describe the SLPI
 fastrpc compute banks
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: PJcKk_MeR3ayc7s8YtwBTecWJeRHBDxw
X-Proofpoint-ORIG-GUID: PJcKk_MeR3ayc7s8YtwBTecWJeRHBDxw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXwPf/7XPEUzPl
 F+P4xOcqBMSdB0YGSK7W0OWu28CXctuGa/N0rMZvXUDqXAOlGCqJClUUkYZH/F2aD9O+WujF0xJ
 qQwuUlzTAjJuVUqlVtqjlS+kzwehKOSga+deUGuGOGhI2sXbnXQc8hCUjrtnLAYf85F1jKG/Wm7
 uj8T//QAO7ZrbAIW5nQOhNU6ysNpUrYki2/byVgVXJxjcsSZNiO5DJYhiAebC6wbVYLBJFU1UWs
 E4tEugm25YS2YdhsWDmiWloxnP2PjpZW7HoO6XiJJEAUTbKqi417rHyK/I1d1Pa7qN38dRjCJLY
 DrqM6h5qnR8a4GT3Aa46StM6DSPZ5YuPrXZ0Bm2MWGRgM7YnB3aEh7DcctvjZFXWLOuPvFvW5pi
 NrjdQmt96n/nfr/eOquHGxfFl3neUUchTdrVNP0nVk29nXYxgWrgOt5T1t1Ef0JqDtMrGYnuArJ
 kOko1KjNFFf4ev8nmjQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX8P5yVM9Nd11V
 KMHoYltcsTbHTydruCNBx31pZdqS/J61CrZUqPvppcuqISsb6W1tDdcg/kkMtVsV2cmwSbHcquL
 Gn5yVRSykStgADfNRp9t9j9i2AWzjAI=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2505c2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=iBGRMNwyvt7ilxkz2F0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_020700_372603_7B5FBFC9 
X-CRM114-Status: GOOD (  12.98  )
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> The SLPI fastrpc node has a single compute bank with session ID 0 and
> no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> That stream is owned by the hypervisor and only reaches memory assigned
> to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> fault that resets the SoC.
> 
> The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> IDs 1-3, the same layout as later SoCs. Describe them instead.
> 
> The fastrpc driver uses the reserved pool only for session 0, so drop
> it together with the VMIDs it was shared with, instead of handing 16 MiB
> to the remote VMs for nothing.
> 
> This depends on the SMMU driver offsetting the SLPI stream IOVAs.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

