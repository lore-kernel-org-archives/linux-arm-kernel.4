Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C726606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iw+hkdwg;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EN5bI+CY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fpMTeqYU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0eAlFpjTM/oVjZlSVmzg3hYGSs6S0CpI/1IWn5MwjPQ=; b=iw+hkdwgm5fKS6
	HjY79KykYZoHhSLs+JBOu/Vw+OsqEGCuBxROT2H2lWnlQWJiwW6LfSDtuP5HT/UFbr89kL3LIbaew
	N2fuMWWwq9S1RY01T9Mmz+xO9YCzf0wbqGL+ndFWzdsfXzGuTG19X1Z4R87RzbtleehPvsTOa6wwP
	TRs5Y9ryV+FDIJUd/wYKKPHE7BtE13D/oDZq8t4xG/Scvou9vYR0mLuxIExt7tXe7ewAwgx+ydJ9H
	Qizg5aFvtFG9D2mC2qxRWkwtKICBUL2llb3Fjf56rhOVVchjhEwMJIp8HdOfftDKrClbefsbEubbF
	g36ZMxaUmNxBuBxuuiGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTtL-00000001itc-0oW9;
	Fri, 18 Dec 2026 09:04:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTt1-00000001isG-23zi
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:04:41 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QFZL2853766
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:04:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0eAlFpjTM/oVjZlSVmzg3hYGSs6S0CpI/1IWn5MwjPQ=; b=EN5bI+CYENjaH22f
	YxnoraVm66TTPTxE0Vxrn/H2SfGtiysL+yiyTPoR7gVWK04Qr0YzgIDYT5mMYNd1
	BXb9hw+nBRJLrhMK+sBcu8AUMVE9BbvHsjSrulJtPTV1wthPAcfT8WSGaOOLQnXi
	CZRqw3He61uEByl0rtjLHBuhv3/pG7uSfPst/Jn7zfy9RZ6GJqMja3bPkxkbEK0R
	u0nNzNl9hQQB+xFH0WSWdukixXQC3kpjlsQyfPkSP20pedPojIt4VazNpMmbkmvI
	Wux2+oz2p9OeTLbNCmugum4MbaRt3Yapp8plIm+3xgFP21tn/VublH6Wc//7Vt9n
	Z8do7A==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8mc2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:04:22 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so128198e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797584662; x=1798189462; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0eAlFpjTM/oVjZlSVmzg3hYGSs6S0CpI/1IWn5MwjPQ=;
        b=fpMTeqYUHmJI7crhZm2B5ej3fXW8uWSwk5mUvUgxeiOeNaDPfKp4CBpf5hijO+M6Ww
         L1/swe/niDvP4LZ8zrEZ3DiAeIt3+cYKUjnK7eEj48jQGZt2TaizxmiEvTXPGqsrMom5
         vm94x5WhpYodlZpUJI2SHtQZtEgmB7kyRxYDQzeGfQmzI9zdV5n1oYIIsXukCsj/6nPG
         ivQmvY6DZ+UYR8gzLsnLifppsuGdiz80AU+Ulff4Lb0A4U7SroZfb0bQeHPl0u8Vx3ve
         8pEM/Ptp33RXVeIGWE9G+rLNXLGlOAXmYV9ODve7fPgQnJJVoU8ijL76QGHngOs6Gjzf
         ybzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584662; x=1798189462;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0eAlFpjTM/oVjZlSVmzg3hYGSs6S0CpI/1IWn5MwjPQ=;
        b=NVkOe0f72zms8cpTcg+CWF4Fqh0kxosWp7Ac6FerOojdy9Xzp8CCtTJMslaIavo6eK
         3iuGbF5kxDOGTfvo6HLZSq6T0bkKE3GXIlEZnMQJv+StNWOMqcLC/xWxMNKF64tRczdV
         1diBxLfEdtvMat+3JTdp83zzrepTiQSu0hM660eVDVbdNHltJmC5L8yKoF7XQxjvOfVi
         UuzU+OwXV+FJoZ/3UhflB1unMbPa0nLaTNZsj7QqXUALM4cz8RKi/xqLgbcN5Avj1KQ8
         yxEUXEidGGEzGKSHe/mWDk0p68bVSWy1+xsyvLxxYJi2+7sPzD4RC7nf62nYZZtjUd6t
         fH6w==
X-Forwarded-Encrypted: i=1; AL+hErEfegTMu49sJacvvvyuh0Ll1I92soI1RvJsISKhHgLtW2JRXRqUVQJIq0pmfSJdEXI1S4bzD1Jjtrut8tWD4E7X@lists.infradead.org
X-Gm-Message-State: AB4q+uFkbhwwyMb27KaxfAaKqnTTuBNYwcXo+vKh+f4+qSx5xeHddi0x
	7v0hRMMmBdnIKoF3KRh7VQ5e+t3jNM+/EkxXfNqUx2ukua5OcQgxeD2IgDZJY3wbbo7MrrnyfN+
	ySiTuPxap74Jkk1S2VpNm3Zsako0TJlJ1+LJTNS+JXPGVybwdlH3lTLmuZNBPNv648gr/qOlXRf
	TGYQ==
