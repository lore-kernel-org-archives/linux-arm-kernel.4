Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE269606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=daxbJ+oF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7C2p5KJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dsAATfSX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=; b=daxbJ+oFhBaEMn
	L9Fdl99FtWGf4MgJaoVvnMaJS7X1ChR992GpOnpnMft9gzn0urv3ArXVmvng+2Uo7epLEcKrNTqBk
	oMhLJx0QrleHSdmk+S/t4tj+k8GLe4W5Rv8dTi2/eEJ+kTTDZph85z8L7EaNYFTMy4FEBXUFySteH
	8xIP4xXm7dYE12W/bJT1gBKhupMqynzRtk/9b7Noint0NC0G7kOBwS2gQVTr/ue3Rad8KZcutnrOW
	TPV0beTqsUKoJhhTT3bqpTqwQAvzOlwDEDPy/gz1W4FK3QFtP/ulJKHATp3uDD88eY30ejLt7WLkt
	8bijfkIyRtI5FaZEohxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6sV-0000000EjDM-2sdo;
	Thu, 03 Dec 2026 13:29:39 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6sR-0000000EjCB-1w9b
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:29:38 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGW7R3485578
	for <linux-arm-kernel@lists.infradead.org>; Thu, 3 Dec 2026 13:29:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=; b=N7C2p5KJ+1Q6FpSw
	WH07QzcqTwh2CQ4xqvzeOQysJ2C+ri7TqUzI8dj4ac/2I8mWki61VepT5U/ZC/7U
	fqtcFZDUxrgtiBS1LRt0F0twlqz2o5QA1TmAoQZsyO9dUUJ4MNdGgYkkBZXTRU48
	mjP8XQuhT88cc0+eE01qeWpUOXUpJ4TZ3t+BmQPLMr0OTCHUubS3EbshV0uumhwa
	+GwzALr/dYakO8yL2Sb2K1NgtBLTFOcCPQNeRqgsnqFVfTVszF6ZcbvZ8+jzXnWF
	bkWXA37B06O4cDbN0yxXZVvNLeeQc8MuVc4Mt5Dm6/IjhxnUMpb6n4b5GPc2T63z
	37MKqg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41ngr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 13:29:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94964828890so175406985a.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 05:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304574; x=1796909374; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=;
        b=dsAATfSXBuNA1fr0OIcwBVYC7Jo7PbE+FWyccTBXgNuS4SuDPsqa5h4m/QwrhAvCKe
         RyRRTgI2IIuicC0wjJbOzTGF+RoOoAppN9J9c2hHUYHVDZQFfVtC46U0D8OuQIBYpzyo
         uIPtVlfoMqjXHgMYqNNmWP3z7YMrlXJ8J3DDP4IeLMHvNk6BqTNddcIwzSq+rp0W4bRt
         pcWvDS7pTzGG6DPkB/3pA07RaiFmNXcPnfiyP5DI7n6jwwW++zc/QgtKcIUJsNGvHsU/
         ht0obwjxyRe+lCI4KX3zSgnTxQRtJ/r7NcS6nPOaODd9hyf0IF+kuxVBqrd2vHSZNNkh
         ZWSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304574; x=1796909374;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=;
        b=aGry1zyP6lRujaLzppij9Zd95q1WjYyduSweAT0icKrfb0u4o69pI8njYJi6mNH4gH
         f3J7U5JvpWRM62u6++fiLULDGH16BjyQsx8cjpVn21iMU4fErfvKJtlz1xhFuG02aCu5
         cAhaP63HThjXdJDVf/9Wn0LD+zic1blue3b/jLG6JivURiE2gknYgJsRMfmzr0e7ZVqB
         msfMQIAxRSPVWF4MMhe9kHQwZ1OccQuRzHEY7266LCOfKebdG4ch/WdYxUzjaMwbgNBg
         +dTnxpKemaxk3cKNFcad8rybM8CicT/ihqr8aaHsMjzIVf++vwtFY2//PFNgZiQmRDya
         8ZBA==
