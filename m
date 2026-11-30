Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF8D606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TYfxNaJs;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FmRYOpZo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGXHbGRw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=; b=TYfxNaJs5nbx9w
	eBp7UBWJ5/LUtMDbz0TgigOdHvHwOMOrPeZ0ulGInVE2O/gD0cRFPaC00FCrQXZVGG/wx098qsNVo
	d3DtM2xsEBk4roTa/z8N6bHGqXgUtqMtvw4cDUd8ng6zI2QVMTD2iTLX5+djBzcxSE1ennzOc0HSA
	efn6VvgrMnLKAPy26CYyjkxIFt6vW06FtvTGxI1f3ml5lqp1KHEU7Lv2xTgNnwEzQQCTIKVEPnxMl
	QMdeEF3SIibLBM+47OjJt0GWFoC8PdkYWIxEon4BSSkNhg1dzZTt0Mw6NvR7MKRskduizTaFyHnTL
	S3+Vxn6BVRGGIwjTeuUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy4J-000000040Am-06Kf;
	Mon, 30 Nov 2026 09:53:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy2Q-00000003zXY-3iyz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:51:17 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VFWl367430
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=; b=FmRYOpZoiputgYnq
	E37JSbJ0uRFf4xdYKBpZFWprTB+OuyQYwCsb5U/eMznUB5JL7JyBmPEL3k/a1gzx
	l9wV4N53Z8017+3ZmM7JcJEfJ+1sGwh9n2vD4YsuImnoDO4f6e63DVONVCqB85x0
	kI/gTszZkvmFVs24SySLOnpnoezZeNWBlJkDUK4Z7CpdKNgZ4VsUsVD/xM0M9jri
	FvficSUU2jBq8muWK9AJcaDFZ09evE9PyNh1op2axpjg8/gEgSpUNi05ExnAL3Dv
	4NXmQ2OPdfUQNuZUuFndFO8P7PLHd1P9iGi0eSzLfEgz4oCUzvhLoQyJ3+kiYdiq
	uDtTcQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1sfyk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:09 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53635fe2335so15119751cf.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032269; x=1796637069; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=;
        b=fGXHbGRw4hiG59vrL3UpNBwrwFUOepkczndiWz12YRiW3T22OFMvQs+n0hyDt4S1nl
         X9NQ9X+XMiU9qAifvZdduu6Ff8KaI+z1jVJ4HsIy45h2dYEYs2GFVdBHOAs/1qma0C5Q
         Hh1+mUzNsiv1Xz/r4t67eMTF6mVpTQUkaK5Si+tQMChM1d0/+VgFbeBul5/DK5RW3c4Y
         0mD7g7kkOJEkojsAyUwD2tR4KDOzyWxMFjuWyGd6latitdcIKhR6+cOiT0GGchZ/E21y
         ORN/qVYTWov7xbuh8Q/RyvlymwAeF0vthbrZLLqKQyqmeD1QG2pWgN/qLCTd+ZzIXvw8
         CnRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032269; x=1796637069;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=;
        b=gMkTWQ2RDVTXdWORDW73Q+gch2GV2x7QMuRQtzBrcq1CUyKA8+gZcE5mNoZUQRFvC2
         smNVnp1Z18Eod78oGNYqU9qg845zhQhJMHGagTq4U5Hzd9JN6AsXKrcijjzJ5axF8mSE
         P3w/d3OSxkIABc7dJTLEZXRc2eKtuGEaZKuvjye9HDcR/TT1GXoct+KkYFM7fSin/C8K
         K0bmSos426Nmh6hd3kIlBWzb2IP4UGmBjj0OtbvAks2AQh/LkL0VenhbzIMJVnz/wPUD
         4l1CsulBw3oc25MOEF7s9hffnt5Ds7aIWSfHUhOG1+UM6nO7H4ukzyr9jHkefcwBvnFx
         D1aQ==
