Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05E8606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qEZa+zkh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0Cpyu5c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZWAm4b+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=; b=qEZa+zkhLX7rDv
	nGYIDsDJzTQK30RMNx/pPx/SrAYfU8rHzOKa6DqYdYLxBocHNycPm7gwDtRD2Hts5p3d17obhUxd6
	DG3loWQFnYY3flyLE2bf38Xl4mjpf5kKECLYp/X0eSeVn3IpDtcNkLmWxm9aM9OwSevtjdrfdoVtJ
	w2I9rO9oUGA1dD5Ir6ik4OSUQvoB4ucKbSuTIp6z2WP9wiMov9le5HEH/ZR9HHrl7t0rpT/uH+vFL
	J4n2Thgc08uBISVdFodHcxFyoDcvLSPp866roWuK3/nWgBaawzdivTkvz+XyJ74OkYGhPPyRpa5l9
	8natTuX3kZ0aqDiNjyFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6si-0000000EjLu-35ta;
	Thu, 03 Dec 2026 13:29:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6sh-0000000EjKK-05xd
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:29:52 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGF9f4014770
	for <linux-arm-kernel@lists.infradead.org>; Thu, 3 Dec 2026 13:29:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=; b=D0Cpyu5cYcUd4Xni
	TCjTkbn0/iDIczwwid+GrRoNy8qHS1U0pxjqMyfAh2nErCT8ljO4z16yE2nta37J
	pGEam/zEUkrxb2SSg6OZH4hnKohLbWdeEIfa+ciGat+CAMfcbRrhl0Xyrazt/A7J
	E51Z0Df5bZYBGiu5nIZiNrVU6ulSSMpI+7hmRu0VsyCDP6Ov1PmrBTlFXuNuzUVi
	Ovg7ruEwpNADo3yOu/4787ocWtxE1NLw6PtqDpQL+MbZMeBdsA7u/QCaoQ4Gi0I8
	0a2/IIzx0euooH9rjr6rWjIYqrWXKCjIooJtUcvcwJ2vDsEdF1k5bUXdXVUtpYYP
	F8i9tw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c99f0f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 13:29:50 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53657d237ddso22918541cf.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 05:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304589; x=1796909389; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=;
        b=dZWAm4b+vB9j08++HOmSyNQ3+gKMHF74IboVmO1avd1UKq/abeyi9gSW/5hWypJj8b
         rapii1dUEOMyVcUOQE/TcjPZ+7M2t9TNBcABDnaJOszFZtnSq3qMevD+Mg70rwg3Nt4C
         8dbKmOfnXLRbwiQLqVAyXO7234PC6RkLvI8gpyK3eni+6RLa61Px/vMaM8h8QQAvlVja
         6I+E1NBEa9ljQIvHemJKR9w/eRtl9dPnJcWGheaIC3d20aW9lhIxZc9Q/cUP9vCiY0EZ
         qJz954TpwT0/w/xkg+UDlSlXpTXlDFYR3LI4IE2Tj9DCwdoI/HbV9nnJb78DAjKniG1N
         19xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304589; x=1796909389;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=;
        b=MssedV2KQIDMEJ/L6pqdkVUrtiWFzf/w6MO6sABeyDL47otXZ71+qBxTvdKt4rNMSy
         wuBaFgxsrZ7UH7LuHmJYphTRp+4ldcFQ9xdmjF6r//4Gp4AzGWhSiwJgcV/4tkVIePlq
         HvgmBP0fxsyS+fA21JoNpgLp8BPJry/53ZoiSMTayjQKNMFnktP8iXPU1/YcbIYFT1V+
         wU8RkKcqOk66TanfEUOgs+6329xLFOrQ1B0w1soJrN1S1NL7SayWsRseHBmAmR1cBrkY
         oWexjRA24RtDL2Ss4+2IHo3vzPKfORxRRgDNw3FTYdC0dCp+2crAvdNmqYdwbteD5FFm
         PksQ==