X-Forwarded-Encrypted: i=1; AL+hErFCO3m4LBO3JiIZjvqp57PY0xkucLUTH9dJqmxME/zi0bF5UwgtADH7qGMpioLkDL2+Ur64FJDiQF4LCPgvzZJ5@lists.infradead.org
X-Gm-Message-State: APuU4Z/3G/HE5v8XCUwsxjMr2PalVuSb63VbEq9fuY6bhzAKwCSErYFU
	iQZAp7eL4M/hV8mJMXU0G3cRY8EcXHTRhB8O5nXFpPO/NG1MA5OHNVZrXtxre+MqN2ASikpdKH0
	MIq9XwbLhjMU0tPWIq5170iB8lSxejRF3cXuiuAjAVSiFhtzmoKUZnuelALrbFOWac048aRMGjX
	msjg==
X-Gm-Gg: AZFdTZfvlMEdI8Srcnch0PWga2Hd0cDmRRxrb0eGx7w6+6aX38kvbOpAoQmXR8V4+WN
	bHhG+x8vNmbdwm3ukbdWNw3+TpnBm9RIcCVf2+TM2eiLo5t98JamUjC3VQlZt0r6KdJBeh4vDO5
	qU2vix1F5n35ca37FqGW4qlJNVC5cEA1QclUe0TXlwxs0eq8EPJ/7t9tEMjK6QBJWzTLWO1ucwv
	061EWFOrR0xBpGfnhErtclsYTMfG1GnEIEc7aNfJxwq5hKy2qBxpcOP1LynfHBTaDRH+ySpWhxf
	huIgvEVEVeesxl1dE2ujUYZ6o//2Ufb1kXraFqOGNlFyGnKzLtXcEz33aYyGa3PRlOockA2Xslt
	uOR0eefaEIXsn4P9IGzRC4oO5Sn2W1YlycLj4n1F18bR2DzWz+YrkiW5fYBvLL9gBxW+RcA==
X-Received: by 2002:a05:620a:1230:b0:939:8148:1e3d with SMTP id af79cd13be357-94a745a86b8mr286770985a.2.1796304573792;
        Thu, 03 Dec 2026 05:29:33 -0800 (PST)
X-Received: by 2002:a05:620a:1230:b0:939:8148:1e3d with SMTP id af79cd13be357-94a745a86b8mr286763385a.2.1796304573154;
        Thu, 03 Dec 2026 05:29:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm17621720a12.4.2026.12.03.05.29.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:32 -0800 (PST)
Message-ID: <2d098e6f-fff8-446d-ad97-586cccddf70d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v27 08/10] arm64: dts: qcom: Add psci reboot-modes for
 lemans boards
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
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-8-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-8-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b116ebe cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX7EARrLUEEl0C
 ZTSf0PLyQ7KMJmuYsgJEJ6t0Sff8lhR4A5H5Kg9jiDpJguyj9qGp70xDVUYb6EZTSRunt98zFKs
 dYAE+1byQfqlAonbGxEJ8CVQDqtdV265b5eY45w/nR2a8/gCKXUQJoNR/sfvGNHwu4xJQY01U8M
 SEEzCEHYPOYDPT3W1wvWhOiLIk5DLNsLDMVgMQbMe4WdMhbLfenYY+JqXIMVm+w0P5g/SuU8SAM
 qpV1MKooxukbN9yqDJdmiPDdYMDZyA3DaOliRRnD+ITJQcXPafCyTawsdzZon/Gtqe+WKriBMsF
 tic7jZDTK9olPSPaPsLUp/CABFEFyO+hrQtJ9f/iI9U3FXW5dCRo3Z92gqehSImwQF3PrKS7DKE
 HVtv2Z9lLsP63uIejW7D8AXYg2OLfZuWcvK3tZpS090OuHCkUww+K6w3pT8+Ns7saUHAV0yVG8h
 Y0HKFYzVQEvjAEePo+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX/QLao19EnK8b
 P1GKBdUyN49n95M6ep9qApcsCqLMHpuvgiCv1uGRusyqBxKQMKCkfSomW+6/vZ8d8lbDpqGBq6J
 rRRjSWp+jRrj81gmsejVZ+ARbJ8r3FI=
X-Proofpoint-GUID: dLyrRIEwxCK-p0IE2dMtAvo4hCDmNPw9
X-Proofpoint-ORIG-GUID: dLyrRIEwxCK-p0IE2dMtAvo4hCDmNPw9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_052935_523391_EFCD8362 
X-CRM114-Status: GOOD (  14.68  )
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
> Add PSCI SYSTEM_RESET2 reboot-modes for lemans-evk and
> lemans-ride-common(sa8775p-ride, sa8775p-ride-r3, qcs9100-ride,
> qcs9100-ride-r3) for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