X-Gm-Message-State: APuU4Z8WCHk1TzJAKuErL5kGOkAPblxKph33qkAzbYtwtGD45SR5ivz3
	SObvGalMX3oxnaI/bqvM9Ls57rN+UOD15koyzpR0yEsdg66VXwKSiH45G32G+UAvp6d+5Z5qPK/
	dIPg3EJQJE/JJa+9RHKU6PfLEIpDxbR2M0JbyFQ7a6OHaSFtkwAEN+I29MGJQej3pRgtc0D47+l
	CmAg==
X-Gm-Gg: AZFdTZc9+pe2TUn/js+xz/K17yWlkTjitDvewX2nVfS6fGXUT7N/a1o+xG4gCahRq7E
	ulk4ik3gaN6Ouidh1oQlZe1wzqz+BBPb6xXtw2bZQ/8Gyu243N7jG8OXmHWtzuHhE4BAzzyeOO6
	NrfTiXX9vEQ4D7EyUib/b7gJ+Gzi5czi5eZfWMabe/mMB1irZUHWzbFvm/oGPZk2lflwC4OlrN6
	OMPN74YrneQihbLpZEi0zSc68Ex2pt5kJVqiturvuu1sKo48oJGo0LTQUK5X5xdX1w0SkLNG0U0
	7FxBLUYVo9wauEAZA3oyq/bfyTGdDjmoXM18u2YKSKYc7G7Mc+A8VEf9qEES7U+BMKukspfXKkM
	D9LepJDEWzTCbZPht1j8VsqF4xPH4aFHSeC5//YjQYt91abg4oyH6fRLiQoGT7uZq7OmHhEw=
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr583465671cf.0.1796032269475;
        Mon, 30 Nov 2026 01:51:09 -0800 (PST)
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr583465381cf.0.1796032269073;
        Mon, 30 Nov 2026 01:51:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:08 -0800 (PST)
Message-ID: <b24e9e38-e54a-417e-895d-2db5c101b444@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 14/20] arm64: dts: qcom: sm8650: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-14-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-14-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d470d cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=-6LNK2qfndYdNMV3lHIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: gXEivZygtFh5r9o76hf3MHVP8zbhZnJX
X-Proofpoint-GUID: gXEivZygtFh5r9o76hf3MHVP8zbhZnJX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX5BiEsNV61zcS
 ej5vkMkQyXyuBwYc4OUvNA7hAXRLZeW8Geu8qZrYhvWgNyTir1dgUAIdSUvEEk6+h8alNVfTJPv
 IibZfOLONH1MxqOHznlkfpa0JvzDU0v50KSG9Avzgr+PRlYhtKV1rmV1sgVQDxbWlpkw7GzF843
 fl19v1Uiux76HqUviCknCL0d2A/Myh53Dzm3aeIerJgMqLpD/v5I+zjoOLBoyEDKAu3aE5rvBE1
 hGe5Fs4uX+E4vvsPgUvV1EXz92KrayuLVvTEMeImEs9gVV9JiwecfwaAmdT1blP4EH8GG47lrMa
 WQ7w0/Xl4ycHog+aOWDbo6ceGWFmxIv7wDs2N+/OYhSHrnQVku5C8Kz9wOqRXyNFo4iRsPC/oFu
 I6Ce4b4+jWOyjKnxEvN1D7aEHeSRl4RiN8BglkBlfcd0tBHEbOJCiRbkznLBVCGu/OjGNeErm4B
 BwKqFZ/MTA+QPhHlrUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXxoEOWDXBmgZS
 3WfZVjn3TFedWt8dbfxvaJVtXAfGbSY9PFn5nDkK2LPXQV+80AvBPPt8VTGXC2N2DtDxLxsIcLy
 9ZzoyyuhtOLccc7M3Hd7Se0AOdFo3Hc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_015116_076037_53A7A797 
X-CRM114-Status: GOOD (  11.08  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8650 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

