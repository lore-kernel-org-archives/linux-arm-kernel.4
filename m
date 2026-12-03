Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88323606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m+knLbDi;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkSMNaMz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Chh3mdu8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=; b=m+knLbDiuTRVth
	ZWO7bOXEZkY4pI0J9o+bVVQpzZSLCgJLIAX7fQ/pCY0P96a2DS8f3PrKcLkK2oN4EdQRjfu3BLS7D
	TlC0uwMjpgENhTKJPhJCPIiQSUeiYbp3+ewAAKxZA/2DvCKHToLrqdPT+upB+1ySwOLt5HHRtnGBO
	YvSMeKIA1IZJFRoiTvwC0PIHqM9/XPaSV0a9D4KPZhNt4qoRBOcdD26nEEe1Y5KEdkKnc8e5uWJTC
	ckx9airM6H5k+tWCJAs/xaq1c4ASRsag+4jaxXRSi3PQakCUXmzNjs5epqAGpTSjMr2/3TA3jiY92
	v9ib9wgUv9QF8ILSdEug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6sN-0000000EjAA-2AIO;
	Thu, 03 Dec 2026 13:29:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6sJ-0000000Ej9C-0bqJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:29:28 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGZVo3485695
	for <linux-arm-kernel@lists.infradead.org>; Thu, 3 Dec 2026 13:29:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=; b=XkSMNaMzFZw2gWuI
	SHk/01Dstz7rwtNj0ruJmGk1H8C+XvrYwQv0Jc0x5w8nP3kh2Mo1+J8si34L3S/C
	mgOfxkFa//zAoV7zII9LiWEShSKf4h5VdsLLpnmXD3564dD6T4+WSg1Bc2UbdJNR
	MDfJodqT1IgLaguR527OV7sY/02nW3Ftq2JfTBXOqIRvnAxAoZd+0UF+6OhFmPox
	BC7cdb6v5HO9BUa/Xx1GzHkRZ3RZSsGBG+Mqyt01xUj/qxiIPAmMaOpeVNfdBjP5
	5JT/DZ9bObuHNTQsK0Q5q88JmmywroGbj98wC8MQS0pXOZnzHmQGhyNJn0Tc74CW
	SSR4qQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41nfs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 13:29:25 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c4997063aso37710211cf.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 05:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304564; x=1796909364; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=;
        b=Chh3mdu8dyEOxrhtP/NdwsgzvP7yQd7nTdh4t/43FirWsHFS3wnq3EnQkbzePlkSCW
         7nrkrcBPZTMiOpcoboz5MX3qtptpj3H2AsSdWnNuudazdDAgaLs76Wg89YuXnC/xB8qz
         mtt0orUT+ChgnO5DgUy8pUSZzXdsJyvaT+Fa/bCtINVc1Io0DwMP5aYs3jj+40Q/1tXf
         2Qx9GgFXoZZ6kgW7ESPVNvWb7L+sJlcEl0axxuFcTNbdIyY6NcLqsmgSW+K1eFAexLGO
         G8icWEqTBXh2UWJdFiSv53rBMNm8SonP9EC3CV+JcciyoHQtdP5Fo3oidZfXRRjFOGd7
         scjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304564; x=1796909364;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=;
        b=hmx7h3STtz3V20I2kBoAk7SpcTXTLdHP0K6WaD2GfGxAnwNo/xhTX/DPX0jv7QqBiM
         askO73oaNR8yBRPuiS/eVBak8Y8C/XHtSk+Qtz5xNMIHtTPY+Pi6XpBRKmSeYMRu6fp9
         JPxfzFDf7yuwhYd9O5mj/OBcpQizSL/WlibtqsSlMjErUXUV/1fhtyuycdHsWNSz1GR9
         cAyr736khWKyud0xxL1UPcn2rECovfmCICq3xUcGLSSEqQjbJTiFwHbKOTSxve3hq9ZV
         mF3G9wVaG7DsDpbyJ78+8zSWRJDuZy0XG8yl8EKjmchQquln0YFx+b7N9jAUoHMWtlPw
         zEOA==