X-Gm-Gg: AZFdTZdSYWD+UP6kSXSP4QddSxQ8nchcx1ZqKIDx9dOFgFTmWV/8ny6hbqcKu1sc7o0
	hNT3iuqz9f7iJ/+cHCx596UIBfvFoxHu82JvysSHxInDh/5W4v1hUwm2SEE7dv/dT/kHOj3woqp
	QeB7z7OALyeS5TMkLElV6H2Mq1qEnvefC7mWMe9IVM1HvGi7vQRWsCxi1w317NsX8p58ZwnofEs
	8+KWCi0osqvG7U1QuZnuws7Sows3oIxLyoB1Xh74bJt9xYLRSgRYYeM3CPMM28gPcV2Ks9vnlWP
	PNdJToAZ0r4tLLcVOkhNR2W5sBrbqTgrC/CJkQ2tkFbdMyeVmQmgAGsftt5UVTsRIw/0engDsA5
	mY4h6sXvIeTwLFLBItkKI6RKqhrUqtNSl4z1bgEXfQP5/g2AQwB0ASeyXYp+SNHGfRJzizo6Pjo
	sIiuxhbA==
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr2723318e0c.0.1797584661776;
        Fri, 18 Dec 2026 01:04:21 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr2723299e0c.0.1797584661246;
        Fri, 18 Dec 2026 01:04:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm144668666b.23.2026.12.18.01.04.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:04:19 -0800 (PST)
Message-ID: <a007ff3f-5a34-4a8d-8eb9-d5bb56af3b6c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:04:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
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
 <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: gFHz-j4P161NFKwbMnLWCQZIA-lQ5h3G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfXyXh6JVMEFCR6
 wbcKNawbkSNNKyhJbRxmwIemP8u7bbiEN+AtAItBzHuDn640nK+RrxT6IaBEfzkaqez/cmTj2vQ
 01TaXR0eyMy/CCgaw4GVEzn17cvbxiE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfXxC0LKPK/Em4X
 A8bNBzrzRQqyZrav0Txp0s21r0Y3neSdBhKxQq+KMy474c9D/ra384bdVvyMxIKpAYl4yphK0Cr
 d+CpvgJdK+R4suPV5X1kxW8WNSA+jd9abgApTdAfNPZQPOIRFTldb2TlwXE0ArfsljyeYZuRoML
 3Oa6qma4rHa73r/Bbg7r0o6ovm139GoB3lEHn02sguixT0U0D0DHvJQXXN5MyGIBZqNX5DzauCl
 GgTljky3H/C/0H49CDmLRp3rk1WRgOCpAmt9WcOvZQWfWspD4NKPFjhCL/Bxo81D9HWcNSny1rL
 DPgA+dUjXfhAprmEqFwBjy41kP91J+EEzZk9R/ytP38xVGqVBSRPctMGTbOf955K81eMPPz/yYI
 mfWaXQDm/kJuuJ2o9bRTkn4z+IyNm7oIDRDis3BP3UI2EZXBjw3K0BVL+/hlyJAPLxrerIVOTf8
 hc/7C5xbVLfwXaxksGg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b24f716 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ziSroituFVS_UdLWyC0A:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: gFHz-j4P161NFKwbMnLWCQZIA-lQ5h3G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_010423_670993_19D5890F 
X-CRM114-Status: GOOD (  19.89  )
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
> On SDM845 and SM8150 the SLPI picks the SMMU stream of a fastrpc session
> from address bits 32-33, like the other DSPs, but unlike them it doesn't
> strip those bits from the address it emits. The fastrpc driver maps the
> session buffers below 4G and hands them to the DSP with the session ID
> in bits 32 and up, so the SMMU looks them up at an address that has no
> mapping, and every access from a translated SLPI session faults.
> 
> Give the domains of those streams an IOVA offset matching the bits the
> SLPI leaves in place, and apply it whenever the page tables are used.
> The DMA API keeps allocating ordinary IOVAs, while the mappings land at
> the addresses the SLPI actually emits.
> 
> SC8180X uses the SM8150 SLPI streams but strips the bits, so it keeps
> the plain SMMU-500 data.
> 
> Fixes: 81729330a70a ("arm64: dts: qcom: sm8150: Add fastrpc nodes")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko has some easy-to-fix comments

[...]

> +static u64 qcom_smmu_iova_offset(struct qcom_smmu *qsmmu, struct device *dev)

qcom_smmu_slpi_iova_offset, or something like that, maybe?


> +{
> +	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
> +	u16 sid;
> +
> +	if (!qsmmu->data->slpi_sid || !fwspec || !fwspec->num_ids)
> +		return 0;
> +
> +	sid = FIELD_GET(ARM_SMMU_SMR_ID, fwspec->ids[0]);
> +	if ((sid & ~0x3) != qsmmu->data->slpi_sid)
> +		return 0;

This may kaboom if someone wants to boot without Gunyah, the firmware
SID ends in 0.. one way to fix that would be:

if (sid > slpi_sid) && (sid & ~0x3 == slpi_sid)

but that reads like quite some spaghetti..

Konrad

