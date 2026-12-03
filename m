Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3591606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Oo/N+6FR;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oCCqpq0Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J1oJvl2r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=; b=Oo/N+6FRuJNF7N
	V88aLW/yJofRhxWRTni6snR9i6EGCTnIMmRb9Qad8LcAAU4dt4qhNSi6Mvk1h+hrorqJorlyh97rj
	wdraYm184Pi1CAW8+62KqYiqD5ACsAJSuyk0yjIM4syeFejOTPpClp64L2YsXXioD8O++5ZqX+63b
	gZwUu5dFmiFIid8+NUXKD/Pw4C+ro6e0or7Hg1Cp64rN+ZKPJkoqT0Jx1KAcqgDOhBnr4J489/C9F
	YXzjf9pCF4MqQCUYIlD7lq5M7NXG40ZzJrI7c6JyvX2iuJDUx69L5mNeIFrPvenUzHy79Gri8eET1
	TQJ8QE24GN/EOfjuX6CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6sa-0000000EjFj-3JjD;
	Thu, 03 Dec 2026 13:29:44 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6sX-0000000EjEE-2stW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:29:43 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGSUq757116
	for <linux-arm-kernel@lists.infradead.org>; Thu, 3 Dec 2026 13:29:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=; b=oCCqpq0QsGz3xKua
	q/SxhGY1v2A1xirEsfFsVmI4FW/P+nNZXqm5IURshGwZ7IuQxfI6aZKs7hF3Apjr
	Gf60+1D32FwzoxZeCo0JRS12iTfuwP303tuLQRTjT+9CWfLkZOOSturpa32X3KJV
	06jzmdYnzU/su+HSb1DNiU+RBOMo3Okh5sfo0pv/tkjlcnjpLLpXMIvHN/cvwwea
	J8azB+/O6LEB5elHBJzr2GVq1MK94/jnG4FSBSVarS75qWL/LPetLqy+2xclNkZw
	oqw+ZJwIUrM9+d9frMGdNHUK14kVWjZ9tqdVIiojykx+CuVh5WxpdSmRUWRhPQhe
	S78wgQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhutc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 13:29:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495e11a684so83420285a.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 05:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304580; x=1796909380; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=;
        b=J1oJvl2rhCXgYQJ4EYGMXOnWuhXdtM1uBrnylXDR6fsYqujadBbgIFMgc1q54VsO4/
         MAQ5jnOJ/UHyA/Q1/r4SOK82VREd1W75uRTZuNAAeBHJQ+119C14KR7veV4mW2W0RB/a
         RsX9gFSrhbjZKNiNBjMadXS1A5ChSrtk+fM2p9Is2bxFwmfKoQceurk3B01xwDr+1aTc
         TSELlODFPCiSqDwNU7s916IWAxRTvEtz8PW4NAdTHw46B0wUb2qe6TljmI6rs5ootHiB
         snZPg7MeWwlwyUus32CGQhWckKlSnf/mPupXhXaPjU195EuKj1OWfo5LpLwhKNBsf7fh
         Z4DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304580; x=1796909380;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=;
        b=gur7ncGTKRp4c2Ikl4p1vLh18RFx8Bm6qQTTGrP14ZgVxpV83dGrZmzjZkbEXgnibF
         jywXoIik50KZ4F60n1ROjv7WtdWAszuCBijBgxT6mr8GQjqyl98PejtnZVRKYR2LvWFB
         AJYNDs+VMQE/jrQw839BGE7Zccovy06SpkFVjvmDw0x753AEALB+cbEj5rsNRvQPa+iM
         fjr6YSvFQq28rP6E4RHmlmKP672b5OiPbHDm42jsxCSno/xSqdez8J7UO1bq1emk7bMF
         tEJjXA8apAgVu8Vz/ITr0/uyvUyCemsjH/kktPKmxQ+BEi15gDFpMb69ZnXR3McyhKp4
         uNXg==