X-Forwarded-Encrypted: i=1; AL+hErENWyFEhhPv6eaXs6TzNsKcwLitTqC32qSUOcmhb+KIyrAbfQypllN2MAYDZNG64xmWViNGxY4F8SHUZeCxTdSp@lists.infradead.org
X-Gm-Message-State: APuU4Z8xzNKPUUR7daWePW7aBV1Q5C6iwUH1ibsI5/jGTaWt1FR9RiTq
	Tt+N+2mS5NuB4rbLu97fWtF95HR2QLO+tl+gDXn0U61tFZbMYxwlzxrY0IYRMBo0ItCvl/JBOYS
	Kgx5tYHHUqK1Kt+Co27D/z4yBPoJk09v/b8qgymNsN6sd59ryOfYYkmwZFxMDGQJUCf0lk4fL4n
	nkJw==
X-Gm-Gg: AZFdTZeuRAmQmGkgMZThK4bP+pcv7Z74b6a64zVV/3qHExxap/jpwd51wZk4rSIBhzv
	sTdiNoU2hggnICyhv7/69W9Lhz0GVCCNMqqgFiINm58RTFYUXShAS5++V9AbzQUI/YCHz+slBqq
	LGaJLxfrzwqREVVR5ehy88jbLNPdVZkAEehYHpB1PgDjl0HdO2z9yrMIVw9AXpwQRpcPP2m9329
	lDJOiMvHbuiJhfaBDNbgQGJNsubD3DpW9xcfBh2RQbpbT6ltn412/BB5QAtIR67FPUaYgkkqUoN
	RloU/suto642snQaDtsSFHFqdnjtFUsEXvk1MrjYs390VIFEFWPoxHb1IrdcoqvpjkxG5BrJRSX
	FpqB6vLRINZnxl81neTK/2/sCjKsnnmTbpkaP3pGRWx+rmfk32iJU+tQ=
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr24981851cf.3.1796304589397;
        Thu, 03 Dec 2026 05:29:49 -0800 (PST)
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr24981191cf.3.1796304588852;
        Thu, 03 Dec 2026 05:29:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68788sm1468977466b.29.2026.12.03.05.29.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:48 -0800 (PST)
Message-ID: <a58a2278-c682-45cd-93ab-af2b970d7b8c@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v27 10/10] arm64: dts: qcom: Add psci reboot-modes for
 talos boards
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
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Song Xue <quic_songxue@quicinc.com>
References: <20261029-arm-psci-system_reset2-vendor-reboots-v27-0-fa4b3ff1359b@oss.qualcomm.com>
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-10-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-10-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b116ece cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=gQIYao0s7bsbNDOa_IgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: VmKWNrCXpLlTrHHvQ19zRJFcZsPqxT-v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXz9jiwMy8/BNP
 /oDKmp6BiycfkMe69avO7knYadWfJW1dAS+RLvL8mJT9sT3r63ZDThnMwu2YOI48SuHCg8RsK2T
 d2wdhnEvCEqiDGGHT8szz/nQgM1RSKSicFRex5FvrcJyEu+e7wkSQAMKlUA1XvrQEKJb2n8iLnx
 gblSj0W9IUirkIHXF7p3Yq84Z6pgU7aNLqwgwUNfyyU1zRSz/pwfX/VUyUV4byo2NbYMpXNULX9
 gsoltlkHXJsTnYmgHNyN33zhdxnD3TPrW+qAOWgjvb8MMM+yeC7yuuaLZe2LZjsNNlRhm2bZw5b
 hrtzfvVgeuJuyW8UONjxCWAKe821mqyR2iMFaoHe4GyMLAsS5MBE42HH4S5gHjGTxFx6EozNFQb
 jDgJf6HilSJJbYsOVG44m7WG1W47/QS4lNiusD+Kk0cctJh+5sJMN4s6Evqrqw8lNGhXmMtRy9M
 MEo9iFn5i1UcE+l6wYw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX1LlaiuS9jbFC
 SDllOcnj9MROj9UmnlFeQwr9L1/g4NqxTGhhavccJj5Hd2LEsqhIItpq19wYZaRuaN7l3m7V8dP
 /dvwrJI+syloxmGHal2kJK4otc2ub3M=
X-Proofpoint-GUID: VmKWNrCXpLlTrHHvQ19zRJFcZsPqxT-v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_052951_076891_7A334A57 
X-CRM114-Status: GOOD (  14.43  )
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
> Add PSCI SYSTEM_RESET2 reboot-modes for qcs615-ride, for use by the
> psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via the
>   Firehose protocol.
> 
>   Support for these modes is firmware dependent.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Song Xue <quic_songxue@quicinc.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