X-Forwarded-Encrypted: i=1; AL+hErEY4z2tkrw2nnWUFqS/JPtEwLsLXiPRkF53V1PzIe5x5ZWJUKgwJI2q4nWbwhZwSJKpd76PYkOJgqTxabOdNnKt@lists.infradead.org
X-Gm-Message-State: APuU4Z+flcXs0j6617Vzm6UPHyc/EMsHvdhEbPh839p2aarndAGuGLEE
	dJKWHD0gH0O+QBcNh0psfl9kRX5sIjz6CQ+1ZiBig1ckkIODecFpo/U+pu3GRprmNUOQN9TSnv8
	cXwCrqce7P7x6r6iSNwMAFQGblHzWtDH2Ly0zQv1rOIlm6PGi7vwhvF+yGy6zchZQ3IpcLHKyrP
	s4dQ==
X-Gm-Gg: AZFdTZdP8sEvKdtZTTkg64Y9oPsgIGAf3RvKMVRZe8IS03NosMHiBv8Ld9yXwWtG12h
	RUtq0rRu33GC5naJE9DqwAC+ceiLjU6GzAZG4/CP9E2prc3uI6RPffNoSGtTLm5VzYhjUWjrS5h
	FoibPqncK6RxR1nVwbNYOSetwABcfZSafR9Gx71XfnSfj0D+kADq+YMzHlaxMSukqMDN9ArT+QV
	8A/8oK1gKziQUkNTJaqRtBp55LWL4MrpI7Tp7e+aIooOz4RhVBKEfAOTiCZ3tlDTJvDIRlisU34
	nkXrXl3BK+qeXfDMnRYMbkyyiKj08hUscHOb1sORzRtjXrgJQdI/MWSLiMi+graKSQFvB76tw4x
	kPA6UoVlvKAxWcGC4J60pHlk6NuS/c6F+noZV/pAM8OgRElzv2hCiz24oltR/1/wRJuZ0aA==
X-Received: by 2002:a05:622a:4f0c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e2a7d1437mr27966341cf.2.1796304563774;
        Thu, 03 Dec 2026 05:29:23 -0800 (PST)
X-Received: by 2002:a05:622a:4f0c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e2a7d1437mr27965421cf.2.1796304563140;
        Thu, 03 Dec 2026 05:29:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm17621720a12.4.2026.12.03.05.29.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:22 -0800 (PST)
Message-ID: <52937431-7806-4372-961d-2c67a662eeea@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v27 07/10] arm64: dts: qcom: Add psci reboot-modes for
 kodiak boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261029-arm-psci-system_reset2-vendor-reboots-v27-0-fa4b3ff1359b@oss.qualcomm.com>
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-7-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-7-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b116eb5 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXwV4Z84yFb919
 cKeJOeuAi/fXFZGuFPNXA84k4ypmRFXCteQaHoxzUCIMo+wsk0OcOsIpjVL4hH1AnEogMB4H9aa
 qSMwVQp+O0C9938nLuBM2tiTCIlzldJbI/DLNNtYDhb+ZLP2nbPvs7edg51QqZaYNsiezkeQw5f
 nuw2HD/xM/AuLXOr0PzxXxuZoGsYG/aKDgyTiwpzt/7S+jSIesWzLGeU4OQHMKfcltO0LgPYICX
 gumwgtpVQGHCBDQNy5BKY1NwZgqXv1imnW9ZH4vfxL2CenaPw03VuqLc4YVopXWu+42hbdi7yue
 aLhHWS3gtrs3CpVtwkJEc+/AtfdWgospn2H+yQQ0+Asnk58AxlAMuvDdmzGKQvcVy4o56YgEjRd
 F2AdgHbxmhfVF/qf4pzRwV6vwYVmYYQ/8xFo/AhQdUZXRBu9dxJOqH0aqAeFCGPCROp/1D95Uni
 V1Hxn4ac6Mavmis8t8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX7c3s3KKZh/2t
 djbUyzaqxTEdJePr32Sh/k49HNZI0iD/2ks+Puppky3kFpE2n/FKIYRfDr+taSE3GnLlgY9KdTj
 jYRzr2B1s7XIxM/JfGTmGN68che6ukM=
X-Proofpoint-GUID: nifwkZIwV0NI--LSH7v9C5vPv1RxddBD
X-Proofpoint-ORIG-GUID: nifwkZIwV0NI--LSH7v9C5vPv1RxddBD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_052927_192632_90607FD6 
X-CRM114-Status: GOOD (  15.02  )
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

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for qcm6490-idp and qcs6490-rb3gen2
> for use by the psci-reboot-mode driver.
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent and not available across
> all kodiak based boards.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