X-Forwarded-Encrypted: i=1; AL+hErGUWUi3f/fG+4Wd4FTvkrPzoz7xe7gJNl/UrfIrcBuh2Z104wNUeMWzNJAE/FO/cwELiJyg2HfLlNuV6+FV6RJa@lists.infradead.org
X-Gm-Message-State: APuU4Z8BytOjKUWhdfhzg9jwum9FUMMQ9g2GhwsgAsKa0VSzFpdp73Rb
	5ZGCIvWoEjR4l1sxKOX3ttdqx6stWp2wprXRrXzQQnUVk5S6mMCY+fpsbacX014xAcRWkzF1J+s
	hbO4pFmDRuHixDZaQhN7yWZvDGhoIjBmhPEUXxdR19LNlUy2CEgk7cYfzkpIBmEiJUgv8o0O9UA
	OwSQ==
X-Gm-Gg: AZFdTZfHlVIWo9dnmsIxz8y4+LH0y623zN4RiaCNXXy8fh1zWVHwrGpScvd3d9u8Bwr
	ew/xhYbqHTCkgnAxnWnbt/S0mUEIRVnaOQUa+2OQ1ZPRpeAI3XvmJUI+jfUYq7okHnUL5p5pm7n
	b6Ando3waV/Gh95/2RN1DjnJ2BEOU1N6q507h9zAX8P7FnuFwFInos+xTW/P0gWXH9nVK+U4E9+
	RHbLfRdgeSC8Sf5LCyV0jDo09kXFxFp90yU3NRlpKcWltq+Q0+xFxFnZdunXrKztChQ63/AhN7h
	me+7Sz9NVvctplxMXdRLySe9fUlFG7axePt8U6uR2cirYmxqJCk0FSMBuT7j8vf4W45qtxSLZLP
	GZDY1oR40wKCT8axIihwCTkGR4YRxpJ0ga8L8CTWs1UqnBg8n4GTXx5Q3Cyg/2prWR8GKzQ==
X-Received: by 2002:a05:620a:6d03:b0:94a:7c46:8103 with SMTP id af79cd13be357-94a7c46813amr32740985a.1.1796304580212;
        Thu, 03 Dec 2026 05:29:40 -0800 (PST)
X-Received: by 2002:a05:620a:6d03:b0:94a:7c46:8103 with SMTP id af79cd13be357-94a7c46813amr32732885a.1.1796304579675;
        Thu, 03 Dec 2026 05:29:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm17621720a12.4.2026.12.03.05.29.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:38 -0800 (PST)
Message-ID: <618c165b-4086-4ab6-b5d4-22a6ed080bd9@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v27 09/10] arm64: dts: qcom: Add psci reboot-modes for
 monaco boards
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
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-9-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-9-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX4Zy6PMkThxa/
 BopWwkDtJCBiGixPDX6Q9OD7qx/ERVZ9ndOcI6UPsVHYBNIRrrNt45rV1B6mJWpZB0rL6w/HOwM
 N95vxpFpxwvsF4pwO50vxhf2RhWGYhp9HIwsZjiizO81hcwjM4bep65AdIDMTvq0EILEvG2UA5X
 w9Kehvv3VEjUYs4NmqrPQIjCXL2pHetGq1LT5dteXfp+jz5WRYOhszFNF4J1gj0R+kHkGE/ajk2
 5LeaDb95bfqLOaUJYMS5vbDu1ENdpAsn45J8wGp9bJhDT/mJAzzzD8VkaCtpinQ9YOMSPyugQry
 fx3bAUSR4aitctf1B8xVglcXyz5epcpRVSD/tLA8FRwo1VYDHwQdMhht8hNCfmWQpnHZYFSiAnk
 +XrO8t1TjwptBD8AZx4bDcYMoeO93AmJie6FHE/rhd01OcJUOM/yfyVi27wO5UPzbPWy9WOrTjL
 e+xd/PCdwp3+IqqnShA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX1bhmHIxFwqyr
 NwtJwrO1OotrxxG+4s9toMG0QCPXn/Knz0X0Bc5Ne31M2EqfB7GoLavBvGM9uHGeZ7VeUn4EA5B
 SVfgLgtiASfQz/MT4T9Z7MhYUHakMxo=
X-Proofpoint-GUID: -8uwxhmqs6tWMOy2Ny3Jj08qOGuZqRls
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b116ec5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: -8uwxhmqs6tWMOy2Ny3Jj08qOGuZqRls
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_052941_745024_3B0E72A3 
X-CRM114-Status: GOOD (  14.57  )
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
> Add PSCI SYSTEM_RESET2 reboot-modes for monaco-evk and
> qcs8300-ride for use by the psci-reboot-mode driver.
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

